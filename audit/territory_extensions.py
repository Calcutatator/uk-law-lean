"""Reconcile additional studies against both the existing profiles and the annual ledgers."""
import argparse
import gzip
import json
import subprocess
from collections import Counter
from dataclasses import dataclass
from pathlib import Path
from tempfile import TemporaryDirectory

from . import territory_profiles as tp
from .bulk import json_file
from .bulk_inputs import digest
from .recovered_appointments import require

ROOT = tp.span.ROOT
OUTPUT = ROOT / "territory-extensions"
BASE = tp.OUTPUT / "coverage.json"
STUDIES = {
    "rail": ("high-speed-rail", "High Speed Rail Acts", ("ukpga/2017/7", "ukpga/2021/2")),
    "trade": ("primary-2018/cross-border-trade", "Cross-border trade", ("ukpga/2018/22",)),
    "energy": ("primary-2023/energy", "Energy Act", ("ukpga/2023/52",)),
    "digital": ("primary-2024/digital-markets", "Digital markets and consumers", ("ukpga/2024/13",)),
}
PINS = Path("audit/territory_extensions.json")


@dataclass(frozen=True)
class Batch:
    base: Path
    output: Path
    pins: Path
    studies: dict
    title: str
    option: str = ""


ORIGINAL = Batch(tp.OUTPUT, OUTPUT, PINS, STUDIES, "after four further studies")
FOLLOWING = Batch(OUTPUT, ROOT / "territory-decisions", Path("audit/territory_decisions.json"), {
    "enterprise": ("primary-2013/enterprise-reform", "Enterprise reform", ("ukpga/2013/24",)),
    "finance": ("primary-2017/finance-no2", "Finance (No. 2) Act 2017", ("ukpga/2017/32",)),
    "markets": ("primary-2023/financial-markets", "Financial services and markets", ("ukpga/2023/29",)),
}, "after the enterprise, finance and financial markets reviews", " --latest")


def ledger(folder):
    with gzip.open(ROOT / folder / "resolutions.jsonl.gz") as stream:
        yield from map(json.loads, stream)


def inputs(batch=ORIGINAL):
    files = {str(f): digest(f) for f in (batch.pins, Path("audit/territory_extensions.py"))}
    pins = json.loads(batch.pins.read_bytes())
    records = {}
    folders = [batch.base.name, *(folder for folder, *_ in batch.studies.values())]
    require(set(pins) == set(folders), "Unexpected study hashes")
    for folder in folders:
        path = ROOT / folder / "coverage.json"
        require(digest(path) == pins[folder], f"Study changed at {path}")
        inv = records[folder] = tp.span.read(path)
        require(inv["as_of"] == tp.DAY and inv["in_force_denominator"] is None, "Different study scope")
        files[str(path)] = pins[folder]
        tp.latest.verify_files(Path("."), inv["dependencies"], files)
        tp.latest.verify_files(path.parent, inv["outputs"], files)
    return records, files


def validate(record, owners):
    """The earlier checks, and the answer that no start has been appointed, which carries no day."""
    if record.get("start") != [tp.UNSTARTED]:
        return tp.latest.validate(record, owners)
    require(set(record) == {"act", "path", "territory", "basis", "prior", "start"}
            and record["act"] in owners and record["path"].startswith(record["act"] + "/")
            and record["territory"] in tp.TERRITORIES and isinstance(record["basis"], str) and record["basis"].strip()
            and record["prior"] == ["noWholeAuthorityLocated"], "Bad record of a start not yet appointed")
    return record["path"], record["territory"]


def match(record, annual):
    """The compact profiles omit the original later-effect flag on open entries."""
    prior = record["prior"]
    flag = annual["reported_later_effects"]
    require(type(flag) is bool and all(record[k] == annual[k] for k in ("act", "path", "territory"))
            and prior == annual["start"] and annual["ordinary"] == ["startNeedsReview"]
            and annual["extent_reading"] == tp.latest.earlier.PRIOR[prior[0]]
            and not annual["whole_days"] and not annual["remainder_days"],
            f"Review annual result for {record['path']}")
    return tp.OUTSIDE if record["start"][0] == tp.OUTSIDE else tp.latest.ORDINARY[flag]


def adjustments(receipts, files, batch=ORIGINAL):
    pending, movements, by_study, history = {}, Counter(), {}, Counter()
    for source, (folder, _, owners) in batch.studies.items():
        total = 0
        for record in ledger(folder):
            key = validate(record, owners)
            require(key not in pending and record["prior"][0] in tp.OPEN, "Review overlap or closed result")
            pending[key] = (source, record)
            movements[source, record["prior"][0], record["start"][0]] += 1
            total += 1
        require(total == receipts[folder]["resolved"] and total > 0, f"Wrong study total at {folder}")
        by_study[source] = total
    table = {}
    for year in sorted({p.split("/")[1] for p, _ in pending}):
        annual = ROOT / f"primary-{year}"
        path = (annual / "provision-assessment" if int(year) <= 2016 else annual) / "lifecycle.jsonl.gz"
        require(digest(path) == files[str(path)], f"Unpinned annual ledger for {year}")
        with gzip.open(path) as stream:
            for row in map(json.loads, stream):
                key = row["path"], row["territory"]
                if key in pending:
                    source, record = pending.pop(key)
                    ordinary = match(record, row)
                    table[key] = (source, record, ordinary, row["edition_reading"])
                    history[ordinary] += 1
    require(not pending, "Missing annual matches")
    return table, movements, by_study, history


def update(prior, table, movements):
    """Apply changes to the earlier count partition independently of the browser data."""
    prior["before_final"] = prior["totals"].copy()
    prior["movements"] = [{"study": k, "old": x, "new": y, "pairs": n}
                          for (k, x, y), n in sorted(movements.items())]
    for _, record, _, _ in table.values():
        act = record["act"]
        old, new = record["prior"][0], record["start"][0]
        open_counts = prior["unresolved_by_registration"][act]
        require(open_counts[old] > 0, "Owner has no open questions left of this kind")
        open_counts[old] -= 1
        if not sum(open_counts.values()):
            del prior["unresolved_by_registration"][act]
        prior["classifications"][old] -= 1
        prior["classifications"][new] = prior["classifications"].get(new, 0) + 1
        for stats in (prior["totals"], prior["annual"][act.split("/")[1]]):
            stats["unresolved"] -= 1
            stats[tp.latest.earlier.DESTINATION.get(new) or {tp.UNSTARTED: "future"}[new]] += 1
    return prior


def project(data, table):
    """Preserve each untouched result verbatim, consuming each new decision once."""
    profiles, results, rows, counts = {}, {}, [], Counter()
    for path, idx in data["rows"]:
        cells = []
        for territory, cell in zip(tp.TERRITORIES, data["profiles"][idx], strict=True):
            result = tuple(data["results"][cell])
            review = table.pop((path, territory), None)
            if review:
                source, record, ordinary, edition = review
                require(result == (record["prior"][0], "", "startNeedsReview", edition, "annual"),
                        f"Result already reviewed or changed at {path} {territory}")
                code, *day = record["start"]
                result = (code, day[0] if day else "", ordinary, edition, source)
            cells.append(tp.intern(results, result))
            counts[result[0]] += 1
        rows.append((path, tp.intern(profiles, tuple(cells))))
    require(not table, "Missing territory profile")
    return dict(data, rows=rows, profiles=list(profiles), results=list(results)), counts


def build(batch=ORIGINAL):
    receipts, files = inputs(batch)
    table, movements, by_study, history = adjustments(receipts, files, batch)
    baseline = receipts[batch.base.name]
    require(not set(by_study).intersection(baseline["provenance"]), "Repeated study code")
    earlier = tp.span.read(tp.INPUT)
    if batch.base == tp.OUTPUT:
        cumulative = (earlier["earlier_resolved"] + earlier["resolved"]
                      + sum(i["pairs"] for i in baseline["movements"] if i["old"] in tp.OPEN))
    else:
        cumulative = baseline["earlier_resolved"] + baseline["resolved"]
    prior = update(baseline, table, movements)
    with gzip.open(batch.base / "profiles.json.gz") as stream:
        data, counts = project(json.load(stream), table)
    require(data["as_of"] == tp.DAY and counts == Counter(prior["classifications"])
            and sum(by_study.values()) == prior["before_final"]["unresolved"] - prior["totals"]["unresolved"]
            and all(prior["totals"][k] == sum(y[k] for y in prior["annual"].values()) for k in tp.span.GROUPS),
            "Profile, transition or annual totals differ")
    reviewed = {k: v for k, v in prior["provenance"].items() if k != "annual"}
    prior.update({k: earlier[k] for k in ("resolved", "earlier_resolved")})
    inv, grouped = tp.tally(data, receipt=prior, reviewed={**reviewed, **by_study})
    require(inv["provenance"]["annual"] + sum(by_study.values()) == prior["provenance"]["annual"],
            "Review coverage differs")
    inv.update(dependencies=files, changes=by_study, changed_ordinary=history,
               resolved=sum(by_study.values()), earlier_resolved=cumulative)
    return inv, data, grouped


def proof(inv, grouped):
    lines = [tp.proof(inv, grouped), "-- Reconcile the new changes for each study and the total open questions."]
    for code, n in inv["changes"].items():
        totals = [str(x["pairs"]) for x in inv["movements"] if x["study"] == code]
        lines.append("example : " + " + ".join(totals) + f" = {n} := by decide +kernel")
    lines += ["example : " + " + ".join(map(str, inv["changes"].values())) + f" = {inv['resolved']} := by decide +kernel",
              (f"example : {inv['resolved']} + {inv['totals']['unresolved']} = "
              f"{inv['before_final']['unresolved']} := by decide +kernel")]
    return "\n".join(lines) + "\n"


def render(blob, batch=ORIGINAL):
    template = tp.render(blob)
    marker = '  annual:["Annual review"'
    require(template.count(marker) == 1, "Review lookup template")
    studies = {**STUDIES, **batch.studies}
    added = "".join(f'  {k}:{json.dumps([name, folder])},\n' for k, (folder, name, _) in studies.items())
    return template.replace(marker, added + marker)


def report(inv, batch=ORIGINAL):
    t, b, m = inv["totals"], inv["before_final"], inv["addresses_by_finding"]
    n = inv["addresses_by_unresolved_territories"]
    entries = []
    for key, (folder, title, owners) in batch.studies.items():
        counts = Counter()
        for item in inv["movements"]:
            if item["study"] == key:
                counts[item["new"]] += item["pairs"]
        remaining = sum(sum(inv["unresolved_by_registration"].get(k, {}).values()) for k in owners)
        entries.append(f"| [{title}](../{folder}/REPORT.md) | {counts['wholeStarted']:,} | "
                       f"{counts['fullyStartedBy']:,} | {counts[tp.OUTSIDE]:,} | {remaining:,} |")
    table = "\n".join(entries)
    classes = [("Exact whole start", "whole_started"), ("Wholly started by a date", "started_by"),
               ("Future date", "future"), ("Outside published extent", "outside_extent"), ("Open", "unresolved")]
    totals = "\n".join(f"| {label} | {b[k]:,} | {t[k] - b[k]:+,} | {t[k]:,} |" for label, k in classes)
    return f"""# Commencement by territory {batch.title}

**[Look up an Act or provision](index.html)** · [Source data](profiles.json.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean)

On the 11 December 2026 snapshot the new studies resolve **{inv['resolved']:,}** previously open combinations of an address and a territory. Across all reviews, {inv['earlier_resolved'] + inv['resolved']:,} such questions have been resolved. There are {t['unresolved']:,} still open. These are historical start and extent questions. Neither a date nor an absence of flagged later effects establishes present legal force.

## Changes since the [earlier comparison](../{batch.base.name}/REPORT.md)

| Study | New exact starts | New upper bounds | New exclusions | Still open in these Acts |
| --- | ---: | ---: | ---: | ---: |
{table}

The English, Welsh, Scottish and Northern Irish results are counted separately. A provision that started in stages may have a latest possible date for whole commencement without a known exact date. An exclusion says the published extent omits that territory. A future date does not settle the earlier position.

| Result | Before | Change | After |
| --- | ---: | ---: | ---: |
{totals}

## How many addresses have an answer?

Of **{t['addresses']:,} addresses in {t['registrations']:,} primary registrations from 2010–2025**, {n[0]:,} have no open territory. {sum(n[1:]):,} still have at least one open result across {len(inv['unresolved_by_registration']):,} registrations. {m['positive']:,} have evidence of a past start somewhere, including {m['positive_pending']:,} still open elsewhere. {m['different_starts_required']:,} require different historical start dates across territories. Each address represents a source record. A section and its subsections, earlier versions and renamed addresses may overlap.

| Open territories | Addresses |
| ---: | ---: |
{chr(10).join(f'| {i} | {v:,} |' for i, v in enumerate(n))}

The [reader](../../../audit/territory_extensions.py) requires a unique earlier open result, the same Act, territory, edition and extent reading, and a matching annual ledger. It preserves the annual warning about later effects on every dated result. It rejects overlaps and checks the aggregate against every annual partition. The [Lean classifier](../../../UKLaw/Interpretation/TerritoryProfiles.lean) checks when the supplied constraints permit a common date. The generated examples cover {inv['start_profiles']:,} distinct combinations, their multiplicities and the transitions above. Python supplies the source mappings, calendar ordinals and grouping.

[Data format and earlier methodology](../territory-profiles/REPORT.md) · [Review hashes](../../../{batch.pins})

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.territory_extensions{batch.option} --expect {batch.output} --output .audit-cache/{batch.output.name}
~~~
"""


def run(output=None, expected=None, batch=ORIGINAL):
    output = output or batch.output
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv, data, grouped = build(batch)
        blob = tp.packed(data)
        (work / "profiles.json.gz").write_bytes(blob)
        (work / "index.html").write_text(render(blob, batch))
        (work / "Checked.lean").write_text(proof(inv, grouped))
        (work / "REPORT.md").write_text(report(inv, batch))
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
    parser.add_argument("--output", type=Path)
    parser.add_argument("--latest", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, FOLLOWING if args.latest else ORIGINAL)["totals"])
