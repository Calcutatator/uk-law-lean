"""Reopen annual dates for amending provisions whose extent follows the enactment amended."""
import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import amendment_targets as targets
from . import investigatory_powers_2016 as powers
from . import territory_reviews as reviews
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require
from .sources import CACHE, OfficialSources
from .tax_parts import evidence, signature

ext, tp = reviews.ext, reviews.tp
SELF = Path("audit/territory_reopenings.py")
BASE = reviews.OUTPUT
OUTPUT = ext.ROOT / "territory-reopenings"
PIN = Path("audit/territory_reopenings.json")
RULES = Path("audit/amendment_extent_rules.json")
CODE = "reopened"
OPENED = "extentUnresolved"
LEDGER = "reopenings.jsonl.gz"
CONFIRMED = "confirmations.jsonl.gz"
DESTINATION = tp.latest.earlier.DESTINATION
RULE = re.compile(r"\b(amendments?|repeals?|revocations?|modifications?|amends|repeals)\b.*"
                  r"(\b(have|has)( \(subject to [^.;]*?\))? the same extent( (with)?in the United Kingdom)? as\b"
                  r"|\bextends to (any|the) part( or parts)? of the United Kingdom to which the (enactment|provision)\b)",
                  re.I)
READERS = (*(Path(f"audit/{n}.py") for n in ("amendment_targets", "investigatory_powers_2016", "tax_parts", "sources")),
           targets.NAMES, targets.SOURCES)


def inputs():
    pins = json.loads(PIN.read_bytes())
    files = {str(p): digest(p) for p in (PIN, SELF, RULES, *READERS)}
    receipt = BASE / "coverage.json"
    require(set(pins) == {BASE.name} and digest(receipt) == pins[BASE.name], "Baseline changed")
    base = tp.span.read(receipt)
    require(base["as_of"] == tp.DAY and base["in_force_denominator"] is None and CODE not in base["provenance"],
            "Different baseline scope")
    files[str(receipt)] = pins[BASE.name]
    tp.latest.verify_files(BASE, base["outputs"], files)
    ledgers = sorted(Path(k) for k in base["dependencies"] if k.endswith("lifecycle.jsonl.gz"))
    require(len(ledgers) == len(base["annual"]), "Missing annual ledger")
    for ledger in ledgers:
        require(digest(ledger) == base["dependencies"][str(ledger)], f"Unpinned annual ledger {ledger}")
        files[str(ledger)] = digest(ledger)
    return base, files, ledgers


def under(path, root):
    return path == root or path.startswith(root + "/")


def amending(before, act, whole=()):
    """Every enacted address whose text, including its parts, carries amending
    wording; every part of an address whose own words amend or name the
    enactment amended; and the whole of each named schedule."""
    full = {p: signature(v[0][0])[0] if v[0][0] is not None else "" for p, v in before.items()}
    children = defaultdict(list)
    for p in before:
        q = p.rsplit("/", 1)[0]
        while q.count("/") > 3 and q not in before:
            q = q.rsplit("/", 1)[0]
        if q in before:
            children[q].append(p)

    def own(p):
        text = full[p]
        for c in children[p]:
            if full[c]:
                text = text.replace(full[c], " ")
        return text

    matched = {p for p, text in full.items() if powers.AMENDING.search(text)}
    core = {p for p in matched if powers.AMENDING.search(own(p)) or powers.NAMED_ENACTMENT.search(own(p))}
    held = matched | {p for p in before if any(under(p, c) for c in core)}
    return held | {p for p in before if any(under(p, f"{act}/{w}") for w in whole)}


def held(act, spec, doc):
    """The amending addresses inside the stated reach of the Act's own extent rule."""
    before = evidence(doc, act)
    require(spec["rules"] and spec["scope"], f"No rule for {act}")
    for ref, words in spec["rules"].items():
        node = before[f"{act}/{ref}"][0][0]
        require(node is not None and " ".join(signature(node)[0].split()) == words and RULE.search(words),
                f"Extent rule changed at {act}/{ref}")
    paths = amending(before, act, spec.get("whole", ()))
    if spec["scope"] != ["*"]:
        for unit in spec["scope"]:
            require(any(under(p, f"{act}/{unit}") for p in before), f"Unknown unit {act}/{unit}")
        paths = {p for p in paths if any(under(p, f"{act}/{u}") for u in spec["scope"])}
    return paths


def survey():
    rules = json.loads(RULES.read_bytes())
    sources = OfficialSources(CACHE / "official", offline=True)
    reader = targets.Reader(json.loads(targets.NAMES.read_bytes()))
    extents = targets.Extents(sources, json.loads(targets.SOURCES.read_bytes()))
    paths, captures, verified, reasons = {}, {}, {}, Counter()
    for act, spec in sorted(rules.items()):
        doc = sources.document(act, "enacted")
        captures[act] = doc.digest
        mine = held(act, spec, doc)
        for p in mine:
            paths[p] = f"{act}/{next(iter(spec['rules']))}"
        found, why = targets.survey(act, spec, doc, mine, reader, extents)
        verified.update(found)
        reasons.update(why)
    listings = {act: extents.pins[act] for act, table in sorted(extents.cache.items()) if table}
    return paths, captures, rules, verified, reasons, listings


def annual(paths, ledgers):
    acts = {"/".join(p.split("/")[:3]).encode() for p in paths}
    mark, rows = re.compile(rb'"act":"([^"]+)"'), {}
    for ledger in ledgers:
        with gzip.open(ledger) as stream:
            for line in stream:
                if mark.search(line).group(1) in acts:
                    row = json.loads(line)
                    if row["path"] in paths:
                        key = row["path"], row["territory"]
                        require(key not in rows and under(row["path"], row["act"]), "Repeated annual row")
                        rows[key] = row
    return rows


def project(data, paths, ledger, verified=None):
    """Reopen each dated annual result at a held address unless the amended provision is published as
    extending to that territory. Every other result is preserved verbatim."""
    profiles, results, rows, records, counts, kept, confirmed = {}, {}, [], [], Counter(), Counter(), []
    verified = verified or {}
    for path, idx in data["rows"]:
        cells = []
        for territory, cell in zip(tp.TERRITORIES, data["profiles"][idx], strict=True):
            result = tuple(data["results"][cell])
            code, day, ordinary, edition, source = result
            if path in paths and code in tp.POSITIVE:
                if source != "annual":
                    kept[source] += 1
                else:
                    row = ledger[path, territory]
                    require(row["start"] == [code, day] and row["extent_reading"] == "insidePublishedExtent"
                            and row["ordinary"] == [ordinary] and row["edition_reading"] == edition,
                            f"Annual result differs at {path} {territory}")
                    known = verified.get(path)
                    if known and territory in known["extends"]:
                        confirmed.append({"act": row["act"], "path": path, "territory": territory, "start": [code, day],
                                          "targets": known["targets"], "basis": paths[path]})
                    else:
                        records.append({"act": row["act"], "path": path, "territory": territory, "prior": [code, day],
                                        "prior_ordinary": ordinary, "start": [OPENED], "basis": paths[path],
                                        "reason": "amendedProvisionElsewhere" if known else "amendedProvisionNotVerified"})
                        result = (OPENED, "", "startNeedsReview", edition, CODE)
            cells.append(tp.intern(results, result))
            counts[result[0]] += 1
        rows.append((path, tp.intern(profiles, tuple(cells))))
    require(records and len({(r["path"], r["territory"]) for r in records}) == len(records), "No or repeated reopening")
    return dict(data, rows=rows, profiles=list(profiles), results=list(results)), counts, records, kept, confirmed


def update(prior, records):
    prior["before_final"] = prior["totals"].copy()
    movements = Counter((CODE, r["prior"][0], OPENED) for r in records)
    prior["movements"] = [{"study": k, "old": x, "new": y, "pairs": n} for (k, x, y), n in sorted(movements.items())]
    for record in records:
        old, act = record["prior"][0], record["act"]
        prior["unresolved_by_registration"].setdefault(act, {}).setdefault(OPENED, 0)
        prior["unresolved_by_registration"][act][OPENED] += 1
        prior["classifications"][old] -= 1
        prior["classifications"][OPENED] += 1
        for stats in (prior["totals"], prior["annual"][act.split("/")[1]]):
            stats[DESTINATION[old]] -= 1
            stats["unresolved"] += 1
    return prior


def build():
    base, files, ledgers = inputs()
    paths, captures, rules, verified, reasons, listings = survey()
    with gzip.open(BASE / "profiles.json.gz") as stream:
        data, counts, records, kept, confirmed = project(json.load(stream), paths, annual(paths, ledgers), verified)
    total = len(records)
    answers = base["earlier_resolved"] + base["resolved"]
    earlier = tp.span.read(tp.INPUT)
    reviewed = {k: v for k, v in base["provenance"].items() if k != "annual"}
    prior = update(base, records)
    require(counts == Counter(prior["classifications"])
            and prior["totals"]["unresolved"] == prior["before_final"]["unresolved"] + total
            and all(prior["totals"][k] == sum(y[k] for y in prior["annual"].values()) for k in tp.span.GROUPS),
            "Profile, transition or annual totals differ")
    prior.update({k: earlier[k] for k in ("resolved", "earlier_resolved")})
    inv, grouped = tp.tally(data, receipt=prior, reviewed={**reviewed, CODE: total})
    require(inv["provenance"]["annual"] + total == base["provenance"]["annual"], "Review coverage differs")
    by_act = Counter(r["act"] for r in records)
    inv.update(dependencies=files, reopened=total, reopened_addresses=len({r["path"] for r in records}),
               reopened_ordinary=Counter(r["prior_ordinary"] for r in records), held_addresses=len(paths),
               reopened_by_act=dict(sorted(by_act.items())), rule_acts=len(rules), review_dated_held=dict(sorted(kept.items())),
               enacted_captures=captures, resolved=0, earlier_resolved=answers, basis=str(RULES),
               confirmed=len(confirmed), confirmed_addresses=len({r["path"] for r in confirmed}),
               reopened_reasons=dict(sorted(Counter(r["reason"] for r in records).items())),
               held_readings=dict(sorted(reasons.items())), target_listings=listings)
    return inv, data, grouped, records, confirmed


def proof(inv, grouped):
    moved = [str(m["pairs"]) for m in inv["movements"]]
    return "\n".join([tp.proof(inv, grouped), "-- Reopened dates leave the answer count and add to the open questions.",
                      "example : " + " + ".join(moved) + f" = {inv['reopened']} := by decide +kernel",
                      (f"example : {inv['before_final']['unresolved']} + {inv['reopened']} = "
                       f"{inv['totals']['unresolved']} := by decide +kernel")]) + "\n"


def render(blob):
    template = reviews.render(blob)
    marker = '  annual:["Annual review"'
    require(template.count(marker) == 1, "Review lookup template")
    return template.replace(marker, f'  {CODE}:{json.dumps(["Reopened extent question", OUTPUT.name])},\n' + marker)


LABELS = {
    "resolved": "Every provision amended identified with one single-jurisdiction label",
    "extentNotPublished": "Target identified, but no provision-specific extent label is published for it",
    "noAmendingWords": "Names an enactment without words that amend it",
    "statedException": "Extent section states its own extent",
    "headingUnknown": "Heading names an enactment that is not identified",
    "namedUnknown": "Names an enactment that is not identified",
    "namedUnknownAbove": "Parent names an enactment that is not identified",
    "siblingNamesAnother": "Earlier sub-provision names another enactment",
    "earlierNamesAnother": "Earlier paragraph names another enactment",
    "blockNamesAnother": "Earlier heading names another enactment",
    "noContext": "No enactment named",
    "noSingleText": "No single enacted text",
    "noAmendingLeaf": "No amending instruction found",
}


def report(inv):
    t, b = inv["totals"], inv["before_final"]
    n = inv["addresses_by_unresolved_territories"]
    old = {m["old"]: m["pairs"] for m in inv["movements"]}
    classes = [("Exact whole start", "whole_started"), ("Wholly started by a date", "started_by"),
               ("Future date", "future"), ("Outside published extent", "outside_extent"), ("Open", "unresolved")]
    totals = "\n".join(f"| {label} | {b[k]:,} | {t[k] - b[k]:+,} | {t[k]:,} |" for label, k in classes)
    top = sorted(inv["reopened_by_act"].items(), key=lambda kv: (-kv[1], kv[0]))[:15]
    acts = "\n".join(f"| [{a}](https://www.legislation.gov.uk/{a}/enacted) | {v:,} |" for a, v in top)
    kept = sum(inv["review_dated_held"].values())
    why, read = inv["reopened_reasons"], inv["held_readings"]
    readings = "\n".join(f"| {LABELS[k]} | {v:,} |" for k, v in sorted(read.items(), key=lambda kv: -kv[1]))
    return f"""# Commencement by territory after reopening amending provisions

**[Look up an Act or provision](index.html)** · [Source data](profiles.json.gz) · [Reopened results]({LEDGER}) · [Confirmed results]({CONFIRMED}) · [Receipt](coverage.json) · [Lean checks](Checked.lean)

This step withdraws **{inv['reopened']:,}** historical dates across {inv['reopened_addresses']:,} addresses of {len(inv['reopened_by_act']):,} Acts. It adds no answer. Each of these Acts says that an amendment or repeal it makes has the same extent as the enactment it changes. The [rule table](../../../{RULES}) quotes that sentence for {inv['rule_acts']:,} Acts and records which parts of the Act it covers. The annual review dated amending provisions by the territorial label published for the amending Act. The enactments amended can apply in only part of the United Kingdom, so that label does not show where an amendment started. The appointed days are not in doubt.

Each amending provision was then traced to the provision it changes. Where the enactment and provision could be identified with certainty, the published extent of the provision amended was read from the dated contents listing on legislation.gov.uk. **{inv['confirmed']:,}** dates across {inv['confirmed_addresses']:,} addresses are kept because every provision amended carries a published label naming a single jurisdiction (England and Wales, Scotland or Northern Ireland) that includes the territory. The rest are open again: {why.get('amendedProvisionElsewhere', 0):,} where the single jurisdiction published for a provision amended does not include the territory, and {why.get('amendedProvisionNotVerified', 0):,} where the provision amended or its extent could not be established.

| Earlier result | Pairs reopened |
| --- | ---: |
| Exact whole start | {old.get('wholeStarted', 0):,} |
| Wholly started by a date | {old.get('fullyStartedBy', 0):,} |

| Act (largest 15) | Pairs reopened |
| --- | ---: |
{acts}

The {inv['held_addresses']:,} addresses held are every enacted address inside the rule's stated reach whose text carries amending wording, together with its parts. Where a rule names a Part or Chapter, the whole Act is treated as inside its reach. The scan is deliberately broad, and some transitional provisions that only mention a repeal are held too.

| Reading of a held address | Addresses |
| --- | ---: |
{readings}

A target is accepted only when the instruction names it, or sits under a heading or an unbroken opening paragraph that names it. Any enactment named without being identified stops the reading. Where the Act's extent section states its own extent for an amendment, the section or Schedule concerned is left unverified. The extent used is the label published for the provision amended on 11 December 2026 from {len(inv['target_listings']):,} contents listings. A label covering several jurisdictions is not used: it can be the Act's own label or the union of a section's subsections, and independent checks of sampled dates found two of 38 Scottish and Northern Irish dates wrong on such labels. No sampled date resting on a single-jurisdiction label was wrong. A kept date is not a finding that the label is right and makes no claim about the other territories.

| Result | Before | Change | After |
| --- | ---: | ---: | ---: |
{totals}

Across all reviews {inv['earlier_resolved']:,} previously open questions have been answered. That count is unchanged. The {inv['reopened']:,} reopened pairs were dated by the annual review and were never counted as answers. There are {t['unresolved']:,} open pairs.

| Open territories | Addresses |
| ---: | ---: |
{chr(10).join(f'| {i} | {v:,} |' for i, v in enumerate(n))}

Four limits remain. A provision not published as extending to a territory is left open, not recorded as outside it. Acts with no such sentence were not changed, although their amendments may also reach only part of the United Kingdom. A further {kept:,} dates at held addresses came from Act reviews, not the annual review, and are left as those reviews gave them. Future dates at held addresses are also unchanged.

The [reader](../../../{SELF}) checks each quoted rule against the enacted text, requires each withdrawn result to match its annual ledger, changes no result from another review and checks the totals against every annual partition. The [Lean classifier](../../../UKLaw/Interpretation/TerritoryProfiles.lean) rechecks the {inv['start_profiles']:,} distinct combinations and the transitions above.

[Earlier comparison](../{BASE.name}/REPORT.md) · [Baseline hash](../../../{PIN})

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_reopenings --expect {OUTPUT} --output .audit-cache/{OUTPUT.name}
~~~
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv, data, grouped, records, confirmed = build()
        blob = tp.packed(data)
        (work / "profiles.json.gz").write_bytes(blob)
        (work / LEDGER).write_bytes(gzip.compress(
            "".join(json.dumps(r, sort_keys=True) + "\n" for r in records).encode(), 6, mtime=0))
        (work / CONFIRMED).write_bytes(gzip.compress(
            "".join(json.dumps(r, sort_keys=True) + "\n" for r in confirmed).encode(), 6, mtime=0))
        (work / "index.html").write_text(render(blob))
        (work / "Checked.lean").write_text(proof(inv, grouped))
        (work / "REPORT.md").write_text(report(inv))
        subprocess.run(["lake", "env", "lean", "-j1", "-DwarningAsError=true", str(work / "Checked.lean")], check=True)
        inv["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                require(digest(expected / path.name) == digest(path), f"Different {path.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["totals"])
