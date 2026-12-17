"""Verify the Middle Level Act and evidence for the navigation byelaws."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .judgment_sources import VisibleHTML, plain
from .primary_2018_commencement import OUTPUT, pages
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF, read_assent
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ACT = "ukla/2018/2"
PROCEDURE = "ukpga/1972/70"
FOLDER = WORK / "2018/middle-level"
MODEL = Path("UKLaw/Legislation/MiddleLevelNavigation.lean")
DOCUMENTS = {
    "navigation-byelaws.pdf": "https://middlelevel.gov.uk/wp-content/uploads/2021/05/Byelaws-and-Appended-Boat-Removal-Protocol-1.pdf",
    "board-report.pdf": "https://middlelevel.gov.uk/wp-content/uploads/2025/08/Chairmans-Report-2022.pdf",
    "registration.html": "https://middlelevel.gov.uk/navigation/registration/",
}


def verify(sources):
    act = sources.document(ACT, "enacted")
    laws = checked(act, ACT, {
        "section/1": ("at the end of 28 days beginning with the day on which it is passed",),
        "section/5/1": ("fix and recover reasonable charges",),
        "section/6/1": ("enter into arrangements with any other authority", "registration of vessels"),
        "section/11/3": ("different dates as the Commissioners may determine",),
        "section/11/4": ("common seal of the Commissioners",),
        "section/11/9": ("do not have effect until they are confirmed by the Secretary of State",
                         "section 236 of the Local Government Act 1972"),
        "section/12/1": ("providing for the registration of vessels on the waterways",),
        "section/12/2": ("Where such byelaws are in force", "must set up and maintain the register"),
    })
    procedure = {}
    for version in ("2021-05-28", str(AS_OF)):
        text = sources.document(f"{PROCEDURE}/section/236", version)
        clauses = checked(text, PROCEDURE, {
            "section/236/7": ("may fix the date on which the byelaw is to come into operation",
                              "at the expiration of one month from the date of its confirmation"),
        })
        procedure[version] = {**reference(text), "clauses": clauses}
    byelaws = pages(FOLDER / "navigation-byelaws.pdf")
    checks = {
        2: ("section 51 of the Middle Level Act 1874", "sections 11 and 12 of the Middle Level Act 2018"),
        3: ("shall come into operation 28 days after the date", "not earlier than one year from the date",
            "Byelaws 7(i)-(iv) shall come into operation on such date"),
        10: ("or by virtue of arrangements made under Section 6", "it is registered with the Commissioners",
             "have been duly paid", "the registration certificate issued in respect thereof is in force",
             "when registering the vessel, is complied with"),
        31: ("resolution B3533(i) on the Fourteenth day of April 2020",),
    }
    require(all(all(phrase in byelaws[n - 1] for phrase in phrases) for n, phrases in checks.items()),
            "The Commissioners' byelaw wording or seal record differs")
    board_report = pages(FOLDER / "board-report.pdf")
    require("April 2021 to March 2022" in board_report[2]
            and "signing off of the new navigation byelaws" in board_report[5]
            and "These came into force on the 28th May" in board_report[5], "The Board's reported start differs")
    site = VisibleHTML()
    site.feed((FOLDER / "registration.html").read_text(encoding="utf-8"))
    require("registration of vessels was introduced from 1st september 2020" in plain("".join(site.content)),
            "The published registration launch date differs")
    return {
        "act": {**reference(act), "assent": read_assent(act), "clauses": laws},
        "confirmation_procedure": procedure,
        "documents": {name: {"url": url, "sha256": digest(FOLDER / name)} for name, url in DOCUMENTS.items()},
        "byelaw_pdf_pages": sorted(checks),
        "board_report_pdf_page": 6,
        "reported_registration_launch": "2020-09-01",
        "reported_byelaw_start": "2021-05-28",
        "confirmed_operation_dates": None,
        "missing_evidence": ["secretary_of_state_confirmation_terms", "byelaw_1_ii_directions"],
    }


def proof_source(result):
    return f"""import UKLaw.Legislation.MiddleLevelNavigation

open Std.Time UKLaw UKLaw.MiddleLevelNavigation

example : assentDay = {day_term(result['act']['assent']['day'])} ∧ actStart = {day_term('2018-11-29')} :=
  by decide +kernel

-- Competing rules evaluated on the same candidate confirmation date.
private def candidateConfirmation : PlainDate := {day_term(result['reported_byelaw_start'])}
example : ordinaryStart (.confirmed candidateConfirmation none) .established =
      .established {day_term('2021-06-25')} ∧
    ordinaryStart (.confirmed candidateConfirmation none) .ruledOut = .established {day_term('2021-06-29')} ∧
    ordinaryStart (.confirmed candidateConfirmation none) .unverified = .needsEvidence .commencementText ∧
    ordinaryStart (.confirmed candidateConfirmation (some candidateConfirmation)) .unverified =
      .established candidateConfirmation ∧ ordinaryStart .unresolved .unverified = .needsEvidence .instrumentAuthority :=
  by decide +kernel

example : directedSafetyStart (some candidateConfirmation) none = .needsEvidence .appointment ∧
    directedSafetyStart (some candidateConfirmation) (some {day_term('2022-05-27')}) =
      .needsEvidence .conflictingRules ∧
    directedSafetyStart (some candidateConfirmation) (some {day_term('2022-05-28')}) =
      .established {day_term('2022-05-28')} := by decide +kernel

example : registrationSatisfied ⟨.ruledOut, .ruledOut, .established, .established, .established, .established⟩ =
      .established ∧
    registrationSatisfied ⟨.ruledOut, .ruledOut, .established, .established, .ruledOut, .established⟩ = .ruledOut ∧
    registrationSatisfied ⟨.ruledOut, .established, .ruledOut, .unverified, .unverified, .unverified⟩ = .established :=
  by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    result = verify(sources)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "MiddleLevelNavigationCases.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"as_of": str(AS_OF), **result, "proof": {"file": proof.name, "sha256": digest(proof)},
               "models": {str(p): digest(p) for p in (MODEL, Path("UKLaw/Legislation/PrimaryCohortEvents.lean"))}}
    receipt = json.loads(json.dumps(receipt))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The Middle Level receipt differs")
    json_file(args.output / "middle-level-navigation-sources.json", receipt)
    print("Checked the Middle Level registration and commencement rules with separate confirmation evidence")


if __name__ == "__main__":
    main()
