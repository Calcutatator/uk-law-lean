"""Reconcile additional address-level evidence with the annual ledgers and the first reviews."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory

from . import commencement_followups as earlier
from . import (
    data_protection_2018,
    finance_followup_2013,
    finance_followup_2014,
    finance_followup_2016,
    finance_followup_2021,
    finance_followup_2023,
    finance_originals,
    tax_parts,
)
from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES
from .recovered_appointments import require

BASE = earlier.OUTPUT / "coverage.json"
PIN = "900bc9684f25cb1b201cc6ba7cc13c614cdf952eb64b8de0e9ad650bff73f0df"
OUTPUT = earlier.ROOT / "primary-followups-2"
STUDIES = {
    tax_parts: ("ukpga/2010/4", "ukpga/2010/8"),
    finance_followup_2013: ("ukpga/2013/29",),
    finance_followup_2014: ("ukpga/2014/26",),
    finance_followup_2016: ("ukpga/2016/24",),
    data_protection_2018: ("ukpga/2018/12",),
    finance_followup_2021: ("ukpga/2021/26",),
    finance_followup_2023: ("ukpga/2023/30",),
    finance_originals: finance_originals.ACTS,
}
RETRO = "ukpga/2013/29/section/86"
RETRO_PATHS = {RETRO + suffix for suffix in ("", "/1", "/2", "/3", "/4", "/5", "/5/a", "/5/b", "/6")}
TARGETS = {owner: module.OUTPUT for module, owners in STUDIES.items() for owner in owners}
ORDINARY = {True: "laterEffectNeedsReview", False: "startedWithNoApplicableEndingLocated"}


def validate(record, owners):
    path = record["path"]
    if path == RETRO or path.startswith(RETRO + "/"):
        require(set(record) == {"act", "path", "territory", "basis", "prior", "start"}
                and record["act"] == "ukpga/2013/29" and record["act"] in owners
                and path in RETRO_PATHS and record["territory"] in TERRITORIES
                and record["prior"] == ["noWholeAuthorityLocated"]
                and record["basis"] == RETRO + "/4" and record["start"] == ["wholeStarted", "1993-03-20"],
                "Check express deemed commencement under Finance Act 2013 s.86(4)")
        return path, record["territory"]
    return earlier.validate(record, owners)


def ordinary(record, original):
    flag = original["reported_later_effects"]
    require(type(flag) is bool, "Missing later-effect flag")
    if flag:
        return earlier.match(record, original)
    require(record["act"] in finance_originals.ACTS and record["start"][0] == "wholeStarted"
            and all(record[k] == original[k] for k in ("act", "path", "territory"))
            and record["prior"] == original["start"]
            and original["extent_reading"] == earlier.PRIOR[record["prior"][0]]
            and not original["whole_days"] and not original["remainder_days"],
            "Unexpected transition without an annual later-effect flag")
    return [ORDINARY[False]]


def verify_files(root, files, inputs):
    for name, sha in files.items():
        path = root / name
        require(digest(path) == sha, f"Study input or output changed at {path}")
        inputs[str(path)] = sha


def read_previous():
    require(digest(BASE) == PIN and digest(earlier.BASE) == earlier.BASELINE, "Review baseline changed")
    prior = json.loads(BASE.read_bytes())
    original = json.loads(earlier.BASE.read_bytes())
    inputs = {str(BASE): PIN, str(earlier.BASE): earlier.BASELINE}
    verify_files(earlier.OUTPUT, prior["outputs"], inputs)
    verify_files(Path("."), prior["sources"], inputs)
    require(prior["as_of"] == str(AS_OF) and prior["in_force_denominator"] is None
            and not original["remaining_conflicts"], "Unexpected initial assessment")
    return prior, original, inputs


def load(inputs, prior):
    table, previous = {}, {}
    with gzip.open(earlier.OUTPUT / "resolutions.jsonl.gz") as stream:
        for record in map(json.loads, stream):
            key = record["path"], record["territory"]
            require(key not in previous, "Duplicate previous row")
            previous[key] = record
    require(len(previous) == prior["resolved"], "Previous review count differs")
    for module, owners in STUDIES.items():
        path = module.OUTPUT / "coverage.json"
        receipt = json.loads(path.read_bytes())
        require(receipt["as_of"] == str(AS_OF) and receipt["in_force_denominator"] is None,
                f"Check date and scope of {path}")
        inputs[str(path)] = digest(path)
        verify_files(module.OUTPUT, receipt["outputs"], inputs)
        verify_files(Path("."), receipt.get("inputs", receipt.get("dependencies", {})), inputs)
        size = len(table)
        with gzip.open(module.OUTPUT / "resolutions.jsonl.gz") as stream:
            for record in map(json.loads, stream):
                key = validate(record, owners)
                require(key not in previous and key not in table, f"Overlapping review at {key}")
                table[key] = record
        counts = receipt.get("counts", {})
        require(len(table) - size == receipt.get("resolved", counts.get("pairs", sum(counts.values()))),
                f"Different resolution count at {path}")
    require(set(TARGETS) == {r["act"] for r in table.values()}, "Missing reviewed Act")
    return table, previous


def reconcile(base, original, table, previous, emit):
    outstanding = deepcopy(base["unresolved_by_registration"])
    classes, totals, years = (deepcopy(base[k]) for k in ("classifications", "totals", "annual"))
    seen = set()
    grouped, summary, flags = Counter(), defaultdict(Counter), Counter()
    for entry in original["annual"]:
        year = str(entry["year"])
        owners = {k for k in TARGETS if k.split("/")[1] == year}
        if not owners:
            continue
        file = (earlier.ROOT / entry["receipt"]).parent / "lifecycle.jsonl.gz"
        require(digest(file) == entry["ledger_hashes"][file.name], f"Different annual source for {year}")
        markers = tuple(f'"{k}"'.encode() for k in owners)
        opened = defaultdict(Counter)
        with gzip.open(file) as rows:
            for line in rows:
                if not any(marker in line for marker in markers):
                    continue
                row = json.loads(line)
                owner = row["act"]
                if owner not in owners:
                    continue
                key = row["path"], row["territory"]
                if key in previous:
                    earlier.match(previous[key], row)
                    continue
                prior = row["start"][0]
                if prior in earlier.PRIOR:
                    opened[owner][prior] += 1
                if key not in table:
                    continue
                require(key not in seen, f"Duplicate annual row at {key}")
                seen.add(key)
                decision = table[key]
                reading = ordinary(decision, row)
                flag = row["reported_later_effects"]
                start = decision["start"]
                after = start[0]
                flags[reading[0]] += 1
                grouped[owner, prior, tuple(start), flag, reading[0]] += 1
                summary[owner][after] += 1
                outstanding[owner][prior] -= 1
                classes[prior] -= 1
                classes[after] += 1
                for counts in (totals, years[year]):
                    counts["unresolved"] -= 1
                    counts[earlier.DESTINATION[after]] += 1
                emit({**decision, "ordinary": reading, "reported_later_effects": flag})
        for owner in owners:
            require(dict(opened[owner]) == base["unresolved_by_registration"][owner], f"Earlier overlap at {owner}")
    require(seen == table.keys(), "Review row absent from annual ledgers")
    require(all(v >= 0 for reasons in outstanding.values() for v in reasons.values()), "Negative outstanding count")
    outstanding = {k: {t: v for t, v in r.items() if v} for k, r in outstanding.items() if sum(r.values())}
    details = {}
    for owner in sorted(TARGETS):
        before = sum(base["unresolved_by_registration"][owner].values())
        remaining = sum(outstanding.get(owner, {}).values())
        require(before == remaining + summary[owner].total(), f"Partition mismatch at {owner}")
        details[owner] = {"initial": before, **{k: summary[owner][k] for k in earlier.DESTINATION},
                          "remaining": remaining, "review": str(TARGETS[owner].relative_to(earlier.ROOT))}
    require(sum(sum(r.values()) for r in outstanding.values()) == totals["unresolved"] == sum(classes[k] for k in earlier.PRIOR)
            and all(totals[k] == sum(y[k] for y in years.values()) for k in years["2010"])
            and all(classes[k] == totals[v] for k, v in earlier.DESTINATION.items())
            and sum(classes.values()) == totals["territory_rows"] == totals["addresses"] * 4
            and len(table) + totals["unresolved"] == base["totals"]["unresolved"], "Inconsistent aggregate")
    return {"as_of": str(AS_OF), "in_force_denominator": None, "before": base["totals"], "totals": totals,
            "classifications": classes, "by_act": details, "annual": years, "resolved": len(table),
            "earlier_resolved": len(previous), "ordinary": dict(flags), "unresolved_by_registration": outstanding,
            "groups": [{"act": owner, "before": prior, "after": list(start), "later": flag, "ordinary": reading, "pairs": n}
                       for (owner, prior, start, flag, reading), n in sorted(grouped.items())]}


def proof(inv):
    lines = ["import UKLaw.Interpretation.ProvisionLifecycle",
             "open Std.Time UKLaw.Interpretation.ProvisionLifecycle",
             f"private def snapshot : PlainDate := {day_term(inv['as_of'])}", ""]
    for g in inv["groups"]:
        old, new = g["before"], g["after"]
        start = "." + new[0]
        if new[0] == "outsidePublishedExtent":
            evaluation = ".outsidePublishedExtent [] []"
        else:
            d = day_term(new[1])
            start += " " + d
            evaluation = ".insidePublishedExtent " + (f"[{d}] []" if new[0] == "wholeStarted" else f"[] [{d}]")
        lines.extend([f"-- {g['act']} · {g['pairs']} pairs",
                      f"example : readStart snapshot .{earlier.PRIOR[old]} [] [] = .{old} ∧",
                      f"    readStart snapshot {evaluation} = {start} ∧",
                      f"    readOrdinary snapshot ({start}) none {str(g['later']).lower()} = .{g['ordinary']} := by decide +kernel"])

    def check(values, target):
        lines.append("example : " + " + ".join(map(str, values)) + f" = {target} := by decide +kernel")

    for owner, row in inv["by_act"].items():
        for kind in earlier.DESTINATION:
            check([0, *(r["pairs"] for r in inv["groups"] if r["act"] == owner and r["after"][0] == kind)], row[kind])
        check([row[k] for k in earlier.DESTINATION] + [row["remaining"]], row["initial"])
    for kind, k in earlier.DESTINATION.items():
        check([inv["before"][k], *(r[kind] for r in inv["by_act"].values())], inv["totals"][k])
    for key, n in inv["ordinary"].items():
        check([r["pairs"] for r in inv["groups"] if r["ordinary"] == key], n)
    check([r["pairs"] for r in inv["groups"]], inv["resolved"])
    check([inv["resolved"], inv["totals"]["unresolved"]], inv["before"]["unresolved"])
    for group in (*inv["annual"].values(), inv["totals"]):
        check([group[k] for k in (*earlier.DESTINATION.values(), "future", "unresolved")], group["territory_rows"])
    for k in inv["annual"]["2010"]:
        check([r[k] for r in inv["annual"].values()], inv["totals"][k])
    return "\n".join(lines) + "\n"


def report(inv):
    totals = inv["totals"]
    before = inv["before"]
    flags = inv["ordinary"]
    lines = ["# Updated commencement evidence for 2010–2025", "",
             (f"The review resolves **{inv['resolved']:,} additional provision and territory pairs** across "
             f"{len(inv['by_act'])} Acts. **{totals['unresolved']:,} remain open** in the 16-year series. "
             f"Each of the {totals['addresses']:,} addresses is considered for England, Wales, Scotland and Northern Ireland. "
             "An address can occur in an original or later edition."), "",
             "| Historical assessment | Previous | Change | Updated |", "| --- | ---: | ---: | ---: |"]
    for field, name in (("whole_started", "Whole start dated"), ("started_by", "Started by a known day"),
                        ("outside_extent", "Outside published extent"), ("future", "Start scheduled later"),
                        ("unresolved", "Unresolved"), ("territory_rows", "All pairs")):
        lines.append(f"| {name} | {before[field]:,} | {totals[field] - before[field]:+,} | {totals[field]:,} |")
    lines += ["", (f"Of the newly assigned starts, **{flags[ORDINARY[True]]:,} retain the recorded later-effect warning**. "
              f"For {flags[ORDINARY[False]]:,} the annual ledger had no warning. This does not establish that the text "
              "continues in force. The separate territorial exclusions have no start date."), "",
              "## Sources of the change", "",
              "| Act and review | Previously open | Exact | By a day | Outside | Still open |",
              "| --- | ---: | ---: | ---: | ---: | ---: |"]
    for owner, values in inv["by_act"].items():
        lines.append(f"| [{owner}](../{values['review']}/REPORT.md) | {values['initial']:,} | "
                     f"{values['wholeStarted']:,} | {values['fullyStartedBy']:,} | "
                     f"{values['outsidePublishedExtent']:,} | {values['remaining']:,} |")
    lines += ["", "## What the proof checks", "",
              (f"The [first review](../primary-followups/REPORT.md) already resolved {inv['earlier_resolved']:,} pairs. "
              "Each new decision must be absent from that ledger and match an unresolved annual address, territory, "
              "previous reading and extent. The Python reader rejects missing or repeated keys and checks the annual hashes. "
              "It keeps both values of the original flag for reported later effects."), "",
              ("The one permitted pre-year exception in this review is [Finance Act 2013 section 86(4)]"
              "(https://www.legislation.gov.uk/ukpga/2013/29/section/86/enacted). It expressly deems the whole section "
              "in force on 20 March 1993. The reader accepts that date only for this section with the stated authority."), "",
              ("Lean checks each distinct transition, including the flag for later changes, then verifies totals by Act, "
              "status and year. The underlying legal readings and source extraction are separate steps. These totals "
              "cannot measure the share of UK law currently in force or the share with a model of its legal meaning."), "",
              "## Largest remaining reviews", "",
              "| Registration | Open pairs |", "| --- | ---: |"]
    largest = sorted(((sum(v.values()), owner) for owner, v in inv["unresolved_by_registration"].items()), reverse=True)
    for n, owner in largest[:12]:
        lines.append(f"| [{owner}](https://www.legislation.gov.uk/{owner}) | {n:,} |")
    lines += ["", ("[New decisions](resolutions.jsonl.gz) · [Receipt and remaining balances](coverage.json) · "
              "[Generated Lean](Checked.lean) · [Original series](../primary-series-2010/REPORT.md)"), "",
              ("The following offline comparison regenerates the eight new studies against the cached source material, "
              "checks their outputs, reads the earlier ledgers and recompiles the new grouped proof."), "",
              "~~~sh", (f"uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.additional_followups --expect {OUTPUT} "
              "--output .audit-cache/additional-replay"), "~~~", ""]
    return "\n".join(lines) + "\n"


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        if expected:
            def repeat(module):
                module.run(work / module.__name__.split(".")[-1], module.OUTPUT)

            with ThreadPoolExecutor(max_workers=2) as pool:
                list(pool.map(repeat, STUDIES))
        prior, original, inputs = read_previous()
        table, previous = load(inputs, prior)
        with json_lines(work / "resolutions.jsonl.gz") as emit:
            inv = reconcile(prior, original, table, previous, emit)
        files = ("audit/additional_followups.py", "audit/commencement_followups.py",
                 "UKLaw/Interpretation/ProvisionLifecycle.lean")
        inv["sources"] = {**{p: digest(Path(p)) for p in files}, **inputs}
        (work / "Checked.lean").write_text(proof(inv))
        subprocess.run(["lake", "env", "lean", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(inv))
        inv["outputs"] = {p.name: digest(p) for p in work.iterdir() if p.is_file()}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                if path.is_file():
                    require(digest(expected / path.name) == digest(path), f"Different {path.name}")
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
    print(run(args.output, args.expect)["totals"])
