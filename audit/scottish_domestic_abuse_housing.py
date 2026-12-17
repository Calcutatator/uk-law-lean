"""Verify commencement and the Scottish secure-tenancy route on paragraph 15A."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF
from .primary_lifecycle import read_assent
from .provision_assessment import pinned
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2021")
WORKING = WORK / "2021"
ACT, APPOINTMENT = "asp/2021/16", "ssi/2025/400"
HOUSING, CONSEQUENTIAL, FORMS = "asp/2001/10", "ssi/2026/133", "ssi/2026/253"
CHANGES_TO_CHECK = {
    ("s. 14(1)(b)", ACT, "s. 22(2)(a)(ii)"), ("s. 14(1A)(1B)", ACT, "s. 22(2)(b)"),
    ("s. 14(5C)-(5E)", ACT, "s. 22(2)(e)"), ("s. 14(6)(aa)", CONSEQUENTIAL, "reg. 5"),
    ("s. 16(2)(d)(e)", ACT, "s. 22(3)(b)(ii)"), ("s. 16(3ZA)(3ZB)", ACT, "s. 22(3)(c)"),
    ("s. 16(5C)", ACT, "s. 22(3)(e)"), ("s. 16(7)-(10)", ACT, "s. 22(3)(f)"),
    ("sch. 2 para. 15A", ACT, "s. 22(4)"),
}


def commencement(sources, item_sources, appointment_source):
    original, revised = (pinned(sources, item_sources[version]) for version in ("original", "dated"))
    first, second = (source_words(capture, ACT) for capture in (original, revised))
    require(first.keys() == second.keys() and all(
        comparable_wording(words) == comparable_wording(second[path]) for path, words in first.items()
    ), "The original and dated operative text differs")
    require(read_assent(original)["day"] == "2021-05-05", "The Royal Assent day differs")
    terms = checked(revised, ACT, {
        "section/2/2": ("reasonable person", "physical or psychological harm"),
        "section/2/3/b": ("intentionally failing",), "section/2/4/b": ("third party",),
        "section/2/5": ("fear, alarm and distress",), "section/2/6": ("single incident",),
        "section/3/2/a": ("violent, threatening or intimidating",),
        "section/3/2/b": ("at a child of person B or at another person",),
        "section/3/2/b/i": ("among its purposes",), "section/3/2/b/ii": ("likely to have",),
        "section/22/1": ("Housing (Scotland) Act 2001",),
        "section/24/1": ("Section 21 and this Part", "day after Royal Assent"),
        "section/24/2": ("such day as the Scottish Ministers may by regulations appoint",),
    })
    preamble, acts = enabling_sources(appointment_source)
    require("section 24(2)" in preamble and acts == [ACT], "The order cites a different commencement power")
    order = checked(appointment_source, APPOINTMENT, {
        "regulation/1": ("come into force on 1 August 2026",),
        "regulation/2": ("1 August 2026 is the day appointed",),
        "regulation/2/a": ("sections 2 and 3 for the purposes of Part 2",),
        "regulation/2/b": ("section 22",),
    })
    effects = complete_changes(sources, item_sources["effects"])
    require(all(row["type"] == "coming into force" and row["affecting_act"] == APPOINTMENT
                and len(row["stages"]) == 1 and row["stages"][0]["day"] == "2026-08-01" for row in effects),
            "Review different or later commencement authority for the 2021 Act")
    observed = {(row["affected_label"], row["affecting_label"], row["stages"][0]["qualification"],
                 row["attributes"].get("Comments", "").rstrip(",")) for row in effects}
    require(observed == {("s. 2", "reg. 2(a)", "qualified", "for the purposes of Part 2"),
                         ("s. 3", "reg. 2(a)", "qualified", "for the purposes of Part 2"),
                         ("s. 22", "reg. 2(b)", "whole", "")}, "The appointment scope differs")
    return {"act_terms": terms, "order_terms": order, "recorded_appointments": sorted(observed)}


def housing_terms(sources, receipt):
    terms = {
        "section/14": {
            "section/14/1/b": ("termination of a tenant's interest",),
            "section/14/1A/a": ("the tenancy is a joint tenancy",),
            "section/14/2/a": ("tenant and any qualifying occupier",),
            "section/14/2/c": ("notice is in force",),
            "section/14/4/b/i": ("4 weeks from the date of service",),
            "section/14/4/b/ii": ("brought to an end by a notice to quit",),
            "section/14/5": ("6 months after the date specified", "withdrawn by the landlord"),
            "section/14/5C": ("alternative accommodation",),
            "section/14/6/aa": ("person P within the meaning of that paragraph",),
        },
        "section/16": {
            "section/16/1": ("adjourn proceedings", "15 and 15A"),
            "section/16/2/d/ii": ("the tenant is the sole tenant",),
            "section/16/2/e": ("whether or not paragraph (d) applies",),
            "section/16/2/e/iv": ("before the day which is 12 months after",),
            "section/16/2/e/iv/B": ("appeal was dismissed or abandoned",),
            "section/16/3ZA": ("court must make an order for termination",),
            "section/16/3ZA/a/ii": ("reasonable to make the order",),
            "section/16/3ZA/b/ii/B": ("punishable by imprisonment",),
            "section/16/3ZA/b/iii": ("before the day which is 12 months after",),
            "section/16/3ZB": ("any risk that the tenant will engage in further behaviour",),
            "section/16/3A": ("other rights that the tenant may have",),
            "section/16/5C": ("date specified in the order",),
            "section/16/7": ("no later than 28 days", "offer a tenancy of the house"),
            "section/16/8": ("impossible or inappropriate",),
        },
        "schedule/2/paragraph/15A": {
            "schedule/2/paragraph/15A/1": ("partner or ex-partner of person T",),
            "schedule/2/paragraph/15A/2/a": ("person T is the sole tenant", "person T and person P are joint tenants"),
            "schedule/2/paragraph/15A/2/b": ("person P's only or principal home",),
            "schedule/2/paragraph/15A/2/c": ("wishes to continue living",),
            "schedule/2/paragraph/15A/2/d/i": ("entering into a tenancy with person P instead",),
            "schedule/2/paragraph/15A/2/d/ii": ("person T's interest in the tenancy to an end",),
            "schedule/2/paragraph/15A/3/a/iii": ("12 months ending with the date", "in total to, at least 6 months"),
            "schedule/2/paragraph/15A/3/b": ("in accordance with sections 2 and 3",),
        },
    }
    effect_rows = complete_changes(sources, receipt["changes"])
    observed = {(row["affected_label"], row["affecting_act"], row["affecting_label"]) for row in effect_rows
                if any(stage["day"] == "2026-08-01" and stage["qualification"] == "whole" for stage in row["stages"])}
    require(CHANGES_TO_CHECK <= observed, "The receiving Act's effects differ")
    return {path: checked(pinned(sources, receipt[f"{HOUSING}/{path}"]), HOUSING, expected)
            for path, expected in terms.items()}


def procedures(sources, receipts):
    supplementary, forms = (pinned(sources, receipts[item][item]) for item in (CONSEQUENTIAL, FORMS))
    added = [text(node) for node in supplementary.root.iter(LEG + "BlockAmendment")]
    require(len(added) == 4 and "£5,000 in amount (exclusive of interest and expenses)" in added[0]
            and "a warrant of ejection obtained" in added[2] and "person P’s family" in added[2]
            and "authorises the removing or ejection" in added[2] and "person P within the meaning" in added[3],
            "The summary cause, removal or occupier amendment differs")
    original_forms = checked(forms, FORMS, {
        "rule/1/2": ("5th October 2026",), "rule/2/2": ("3za, 3zb,",),
        "rule/2/3": ("for “28k” substitute “28l”",),
        "rule/2/4/a": ("insert Form 3za", "Form3zb (form of claim"),
        "rule/2/4/b": ("insert Form 28l",),
    })
    printed_path = WORKING / "ScottishHousingCourtForms.pdf"
    body = subprocess.run(["pdftotext", "-layout", "-", "-"], input=printed_path.read_bytes(),
                          capture_output=True, check=True).stdout.decode("utf-8")
    first_page = " ".join(body.split("\f")[0].split())
    require("and Form 3zb (form of claim" in first_page and "comes into force on 5th October 2026" in first_page,
            "Review the wording in the original print")
    return {"supplementary": checked(supplementary, CONSEQUENTIAL, {
                "regulation/1": ("come into force on 1 August 2026",),
                "regulation/4": ("section 216",), "regulation/5": ("section 14(6)",),
            }), "insertions": added, "court_rules": original_forms,
            "court_print": {"file": printed_path.name, "sha256": digest(printed_path),
                            "url": "https://www.legislation.gov.uk/ssi/2026/253/pdfs/ssi_20260253_en.pdf"},
            "rule_2_4_a_spacing": {"xml": "Form3zb", "print": "Form 3zb"}}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT / "domestic-abuse-housing-sources.json")
    args = parser.parse_args()
    expected = json.loads(args.expect.read_bytes()) if args.expect else None
    all_controls = (expected["related_sources"] if expected else
                    json.loads((WORKING / "scottish-substantive-controls.json").read_bytes()))
    controls = {item: all_controls[item] for item in (APPOINTMENT, HOUSING, CONSEQUENTIAL, FORMS)}
    source = json.loads((OUTPUT / "source-capture.json").read_bytes())["acts"][ACT]
    sources = OfficialSources(CACHE / "official", offline=True)
    for item in (APPOINTMENT, CONSEQUENTIAL, FORMS):
        require(not complete_changes(sources, controls[item]["changes"]), f"Review later changes at {item}")
    model = Path("UKLaw/Legislation/ScottishDomesticAbuseHousing.lean")
    proof = OUTPUT / model.name
    result = {"as_of": str(AS_OF), "act_sources": source, "related_sources": controls,
              "commencement": commencement(sources, source, pinned(sources, controls[APPOINTMENT][APPOINTMENT])),
              "housing_act": housing_terms(sources, controls[HOUSING]), "procedures": procedures(sources, controls),
              "model_sha256": digest(model), "proof": {"file": proof.name, "sha256": digest(proof),
                  "examples": len(re.findall(r"^example\b", proof.read_text(), re.MULTILINE))}}
    result = json.loads(json.dumps(result))
    require(expected is None or expected == result, "The housing source receipt differs from the replay")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    args.output.parent.mkdir(exist_ok=True, parents=True)
    json_file(args.output, result)
    print(f"Verified {len(CHANGES_TO_CHECK)} amendments to the receiving Act and {result['proof']['examples']} Lean examples")


if __name__ == "__main__":
    main()
