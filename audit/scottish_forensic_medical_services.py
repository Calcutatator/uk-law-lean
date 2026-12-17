"""Replay the statutory and judicial sources of the Scottish forensic services model."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .judgment_sources import verify_judgment_capture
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
ACT, APPOINTMENT, RETENTION = "asp/2021/3", "ssi/2022/24", "ssi/2022/89"
POLICE, COMPLAINTS = "uksi/2022/261", "uksi/2023/624"
AMENDMENT_ROOTS = ("section/2/12", "section/9/4", "section/9/5", "section/18/1", "section/18/5",
                   "section/18/6", "section/18/7")
JUDGMENT_URL = "https://www.scotcourts.gov.uk/media/j0ym05jv/2005csih56-pacitti-jones-vclaire-obrien.pdf"


def act_terms(sources, record):
    original, dated = (pinned(sources, record[k]) for k in ("original", "dated"))
    before, after = (source_words(capture, ACT) for capture in (original, dated))
    differences = {path for path in before.keys() | after.keys()
                   if comparable_wording(before.get(path, ())) != comparable_wording(after.get(path, ()))}
    require(differences == {path for path in after if any(path == root or path.startswith(root + "/")
                                                         for root in AMENDMENT_ROOTS)},
            "Review changes outside the known police and interpretation amendments")
    require(read_assent(original)["day"] == "2021-01-20", "The original Royal Assent date changed")
    return checked(dated, ACT, {
        "section/1/2/a": ("regardless of the person's place of residence",),
        "section/2/2/a/i": ("sexual offence is alleged",),
        "section/2/2/a/ii": ("under the age of criminal responsibility",),
        "section/2/2/b": ("aged 16 or over", "reported to the health board by the person"),
        "section/2/5/a": ("no lower than 13",), "section/2/5/b": ("no higher than 18",),
        "section/2/7": ("affirmative procedure",),
        "section/2/10/a": ("one year beginning with the day of Royal Assent",),
        "section/2/10/b": ("each subsequent period of one year",),
        "section/3/a": ("professional judgement",), "section/3/b": ("particular action",),
        "section/4/2": ("Before any evidence is collected",),
        "section/4/3/a/i": ("circumstances in which any evidence",),
        "section/4/3/a/ii": ("purposes for which such evidence",),
        "section/4/3/b/ii": ("destruction of evidence under section 8(1)(b)",),
        "section/5/3": ("does not proceed to undergo",),
        "section/6/1/b": ("has not been transferred to a constable under section 9",),
        "section/7/3/c/ii": ("before the requested item is returned",),
        "section/7/4/b": ("except in a case mentioned in subsection (3)(c)",),
        "section/8/1": ("as soon as reasonably practicable", "whichever of the following occurs first"),
        "section/8/1/a": ("period of 30 days beginning with the day",),
        "section/8/2/a": ("withdrawn by the person", "before the expiry"),
        "section/8/3/a": ("before the expiry",), "section/8/3/b": ("has not been complied with",),
        "section/8/4/b": ("before the evidence is destroyed",),
        "section/8/5": ("not reasonably practicable to stop",),
        "section/9/1/b/ii": ("subsequently reported the incident",),
        "section/9/1/c/iii": ("reported to a constable",),
        "section/9/2": ("stored or otherwise held", "required for the purposes of"),
        "section/9/5": ("British Transport Police", "Ministry of Defence Police"),
        "section/11/2": ("does not affect the validity",),
        "section/11/3": ("sections 7 and 8 do not apply",),
        "section/11/4/b": ("unless it is not reasonably practicable to stop",),
        "section/12/1/b": ("paragraph (a)(i) of that section",),
        "section/12/3": ("section 8A(1) of the 2014 Act",),
        "section/12/4": ("subject to the views of the person",),
        "section/12/7": ("may transmit that request",), "section/12/8/a": ("translate the Code",),
        "section/15/1/b": ("no later than 2 months after the end",),
        "section/15/2/a": ("31 March in the following year",),
        "section/15/2/b": ("subsequent 9 periods of one year",),
        "section/17/2": ("for use other than use as is mentioned in section 2(3)",),
        "section/17/3": ("in anticipation of a forensic medical examination",),
        "section/18/4": ("Sections 6, 7, 8 and 9 are to be read as if",),
        "section/18/5": ("includes a service offence",),
        "section/20/1": ("sections 17, 18, 19 and 21", "on the day after Royal Assent"),
        "section/20/2": ("Scottish Ministers may by regulations appoint",),
    })


def verify_effects(sources, feed):
    observed = complete_changes(sources, feed)
    require(all(len(row["stages"]) == 1 and row["stages"][0]["qualification"] == "whole" for row in observed),
            "A recorded forensic services start has changed or is now qualified")
    effects = {(row["type"], row["affected_label"], row["affecting_act"], row["affecting_label"], row["stages"][0]["day"])
               for row in observed}
    targets = [*(f"s. {n}" for n in range(1, 17)), *(f"sch. para. {n}" for n in range(1, 6))]
    expected = {("coming into force", target, APPOINTMENT, "reg. 2", "2022-04-01") for target in targets}
    expected.update((effect, target, POLICE, provision, "2022-04-01") for effect, target, provision in (
        ("inserted", "s. 2(12)", "art. 3"), ("inserted", "s. 9(4)(5)", "art. 4"),
        ("words substituted", "s. 18", "art. 5(2)"), ("words inserted", "s. 18", "art. 5(3)"),
        ("inserted", "s. 18(5)-(7)", "art. 5(4)"),
    ))
    expected.add(("applied (with modifications)", "Act", COMPLAINTS, "Sch. 1 para. 8", "2023-06-19"))
    require(effects == expected and len(observed) == len(expected), "Review new effects on the forensic services Act")
    return sorted(effects)


def instrument_terms(sources, controls):
    source = {item: pinned(sources, controls[item][item]) for item in (APPOINTMENT, RETENTION, POLICE, COMPLAINTS)}
    for item in (APPOINTMENT, RETENTION, POLICE):
        require(not complete_changes(sources, controls[item]["changes"]), f"Review later changes at {item}")
    for item, power in ((APPOINTMENT, "section 20(2)"), (RETENTION, "section 8(1)(b)")):
        preamble, acts = enabling_sources(source[item])
        require(power in preamble and acts == [ACT], f"The enabling power at {item} differs")
    clauses = {
        APPOINTMENT: checked(source[APPOINTMENT], APPOINTMENT, {
            "regulation/2": ("so far as not already in force", "1 April 2022"),
        }),
        RETENTION: checked(source[RETENTION], RETENTION, {
            "regulation/1/1": ("come into force on 1 April 2022",),
            "regulation/2/1": ("period is 26 months", "beginning with the day"),
            "regulation/2/2": ("was started",),
        }),
        POLICE: checked(source[POLICE], POLICE, {
            "article/1/1": ("comes into force on 1st April 2022",),
            "article/1/2": ("extends to Scotland only",),
        }),
    }
    amendment_blocks = [text(node) for node in source[POLICE].root.iter(LEG + "BlockAmendment")]
    for phrase in ("member of a service police force", "constable of the Ministry of Defence Police",
                   "British Transport Police or the Ministry of Defence Police has made a request",
                   "the Supreme Court on an appeal brought from the Court Martial Appeal Court"):
        require(any(phrase in block for block in amendment_blocks), f"Missing police amendment {phrase}")
    clauses[POLICE]["insertions"] = amendment_blocks
    affected = {}
    for location, tests in (("regulation/36/2", ("designate",)),
                            ("schedule/1/paragraph/8/1", ("Commissioner’s functions",)),
                            ("schedule/1/paragraph/8/2", ("read as a reference to", "Complaints Commissioner")),
                            ("schedule/1/paragraph/8/3", ("person designated under regulation 36(2)",))):
        item = COMPLAINTS + "/" + location.rsplit("/", 1)[0]
        dated = pinned(sources, controls[COMPLAINTS][item])
        old, new = source_words(source[COMPLAINTS], COMPLAINTS), source_words(dated, COMPLAINTS)
        require(comparable_wording(old[location]) == comparable_wording(new[location]), f"Review changes to {location}")
        affected.update(checked(dated, COMPLAINTS, {location: tests}))
    control_effects = complete_changes(sources, controls[COMPLAINTS]["changes"])
    require(not any(row["type"] != "coming into force" and
                    re.match(r"(?i)^(?:reg\. 36\b|sch\. 1 para\. 8\b)", row["affected_label"])
                    for row in control_effects), "The complaints application or designation power changed")
    clauses[COMPLAINTS] = {**checked(source[COMPLAINTS], COMPLAINTS, {
        "regulation/1/1": ("come into force on 19th June 2023",),
    }), **affected}
    return clauses


def check_judgment():
    path = WORKING / "PacittiJones.pdf"
    receipt = {"url": JUDGMENT_URL, "file": path.name, "sha256": digest(path),
               "citation": "[2205CSIH56]", "neutral_citation": "[2005] CSIH 56", "printed_date": "12 July 2005",
               "pins": [{"location": "paragraph 16", "page": 5,
                         "phrase": "which began with 8 April 2002, ended with 7 April 2003"}]}
    verify_judgment_capture(receipt, WORKING)
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT / "forensic-medical-services-sources.json")
    args = parser.parse_args()
    expected = json.loads(args.expect.read_bytes()) if args.expect else None
    all_controls = (expected["instrument_sources"] if expected else
                    json.loads((WORKING / "scottish-substantive-controls.json").read_bytes()))
    controls = {item: all_controls[item] for item in (APPOINTMENT, RETENTION, POLICE, COMPLAINTS)}
    case = json.loads((OUTPUT / "source-capture.json").read_bytes())["acts"][ACT]
    sources = OfficialSources(CACHE / "official", offline=True)
    model = Path("UKLaw/Legislation/ScottishForensicMedicalServices.lean")
    proof = OUTPUT / model.name
    result = {"as_of": str(AS_OF), "act_sources": case, "operative_terms": act_terms(sources, case),
              "effect_readings": verify_effects(sources, case["effects"]), "instrument_sources": controls,
              "instrument_terms": instrument_terms(sources, controls), "judgment": check_judgment(),
              "model_sha256": digest(model), "periods_sha256": digest(Path("UKLaw/Interpretation/Periods.lean")),
              "proof": {"file": proof.name, "sha256": digest(proof),
                        "examples": len(re.findall(r"^example\b", proof.read_text(), re.MULTILINE))}}
    result = json.loads(json.dumps(result))
    require(expected is None or expected == result, "The forensic services receipt differs from the replay")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    args.output.parent.mkdir(exist_ok=True, parents=True)
    json_file(args.output, result)
    print(f"Verified {len(result['effect_readings'])} statutory effects and {result['proof']['examples']} Lean examples")


if __name__ == "__main__":
    main()
