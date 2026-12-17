"""Verify early Northern Ireland catalogue discrepancies against the prints."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .gap_recovery import official_print_path
from .ni_chronological_tables import WORK, early_registrations, page_rows
from .parliamentary_scrutiny import pdf_page
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, TNA

OUTPUT = Path("results/2026-12-11/published-inventory/secondary-archive/ni-chronological-tables")
PRINTS = {
    "nisro/1925/757": "9f7ddaff9aa81eb8158a261731d8c34b10ee61d27a90360bf64dedf318d23154",
    "nisro/1934/725": "36e399767d9d532c00a156fd1d9124f761b8c39b3847e94a0d31f375d68fcccb",
    "nisro/1941/192": "588e62be84f8104a7d418dd9905aace022fbf1a1fdb7404eb42ca135dd7e11a9",
    "nisro/1941/193": "fdec29f8588e6f0cfe8acb9cbac039c4a04503a679d0bb5a7410d034b0b16a10",
    "nisro/1941/216": "faae766a89601f77f184a326423fe6c2c2bf4edb2dde84ed40cff7e140adb3ec",
}


def review() -> dict:
    ledger_sha, rows = early_registrations()
    targets = {row["act"]: row for row in rows if row["act"] in PRINTS}
    require(targets.keys() == PRINTS.keys(), "A reviewed registration is missing")

    def page(act: str, page_number: int) -> tuple[str, dict]:
        registered = targets[act]
        url, = registered["publication_links"]["original_prints"]
        path = official_print_path(act, url, WORK / "unmatched-originals")
        text, receipt = pdf_page(path.parent, path.name, url, PRINTS[act], page=page_number)
        return text, {**receipt, "act": act, "catalogue_title": registered["title"],
                      "catalogue_url": registered["source_url"], "catalogue_sha256": registered["source_sha256"]}

    _, health = page("nisro/1925/757", 1)
    medway_text, medway = page("nisro/1934/725", 1)
    require("LAND DRAINAGE, ENGLAND AND WALES" in medway_text, "The Medway heading differs")
    title_192, first_192 = page("nisro/1941/192", 1)
    body_192, second_192 = page("nisro/1941/192", 2)
    permit_text, permit = page("nisro/1941/193", 1)
    scholarship_text, scholarship = page("nisro/1941/216", 1)
    require("1941. No. 192." in title_192 and "SUMMARY JURISDICTION AND CRIMINAL" in title_192 and
            "1st day of January, 1942" in body_192 and "Markethill" in body_192, "The Markethill order differs")
    require(",No. 193." in permit_text and "Section 2 of the Finance Act" in permit_text and
            "shall have effect as if from the 1st July, 1941" in permit_text and "24th day of Nove" in permit_text,
            "The road leave permit amendment differs")
    require("1941. No. 216." in scholarship_text and "8th September, 1941" in scholarship_text and
            "from 1941 Volume" in scholarship_text, "The scholarship amendment or printer's note differs")
    table, records = page_rows(WORK / "19.html")
    entries = {row["number"]: row for row in records}
    require(table["years"] == [1941] and "Roads Vehicles (Leave Permit)" in entries["192"]["title"] and
            "193" not in entries and "216" not in entries, "The 1941 table discrepancies differ")
    require(first_192["catalogue_title"] == permit["catalogue_title"], "The catalogue's duplicate title differs")
    later_table, later_records = page_rows(WORK / "23.html")
    later_rule, = [row for row in later_records if row["number"] == "76"]
    require(later_rule["title"] == "Road Vehicles Licensing (Leave Permit) Regs." and
            later_rule["cited_revoking_rules"] == [{"year": 1947, "number": "196"}],
            "The linked 1945 table entry differs")
    expiry_url = f"{TNA}/nisro/1947/196/pdfs/nisro_19470196_en.pdf"
    expiry_pdf = official_print_path("nisro/1947/196", expiry_url, CACHE / "secondary-catalogue" / "early-print-recovery")
    expiry_sha = "a78bda95b404dccf0c5b0ba88b1ea92c612c2b94a174f78e0565f8a6813741a9"
    preamble, expiry_start = pdf_page(expiry_pdf.parent, expiry_pdf.name, expiry_url, expiry_sha)
    expiry_text, expiry_end = pdf_page(expiry_pdf.parent, expiry_pdf.name, expiry_url, expiry_sha, page=2)
    require("save as respects things previously done" in preamble and
            "31st day of December, 1947" in expiry_text and "Expiry of Enactments" in expiry_text,
            "The permit power expiry or its saving differs")
    return {
        "catalogue_ledger_sha256": ledger_sha,
        "as_of": str(AS_OF),
        "1941_table": table,
        "series_conflicts": [
            {**health, "visually_checked_heading": "Public Health, England", "made_by": "Minister of Health",
             "made_day": "1925-07-31", "written_start": "forthwith"},
            {**medway, "visually_checked_heading": "Land Drainage, England and Wales",
             "confirmed_by": "Minister of Agriculture and Fisheries", "confirmation_day": "1934-06-25"},
        ],
        "numbering_conflict": {
            "catalogue_no_192": [first_192, second_192], "catalogue_no_193": permit, "publisher_table_row": entries["192"],
            "no_192_printed_subject": "Markethill Petty Sessions sitting times", "no_192_made": "1941-11-21",
            "no_192_written_start": "1942-01-01", "no_193_made": "1941-11-24",
            "no_193_written_application": "1941-07-01", "1945_table": later_table, "1945_rule": later_rule,
            "original_1945_rule_reviewed": False,
            "permit_power_expiry": {"prints": [expiry_start, expiry_end], "article": 1, "day": "1947-12-31",
                                    "affected": "Finance Act (Northern Ireland) 1940 s. 2 as amended in 1941",
                                    "preamble_identifies_saving_for_previous_acts_and_omissions": True},
        },
        "omission": {**scholarship, "made": "1941-12-19", "written_effect": "1941-09-08",
                     "visually_checked_note": "Omitted in error from 1941 Volume."},
    }


def date_proof(result: dict) -> str:
    issue = result["numbering_conflict"]
    cases = [(issue["no_192_written_start"], issue["no_192_made"], "false"),
             (issue["no_193_written_application"], issue["no_193_made"], "true"),
             (result["omission"]["written_effect"], result["omission"]["made"], "true")]
    examples = []
    for day, made, before in cases:
        examples.append(f"""example :
    let reading := readDates (.namedDay {day_term(day)}) (some {day_term(made)}) none {day_term(str(AS_OF))}
    reading.precedesMakingDay = {before} := by decide +kernel""")
    expiry = day_term(issue["permit_power_expiry"]["day"])
    examples.append(f"""example : positionOf {expiry} {day_term('1948-01-01')} = .beforeAuditDay := by decide +kernel""")
    return "import UKLaw.Interpretation.InstrumentDates\n\nopen UKLaw.Interpretation.InstrumentDates\n\n" + (
        "\n\n".join(examples)) + "\n"


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    payload = review()
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "PrintedDates.lean"
    proof.write_text(date_proof(payload), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    payload["lean_proof_sha256"] = digest(proof)
    if args.expect:
        require(payload == json.loads(args.expect.read_bytes()), "The early print receipts differ on replay")
    json_file(args.output / "print-review.json", payload)


if __name__ == "__main__":
    main()
