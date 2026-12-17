"""Reconcile the 56 historical original-address timing studies without double counting."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from . import church_appointments_2009 as church
from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .primary_commencement import read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, TNA, OfficialSources

OUTPUT = ROOT / "original-timing"
PRIMARY = ("westminster-timing", "tax-timing", "late-timing", "ni-timing", "scottish-addresses", "welsh-addresses")
ADDITIONAL = {
    "local-appointments": "ukpga/2009/20",
    "health-appointments": "ukpga/2009/21",
    "education-appointments": "ukpga/2009/22",
    "marine-appointments": "ukpga/2009/23",
    "welfare-appointments": "ukpga/2009/24",
    "coroners-appointments": "ukpga/2009/25",
    "policing-appointments": "ukpga/2009/26",
}
MODEL = Path("UKLaw/Legislation/OriginalTiming2009.lean")
FILES = (ROSTER, MODEL, church.OUTPUT / "sources.json", church.OUTPUT / "coverage.json",
         *map(Path, ("audit/original_timing_2009.py", "audit/church_appointments_2009.py",
                    "audit/provision_assessment.py", "audit/provision_versions.py", "audit/primary_commencement.py",
                    "audit/sources.py", "UKLaw/Legislation/ChurchAppointments2009.lean")))
KINDS = ("exact", "by", "never", "open")
TRANSLATE = {"wholeStarted": "exact", "fullyStartedBy": "by", "noWholeAuthorityLocated": "open"}
MEASURE = "ukcm/2009/1"
PENSIONS = "ukcm/2009/2"
REMAINDER = "2011-01-31"
CTA = "ukpga/2009/4"


def covered(root, path):
    return path == root or path.startswith(root + "/")


def as_record(row, study):
    k, p = row["act"], row["path"]
    require(p.startswith(k + "/") and row["basis"] and row["source_ids"], "Missing timing reference")
    if "start" in row:
        first = row["start"]
        kind, day = TRANSLATE[first[0]], first[1] if len(first) > 1 else None
        require(first == [first[0]] + ([day] if day else []) and row.get("kind", kind) == kind
                and row.get("day", day) == day, f"Contradictory timing result at {p}")
    else:
        kind, day = row["kind"], row["day"]
    require(kind in ("exact", "by", "open") and ((day is None and kind == "open")
            or (day and kind != "open" and date.fromisoformat(day) <= AS_OF)), f"Invalid reading at {p}")
    basis = row["basis"]
    if study == "tax-timing":
        excluded = any(covered(f"{CTA}/schedule/2/paragraph/{n}", p) for n in (71, 99))
        require((row.get("route") == "neverStarted") == excluded, f"Check excluded paragraph at {p}")
        if excluded:
            require(kind == "open" and not day, "A never-commenced provision cannot have an actual start")
            kind, basis = "never", "ukpga/2015/33/schedule/7/paragraph/101"
    return {"act": k, "path": p, "source_ids": row["source_ids"], "kind": kind, "day": day,
            "basis": basis, "study": study}


def insert(rows, row, patch=None):
    p, prev = row["path"], rows.get(row["path"])
    if patch:
        require(prev and prev["act"] == row["act"] == patch and prev["study"] == "late-timing"
                and prev["source_ids"] == row["source_ids"] and prev["kind"] == "open"
                and row["kind"] in ("exact", "by"), f"Invalid or duplicate follow-up at {p}")
        row = row | {"prior_basis": prev["basis"]}
    else:
        require(prev is None, f"Duplicated primary result at {p}")
    rows[p] = row


def intake(study, rows, patch=None):
    folder = ROOT / study
    manifest = read(folder / "coverage.json")
    require(manifest["as_of"] == str(AS_OF), f"Different review date for {study}")
    for p, sha in manifest["inputs"].items():
        require(digest(Path(p)) == sha, f"Upstream input changed at {p}")
    paths = manifest["outputs"]
    require({"Checked.lean", "timing.jsonl.gz", "REPORT.md"} <= set(paths), f"Missing proof or ledger at {study}")
    for name, sha in paths.items():
        require(digest(folder / name) == sha, f"Changed {study} artifact {name}")
    counts = Counter()
    with gzip.open(folder / "timing.jsonl.gz") as stream:
        for record in map(json.loads, stream):
            row = as_record(record, study)
            insert(rows, row, patch)
            counts[row["kind"]] += 1
    original = Counter({TRANSLATE.get(k, k): v for k, v in manifest["counts"].items()})
    reconciled = Counter(counts)
    reconciled["open"] += reconciled.pop("never", 0)
    require(reconciled == original, f"Different totals in {study}")
    return {"counts": dict(counts), "files": {str(folder / k): v for k, v in paths.items()} |
            {str(folder / "coverage.json"): digest(folder / "coverage.json")}}


def measure_subject(p):
    if p.startswith(PENSIONS + "/"):
        return ".pensions"
    parts = p.removeprefix(MEASURE + "/").split("/")
    n = int(parts[1])
    if parts[0] == "section":
        if n == 11:
            return f".first (.subsection11 {int(parts[2])})" if len(parts) > 2 else ".sectionEleven"
        return f".first (.sectionNo {n})"
    require(parts[0] == "schedule" and n in (1, 2, 3), "Unexpected Measure subject")
    if n == 3:
        return ".first .thirdSchedule"
    if len(parts) == 2:
        return ".scheduleOne" if n == 1 else ".scheduleTwo"
    require(parts[2] == "paragraph", "Unexpected schedule label")
    return f".first (.{['firstSchedule', 'secondSchedule'][n-1]} {int(parts[3])})"


def measures(rows, official):
    result = json.loads(json.dumps(church.verify(OfficialSources(CACHE / "official", offline=True))))
    require(result == read(church.OUTPUT / "sources.json"), "Different opening appointments")
    entries = [(p, r) for r in result["starts"] for p in r["addresses"]]
    require(len(entries) == len(dict(entries)) == 41, "Ambiguous appointment target")
    require({p for p, _ in entries} <= set(official[MEASURE]), "Unknown original Measure address")
    groups = Counter()
    for k in (MEASURE, PENSIONS):
        for p, ids in official[k].items():
            subject = measure_subject(p)
            routes = [r for root, r in entries if covered(root, p)]
            if k == PENSIONS:
                kind, day, basis = "exact", "2009-04-02", k + "/section/2/4"
            elif routes:
                r, = routes
                kind = {"named": "exact", "remainderOnly": "by"}[r["scope"]]
                day, basis = r["operative_day"], r["instrument"]
            elif subject in (".sectionEleven", ".scheduleOne"):
                kind, day, basis = "by", REMAINDER, "ukci/2010/8 (remainder)"
            else:
                require(subject == ".scheduleTwo" or any(covered(f"{k}/schedule/2/paragraph/{i}", p)
                        for i in (6, 10, 12, 13)), f"Missing original appointment at {p}")
                kind, day, basis = "open", None, "ukci/2010/8 (exceptions)"
            groups[subject, kind, day] += 1
            insert(rows, {"act": k, "path": p, "source_ids": ids, "kind": kind, "day": day, "basis": basis,
                          "study": "church-appointments" if k == MEASURE else "pensions",
                          "as_made_only": k == MEASURE})
    return [{"subject": s, "kind": c, "day": d, "count": n} for (s, c, d), n in sorted(groups.items())]


def roster(sources):
    official = {}
    for owner, r in sorted(read(ROSTER)["acts"].items()):
        doc = sources.document(owner, "enacted")
        require(doc.digest == r["original"]["sha256"] and doc.url == r["original"]["url"], f"Different original {owner}")
        if owner == PENSIONS:
            clause, = [e for e in doc.root.iter() if e.get("id") == "section-2-4"]
            require("This Measure shall come into force on the day on which it is passed" in text(clause)
                    and read_assent(doc)["day"] == r["day"] == "2009-04-02", "Review passage of the Pensions Measure")
        paths = {p: [entry["uri"] for entry in v] for p, v in publication(doc, owner, False).items()}
        require(len(paths) == r["address_count"] and sum(map(len, paths.values())) == r["source_identifier_count"],
                f"Different set of identifiers for {owner}")
        official[owner] = paths
    require(len(official) == 56 and sum(map(len, official.values())) == 52076, "Different 2009 inventory")
    return official


def verify(emit=None):
    require(len(ADDITIONAL) == len(set(ADDITIONAL.values())), "Separate patches for the same Act need joint reconciliation")
    sources = OfficialSources(CACHE / "official", offline=True)
    official = roster(sources)
    rows = {}
    studies = {s: intake(s, rows) for s in PRIMARY}
    groups = measures(rows, official)
    original = Counter((r["act"], r["kind"]) for r in rows.values())
    studies.update({s: intake(s, rows, k) for s, k in ADDITIONAL.items()})
    require(len(rows) == sum(map(len, official.values())), "Incomplete or excessive coverage")
    counts, ids, acts = Counter(), 0, {}
    for owner, addresses in official.items():
        final = Counter()
        for p, uris in sorted(addresses.items()):
            row = rows[p]
            require(row["act"] == owner and row["source_ids"] == uris and len(uris) == len(set(uris)),
                    f"Missing or different official identifiers for {p}")
            ids += len(uris)
            final[row["kind"]] += 1
            if emit:
                emit(row)
        before = {c: original[owner, c] for c in KINDS}
        require(sum(before.values()) == final.total() == len(addresses), "Lost an original address")
        acts[owner] = {"initial": before, "final": {k: final[k] for k in KINDS}, "addresses": len(addresses)}
        counts.update(final)
    require(ids == 52250 and counts["never"] == 14, "Revisit the repeated labels or the two cancelled paragraphs")
    return {"as_of": str(AS_OF), "in_force_denominator": None, "registrations": len(acts), "addresses": len(rows),
            "identifiers": ids, "counts": dict(counts), "studies": studies, "acts": acts, "measure_groups": groups,
            "inputs": {str(p): digest(p) for p in FILES}, "sources": dict(sorted(sources.used.items()))}


def proof(result):
    def counts(c):
        return "⟨" + ", ".join(str(c.get(k, 0)) for k in KINDS) + "⟩"

    lines = ["import UKLaw.Legislation.OriginalTiming2009", "open Std.Time UKLaw.Legislation.OriginalTiming2009",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", "",
             "private def ecclesiastical : List (MeasureSubject × Position × Nat) := ["]
    measures = []
    for r in result["measure_groups"]:
        term = {"open": ".unresolved", "exact": ".exactStart", "by": ".startedBy"}[r["kind"]]
        if r["day"]:
            term += " " + day_term(r["day"])
        measures.append(f"  ({r['subject']}, {term}, {r['count']})")
    lines += [",\n".join(measures), "]", "example : ecclesiastical.all (fun (s, r, n) =>",
              "  n > 0 && decide (measure s = r)) = true := by decide +kernel",
              "example : (ecclesiastical.map (fun x => x.2.2)).sum = 206 := by decide +kernel",
              "example : (List.range 101).filter neverOperative = [71,99] := by decide +kernel", "",
              "private def annual : List (Counts × Nat × Nat × Counts × Nat) := ["]
    entries = []
    for owner, a in result["acts"].items():
        patch = next((result["studies"][study]["counts"] for study, k in ADDITIONAL.items() if k == owner), {})
        entries.append(f"  -- {owner}\n  ({counts(a['initial'])}, {patch.get('exact', 0)}, {patch.get('by', 0)}, "
                       f"{counts(a['final'])}, {a['addresses']})")
    lines += [",\n".join(entries), "]", "example : annual.length = 56 := by decide +kernel",
              "example : annual.all (fun (initial, e, b, final, n) =>",
              "  decide (initial.resolve e b = some final ∧ initial.total = n ∧ final.total = n)) = true := by decide +kernel",
              "private def total : Counts := annual.foldl (fun c (_, _, _, row, _) => c.add row) ⟨0,0,0,0⟩",
              f"example : total = {counts(result['counts'])} := by decide +kernel",
              "example : total.total = 52076 := by decide +kernel", ""]
    return "\n".join(lines)


def report(result):
    counts = result["counts"]
    studies = result["studies"]
    official = read(ROSTER)["acts"]
    annual = []
    for owner, a in result["acts"].items():
        values = " | ".join(f"{a['final'][k]:,}" for k in KINDS)
        annual.append(f"| [{official[owner]['title']}]({TNA}/{owner}/enacted) | {values} | {a['addresses']:,} |")
    refined = sum(sum(studies[s]["counts"].values()) for s in ADDITIONAL)
    return f"""# When the original 2009 provisions began

**All 52,076 original addresses across the 56 primary registrations are accounted for.**
The date of review is 11 December 2026. A parent such as a section is counted separately from each subsection.
The 52,250 original source identifiers remain visible in the [ledger](timing.jsonl.gz), including repeated labels.
Bilingual Measures are counted once. No proportion of all UK law in force can be inferred.

| Result | Original addresses | Interpretation |
| --- | ---: | --- |
| Exact day | {counts['exact']:,} | The reviewed evidence gives a day for the whole address. |
| Started by | {counts['by']:,} | The evidence covers the whole address by that day. Earlier or staged operation is possible. |
| Never started | {counts['never']:,} | A later Act expressly confirms that two original paragraphs never commenced. Their subdivisions inherit the result. |
| Open | {counts['open']:,} | The evidence does not establish a whole date or bound. This includes partial, local and conditional starts. |
| **Total** | **52,076** | These are original addresses before any breakdown by territory. |

## How to read the evidence

The [reader](../../../../audit/original_timing_2009.py) reloads every enacted XML edition, checks the exact
identifier list for each address and refuses missing or repeated rows. It verifies input and output hashes for
the contributing studies. The [Lean model](../../../../UKLaw/Legislation/OriginalTiming2009.lean) checks
the Church rules and proves that adding a date to an open case preserves the total and the never-started count.
The [annual proof](Checked.lean) reconciles every registration and checks the combined figures.
The source readings in the contributing studies are conditional on the cited authorities and their scope.

* [Eighteen Westminster Acts](../westminster-timing/REPORT.md), [two tax Acts](../tax-timing/REPORT.md)
  and [the final eight Acts](../late-timing/REPORT.md) cover all 27 Public General Acts and one local Act.
  The studies of [local democracy](../local-appointments/REPORT.md), [health](../health-appointments/REPORT.md),
  [education](../education-appointments/REPORT.md), [the marine environment](../marine-appointments/REPORT.md),
  [welfare](../welfare-appointments/REPORT.md), [coroners and justice](../coroners-appointments/REPORT.md) and
  [policing](../policing-appointments/REPORT.md) supply {refined:,} additional historical answers.
  Only addresses previously open can enter those additions.
* The [secondary instruments](../appointments/REPORT.md) include directions that were withdrawn
  before their proposed day. A commencement record on its own does not settle a start date.
* The [Scottish Acts](../scottish-addresses/REPORT.md), [Assembly Acts](../ni-timing/REPORT.md)
  and [Welsh Measures](../welsh-addresses/REPORT.md) have separate commencement regimes.
  A date for one purpose or a pilot area does not settle a provision as a whole.
* The [Ecclesiastical Offices Measure](../church-appointments/REPORT.md) uses the operative appointments
  as made. Four instrument change searches were unavailable. Its 200 addresses carry a separate flag.
  The exceptions in Schedule 2 stay open. [Section 2(4) of the Pensions Measure](https://www.legislation.gov.uk/ukcm/2009/2/section/2/enacted)
  expressly starts the second Measure on passage, 2 April 2009.
* [Finance (No. 2) Act 2015 Schedule 7 paragraph 101](https://www.legislation.gov.uk/ukpga/2015/33/schedule/7/paragraph/101/enacted)
  identifies paragraphs 71 and 99 of Corporation Tax Act 2009 Schedule 2. Fourteen original addresses
  move from the tax study’s undated group to a separate negative result.

The [2010–2025 series](../../primary-followups/REPORT.md) includes addresses found only in later editions and
uses a different unit, a provision paired with a territory. These figures cannot be added to it.
Later amendments, territorial changes, repeals, expiries, savings and practical application are separate questions.

## By registration

| Enacted text | Exact day | Started by | Never started | Open | Total |
| --- | ---: | ---: | ---: | ---: | ---: |
{chr(10).join(annual)}

[Receipt and dependencies](coverage.json). To repeat the aggregation with the original XML cache and compiled library, use

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.original_timing_2009 --expect {OUTPUT}
~~~
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            data = verify(emit)
        (work / "Checked.lean").write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(data))
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected:
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
