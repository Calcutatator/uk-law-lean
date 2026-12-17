"""Verify the Welsh pilot cutoffs and the school-attendance form transition."""

import argparse
import json
import re
import subprocess
from pathlib import Path
from shutil import copyfile

from .bulk_inputs import digest
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

OUTPUT = Path("results/2026-12-11/children-missing-education")
MODEL = Path("UKLaw/Legislation/ChildrenMissingEducation.lean")
EDUCATION = "ukpga/1996/56"
SCHOOL_ACT = "ukpga/2026/21"
OLD_FORM = "uksi/1995/2090"
ENGLISH_ORDER = "uksi/2010/1172"
WELSH_ORDER = "wsi/2010/1142"
NEW_FORM = "wsi/2026/136"
DATABASE = "wsi/2025/440"
INDEPENDENT = "wsi/2025/308"
AUDIT = str(AS_OF)


def effects(sources, item):
    feed = feed_for(sources, item)
    records = [effect_record(node, AS_OF) for *_, node in raw_effects(sources, feed)]
    return {"feed": feed, "records": records}


def pilot(sources, item, end, written_end, tests):
    original = sources.document(item, "made")
    passages = checked(original, item, {
        "regulation/1/2": ("come into force on 8 April 2025", f"cease to have effect on {written_end}"),
        **tests,
    })
    revised = sources.document(item, end)
    notes = [text(node) for node in revised.root.iter(LEG + "Commentary")]
    end_note = [note for note in notes if "expired" in note or "Regulations cease to have effect" in note]
    require(len(end_note) == 1 and "reg. 1(2)" in end_note[0], f"Missing cessation annotation at {item}")
    changes = effects(sources, item)
    starts = [row for row in changes["records"] if row["type"] == "coming into force"]
    endings = [row for row in changes["records"] if row["type"] in {"cease to have effect", "expired"}]
    require(len(endings) == 1 and len(starts) + 1 == len(changes["records"]) and
            all(row["affecting_act"] == item and row["affecting_label"] == "reg. 1(2)" for row in changes["records"]),
            f"The recorded effects differ for {item}")
    require(any(stage["day"] == end for stage in endings[0]["stages"])
            and all(any(stage["day"] == "2025-04-08" for stage in row["stages"]) for row in starts),
            f"The recorded dates differ from the original {item}")
    return {"original": reference(original), "expiry_edition": reference(revised), "passages": passages,
            "cessation": end, "cessation_annotation": end_note[0], "effects": changes}


def old_form(sources):
    original = sources.document(OLD_FORM, "made")
    p1s = list(original.root.find(f"./{LEG}Secondary/{LEG}Body").iter(LEG + "P1"))
    numbers = [int(node.findtext(LEG + "Pnumber")) for node in p1s]
    body = [text(node) for node in p1s]
    require(numbers == [1, 1, 2] and all(part in line for part, line in zip(
        ("1st September 1995", "Regulations 1944 shall be revoked",
         "by a local education authority under section 192(3)"), body, strict=True)),
        "The original numbered regulations differ")
    english = sources.document(ENGLISH_ORDER, "made")
    dated = sources.document(f"{ENGLISH_ORDER}/schedule/2/paragraph/2", AUDIT)
    welsh = sources.document(WELSH_ORDER, "made")
    substitution = "for “local education authority” substitute “local authority”"
    amendment = {"schedule/2/paragraph/2/2": (f"In regulation 3 {substitution}",)}
    original_words = checked(english, ENGLISH_ORDER, amendment)
    require(original_words == checked(dated, ENGLISH_ORDER, amendment), "The current amendment text differs")
    welsh_words = checked(welsh, WELSH_ORDER, {
        "schedule/1/paragraph/2/2": (f"In regulation 2 {substitution}",),
    })
    changes = effects(sources, OLD_FORM)
    recorded, = (r for r in changes["records"] if r["affecting_act"] == ENGLISH_ORDER and
                 r["affecting_label"] == "Sch. 2 para. 2(2)")
    require(recorded["affected_label"] == "reg. 3" and
            any(ref["path"] == f"{OLD_FORM}/regulation/3" and ref["attributes"].get("Missing") == "true"
                for ref in recorded["affected_refs"]), "The publisher no longer records the missing target")
    require(any(stage["day"] == "2010-05-05" for stage in recorded["stages"]), "The commencement date differs")
    _, anchors = official_evidence(sources, {english.url: english.digest}, AS_OF)
    making_day, _ = verified_making_day(anchors[ENGLISH_ORDER], AS_OF)
    require(str(making_day) == "2010-03-31", "The English order's making day differs")
    checked(english, ENGLISH_ORDER, {"article/1/1": ("thirty-fifth day after the day on which it is made",)})
    return {"original": reference(original), "numbered_regulations": numbers, "original_texts": body,
            "english_original": reference(english), "english_dated": reference(dated),
            "english_made": str(making_day), "english_amendment": original_words,
            "welsh_original": reference(welsh), "welsh_amendment": welsh_words, "effects": changes}


def currently_available(sources):
    provision_tests = {
        "section/436A/1": ("so far as it is possible to do so", "compulsory school age"),
        "section/436A/1/a": ("are not registered pupils at a school",),
        "section/436A/1/b": ("not receiving suitable education otherwise than at a school",),
        "section/437/1": ("shall serve a notice in writing on the parent",),
        "section/437/2": ("not be less than 15 days beginning with the day on which the notice is served",),
        "section/437/3/a": ("fails to satisfy the local authority",),
        "section/437/3/b": ("it is expedient that the child should attend school",),
        "section/437/3": ("order", "in such form as may be prescribed"),
        "section/437/4": ("continue in force for so long as the child is of compulsory school age",),
        "section/437/4/a": ("revoked by the authority",),
        "section/437/4/b": ("direction is made",),
    }
    chapter = sources.document(f"{EDUCATION}/part/VI/chapter/II", AUDIT)
    words = checked(chapter, EDUCATION, provision_tests)
    act = sources.document(SCHOOL_ACT, AUDIT)
    act_words = checked(act, SCHOOL_ACT, {
        "section/78/1/a": ("so far as it confers or relates to a power to make",),
        "section/78/1/a/i": ("regulations",),
        "section/78/3": ("in relation to Wales", "Welsh Ministers"),
        "section/78/3/b": ("sections 37 to 42 and Schedule 2",),
        "section/78/5": ("Secretary of State", "appoint"),
    })
    act_changes = effects(sources, SCHOOL_ACT)
    labels = re.compile(r"s\. (?:37|38|39|40|41|42)(?:\b|\()|Sch\. 2(?:\b|\.)")
    register_effects = [row for row in act_changes["records"] if labels.match(row["affected_label"])]
    require({row["affected_label"] for row in register_effects if row["affected_label"].startswith("s. ")} >=
            {f"s. {n}" for n in range(37, 43)} and all(
                row["affecting_act"] == SCHOOL_ACT and all(stage["result"] in {"datedQualifiedStage", "undatedProspective"}
                                                        for stage in row["stages"]) for row in register_effects),
            "The register or attendance replacement has different commencement evidence")
    return {"current_act": reference(chapter), "current_passages": words, "later_act": reference(act),
            "later_commencement": act_words, "later_effect_feed": act_changes["feed"],
            "later_effects_for_sections_37_to_42_and_schedule": register_effects}


def verify(sources):
    database = pilot(sources, DATABASE, "2026-04-08", "8 April 2026", {
        "regulation/1/3": ("apply in relation to Wales",),
        "regulation/3/1": ("must establish and operate a CME database",),
        "regulation/3/3/a": ("ordinarily resident",),
        "regulation/3/3/b": ("not a registered pupil",),
        "regulation/3/3/c": ("is not, or may not be, receiving a suitable education",),
        "regulation/4/1": ("functions under Part 4", "GMS contractor", "usually resident"),
        "regulation/4/2": ("paragraphs 1 to 3 of Schedule 2", "by 30 April 2025"),
        "regulation/5": ("may be, inaccurate or incomplete", "reasonable steps"),
        "regulation/6/a": ("within 28 days of the date that it became aware",),
        "regulation/6/b": ("after the child has left its area",),
        "regulation/7": ("does not know where the child has become ordinarily resident",),
        "regulation/8": ("has become a registered pupil",),
        "regulation/9": ("is receiving a suitable education",),
        "regulation/10": ("has died",),
        "regulation/11": ("ceases to be of compulsory school age",),
        "regulation/12/1": ("employed by, or acting on behalf of", "adding or reading"),
        "regulation/12/2/a": ("Part 6",),
        "regulation/12/2/b": ("section 175 of the Education Act 2002",),
        "regulation/12/2/c": ("Part 2", "2018 Act"),
        "schedule/1": ("Cardiff", "Carmarthenshire", "Gwynedd", "Anglesey", "Monmouthshire", "Powys", "Rhondda"),
        **{f"schedule/2/paragraph/{n}": (fragment,) for n, fragment in enumerate(
            ("former name", "including postcode", "date of birth", "all parents", "part of the education",
             "additional learning provision"), 1)},
    })
    schools = pilot(sources, INDEPENDENT, "2025-05-20", "20 May 2025", {
        "regulation/2": ("ordinarily resident", "section 158 of the Education Act 2002"),
        "regulation/3/2": ("must provide the relevant information held", "by 20 May 2025"),
        "regulation/3/3": ("specified in Schedule 2", "registered pupil"),
        "schedule/1": ("Cardiff", "Carmarthenshire", "Gwynedd", "Anglesey", "Monmouthshire", "Powys", "Rhondda"),
        "schedule/2/paragraph/1": ("former name",),
        "schedule/2/paragraph/2": ("including postcode",),
        "schedule/2/paragraph/3": ("date of birth",),
    })
    current = currently_available(sources)
    continuity = sources.document(f"{EDUCATION}/schedule/39/paragraph/1", AUDIT)
    continuity_words = checked(continuity, EDUCATION, {
        "schedule/39/paragraph/1/2": ("if in force or effective immediately before", "thereafter as if made or done"),
        "schedule/39/paragraph/1/6": ("instead of section 17(2) of the Interpretation Act 1978",),
        "schedule/39/paragraph/1/7": ("in so far as it is reproduced in this Act",),
    })
    start = sources.document(f"{EDUCATION}/section/583", "enacted")
    start_words = checked(start, EDUCATION, {"section/583/2": ("1st November 1996",)})
    earlier = sources.document("ukpga/1993/35/section/192", "enacted")
    earlier_words = checked(earlier, "ukpga/1993/35", {"section/192/3": ("in such form as may be prescribed",)})
    latest = sources.document(NEW_FORM, "made")
    later_passages = checked(latest, NEW_FORM, {
        "regulation/1/1": ("14 December 2026",),
        "regulation/1/2": ("apply in relation to Wales",),
        "regulation/2/1": ("prescribed as the form", "section 437(3)"),
        "regulation/3/2": ("the first regulation bearing the number 1",),
        "regulation/3/3": ("regulation bearing the number 2", "in England"),
    })
    insertions = [text(node) for node in latest.root.iter(LEG + "BlockAmendment")]
    require(any("These Regulations apply in relation to England." in words for words in insertions),
            "The new territorial limitation differs")
    footnotes = [text(node) for node in latest.root.iter(LEG + "Footnote")]
    require(any("contains two regulations bearing the number 1" in note for note in footnotes)
            and any("is the third regulation" in note for note in footnotes), "The numbering footnotes differ")
    old = old_form(sources)
    later_effects = [row for row in old["effects"]["records"] if row["affecting_act"] == NEW_FORM]
    require(len(later_effects) == 4 and all(any(stage["day"] == "2026-12-14" for stage in row["stages"])
                                           for row in later_effects) and not effects(sources, NEW_FORM)["records"],
            "The later commencement evidence for the forms differs")
    return {"audit_date": AUDIT, "database_pilot": database, "school_disclosure": schools,
            "current_routes": current, "former_enabling_act": reference(earlier), "former_power": earlier_words,
            "continuity": reference(continuity), "continuity_provisions": continuity_words,
            "consolidation_commencement": reference(start), "consolidation_date": start_words,
            "form_1995": old, "form_2026": reference(latest), "form_2026_passages": later_passages,
            "form_2026_numbering_notes": [note for note in footnotes if "number" in note],
            "form_2026_effects_searched": feed_for(sources, NEW_FORM)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    data = verify(sources)
    args.output.mkdir(parents=True, exist_ok=True)
    cases = args.output / "Cases.lean"
    if cases != OUTPUT / "Cases.lean":
        copyfile(OUTPUT / "Cases.lean", cases)
    proof = args.output / "Sources.lean"
    numbers = data["form_1995"]["numbered_regulations"]
    proof.write_text(f"""import UKLaw.Legislation.ChildrenMissingEducation

open Std.Time UKLaw.Legislation.ChildrenMissingEducation

def publishedNumbers : List Nat := {numbers}

example : publishedNumbers.count 1 = 2 ∧ publishedNumbers.count 2 = 1 ∧
    publishedNumbers.contains 3 = false ∧ publishedNumbers[2]? = some 2 := by decide +kernel

example : ({day_term(data["form_1995"]["english_made"])} : PlainDate).addDays 35 =
    {day_term("2010-05-05")} := by decide +kernel

example : schoolsCessation = {day_term(data["school_disclosure"]["cessation"])} ∧
    databaseCessation = {day_term(data["database_pilot"]["cessation"])} ∧
    attendanceFormChange = {day_term("2026-12-14")} := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.ChildrenMissingEducation"], check=True)
    for path in (cases, proof):
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
    data.update(model_sha256=digest(MODEL), lean_proofs={p.name: digest(p) for p in (cases, proof)})
    if args.expect:
        require(data == json.loads(args.expect.read_bytes()), "The education-rule replay differs")
    manifest_write(args.output / "sources.json", data)
    print("Verified the Welsh pilot dates and the attendance order transition.", flush=True)


if __name__ == "__main__":
    main()
