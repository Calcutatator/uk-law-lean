"""Verify source evidence for two event-dependent 2025 commencement rules."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF, effect_evidence, read_assent
from .primary_scope import printed_date
from .provision_assessment import publication
from .provision_commencement import day_term
from .provision_versions import TERRITORIES
from .recovered_appointments import provisions, require
from .sources import CACHE, LEG, OfficialSources

WELSH = "asc/2025/3"
LINKED = "ukpga/2023/55"
ORDER = "uksi/2026/169"
LOCAL = "ukla/2025/2"
WELSH_TARGET = "schedule/1/paragraph/22/2/a/i"
REGISTRY = "https://find-and-update.company-information.service.gov.uk/company/ZC000136"
REGISTER_FILE = WORK / "2025" / "general-cemetery-company.html"
OUTPUT = Path("results/2026-12-11/primary-2025")
MODEL = Path("UKLaw/Legislation/PrimaryCohortEvents.lean")
PLANNING = "ukpga/2025/34"
WELSH_LANGUAGE = "asc/2025/2"


def reference(capture):
    return {"url": capture.url, "sha256": capture.digest}


def comparable_wording(parts):
    return " ".join(parts).replace("’", "'").replace("“ ", "“").replace(" ”", "”")


def checked(capture, owner, tests):
    words = source_words(capture, owner)
    passages = {}
    for path, fragments in tests.items():
        value = plain(" ".join(words[path]).replace("\u200b", ""))
        require(all(fragment in value for fragment in fragments), f"The operative terms changed at {owner}/{path}")
        passages[path] = value
    return passages


def welsh_planning(sources, feed):
    act = sources.document(WELSH, "enacted")
    local = checked(act, WELSH, {
        "section/9/2": ("end of the period of two months beginning with the day", "receives Royal Assent"),
        "section/9/2/d": ("Schedule 1",),
        "section/9/3": ("is not in force at the end of the period mentioned in subsection (2)",
                        "paragraph 22(2)(a)(i) of Schedule 1 comes into force when paragraph 29(2)"),
        WELSH_TARGET: ("as amended by paragraph 29(2) of Schedule 8", "supplementary plan and"),
    })
    assent = date.fromisoformat(read_assent(act)["day"])
    year, month = divmod(assent.year * 12 + assent.month + 1, 12)
    base = date(year, month + 1, assent.day).isoformat()
    order = sources.document(ORDER, "made")
    require(LINKED in enabling_sources(order)[1], "The planning instrument cites a different enabling Act")
    authority = checked(order, ORDER, {
        "regulation/3": ("following provisions of the Act come into force",),
        "regulation/3/f": ("section 101", "in so far as it relates", "Schedule 8"),
        "regulation/3/f/xi": ("paragraphs 26 to 32",),
    })
    appointment, = printed_date(authority["regulation/3"])
    linked = sources.document(f"{LINKED}/schedule/8/paragraph/29", AS_OF.isoformat())
    replacement = checked(linked, LINKED, {
        "schedule/8/paragraph/29/2": ("local plan and any supplementary plan", "minerals and waste planning authority"),
    })
    notes = [plain(" ".join(e.itertext())) for e in linked.root.iter(LEG + "Commentary") if e.get("Type") == "I"]
    require(any("25.3.2026" in line and "2026/169" in line for line in notes), "The dated paragraph's publication note differs")
    require(base < appointment <= str(AS_OF), "The linked rule requires a different comparison")
    records = effect_evidence(sources, feed)
    candidates = [e for e in records if e["affected_label"] in {"Sch. 1 para. 22", "Sch. 1 para. 22(1)(2)(a)(ii)(b)-(e)(3)"}]
    whole, = (r for r in candidates if r["affected_label"] == "Sch. 1 para. 22")
    require(any(e["day"] == base and e["attributes"].get("Qualification") == "wholly in force" for e in whole["stages"]),
            "The publisher's whole-paragraph record changed")
    return {"assent": str(assent), "ordinary_day": base, "linked_day": appointment, "target_day": appointment,
            "act_xml": reference(act), "act_passages": local, "linked_xml": reference(linked), "linked_text": replacement,
            "commencement_order": reference(order), "appointment_passages": authority, "publication_notes": notes,
            "publisher_commencement_records": candidates, "publisher_sources": feed["pages"]}


def general_cemetery(sources, register):
    act = sources.document(LOCAL, "enacted")
    passages = checked(act, LOCAL, {
        "section/1/2": ("Subject to subsections (3) and (4)", "at the end of 28 days beginning with the day on which it is passed"),
        "section/1/3": ("Sections 5 and 6, Part 1 of Schedule 1 and Part 1 of Schedule 2", "except for the provision referred to in subsection (4)",
                        "the Company is registered as a company under Chapter 1 of Part 33 of the 2006 Act"),
        "section/1/4": ("the first byelaws under section 14 come into force",),
        "section/1/4/a": ("Part 1 of Schedule 2 in so far as it repeals section 56 of the 1832 Act",),
        "section/1/4/b": ("Part 2 of Schedule 2 in so far as it repeals sections 103 and 104 of the 1832 Act and sections 10 and 11 of the 1839 Act",),
        "section/15/2": ("do not have effect until they are confirmed by the Secretary of State",),
        "section/15/6": ("may fix the date on which any byelaw is to come into operation", "at the expiration of one month from the date of its confirmation"),
        "section/15/7/c": ("uploaded to the Company’s website",),
    })
    index = provisions(act)
    special = ("section/5", "section/6", "schedule/1/part/1", "schedule/2/part/1", "schedule/2/part/2")
    require(all(p in index.paths for p in special), "The Act's application groups changed")
    excluded = tuple(dict.fromkeys(p for root in special for p in (root, *index.parts.get(root, ()))))
    html = register.read_text(encoding="utf-8")
    company = re.search(r'<span [^>]+id="company-type-value">\s*([^<]+?)\s*</span>', html)
    require(company is not None and company[1] == "Unregistered company" and "GENERAL CEMETERY COMPANY" in html
            and '"/company/ZC000136"' in html, "The company status or identity changed")
    assent = date.fromisoformat(read_assent(act)["day"])
    return {"act_xml": reference(act), "act_passages": passages, "assent": str(assent),
            "ordinary_day": (assent + timedelta(days=28)).isoformat(), "ordinary_exclusions": list(excluded),
            "register": {"url": REGISTRY, "sha256": digest(register), "number": "ZC000136", "company_type": company[1]},
            "registration_day": None, "first_section_14_byelaws_day": None}


def planning_dates(sources, feed):
    original = sources.document(PLANNING, "enacted")
    revised = sources.document(f"{PLANNING}/section/118", str(AS_OF))
    clauses = {
        "section/118/1/z3": ("section 48(1), (4) and (5)", "period of two months beginning with the day on which this Act is passed"),
        "section/118/2/h": ("section 58(4) to (8)", "period of two months beginning with the day on which this Act is passed"),
    }
    original_text = checked(original, PLANNING, clauses)
    revised_text = checked(revised, PLANNING, clauses)
    require(original_text == revised_text, "The commencement sections differ between editions")
    assent = date.fromisoformat(read_assent(original)["day"])
    year, month = divmod(assent.year * 12 + assent.month + 1, 12)
    reviewed = date(year, month + 1, assent.day).isoformat()
    labels = {"s. 48(1)(4)(5)", "s. 58(4)-(8)"}
    differences = [row for row in effect_evidence(sources, feed) if row["affected_label"] in labels
                   and any(stage["day"] != reviewed for stage in row["stages"] if stage["day"])]
    require({r["affected_label"] for r in differences} == labels and len(differences) == len(labels),
            "The two Planning Act timing records require review")
    return {"act_xml": reference(original), "dated_commencement_xml": reference(revised), "assent": str(assent),
            "day": reviewed, "clauses": revised_text, "publisher_sources": feed["pages"], "differences": differences}


def learning_welsh(sources, feed):
    instrument = "wsi/2026/78"
    order = sources.document(instrument, "made")
    path = "section/28/1/b"
    require(WELSH_LANGUAGE in enabling_sources(order)[1], "The Welsh language instrument cites a different enabling Act")
    passage = checked(order, instrument, {"article/3": ("Section 28(1)(b)", "comes into force")})
    correct, = printed_date(passage["article/3"])
    edition = sources.document(WELSH_LANGUAGE, str(AS_OF))
    words = checked(edition, WELSH_LANGUAGE, {path: ("National Institute for Learning Welsh",)})
    variants = publication(edition, WELSH_LANGUAGE, dated=True)[f"{WELSH_LANGUAGE}/{path}"]
    require(len(variants) == 1 and correct > str(AS_OF), "The scope or start of the learning rule changed")
    readings = dict(zip(TERRITORIES, variants[0]["readings"], strict=True))
    notes = [plain(" ".join(node.itertext())) for node in edition.root.iter(LEG + "Commentary")
             if node.get("Type") == "I" and "S. 28" in plain(" ".join(node.itertext()))]
    require(readings["wales"] == "displayedWording" and not any("1.8.2027" in n for n in notes),
            "The future language provision's display has changed")
    records = [row for row in effect_evidence(sources, feed) if row["affected_label"] == "s. 28(1)(b)"]
    require(len(records) == 1 and any(s["day"] == correct for s in records[0]["stages"]),
            "The Welsh language appointment record changed")
    return {"dated_act_xml": reference(edition), "words": words, "commencement_order": reference(order), "appointment": passage,
            "day": correct, "display": readings, "notes": notes, "publisher_sources": feed["pages"], "publisher_record": records[0]}


def verify(output, capture, register):
    manifest = json.loads(capture.read_bytes())
    feeds = {i: manifest["acts"][i]["effects"] for i in (WELSH, PLANNING, WELSH_LANGUAGE)}
    require(all(feed["complete"] for feed in feeds.values()), "The findings require complete effect feeds")
    sources = OfficialSources(CACHE / "official", offline=True)
    welsh = welsh_planning(sources, feeds[WELSH])
    cemetery = general_cemetery(sources, register)
    planning = planning_dates(sources, feeds[PLANNING])
    language = learning_welsh(sources, feeds[WELSH_LANGUAGE])
    output.mkdir(exist_ok=True, parents=True)
    proof = output / "EventDates.lean"
    feed_days = sorted({s["day"] for e in planning["differences"] for s in e["stages"] if s["day"] != planning["day"]})
    feed_day, = feed_days
    proof.write_text(f"""import UKLaw.Legislation.PrimaryCohortEvents
import UKLaw.Interpretation.PrimaryCommencement

open Std.Time UKLaw.PrimaryCohortEvents
open UKLaw.Interpretation.PrimaryCommencement

example : WelshPlanning.amendmentDay {day_term(welsh['assent'])} (some {day_term(welsh['linked_day'])}) =
    .established {day_term(welsh['target_day'])} ∧
    WelshPlanning.amendmentDay {day_term(welsh['assent'])} (some {day_term(welsh['linked_day'])}) ≠
      .established {day_term(welsh['ordinary_day'])} ∧
    GeneralCemetery.commencementDay {day_term(cemetery['assent'])} {{}} .ordinary =
      .established {day_term(cemetery['ordinary_day'])} ∧
    GeneralCemetery.commencementDay {day_term(cemetery['assent'])} {{}} .registrationSection =
      .needsEvidence .legislativeIdentity ∧
    GeneralCemetery.commencementDay {day_term(cemetery['assent'])} {{}} .oldNuisanceOffencesRepeal =
      .needsEvidence .instrumentAuthority ∧
    readTiming .parliamentAct {day_term(planning['assent'])} .commencement (.monthsFromAssent 2) =
      .dated .commencement {day_term(planning['day'])} ∧
    readTiming .parliamentAct {day_term(planning['assent'])} .commencement (.monthsFromAssent 2) ≠
      .dated .commencement {day_term(feed_day)} ∧
    compare ({day_term(language['day'])} : PlainDate) {day_term(str(AS_OF))} = .gt := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return {"as_of": str(AS_OF), "general_cemetery": cemetery, "welsh_planning": welsh,
            "planning_and_infrastructure": planning, "welsh_language_and_education": language,
            "lean_model_sha256": digest(MODEL), "lean_proof_sha256": digest(proof)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=WORK / "2025" / "sources.json")
    parser.add_argument("--register", type=Path, default=REGISTER_FILE)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(args.output, args.capture, args.register)
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "Event commencement replay differs")
    json_file(args.output / "cohort-events.json", result)


if __name__ == "__main__":
    main()
