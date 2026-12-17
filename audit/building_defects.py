"""Replay the Building Safety Act, defective premises and contribution model sources."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .judgment_sources import verify_judgment_capture
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF, effect_evidence
from .primary_lifecycle import read_assent
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources
from .uksc_judgments import Publication

OUTPUT = Path("results/2026-12-11/primary-2022")
PUBLICATIONS = OUTPUT.parent / "supreme-court-judgments" / "publications.jsonl"
BSA = "ukpga/2022/30"
DPA = "ukpga/1972/35"
LIMITATION = "ukpga/1980/58"
CONTRIBUTION = "ukpga/1978/47"
BUILDING = "ukpga/1984/55"
MODEL = Path("UKLaw/Legislation/BuildingDefects.lean")


def compare_insertion(act, amending_id, receiving, section_id):
    source, = (node for node in act.root.iter() if node.get("id") == amending_id)
    insertion, = source.iter(LEG + "BlockAmendment")
    section, = (node for node in receiving.root.iter(LEG + "P1") if node.get("id") == section_id)
    passages = [text(node) for node in section.iter(LEG + "Text")]
    require(passages and passages == [text(node) for node in insertion.iter(LEG + "Text")],
            f"The inserted wording differs at {receiving.url} ({section_id})")
    return passages


def legislation(sources, capture):
    record = json.loads(capture.read_bytes())["acts"][BSA]
    original, revised = (pinned(sources, record[version]) for version in ("original", "dated"))
    official = {act: sources.document(act, str(AS_OF)) for act in (
        DPA, LIMITATION, CONTRIBUTION, f"{BUILDING}/section/38", f"{BUILDING}/section/134",
    )}
    conditions = {
        "section/134/2": ("work completed after the coming into force",),
        "section/135/2": ("the Limitation Act 1980",),
        "section/135/3": ("treated as always having been in force",),
        "section/135/4/a": ("before the day on which this section came into force",),
        "section/135/4/b": ("the period of 30 years", "expires in the initial period"),
        "section/135/5": ("must dismiss it in relation to any defendant", "breach of that defendant’s Convention rights"),
        "section/135/6": ("settled by agreement", "finally determined by a court or arbitration"),
        "section/135/7": ("period of one year beginning with the day",),
        "section/169/1": ("this Act extends to England and Wales only",),
        "section/170/3": ("the period of two months beginning with the day on which this Act is passed",),
        "section/170/3/b": ("section 134",),
        "section/170/3/c": ("section 135",),
    }
    terms = checked(original, BSA, conditions)
    require(terms == checked(revised, BSA, conditions), "The revised Building Safety Act wording differs")
    assent = read_assent(original)["day"]
    require(assent is not None and read_assent(revised)["day"] == assent, "Building Safety Act assent is unresolved")
    effects = effect_evidence(sources, record["effects"])
    starts = set()
    for section, clause in (("s. 134", "s. 170(3)(b)"), ("s. 135", "s. 170(3)(c)")):
        effect, = (row for row in effects if row["affected_label"] == section
                   and row["type"] == "coming into force" and row["affecting_label"] == clause)
        stage, = effect["stages"]
        require(effect["affecting_act"] == BSA and stage["qualification"] == "whole"
                and not (stage["prospective"] or stage["invalid_date"]), f"Unresolved date for {section}")
        starts.add(stage["day"])
    start, = starts
    insertions = {
        "DPA section 2A": compare_insertion(original, "section-134-1", official[DPA], "section-2A"),
        "Limitation Act section 4B": compare_insertion(original, "section-135-1", official[LIMITATION], "section-4B"),
    }
    require(insertions["DPA section 2A"] == compare_insertion(revised, "section-134-1", official[DPA], "section-2A")
            and insertions["Limitation Act section 4B"] == compare_insertion(revised, "section-135-1", official[LIMITATION], "section-4B"),
            "Current amendment text differs from the verified insertions")
    building_section = f"{BUILDING}/section/38"
    building_power = f"{BUILDING}/section/134"
    annotation = [text(node) for node in official[building_section].root.iter(LEG + "Commentary") if node.get("Type") == "I"]
    require(annotation == ["S. 38 in force at 1.12.1984 for specified purposes, see s. 134(1)(a)"],
            "Review the published Building Act section 38 commencement evidence")
    linked = {act: reference(source) for act, source in official.items()}
    for act, prefix in ((DPA, "section/1/"), (LIMITATION, "section/10/"), (CONTRIBUTION, "section/1/")):
        linked[act]["passages"] = {path: " ".join(blocks) for path, blocks in source_words(official[act], act).items()
                                   if path.startswith(prefix)}
        require(bool(linked[act]["passages"]), f"Missing operative wording at {act}")
    linked[building_section]["reported_commencement"] = annotation
    linked[building_power]["passages"] = checked(official[building_power], BUILDING, {
        "section/134/1": ("come into force on such day as the Secretary of State may by order appoint",),
        "section/134/1/a": ("31, 38", "except so far as they enable regulations to be made"),
        "section/134/1B": ("38, 44, 45",),
    })
    return {
        "assent": assent, "start": start, "BSA_sources": {k: record[k] for k in ("original", "dated", "effects")},
        "BSA_passages": terms, "insertions": insertions, "linked": linked,
    }


def judgments():
    pins = {
        "[2025] UKSC 21": ("21 May 2025", "URS Corporation Ltd (Appellant) v BDW Trading Ltd (Respondent)", (
            (35, "alter a person", "120"), (46, "to whose “order”", "159"),
            (78, "a payment in kind", "266"), (83, "the 30-year time limit", "287–294"),
        )),
        "[2021] UKSC 19": ("21 May 2021", "Matthew and others (Appellants) v Sedman and others (Respondents)", (
            (20, "a complete undivided day", "47"), (20, "a fraction of a day", "46"),
        )),
    }
    records = {citation: publication for publication in map(json.loads, PUBLICATIONS.read_text().splitlines())
               if publication["format"] == "pdf" for citation in publication["expected_uksc"] if citation in pins}
    require(records.keys() == pins.keys(), "The Supreme Court publication index lacks a reviewed judgment")
    result = []
    for citation, (day, title, passages) in pins.items():
        publication = records[citation]
        path = Publication(publication["url"], "pdf", tuple(publication["dockets"])).path(CACHE / "uksc-judgments")
        row = {"citation": citation, "printed_date": day, "title": title, "file": path.name,
               "url": publication["url"], "sha256": publication["sha256"],
               "pins": [{"page": page, "phrase": wording, "location": paragraph}
                        for page, wording, paragraph in passages]}
        verify_judgment_capture(row, path.parent)
        result.append(row)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "source-capture.json")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    readings = legislation(OfficialSources(CACHE / "official", offline=True), args.capture)
    judgments_used = judgments()
    anchor = args.output / "BuildingDefectDates.lean"
    anchor.write_text(
        "import UKLaw.Legislation.BuildingDefects\n\n"
        "open UKLaw.BuildingDefects Std.Time\n\n"
        f"example : buildingSafetyAssent = {day_term(readings['assent'])} ∧ "
        f"reformDay = {day_term(readings['start'])} := by decide +kernel\n", encoding="utf-8",
    )
    subprocess.run(["lake", "env", "lean", str(anchor)], check=True)
    witnesses = OUTPUT / "BuildingDefectCases.lean"
    subprocess.run(["lake", "env", "lean", str(witnesses)], check=True)
    output = {"as_of": str(AS_OF), **readings, "judgments": judgments_used,
              "model_sha256": digest(MODEL), "capture_sha256": digest(args.capture),
              "proofs": {path.name: digest(path) for path in (anchor, witnesses)}}
    require(args.expect is None or output == json.loads(args.expect.read_bytes()), "Building defect evidence replay differs")
    json_file(args.output / "building-defect-sources.json", output)
    print(f"Checked Building Safety Act dates, two inserted provisions and {len(judgments_used)} Supreme Court decisions")


if __name__ == "__main__":
    main()
