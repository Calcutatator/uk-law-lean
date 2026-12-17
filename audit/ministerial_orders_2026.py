"""Check both 2026 ministerial orders directly against the signed prints."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .instrument_dates import DAY, calendar_day
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .provision_commencement import day_term
from .recovered_appointments import require
from .secondary_effects import BASE, CURRENT_CATALOGUE, cohort_registrations
from .sources import CACHE, TNA

WORK = CACHE / "secondary-cohort-effects/2026"
OUTPUT = BASE / "2026-effects/ministerial-orders"
MODEL = Path("UKLaw/Legislation/MinisterialOrders.lean")


def checked_orders(capture):
    rows = {item: r for item, r in cohort_registrations("2026").items() if r["series"] == "ukmo"}
    direct = json.loads(capture.read_bytes())
    require(rows.keys() == direct.keys() == {"ukmo/2026/1", "ukmo/2026/2"}, "The 2026 ministerial catalogue differs")
    cases = {}
    expected_extent = {1: "England and Wales and Scotland", 2: "England"}
    for num in (1, 2):
        item = f"ukmo/2026/{num}"
        path = WORK / f"ukmo-2026-{num}.pdf"
        text = plain(subprocess.check_output(["pdftotext", "-layout", "-f", "1", "-l", "1", str(path), "-"], text=True))
        title = rows[item]["title"]
        require(f"2026 No. {num}" in text and title in text, "A signed print has a different identity")
        opening = re.search(rf"{re.escape(title)} and comes into force on ({DAY})\. \(2\) This Order extends to ([^.]*)\.", text, re.I)
        require(opening is not None and opening[2] == expected_extent[num], "A signed date or extent clause differs")
        effects = direct[item]["effects"]
        require(effects["path"] == f"/changes/affected/{item}/data.feed" and not effects["complete"],
                "The publication search for a ministerial order needs review")
        if num == 1:
            insertion = re.search(r'In clause (\d+) of the Trust Instrument(?:\([a-z]\))? of the Godolphin School, after\s*“([^”]+)” insert “([^”]+)”\.', text)
            require(insertion is not None and insertion[1] == "3", "The trust amendment wording differs")
            action = {"clause": int(insertion[1]), "after_text": insertion[2], "inserted_text": insertion[3]}
            institution = "The Godolphin School"
        else:
            require("section 28 of the Further and Higher Education Act 1992, is designated" in text,
                    "The designation in the signed order differs")
            action = {"section": 28}
            institution = "The Northern College of Art"
        cases[item] = {"title": title, "start": calendar_day(opening[1]), "extent": opening[2], "institution": institution,
                       "operation": action, "print_sha256": digest(path), "print_page": 1,
                       "source": f"{TNA}/{item}/pdfs/ukmo_2026{num:04}_en.pdf", "effects_attempt": effects}
    return cases


def proof_source(cases):
    school, college = (cases[f"ukmo/2026/{n}"] for n in (1, 2))
    insert = school["operation"]
    before = json.dumps(insert["after_text"])
    after = json.dumps(insert["after_text"] + " " + insert["inserted_text"])
    added = json.dumps(" " + insert["inserted_text"])
    return f"""import UKLaw.Legislation.MinisterialOrders

open Std.Time UKLaw UKLaw.Legislation.MinisterialOrders

private def school : OriginalOrder :=
  ⟨{json.dumps(school['institution'])}, {day_term(school['start'])}, [.england, .wales, .scotland],
    .insertInTrustClause {insert['clause']} {before} {added}⟩

private def college : OriginalOrder :=
  ⟨{json.dumps(college['institution'])}, {day_term(college['start'])}, [.england],
    .designateFurtherEducationInstitution {college['operation']['section']}⟩

theorem territorialAndInstitutionScope :
    statedOperation school (school.startDay.addDays (-1)) .england school.subject = .outsideRule ∧
    statedOperation school school.startDay .england school.subject = .established school.operation ∧
    statedOperation school school.startDay .northernIreland school.subject = .outsideRule ∧
    statedOperation school school.startDay .england college.subject = .outsideRule ∧
    statedOperation college college.startDay .england college.subject = .established (.designateFurtherEducationInstitution 28) ∧
    statedOperation college college.startDay .wales college.subject = .outsideRule := by decide +kernel

example : applyInsertion school.operation 3 {before} = .established {after} ∧
    applyInsertion school.operation 2 {before} = .outsideRule ∧
    applyInsertion school.operation 3 {after} = .needsEvidence .replacement := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "effects-attempts.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    cases = checked_orders(args.capture)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(cases), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.MinisterialOrders"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result = {"audit_day": str(AS_OF), "orders": cases, "catalogue_sha256": digest(CURRENT_CATALOGUE),
              "effects_attempts_sha256": digest(args.capture), "model_sha256": digest(MODEL), "proof_sha256": digest(proof)}
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "The ministerial order replay differs")
    (args.output / "effects-attempts.json").write_bytes(args.capture.read_bytes())
    manifest_write(args.output / "sources.json", result)
    print("Verified the stated dates, extent and operative provisions in both 2026 ministerial orders.")


if __name__ == "__main__":
    main()
