"""Reconcile 2009 starts, reported extent, changes and complete-element comparisons."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from contextlib import ExitStack
from itertools import batched
from pathlib import Path
from tempfile import TemporaryDirectory

from . import continuity_blocks_2010 as blocks
from . import effects_2009 as effects
from . import original_timing_2009 as timing
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, ROOT, ROSTER, checked_edition, index_summary, read
from .provision_commencement import day_term
from .recovered_appointments import provisions, require
from .sources import CACHE, OfficialSources

OUTPUT = ROOT / "territory-review"
HISTORY = ROOT / "historical-extent/coverage.json"
ORDERS = ROOT / "appointments/coverage.json"
DATES = timing.OUTPUT / "coverage.json"
CHANGES = effects.OUTPUT / "coverage.json"
MODEL = Path("audit/Territory2009.lean")
FILES = (ROSTER, HISTORY, DATES, ORDERS, CHANGES, effects.DATED, MODEL,
         timing.OUTPUT / "timing.jsonl.gz", effects.OUTPUT / "changes.jsonl.gz",
         *map(Path, ("audit/territory_2009.py", "audit/provision_assessment.py", "audit/continuity_blocks_2010.py",
             "audit/provision_versions.py", "audit/provision_changes.py", "audit/provision_commencement.py",
             "audit/clml.py", "audit/bulk_inputs.py", "audit/editions_2009.py", "audit/sources.py",
             "audit/recovered_appointments.py", "audit/collect_effects.py", "audit/primary_span.py",
             "UKLaw/Legislation/OriginalTiming2009.lean", "UKLaw/Interpretation/ProvisionLifecycle.lean")))
AREAS = audit.TERRITORIES
CREDIT = ("exact", "bound")
LEDGERS = ("addresses", "effects", "territories", "comparisons")


def trusted(path):
    data = read(path)
    require(data["as_of"] == str(AS_OF), f"Review dates differ at {path}")
    for k, sha in data.get("inputs", {}).items():
        require(digest(Path(k)) == sha, f"Input changed at {k}")
    for k, sha in data["outputs"].items():
        require(digest(path.parent / k) == sha, f"Changed output {path.parent / k}")
    return data


def ledger(path, key):
    rows = {}
    with gzip.open(path) as stream:
        for record in map(json.loads, stream):
            k = key(record)
            require(k and k not in rows, f"Repeated record in {path}")
            rows[k] = record
    return rows


def origin(original, current, previous):
    if not original:
        return "laterOnly"
    if previous.get("as_made_only"):
        return "asMadeOnly"
    if len(original) != 1 or not original[0]["uri"] or len(current) > 1:
        return "ambiguous"
    if current and current[0]["uri"] != original[0]["uri"]:
        return "ambiguous"
    return "original"


def route(flags, source, kind, day):
    if flags and all(v is False for v in flags):
        return "outside"
    if not flags or not all(v is True for v in flags):
        return "extentOpen"
    if source != "original":
        return {"laterOnly": "laterOnly", "ambiguous": "identityOpen", "asMadeOnly": "asMadeOnly"}[source]
    if kind in {"never", "open"}:
        require(day is None, "A reserved or never-started address has a day")
        return {"never": "never", "open": "startOpen"}[kind]
    require(day and day <= str(AS_OF), "A future day cannot supply a historical start")
    return {"exact": "exact", "by": "bound"}[kind]


def follow(start, changed, displayed, match):
    if start not in CREDIT:
        return "noDate"
    if changed:
        return "changeReview"
    if not displayed:
        return "displayReview"
    return match if match in {"matching", "different"} else "identityReview"


def index_changes(sources, owner, feed, addresses, index, entries, emit):
    roots, children, uncertain = defaultdict(set), defaultdict(set), set()
    counts = Counter()
    for _, _, _, element in audit.raw_effects(sources, feed):
        record = audit.effect_record(element, AS_OF)
        key = record["id"]
        require(entries.pop(key)["record"] == record and owner == record["affected_act"],
                f"Different source for effect {key}")
        if record["type"] == effects.START:
            counts["commencement"] += 1
            continue
        paths, rule = audit.targets(element, record, index, addresses)
        pending = audit.live_later_change(record)
        counts["other"] += 1
        emit({"act": owner, "id": key, "targets": paths, "basis": rule, "review": pending})
        if not pending:
            counts["futureOnly"] += 1
            continue
        # A change in one jurisdiction can require interpretation in another.
        # Avoid excluding a record on a geography or purpose tag.
        if not paths:
            uncertain.add(key)
            counts["unresolved"] += 1
        for path in paths:
            require(audit.within(owner, path), "Foreign effect target")
            roots[path].add(key)
            for parent in tuple(audit.ancestors(path, owner))[1:]:
                children[parent].add(key)
    require(counts["commencement"] + counts["other"] == feed["total_reported"], "Effect partition failed")
    return roots, children, sorted(uncertain), counts


def relevant(owner, path, roots, children):
    return sorted(set(children.get(path, ())).union(*(roots.get(r, ()) for r in audit.ancestors(path, owner))))


def flags_for(variants, territory, conflicts=()):
    if territory in conflicts:
        return (None,)
    return tuple(territory in v if v else None for v in variants)


def verify(sources, streams):
    history = trusted(HISTORY)
    recovered, conflicts = history["recovered"], history["extent_conflicts"]
    annual, orders, changes = map(trusted, (DATES, ORDERS, CHANGES))
    require(len(orders["orders"]) == 213 and len(orders["review"]["withdrawn"]) == 46, "Changed controls")
    prior = ledger(timing.OUTPUT / "timing.jsonl.gz", lambda r: r["path"])
    entries = ledger(effects.OUTPUT / "changes.jsonl.gz", lambda r: r["record"]["id"])
    require(len(prior) == annual["addresses"] == 52076 and len(entries) == 13115, "Incomplete intake")
    editions = read(effects.DATED)
    roster = read(ROSTER)["acts"]
    require(roster.keys() == editions["editions"].keys() == changes["feeds"].keys() == annual["acts"].keys(),
            "Registration lists disagree")
    counts, later, totals, cases, matches = Counter(), Counter(), Counter(), Counter(), Counter()
    by_area = {area: Counter() for area in AREAS}
    diagnostics = Counter()
    acts, historic, held = {}, set(), set()
    for owner, row in sorted(roster.items()):
        original = audit.pinned(sources, row["original"])
        dated = editions["editions"][owner]["dated"]
        old = audit.publication(original, owner, False)
        _, new = checked_edition(sources, owner, dated, "en")
        addresses = old.keys() | new.keys()
        for key, edition in (("original", old), ("dated", new)):
            require(index_summary(owner, edition) == editions["details"][owner][key], f"Edition changed at {owner}")
        roots, children, unresolved, impact = index_changes(sources, owner, changes["feeds"][owner], addresses,
                                                         provisions(original), entries, streams["effects"])
        totals.update(impact)
        local, status = Counter(), Counter()
        indices = None
        for p in sorted(addresses):
            before, after = old.get(p, ()), new.get(p, ())
            previous = prior.pop(p) if before else {}
            require(not before or previous["source_ids"] == [v["uri"] for v in before], f"Changed identity {p}")
            source = origin(before, after, previous)
            kind, day = previous.get("kind", "open"), previous.get("day")
            scope = [v["extent"] for v in (after or before)]
            basis = "dated" if after else "enacted"
            if p in recovered:
                require(before and not after and recovered[p] and set(recovered[p]) <= set(AREAS)
                        and len(set(recovered[p])) == len(recovered[p]), "Unexpected historical extent")
                scope, basis = [recovered[p]], "historical"
                historic.add(p)
            if p in conflicts:
                require(before and after and conflicts[p] and set(conflicts[p]) <= set(AREAS)
                        and len(set(conflicts[p])) == len(conflicts[p]), "Unexpected extent conflict")
                held.add(p)
            applicable = relevant(owner, p, roots, children)
            changed = bool(unresolved or applicable)
            streams["addresses"]({"act": owner, "path": p, "origin": source, "kind": kind, "day": day,
                                  "enacted": [v["uri"] for v in before], "dated": [v["uri"] for v in after],
                                  "extent_source": basis, "scope": scope, "extent_conflicts": conflicts.get(p, []),
                                  "effects": applicable})
            comparison = None
            for i, area in enumerate(AREAS):
                flags = flags_for(scope, area, conflicts.get(p, ()))
                start = route(flags, source, kind, day)
                readings = [v["readings"][i] for v in after]
                displayed = readings == ["displayedWording"]
                check = "pending"
                if start in CREDIT and not changed and displayed:
                    if comparison is None:
                        if indices is None:
                            indices = tuple(blocks.document_index(doc.root) for doc in (original, audit.pinned(sources, dated)))
                        comparison = blocks.compare(*(blocks.side(idx, p, before[0]["uri"]) for idx in indices))
                        streams["comparisons"]({"act": owner, "path": p, **comparison})
                        matches[comparison["status"]] += 1
                        diagnostics[comparison["diagnostic"]] += 1
                    check = comparison["status"]
                result = follow(start, changed, displayed, check)
                cases[(flags, source, kind, day, changed, displayed, check, start, result)] += 1
                local[start] += 1
                status[result] += 1
                by_area[area][start] += 1
                streams["territories"]({"path": p, "territory": area, "start": start, "day": day if start in CREDIT else None,
                                        "publication": readings, "follow_up": result})
        require(local.total() == status.total() == len(AREAS) * editions["address_counts"][owner]["distinct"],
                "Missing address or territory")
        acts[owner] = {"starts": dict(local), "follow_up": dict(status), "effects": dict(impact),
                       "unresolved_effect_ids": unresolved}
        counts.update(local)
        later.update(status)
    require(not prior and not entries and recovered.keys() == historic and conflicts.keys() == held, "Unused source data")
    require(totals["commencement"] == 4892 and totals["other"] == 8223 and counts.total() == cases.total() == 265180
            and all(c.total() == 66295 for c in by_area.values()), "Cross-check failed")
    return {"as_of": str(AS_OF), "year": 2009, "registrations": len(acts), "pairs": counts.total(),
            "starts": dict(counts), "by_territory": {k: dict(v) for k, v in by_area.items()},
            "follow_up": dict(later), "address_comparisons": dict(matches), "diagnostics": dict(diagnostics),
            "effects": dict(totals),
            "recovered": len(historic), "conflicts": sum(map(len, conflicts.values())), "acts": acts,
            "in_force_denominator": None,
            "sources": dict(sorted(sources.used.items()))}, cases


def term(case, count):
    flags, source, kind, day, changed, displayed, check, start, _ = case
    flags = ", ".join("none" if f is None else "some " + json.dumps(f) for f in flags)
    initial = {"open": ".unresolved", "never": ".neverStarted", "exact": ".exactStart", "by": ".startedBy"}[kind]
    if day:
        initial += " " + day_term(day)
    target = "some " + day_term(day) if start in CREDIT else "none"
    return (f"  ⟨[{flags}], .{source}, {initial}, {json.dumps(changed)}, {json.dumps(displayed)}, "
            f".{check}, {target}, {count}⟩")


def proof(cases, data):
    groups = defaultdict(list)
    for case, number in cases.items():
        groups[tuple(case[-2:])].append((case, number))
    lines = [MODEL.read_text(), "open Std.Time Territory2009", "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             f"private def snapshot : PlainDate := {day_term(str(AS_OF))}", ""]
    counts = defaultdict(list)
    for (start, result), items in sorted(groups.items()):
        for batch in batched(items, 48):
            total = sum(v for _, v in batch)
            counts[start, result].append(total)
            lines.extend([f"example : verify snapshot .{start} .{result} [", ",\n".join(term(*item) for item in batch),
                          f"] {total} = true := by decide +kernel", ""])

    def check(label, weights, total):
        body = ", ".join(map(str, weights))
        return [f"-- {label}", f"example : ([{body}] : List Nat).sum = {total} := by decide +kernel"]

    for i, key in enumerate(("starts", "follow_up")):
        for label, total in sorted(data[key].items()):
            lines += check(key + " " + label, [n for k, ns in counts.items() if k[i] == label for n in ns], total)
        lines += check(key, data[key].values(), 265180)
    for area, values in data["by_territory"].items():
        lines += check(area, values.values(), 66295)
    lines += ["example : 66295 * 4 = 265180 := by decide", "example : 4892 + 8223 = 13115 := by decide", ""]
    return "\n".join(lines)


def report(data):
    counts, later, effects = data["starts"], data["follow_up"], data["effects"]
    rows = []
    for case, description in (
        ("exact", "Exact historical day"),
        ("bound", "Whole address started by the given day"),
        ("never", "Expressly never commenced"),
        ("outside", "Outside the recorded extent"),
        ("extentOpen", "Missing or conflicting extent"),
        ("identityOpen", "Identifier or variant needs review"),
        ("laterOnly", "Only in the dated English edition"),
        ("asMadeOnly", "Church appointments without a complete changes search"),
        ("startOpen", "No whole start established"),
    ):
        numbers = " | ".join(f"{data['by_territory'][area].get(case, 0):,}" for area in AREAS)
        rows.append(f"| {description} | {numbers} | {counts.get(case, 0):,} |")
    starts = sum(counts[k] for k in CREDIT)
    open_count = data["pairs"] - starts - counts["outside"] - counts["never"]
    tests = data["address_comparisons"]
    return f"""# Territorial review of the 2009 legislation

The [56 registrations](../REPORT.md) have 66,295 distinct English provision addresses across the
original and 11 December 2026 editions. Each is paired with all four territories, including where the
answer is outside the recorded extent. Of **265,180 pairs**, **{starts:,}** have a historical date or
upper bound under the reviewed scope and **{open_count:,}** remain unresolved. The endpoints and the
start of the original text do not establish the present legal effect of later wording.

| Reading | England | Wales | Scotland | Northern Ireland | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
{chr(10).join(rows)}
| **Total** | **66,295** | **66,295** | **66,295** | **66,295** | **265,180** |

## What a date means

This is a projection of [original timing](../original-timing/REPORT.md) onto recorded extent.
The default evidence is the territory label in the dated edition. Where the address is absent,
[historical evidence](../historical-extent/REPORT.md) supplies scope for {data['recovered']:,} original-only
addresses. The review holds {data['conflicts']:,} specific address and territory combinations open where the
two scopes differ. Other changes in extent, application, purpose or locality may still need review.
A Welsh Measure can extend to England and Wales and operate only in relation to Wales.
The [language comparison](../REPORT.md#coverage-of-the-editions) keeps Welsh-only differences separate.

A later-only address receives no date from its parent. The review also withholds dates for ambiguous
or changed identifiers and Church appointments supported only by the instruments as made.
The 14 original addresses expressly recorded as never commenced are counted by territory only
when scope and identity permit. A shared identifier can still have been reused.
Each date concerns the original address, including any earlier or phased appointments identified in the
underlying study. A later text's own start needs its own authority.

## What survives the later checks

The [changes review](../effects/REPORT.md) contains 4,892 commencement records and
{effects['other']:,} other records. The latter include {effects.get('futureOnly', 0):,} whose stages all fall after the
snapshot. For the rest the reader flags changes at an address, its ancestors and its descendants.
The {effects.get('unresolved', 0):,} records with no usable target cause a flag across the registration.
It retains a flag across all territories even when the change may apply in only one.
This precaution and the separate categories above make the figures distinct from the
[2010–2025 assessment](../../primary-followups/REPORT.md).

| Check on pairs with dates | Pairs |
| --- | ---: |
| Potential later effect needs review | {later.get('changeReview', 0):,} |
| Dated wording absent or not plainly displayed | {later.get('displayReview', 0):,} |
| Full element needs an identity or variant check | {later.get('identityReview', 0):,} |
| Full element differs | {later.get('different', 0):,} |
| Full element matches | {later.get('matching', 0):,} |
| **Dated pairs** | **{starts:,}** |

The last three rows come from **{sum(tests.values()):,} distinct addresses**. At {tests.get('matching', 0):,} of them the complete
provision element matches at both dates. The [comparison](../../../../audit/continuity_blocks_2010.py)
checks identifiers, structural elements, text runs, inserted blocks, tables and punctuation.
It disregards specified machine attributes and structural indentation. A matching provision may be
spent, saved for particular cases, affected by case law or subject to a change outside this check.
There is no count of law currently in force.

Of the {tests.get('different', 0):,} differing elements, {data['diagnostics'].get('otherCharacters', 0):,} have character differences even
after a diagnostic comparison ignoring whitespace and standardising quotation marks.
The others differ in structure, attributes, text boundaries, spacing or quotation marks.
All remain in the differing group. The [case notes](../REPORT.md#edition-differences)
explain why one address missing in the dated index does not establish repeal.

## Evidence and reproduction

[Address evidence](addresses.jsonl.gz) links the editions and the [later effects](effects.jsonl.gz) by official
effect key. The [receipt](coverage.json) records unallocated effects by registration.
The [territory ledger](territories.jsonl.gz) records every pair. The [full-element comparisons](comparisons.jsonl.gz)
contain both source fingerprints and diagnostic reasons. The [reader](../../../../audit/territory_2009.py)
checks identity and coverage. [Lean](Checked.lean) checks the conditional rules for every distinct combination
of inputs with its multiplicity. The XML parsing, linkage, source readings, scope labels and allocation
of rows to those combinations are outside the kernel.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_2009 --expect {OUTPUT}
~~~
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        before = {str(p): digest(p) for p in FILES}
        with ExitStack() as stack:
            streams = {key: stack.enter_context(audit.json_lines(work / f"{key}.jsonl.gz")) for key in LEDGERS}
            data, cases = verify(OfficialSources(CACHE / "official", offline=True), streams)
        lean = work / "Checked.lean"
        lean.write_text(proof(cases, data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        data["groups"] = [{"case": k, "weight": v} for k, v in cases.items()]
        data["inputs"] = {str(p): digest(p) for p in FILES}
        require(before == data["inputs"], "An input changed during verification")
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected:
            require({p.name for p in work.iterdir()} == {p.name for p in expected.iterdir()}, "Different evidence set")
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = run(args.output, args.expect)
    print(result["starts"], result["follow_up"])
