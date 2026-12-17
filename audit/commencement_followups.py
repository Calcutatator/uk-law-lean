"""Combine reviewed historical starts with the 2010–2025 series without altering any annual ledger."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from . import consumer_followup_2015 as consumer
from . import coronavirus_followup_2020 as pandemic
from . import primary_series_2010 as series
from . import tax_insertions_2017 as tax
from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ROOT = series.OUTPUT.parent
BASE = series.OUTPUT / "coverage.json"
BASELINE = "e305ce5faff579aeb599bfeb7efe83cb94b3ad58daa09512743a4af83800b2ea"
OUTPUT = ROOT / "primary-followups"
STUDIES = {
    tax.OUTPUT: (tax.CTA, tax.TIOPA, tax.FINANCE),
    consumer.OUTPUT: ("ukpga/2015/15",),
    pandemic.OUTPUT: ("ukpga/2020/7",),
}
PRIOR = {"extentUnresolved": "unresolvedExtent", "noWholeAuthorityLocated": "insidePublishedExtent"}
DESTINATION = {"wholeStarted": "whole_started", "fullyStartedBy": "started_by", "outsidePublishedExtent": "outside_extent"}
NAMES = {
    tax.CTA: "Corporation Tax Act 2010",
    tax.TIOPA: "Taxation (International and Other Provisions) Act 2010",
    "ukpga/2015/15": "Consumer Rights Act 2015",
    tax.FINANCE: "Finance (No. 2) Act 2017",
    "ukpga/2020/7": "Coronavirus Act 2020",
}


def replay(work):
    series.run(work / "baseline", BASE)
    tax.run(work / "tax", tax.OUTPUT)
    consumer.run(work / "consumer", consumer.OUTPUT)
    pandemic.build(work / "pandemic", OfficialSources(CACHE / "official", offline=True), pandemic.OUTPUT)


def validate(record, owners):
    require(set(record) == {"act", "path", "territory", "basis", "prior", "start"}, "Unexpected review fields")
    owner, path, territory = record["act"], record["path"], record["territory"]
    require(owner in owners and path.startswith(owner + "/") and territory in TERRITORIES
            and isinstance(record["basis"], str) and record["basis"].strip(), "Bad review identity or authority")
    old, new = record["prior"], record["start"]
    require(isinstance(old, list) and len(old) == 1 and old[0] in PRIOR, "Prior was not unresolved")
    require(isinstance(new, list) and new and new[0] in DESTINATION, "Unknown result")
    if new[0] == "outsidePublishedExtent":
        require(len(new) == 1, "An exclusion cannot supply a start")
    else:
        require(len(new) == 2 and isinstance(new[1], str)
                and date.fromisoformat(new[1]).isoformat() == new[1]
                and int(owner.split("/")[1]) <= date.fromisoformat(new[1]).year and new[1] <= str(AS_OF),
                "Check start date or bound")
    return path, territory


def load_ledgers():
    table = {}
    inputs = {}
    for directory, owners in STUDIES.items():
        for path in sorted(directory.iterdir()):
            if path.is_file():
                inputs[str(path)] = digest(path)
        with gzip.open(directory / "resolutions.jsonl.gz") as stream:
            for record in map(json.loads, stream):
                key = validate(record, owners)
                require(key not in table, f"Two reviews for {key}")
                table[key] = record
    require(set(NAMES) == {r["act"] for r in table.values()}, "Missing reviewed Act")
    return table, inputs


def match(record, original):
    require(all(record[k] == original[k] for k in ("act", "path", "territory"))
            and record["prior"] == original["start"]
            and original["extent_reading"] == PRIOR[record["prior"][0]]
            and not original["whole_days"] and not original["remainder_days"],
            "Review does not match the unresolved annual row")
    require(original["reported_later_effects"] is True, "Check later-effect status")
    return ["outsidePublishedExtent"] if record["start"][0] == "outsidePublishedExtent" else ["laterEffectNeedsReview"]


def check_annual(annual, table, remaining, emit):
    year = annual["year"]
    owners = {k for k in NAMES if int(k.split("/")[1]) == year}
    if not owners:
        return
    file = (ROOT / annual["receipt"]).parent / "lifecycle.jsonl.gz"
    require(digest(file) == annual["ledger_hashes"][file.name], f"Different {year} lifecycle")
    prior = defaultdict(Counter)
    labels = [x.encode() for x in owners]
    with gzip.open(file) as lines:
        for line in lines:
            if not any(k in line for k in labels):
                continue
            original = json.loads(line)
            if (owner := original["act"]) not in owners:
                continue
            if (state := original["start"][0]) in PRIOR:
                prior[owner][state] += 1
            key = original["path"], original["territory"]
            if key in table:
                require(key in remaining, f"Duplicate annual row for {key}")
                remaining.remove(key)
                record = table[key]
                ordinary = match(record, original)
                emit({**record, "ordinary": ordinary, "reported_later_effects": True})
    return prior


def reconcile(base, table, emit):
    remaining = set(table)
    by_owner, grouped = defaultdict(Counter), Counter()
    years = {}
    for annual in base["annual"]:
        year = annual["year"]
        years[year] = {k: annual[k] for k in ("registrations", "addresses", "territory_rows", "unresolved",
                                             "whole_started", "started_by", "outside_extent", "future")}
        prior = check_annual(annual, table, remaining, emit)
        if prior:
            for owner, counts in prior.items():
                require(dict(counts) == base["unresolved_by_registration"][owner], "Earlier adjustment overlaps")
    require(not remaining, "Review absent from original annual ledger")
    open_by_act = {k: v.copy() for k, v in base["unresolved_by_registration"].items()}
    classes = base["classifications"].copy()
    totals = base["totals"].copy()
    for r in table.values():
        owner = r["act"]
        before, after = r["prior"][0], r["start"][0]
        year = int(owner.split("/")[1])
        grouped[owner, before, *r["start"]] += 1
        by_owner[owner][after] += 1
        open_by_act[owner][before] -= 1
        classes[before] -= 1
        classes[after] += 1
        for counts in (totals, years[year]):
            counts["unresolved"] -= 1
            counts[DESTINATION[after]] += 1
    require(all(n >= 0 for reasons in open_by_act.values() for n in reasons.values()), "Negative open ledger")
    details = {}
    for owner in NAMES:
        opened = sum(base["unresolved_by_registration"][owner].values())
        outstanding = sum(open_by_act[owner].values())
        require(opened == outstanding + by_owner[owner].total(), "Act partition changed")
        details[owner] = {"initial": opened, **{k: by_owner[owner][k] for k in DESTINATION}, "remaining": outstanding}
    pending = {k: {t: v for t, v in r.items() if v} for k, r in open_by_act.items() if sum(r.values())}
    require(sum(sum(r.values()) for r in pending.values()) == totals["unresolved"] == sum(classes[k] for k in PRIOR)
            and all(totals[k] == sum(y[k] for y in years.values()) for k in years[2010])
            and all(classes[k] == totals[v] for k, v in DESTINATION.items())
            and sum(classes.values()) == totals["territory_rows"], "Combined counts differ")
    return {"as_of": str(AS_OF), "in_force_denominator": None, "before": base["totals"], "totals": totals,
            "classifications": classes, "by_act": details, "annual": years, "resolved": len(table),
            "unresolved_by_registration": pending, "groups": [{"act": k[0], "before": k[1], "after": list(k[2:]),
                                                                "pairs": n} for k, n in sorted(grouped.items())]}


def proof(inv):
    lines = ["import UKLaw.Interpretation.ProvisionLifecycle",
             "open Std.Time UKLaw.Interpretation.ProvisionLifecycle", "",
             f"private def checkDay : PlainDate := {day_term(inv['as_of'])}", ""]
    for row in inv["groups"]:
        old, new = row["before"], row["after"]
        result = new[0]
        lines.append(f"-- {row['act']} · {row['pairs']} pairs")
        start = "." + result
        ordinary = ".laterEffectNeedsReview"
        if result == "outsidePublishedExtent":
            evaluation = ".outsidePublishedExtent [] []"
            ordinary = ".outsidePublishedExtent"
        else:
            d = day_term(new[1])
            start += " " + d
            evaluation = ".insidePublishedExtent " + (f"[{d}] []" if result == "wholeStarted" else f"[] [{d}]")
        lines.extend([f"example : readStart checkDay .{PRIOR[old]} [] [] = .{old} ∧",
                      f"    readStart checkDay {evaluation} = {start} ∧",
                      f"    readOrdinary checkDay ({start}) none true = {ordinary} := by decide +kernel"])

    def check(values, target):
        lines.append("example : " + " + ".join(map(str, values)) + f" = {target} := by decide +kernel")

    for owner, row in inv["by_act"].items():
        for kind in DESTINATION:
            check([0, *(r["pairs"] for r in inv["groups"] if r["act"] == owner and r["after"][0] == kind)], row[kind])
        check([row[k] for k in DESTINATION] + [row["remaining"]], row["initial"])
    for kind, k in DESTINATION.items():
        check([inv["before"][k], *(r[kind] for r in inv["by_act"].values())], inv["totals"][k])
    check([r["pairs"] for r in inv["groups"]], inv["resolved"])
    check([inv["resolved"], inv["totals"]["unresolved"]], inv["before"]["unresolved"])
    for group in (*inv["annual"].values(), inv["totals"]):
        check([group[k] for k in (*DESTINATION.values(), "future", "unresolved")], group["territory_rows"])
    for k in inv["annual"][2010]:
        check([r[k] for r in inv["annual"].values()], inv["totals"][k])
    return "\n".join(lines) + "\n"


def report(inv):
    totals, before = inv["totals"], inv["before"]
    additions = totals["whole_started"] - before["whole_started"]
    bounds = totals["started_by"] - before["started_by"]
    excluded = totals["outside_extent"] - before["outside_extent"]
    classes = inv["classifications"]
    table = []
    for owner, row in inv["by_act"].items():
        folder, = [k for k, v in STUDIES.items() if owner in v]
        ref = "../" + str(folder.relative_to(ROOT)) + "/REPORT.md"
        values = " | ".join(f"{row[k]:,}" for k in ("initial", *DESTINATION, "remaining"))
        table.append(f"| [{NAMES[owner]}]({ref}) | {values} |")
    table_text = "\n".join(table)
    return f"""# Commencement of primary legislation, 2010–2025

The [initial series](../primary-series-2010/REPORT.md) and three source reviews cover
**{totals['registrations']:,} registrations and {totals['addresses']:,} distinct provision addresses**.
Each address is checked for England, Wales, Scotland and Northern Ireland separately. The snapshot is 11 December 2026.

**{inv['resolved']:,} previously open pairs now have an answer**. The reviews identify {additions:,} whole start dates,
{bounds:,} dates by which a provision had fully started, and {excluded:,} exclusions from territorial extent.
All {additions + bounds:,} new positive readings retain the flag for later changes. A provision that commenced
can since have expired, been repealed or changed, or remain applicable only under a saving.

| Review | Originally open | Exact date | Started by | Outside extent | Still open |
| --- | ---: | ---: | ---: | ---: | ---: |
{table_text}

## Combined position

| Historical reading | Before follow-ups | After follow-ups |
| --- | ---: | ---: |
| Whole start | {before['whole_started']:,} | {totals['whole_started']:,} |
| Started by | {before['started_by']:,} | {totals['started_by']:,} |
| Scheduled after snapshot | {before['future']:,} | {totals['future']:,} |
| Outside extent | {before['outside_extent']:,} | {totals['outside_extent']:,} |
| Unresolved | {before['unresolved']:,} | **{totals['unresolved']:,}** |
| Total | {before['territory_rows']:,} | {totals['territory_rows']:,} |

The [receipt](coverage.json) gives annual and per-Act counts. {classes['noWholeAuthorityLocated']:,} pairs still lack
sufficient authority for a whole date or bound and {classes['extentUnresolved']:,} lack a settled extent.
The figures describe historical starts at indexed addresses. A reused address can refer to a different
provision today. See [the two section 372s](../primary-2017/tax-insertions/REPORT.md).

## Checks

The [combined changes](resolutions.jsonl.gz) retain the original reading, revised reading, explicit basis and
later-effect status. The key is the full normalized address and territory. The [reader](../../../audit/commencement_followups.py)
rejects duplicate keys, unmatched changes and attempts to replace earlier positive or conflict decisions.
It checks each claim against the original annual file, including its hash, extent and outstanding dates.
The annual files stay unchanged. The [Lean proof](Checked.lean) checks every distinct combination of Act, prior
reading, new reading and date under the lifecycle rules and reconciles their multiplicities with the annual totals.

A strict replay first regenerates the source reviews and the earlier series, then compares this report,
ledger, receipt and proof. This does not recompile the thousands of individual annual evidence files.
Use the annual commands for those proofs. With the compiled library and official source cache, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.commencement_followups --expect {OUTPUT} --output .audit-cache/commencement-review-replay
~~~
"""


def run(output=OUTPUT, expected=None):
    require(digest(BASE) == BASELINE, "Review baseline change")
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        if expected:
            replay(work / "sources")
        base = json.loads(BASE.read_bytes())
        require(base["as_of"] == str(AS_OF) and base["in_force_denominator"] is None
                and not base["remaining_conflicts"], "Unexpected original review state")
        changes, inputs = load_ledgers()
        with json_lines(work / "resolutions.jsonl.gz") as emit:
            inv = reconcile(base, changes, emit)
        files = (BASE, Path("audit/commencement_followups.py"), Path("UKLaw/Interpretation/ProvisionLifecycle.lean"))
        inv["sources"] = {**{str(f): digest(f) for f in files}, **inputs}
        (work / "Checked.lean").write_text(proof(inv), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(inv), encoding="utf-8")
        inv["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir()) if p.is_file()}
        json_file(work / "coverage.json", inv)
        for f in (p for p in work.iterdir() if p.is_file()):
            if expected:
                require(digest(expected / f.name) == digest(f), f"Different {f.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                if path.is_file():
                    path.replace(output / path.name)
        return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(json.dumps(run(args.output, args.expect)["totals"], indent=2))
