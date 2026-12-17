"""Link the published UK status catalogue to EU timing records."""

import argparse
import csv
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from itertools import batched
from pathlib import Path

from .bulk import json_file
from .eu_cellar import ENDPOINT, WORK, celex_candidate, request_batch
from .eu_financial_timing import (
    expected_words,
    force_term,
    publication_query,
    published_start,
    source_passage,
)
from .eu_transition import OUTPUT, title_key
from .financial_repeal_proofs import lean_date
from .primary_scope import write_rows
from .reul import eu_title_identifier
from .reul_audit import RESULT
from .sources import CACHE, META, OfficialSources

DASHBOARD = RESULT / "dashboard/dashboard-ledger.jsonl.gz"
REVIEW_STATUSES = {"Unchanged", "Amended"}
REVIEW_TIMINGS = {"recordedLastDayBeforeTransition", "recordedEntryAfterTransition",
                  "recordedApplicationAfterTransition"}
REVIEWED = {"eur/2020/2190": "article-2", "eur/2020/2209": "article-2", "eur/2019/1871": "article-9"}


def compare(rows, eu):
    by_title = defaultdict(set)
    for item, office in eu.items():
        for title in [office["lex_title"], *office["office_english_titles"]]:
            if normalized := title_key(title):
                by_title[normalized].add(item)
    for row in rows:
        title = row["title"]
        matches = sorted(by_title[title_key(title)])
        printed = eu_title_identifier(title)
        if len(matches) == 1 and (not printed or printed == matches[0]):
            kind, item = "byTitle", matches[0]
        elif printed in eu and (not matches or printed in matches):
            kind, item = "byPrintedNumber", printed
        elif matches or printed:
            kind, item = "needsIdentity", None
        else:
            kind, item = "noEUItemLocated", None
        office = eu.get(item)
        reading = office["reading"] if office else None
        yield {
            **row, "eu_item": item, "identity_reading": kind, "title_matches": matches,
            "printed_id": printed, "printed_id_in_corpus": printed in eu,
            "office_timing": reading, "needs_route_review": row["status"] in REVIEW_STATUSES and reading in REVIEW_TIMINGS,
        }


def check_row(row):
    title = json.dumps(row["title_matches"])
    printed = f"some {json.dumps(row['printed_id'])}" if row["printed_id"] else "none"
    expected = f".{row['identity_reading']}" + (f" {json.dumps(row['eu_item'])}" if row["eu_item"] else "")
    present = str(row["printed_id_in_corpus"]).lower()
    yield f"identify {title} ({printed}) {present} = {expected}"
    if row["office_timing"]:
        review = str(row["needs_route_review"]).lower()
        yield f"needsRouteReview .{row['status'].lower()} .{row['office_timing']} = {review}"


def prove(rows, work, jobs):
    work.mkdir(parents=True, exist_ok=True)
    statements = list(dict.fromkeys(prop for row in rows for prop in check_row(row)))
    files = []
    for index, batch in enumerate(batched(statements, 192), 1):
        path = work / f"EUDashboardRows{index:02d}.lean"
        path.write_text("import UKLaw.Legislation.EUDashboardTiming\n"
                        "open UKLaw.EUDashboardTiming\n\n"
                        + "\n".join(f"example : {prop} := by decide +kernel" for prop in batch) + "\n",
                        encoding="utf-8")
        files.append((path, len(batch)))

    def replay(task):
        path, count = task
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        return {"file": path.name, "checks": count, "sha256": sha256(path.read_bytes()).hexdigest()}

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        return list(pool.map(replay, files))


def original_case_sources(dashboard, eu):
    optical = WORK / "dashboard-publication-dates.csv"
    query = publication_query(REVIEWED)
    if not optical.is_file():
        optical.write_bytes(request_batch(query))
    data = optical.read_bytes()
    publications = {x["id"]: {"issue": x["issue"], "day": x["day"]} for x in csv.DictReader(data.decode().splitlines())}
    sources = OfficialSources(CACHE / "official", offline=True)
    results = []
    for item, locator in REVIEWED.items():
        [review] = [row for row in dashboard if row["eu_item"] == item and row["needs_route_review"]]
        original = source_passage(sources, item, "adopted", locator)
        entry = published_start(original["wording"], publications[celex_candidate(item)])
        if eu[item]["timing_input"]["entry"] != [entry["day"]]:
            raise ValueError(f"{item}: published start disagrees with Office record")
        applications, authority = [], None
        if item == "eur/2019/1871":
            authority = source_passage(sources, item, "adopted", "article-8")
            expected_words(authority["wording"], "reference points for action, set out in the Annex",
                           "shall apply from 28 November 2022", "Until the date laid down in the first paragraph",
                           "included in Annex II to Decision 2002/657/EC, shall apply as reference points")
            applications = [
                {"scope": "New Annex reference points", "day": "2022-11-28", "last_day": "", "finding": "ruledOut"},
                {"scope": "Transitional reference points from Annex II to Decision 2002/657/EC",
                 "day": entry["day"], "last_day": "2022-11-27", "finding": "established"},
            ]
        else:
            expected_words(original["wording"], "It shall apply from 1 January 2021")
            applications = [{"scope": "Application of the amending regulation",
                             "day": "2021-01-01", "last_day": "", "finding": "ruledOut"}]
        results.append({"item": item, "dashboard_row": review["row"], "status": review["status"],
                        "entry": entry, "original": original, "applications": applications,
                        "specific_application_authority": authority})
    anomalous = "eur/2009/903"
    adopted = sources.document(anomalous, "adopted")
    [original_day] = [n.get("Date") for n in adopted.root.iter(META + "EnactmentDate")]
    office = eu[anomalous]
    if office["office_document_days"] != [original_day] or office["lex_document_day"] == original_day:
        raise ValueError(f"{anomalous}: evidence for the Lex date discrepancy changed")
    return {"publication_query": query, "endpoint": ENDPOINT, "publication_sha256": sha256(data).hexdigest(),
            "cases": results, "lex_date_discrepancy": {"item": anomalous, "lex_day": office["lex_document_day"],
                                                       "official_day": original_day, "url": adopted.url, "sha256": adopted.digest}}


def prove_originals(evidence, work):
    examples = []
    for case in evidence["cases"]:
        entry = force_term(case["entry"])
        day = lean_date(case["entry"]["day"])
        examples.append(f"example : ({entry} : Start).instant = some ⟨{day}, 0⟩ := by decide +kernel")
        for r in case["applications"]:
            applies = lean_date(r["day"])
            ending = f".throughDay {lean_date(r['last_day'])}" if r["last_day"] else ".verifiedThroughCutoff"
            term = f"operationAtTransition ({entry}) ({ending}) (.separatelyDated (.onDay {applies}))"
            examples.append(f"example : ({term}).finding = .{r['finding']} := by decide +kernel")
            if r["finding"] == "ruledOut":
                examples.append("example (facts : DirectEUInstrumentFacts) : directIncorporation "
                                f"{{ facts with operativeBefore := {term} }} = .ruledOut := by\n"
                                "  apply excludedFromSection3\n"
                                f"  change ({term}).finding = .ruledOut\n  decide +kernel")
    defect = evidence["lex_date_discrepancy"]
    examples.append(f"example : ({lean_date(defect['lex_day'])} : Std.Time.PlainDate) ≠ "
                    f"{lean_date(defect['official_day'])} := by decide +kernel")
    path = work / "DashboardOriginals.lean"
    path.write_text("import UKLaw.Legislation.EUTransitionTiming\n"
                    "open UKLaw.EUTransitionTiming UKLaw.ExitDayCommencement\n\n"
                    + "\n".join(examples) + "\n", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return {"file": path.name, "checks": len(examples), "sha256": sha256(path.read_bytes()).hexdigest()}


def read_rows(path):
    with gzip.open(path, "rt", encoding="utf-8") as zipped:
        return list(map(json.loads, zipped))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=OUTPUT)
    parser.add_argument("--work", type=Path, default=WORK / "dashboard-proofs")
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--replay", action="store_true")
    args = parser.parse_args()
    output = args.out / "dashboard-crosswalk.jsonl.gz"
    receipts = args.out / "dashboard-crosswalk-coverage.json"
    cases = args.out / "dashboard-originals.json"
    if args.replay:
        saved = json.loads(receipts.read_text())
        if saved["crosswalk_sha256"] != sha256(output.read_bytes()).hexdigest():
            raise ValueError("The dashboard timing crosswalk hash differs")
        rows = read_rows(output)
        if prove(rows, args.work, args.jobs) != saved["proof_batches"]:
            raise ValueError("The dashboard timing proofs differ")
        if sha256(cases.read_bytes()).hexdigest() != saved["original_cases_sha256"]:
            raise ValueError("The dashboard authority passages changed")
        if prove_originals(json.loads(cases.read_text()), args.work) != saved["original_case_proof"]:
            raise ValueError("The original wording proofs differ")
    else:
        office_file = args.out / "office-timing.jsonl.gz"
        eu = {record["item"]: record for record in read_rows(office_file)}
        dashboard = read_rows(DASHBOARD)
        rows = list(compare(dashboard, eu))
        proofs = prove(rows, args.work, args.jobs)
        original_sources = original_case_sources(rows, eu)
        original_proof = prove_originals(original_sources, args.work)
        json_file(cases, original_sources)
        write_rows(output, rows)
        linked = [row for row in rows if row["eu_item"]]
        json_file(receipts, {
            "dashboard_sha256": sha256(DASHBOARD.read_bytes()).hexdigest(),
            "office_ledger_sha256": sha256(office_file.read_bytes()).hexdigest(),
            "crosswalk_sha256": sha256(output.read_bytes()).hexdigest(),
            "dashboard_rows": len(rows), "linked_rows": len(linked), "linked_items": len({row["eu_item"] for row in linked}),
            "identity_readings": dict(Counter(row["identity_reading"] for row in rows)),
            "linked_uk_labels": dict(Counter(row["status"] for row in linked)),
            "uk_route_reviews": [{"row": r["row"], "item": r["eu_item"], "status": r["status"], "timing": r["office_timing"]}
                                 for r in linked if r["needs_route_review"]],
            "proof_batches": proofs,
            "original_cases_sha256": sha256(cases.read_bytes()).hexdigest(),
            "original_case_proof": original_proof,
        })
    print(f"Checked {len(rows):,} dashboard rows with {sum(bool(r['eu_item']) for r in rows):,} EU links, "
          f"{sum(r['needs_route_review'] for r in rows)} for route review")


if __name__ == "__main__":
    main()
