"""Check whether Northern Ireland table annotations describe the numbered original rule."""

import argparse
import json
import re
import subprocess
from pathlib import Path
from urllib.parse import urlsplit

from .bulk_inputs import digest
from .clml import plain
from .clml_bulk import DC, document_record
from .ni_chronological_tables import WORK, page_rows, quoted
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources

SNAPSHOT = Path("results/2026-12-11/published-inventory/secondary-archive/ni-all-chronological-tables")
OUTPUT = SNAPSHOT / "subject-review"
MODEL = Path("UKLaw/Interpretation/HistoricalRuleIdentity.lean")
HEALTH = "nisr/2000/120"
HEALTH_REVOKER = "nisr/2003/34"
REPORTED_REVOKER = "nisr/2005/92"
FOOD = "nisr/2020/24"
SCHOOLS = "nisr/2021/227"
HORSES = "nisr/2020/328"

# The heading spellings are reviewed readings of the original subjects.
SUBJECTS = {
    HEALTH: ("Control of Substances Hazardous to Health", "Control of Substances Hazardous to Health Regs.",
             "Arable Area Payments (Amdt.) Regs.", ".unverifiedHeading"),
    "nisr/2007/247": ("Offshore Installations (Safety Case)", "Offshore Installations (Safety Case) Regs.",
                      "Art. 15 am. - 2010 No. 394; SI 2019/811", ".titleAmongNotes"),
    "nisr/2015/129": ("Plant Health (Wood and Bark)", "Plant Health (Wood and Bark) (Amdt.) O.",
                      "Reg. 109 am. - 2023 SI/1267", ".titleAmongNotes"),
    "nisr/2016/228": ("Personal Independence Payment (Supplementary Provisions and Consequential Amendments)",
                      "Personal Independence Payment (Supplementary Provisions and Consequential Amendments) Regs.",
                      "Social Security (Disability Living Allowance, Attendance Allowance and Carer's Allowance) (Amdt.) Regs.",
                      ".unverifiedHeading"),
    "nisr/2016/229": ("Social Security (Disability Living Allowance, Attendance Allowance and Carer’s Allowance)",
                      "Social Security (Disability Living Allowance, Attendance Allowance and Carer's Allowance) (Amdt.)",
                      "Social Security (Disability Living Allowance, Attendance Allowance and Carer's Allowance) (Amdt.)",
                      ".verifiedHeading .noClassifiedEnding"),
    "nisr/2020/23": ("Public Health Notifiable Diseases Order", "Public Health Notifiable Diseases O.",
                     "Public Health Notifiable Diseases O.", ".verifiedHeading .revocationRecorded"),
    FOOD: ("Food Information (Amendment)", "Food Information (Amdt.) Regs.",
           "Public Health Notifiable Diseases Regs.", ".unverifiedHeading"),
    HORSES: ("Horses (Free Access to Competitions) (Amendment)", "Horses (Free Access to Competitions) (Amdt.) Regs.",
             "Withdrawn", ".unverifiedHeading"),
    "nisr/2021/226": ("Urban Clearways (Amendment)", "Urban Clearways (Amdt.) O. - Local",
                      "Urban Clearways (Amdt.) O. - Local", ".verifiedHeading .noClassifiedEnding"),
    SCHOOLS: ("Prohibition of Waiting (Schools) (Amendment)", "Prohibition of Waiting (Schools) (Amdt.) O. - Local",
              "Urban Clearways (Amdt.) O. - Local", ".unverifiedHeading"),
}


def original(sources, text, item):
    doc = sources.document(item, "made")
    require(reference(doc) == text[item], f"Changed original at {item}")
    return doc


def checked_print(receipt, doc, year, number, phrases, page_numbers):
    basename = Path(urlsplit(receipt["url"]).path).name
    path = WORK / basename
    require(digest(path) == receipt["sha256"], f"Changed official print {basename}")
    require(receipt["url"] in {url.replace("http://", "https://") for url in document_record(doc.root, AS_OF)["pdf_links"]},
            f"Original XML gives a different print link for {doc.url}")
    pages = [plain(subprocess.check_output(["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(path), "-"],
                                           text=True)) for page in page_numbers]
    require(re.search(rf"\b{year}\s+No\.\s+{number}\b", pages[0]) is not None, f"Wrong rule number on {basename}")
    require(all(any(phrase in p for p in pages) for phrase in phrases), f"Original print wording differs at {basename}")
    return pages


def review_subject(sources, capture, item, row, table):
    control, approved, heading, outcome = SUBJECTS[item]
    doc = original(sources, capture["text"], item)
    record = document_record(doc.root, AS_OF)
    require(record["act"] == item, f"Wrong original publication identity at {item}")
    title = doc.root.findtext(f".//{DC}title", "")
    require(control in title and control in row["catalogue_title"], f"The official subject changed at {item}")
    require(table["title"] == heading and table == row["table"], f"The pinned table heading differs at {item}")
    if outcome == ".titleAmongNotes":
        require(approved in table["notes"], f"Expected original subject among the notes at {item}")
    text_evidence = "whole original XML" if int(doc.root.get("NumberOfProvisions", "0")) > 0 else "original XML metadata"
    return {"act": item, "original_title": title, "catalogue_title": row["catalogue_title"], "table": table,
            "approved_heading": approved, "checked_reading": outcome, "text_evidence": text_evidence}


def operative_checks(sources, capture):
    text = capture["text"]
    health = original(sources, text, HEALTH_REVOKER)
    revocation = checked(health, HEALTH_REVOKER, {
        "regulation/1": ("shall come into operation",),
        "regulation/18/1": ("Control of Substances Hazardous to Health Regulations (Northern Ireland) 2000 are hereby revoked",),
        "regulation/18/2": ("Any record or register required to be kept", "in the same manner and for the same period",),
    })
    revocation_day, = printed_date(revocation["regulation/1"])
    actual_effects = changes(sources, capture["changes"][HEALTH], HEALTH)
    ending, = (r for r in actual_effects if r["type"] == "revoked" and r["affected_label"] == "Regulations")
    require(ending["affecting_act"] == HEALTH_REVOKER and ending["affecting_label"] == "reg. 18(1)"
            and [stamp["day"] for stamp in ending["stages"]] == [revocation_day], "Competing whole revocation for the 2000 rule")
    pension = original(sources, text, REPORTED_REVOKER)
    reported = checked(pension, REPORTED_REVOKER, {
        "regulation/1/1": ("the Occupational and Personal Pension Schemes (General Levy) Regulations",),
        "regulation/12/1/d": ("Occupational and Personal Pension Schemes (Levy) (Amendment) Regulations (Northern Ireland) 2000",),
    })

    food = original(sources, text, FOOD)
    food_start = checked(food, FOOD, {"regulation/1": ("come into operation on 1st April 2020",)})
    part_five, = (value for block in food.root.iter(LEG + "BlockAmendment")
                  if (value := plain(" ".join(block.itertext()))).startswith("Part 5 FIC Provision"))
    food_note, = (plain(" ".join(node.itertext())) for node in food.root.iter(LEG + "ExplanatoryNotes"))
    require("Article 26(3)" in part_five and "primary ingredient" in part_five and "2018/775" in part_five
            and (incorrect_article := re.search(r"requiring compliance with Article (\d+)\((\d+)\)", food_note)) is not None,
            "Food amendment or explanatory description changed")
    note_citation = f"Article {incorrect_article[1]}({incorrect_article[2]})"
    checked_print(capture["prints"][FOOD], food, 2020, 24,
                  ("Sealed with the official seal", "Article 26(3) (requirement for a mandatory",
                   f"requiring compliance with {note_citation}"), (1, 2, 3))

    schools = original(sources, text, SCHOOLS)
    schools_print = checked_print(capture["prints"][SCHOOLS], schools, 2021, 227,
                                  ("shall come into operation on 31st August 2021", "46. Scrabo Road,",
                                   "47. Islandmagee Road,", "Sealed with the Official Seal"), (1, 2))
    schools_day = re.search(r"shall come into operation on (\d{1,2}(?:st|nd|rd|th) [A-Za-z]+ \d{4})", schools_print[0])[1]
    course = original(sources, text, HORSES)
    course_words = checked(course, HORSES, {
        "regulation/1/1": ("come into operation on 31st December 2020",),
        "regulation/2/1": ("Horses (Free Access to Competitions) Regulations (Northern Ireland) 1992 are amended",),
        "regulation/2/3": ("After regulation 5, insert",),
    })
    require(any("not exceeding 20%" in plain(" ".join(block.itertext())) for block in course.root.iter(LEG + "BlockAmendment")),
            "Expected power to reserve a limited share of prize money or profits")
    checked_print(capture["prints"][HORSES], course, 2020, 328,
                  ("Sealed with the Official Seal", "not exceeding 20%"), (1, 2))
    whole_searches = {item: changes(sources, capture["changes"][item], item) for item in (FOOD, SCHOOLS, HORSES)}
    return {"true_safety_revocation": {"day": revocation_day, "authority": revocation, "recorded_effect": ending},
            "unrelated_pension_authority": reported, "schools_start": printed_date(schools_day)[0],
            "schools_original": capture["prints"][SCHOOLS],
            "food": {"day": printed_date(food_start["regulation/1"])[0],
                     "part_five": part_five, "explanatory_note": food_note,
                     "note_reference": list(map(int, incorrect_article.groups()))},
            "horse_rules": course_words, "incoming_effects": whole_searches}


def evidence(capture, snapshot):
    require(capture["audit_day"] == str(AS_OF), "Different audit cutoff")
    coverage = json.loads((snapshot / "coverage.json").read_bytes())
    ledger = snapshot / "registrations-with-table-notes.json"
    require(digest(ledger) == coverage["table_notes_sha256"] == capture["ledger_sha256"], "The joined ledger has changed")
    joins = {row["act"]: row for row in json.loads(ledger.read_bytes()) if row["act"] in SUBJECTS}
    require(joins.keys() == SUBJECTS.keys(), "A reviewed number is missing from the joined ledger")
    urls = {row["table"]["table_url"] for row in joins.values()}
    pinned = {page["url"]: page["sha256"] for page in coverage["sources"]}
    rows = {}
    for url in sorted(urls):
        page = WORK / f"{urlsplit(url).path.rsplit('/', 1)[1]}.html"
        receipt, entries = page_rows(page)
        require(receipt["url"] == url and receipt["sha256"] == pinned[url], f"An annual table changed at {url}")
        rows.update({(row["year"], row["number"]): row for row in entries})
    sources = OfficialSources(CACHE / "official", offline=True)
    findings = []
    for item, join in joins.items():
        _, year, number = item.split("/")
        findings.append(review_subject(sources, capture, item, join, rows[int(year), number]))
    controls = operative_checks(sources, capture)
    return {"audit_day": str(AS_OF), "ledger_sha256": digest(ledger), "table_hashes": {url: pinned[url] for url in sorted(urls)},
            "official_hashes": sources.used, "findings": findings, "operative_controls": controls,
            "model_sha256": digest(MODEL)}


def proof_source(result):
    proofs = ["import UKLaw.Interpretation.HistoricalRuleIdentity\nimport Std.Time.Date.PlainDate\n\n"
              "open Std.Time UKLaw.Interpretation.HistoricalRuleIdentity UKLaw.Interpretation.HistoricalRuleTables\n"]
    for finding in result["findings"]:
        table = finding["table"]
        name = f"rule{table['year']}_{table['number']}"
        number = quoted(table["number"])
        title = quoted(table["title"])
        notes = ", ".join(map(quoted, table["notes"]))
        italic = str(table["italic"]).lower()
        source = f"⟨{table['year']}, {number}, [{quoted(finding['approved_heading'])}]⟩"
        proofs.append(f"""
private def {name} : SubjectAssessment :=
  assess {source} {table['year']} ⟨{number}, {title}, {italic}, [{notes}]⟩

example : {name} = {finding['checked_reading']} := by decide +kernel
""")
    controls = result["operative_controls"]
    incorrect_article, subparagraph = controls["food"]["note_reference"]
    proofs.append(f"""
example : attributedReading rule2000_120 = none ∧ attributedReading rule2015_129 = none ∧
    attributedReading rule2020_23 = some .revocationRecorded := by decide +kernel

private def actualHealthRevocation : PlainDate := {day_term(controls['true_safety_revocation']['day'])}

example : compare actualHealthRevocation (PlainDate.ofYearMonthDayClip 2005 1 1) = .lt := by decide +kernel

example : ({incorrect_article}, {subparagraph}) ≠ (26, 3) := by decide +kernel
""")
    return "\n".join(proofs)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--snapshot", type=Path, default=SNAPSHOT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(json.loads(args.capture.read_bytes()), args.snapshot)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Interpretation.HistoricalRuleIdentity"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The subject review replay differs")
    manifest_write(args.output / "sources.json", result)
    print(f"Verified original subjects and table annotation attribution for {len(result['findings'])} registrations.")


if __name__ == "__main__":
    main()
