"""Check the absent references in asp/2010/18 s.1, the 2011 omission and the 2018 repeal."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .local_act_prints import download_pdf
from .primary_cohort import authority_passages
from .primary_cohort_sources import WORK, feed_for, manifest_write
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require, text
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources

MODULE = "UKLaw.Legislation.AlcoholExpiry2010"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
OUTPUT = Path("results/2026-12-11/primary-2010/alcohol-expiry")
PRINTS = WORK / "2010/alcohol-expiry"
ACT, FIRST = "asp/2010/18", "ssi/2011/149"
REPEAL, PRIOR, FULL = "asp/2012/4", "ssi/2017/402", "ssi/2018/88"
PRINT = f"{TNA}/{ACT}/pdfs/asp_20100018_en.pdf"
NOTES = {ACT: f"{TNA}/{ACT}/pdfs/aspen_20100018_en.pdf", REPEAL: f"{TNA}/{REPEAL}/pdfs/aspen_20120004_en.pdf"}
XHTML = "{http://www.w3.org/1999/xhtml}"


def page(sources, url, number):
    path = PRINTS / url.split("/")[-1]
    if not sources.offline:
        download_pdf(url, path, sources)
    sources.used[url] = digest(path)
    raw = subprocess.check_output(["pdftotext", "-layout", "-f", str(number), "-l", str(number), str(path), "-"],
                                  text=True, timeout=30)
    return " ".join(raw.split())


def check_original(heading, clauses, printed):
    require(heading == "Section: duration of amendments", "Changed heading")
    require("amendments made by section expire at the end of the 6 year period, unless an order is made "
            "under subsection (2)." in clauses["section/1/1"], "Check amending reference")
    require("after the end of the 5 year period but before the end of the 6 year period" in clauses["section/1/2"]
            and "continue in effect despite subsection (1)" in clauses["section/1/2"]
            and "in consequence of the expiry" in clauses["section/1/3"]
            and "under subsection (2) or (3)" in clauses["section/1/4"]
            and "laid before and approved by resolution of the Scottish Parliament" in clauses["section/1/4"],
            "Check continuation and approval")
    require("beginning with the day on which section comes fully into force" in clauses["section/1/5"]
            and "6 years beginning with that day" in clauses["section/1/5"], "Check clock reference")
    body = " ".join(f"({i}) {clauses[f'section/1/{i}']}" for i in range(1, 6))
    require(f"1 {heading} {body} 2 Minimum price of packages" in printed, "Print and XML differ")


def original(sources):
    doc = sources.document(ACT, "enacted")
    require(PRINT in {n.get("href", "").replace("http:", "https:", 1) for n in doc.root.iter(ATOM + "link")},
            "Check original print link")
    heading, = [text(group.find(LEG + "Title")) for group in doc.root.iter(LEG + "P1group")
                if any(p.get("id") == "section-1" for p in group.findall(LEG + "P1"))]
    words = authority_passages(doc, ACT)[0]
    clauses = {k: v for k, v in words.items() if k.startswith("section/1/")}
    require(len(clauses) == 5, "Check section 1 structure")
    check_original(heading, clauses, page(sources, PRINT, 3))
    require(words["section/18/1"] == "The provisions of this Act, except this section and section 17, "
            "come into force on such day as the Scottish Ministers may by order made by statutory instrument appoint."
            and "different purposes" in words["section/18/2/a"], "Review delegated commencement")
    for item, number, paragraph in [(ACT, 1, "4. This section"), (REPEAL, 7, "22. Section 1 of the Alcohol etc.")]:
        note = page(sources, NOTES[item], number)
        require(paragraph in note and "has no practical effect as it makes provision for the expiry of "
                "amendments made by a section that is not contained in the Act." in note,
                "Check official explanation for " + item)
    return {"assent": read_assent(doc)["day"], "heading": heading, "passages": clauses, "print_pdf_page": 3,
            "print_matches_xml_after_space_normalisation": True, "amending_section": None, "clock_section": None,
            "explanations": {ACT: {"pdf_page": 1, "paragraph": 4}, REPEAL: {"pdf_page": 7, "paragraph": 22}}}


def effects(sources, item):
    feed = feed_for(sources, item)
    require(feed["complete"], "Incomplete changes search for " + item)
    rows = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
    require(len(rows) == feed["total_reported"] and all(r["affected_act"] == item for r in rows),
            "Check count and subject for " + item)
    return rows


def check_schedule(rows):
    expected = [str(n) for n in range(2, 11)] + [f"11({n})" for n in range(1, 8)] + [str(n) for n in range(12, 17)]
    require([r["provision"] for r in rows] == expected, "Review appointment subjects")
    require([r["provision"] for r in rows if r["purpose"]] == ["9", "11(2)", "11(3)", "11(4)"],
            "Review purpose restrictions")
    require(all(r["day"] == ("2012-04-01" if r["provision"] == "12" else "2011-10-01") for r in rows),
            "Review appointment dates")


def first_order(sources, changes):
    doc = sources.document(FIRST, "made")
    preamble, acts = enabling_sources(doc)
    clauses = source_words(doc, FIRST)
    require(acts == [ACT] and "section18(1) and (2)" in preamble.replace("section ", "section")
            and "specified in column 1" in clauses["article/2/1"][0]
            and "date specified in column 3" in clauses["article/2/1"][0]
            and "only comes into force for that purpose" in clauses["article/2/2"][0], "Check schedule authority")
    body, = doc.root.iter(XHTML + "tbody")
    rows = []
    for tr in body:
        clause, _, when, purpose = map(text, tr)
        day, = printed_date(when)
        rows.append({"provision": clause.removeprefix("Section "), "day": day, "purpose": purpose})
    check_schedule(rows)
    note, = [text(n) for n in doc.root.iter(LEG + "ExplanatoryNotes")]
    require("Section 1 of the Act is not being commenced as it has no practical effect." in note,
            "Check explanatory note")
    appointments = [r for r in changes if r["type"] == "coming into force"]
    expected = {ACT + "/section/" + row["provision"].split("(")[0]: row["day"] for row in rows}
    require(len(appointments) == len(expected) and all(
        r["affecting_act"] == FIRST and [p["path"] for p in r["affecting_refs"]] ==
        [FIRST + "/article/2", FIRST + "/schedule"] for r in appointments)
        and {r["affected_path"]: r["stages"][0]["day"] for r in appointments} == expected,
        "Check indexed appointments")
    return {"schedule": rows, "indexed_section_starts": len(appointments), "section_one_appointment_found": False}


def appointment(sources, item):
    doc = sources.document(item, "made")
    preamble, acts = enabling_sources(doc)
    require(acts == [REPEAL] and "section 5 of the Alcohol (Minimum Pricing) (Scotland) Act 2012" in preamble,
            "Check 2012 Act power")
    words = source_words(doc, item)
    made, = [node.get("Date") for node in doc.root.iter(META + "Made")]
    day, = printed_date(words["article/1"][0])
    article, = words["article/2"]
    require(set(words) == {"article/1", "article/2"} and made <= day and printed_date(article) == (day,),
            "Check order dates or savings")
    if item == PRIOR:
        require("coming into force of section 1 (minimum price of alcohol)" in article
                and "enabling the Scottish Ministers to make orders" in article, "Review limited 2017 appointment")
    else:
        require("coming into force of the Alcohol (Minimum Pricing) (Scotland) Act 2012, "
                "so far as not already in force" in article, "Review 2018 scope")
    return day


def check_repeal(row, commencement, day):
    require((row["affected_path"], row["type"], row["affecting_path"]) ==
            (ACT + "/section/1", "repealed", REPEAL + "/section/4") and not row["savings"]
            and [r["path"] for r in row["commencement_authority_refs"]] == [REPEAL + "/section/5/2"],
            "Review repeal identity or savings")
    pending, applied = row["stages"]
    require(pending["prospective"] and not pending["day"] and
            [r["path"] for r in applied["commencing_refs"]] == [FULL + "/article/2"], "Check repeal stages")
    require(commencement["type"] == "coming into force" and
            commencement["affected_path"] == REPEAL + "/section/4" and
            commencement["affecting_path"] == FULL + "/article/2" and not commencement["savings"],
            "Check section 4 commencement")
    stage, = commencement["stages"]
    for s in (applied, stage):
        require(s["day"] == day and s["qualification"] == "whole" and s["result"] == "recordedWholeByDay"
                and not (s["additional_scope"] or s["commencing_savings"]), "Review repeal qualifications")


def repeal(sources, changes, later):
    doc = sources.document(REPEAL, "enacted")
    words = authority_passages(doc, REPEAL)[0]
    require(words["section/4"] == "Section 1 of the Alcohol etc. (Scotland) Act 2010 is repealed."
            and words["section/5/1"] == "This section and section 6 come into force on the day of Royal Assent."
            and words["section/5/2"] == "The other provisions of this Act come into force on such day "
            "as the Scottish Ministers may by order appoint.", "Check repeal and delegated commencement")
    prior, day = (appointment(sources, item) for item in (PRIOR, FULL))
    row, = [r for r in changes if r["affected_path"] == ACT + "/section/1"]
    commencement, = [r for r in later if r["affected_path"] == REPEAL + "/section/4"]
    check_repeal(row, commencement, day)
    return {"assent": read_assent(doc)["day"], "prior_limited_section_1": prior, "effective": day,
            "repeal_effect": row["id"], "commencement_effect": commencement["id"]}


def display(sources, day, effect):
    doc = sources.document(ACT, day)
    section, = [p for p in doc.root.iter(LEG + "P1") if p.get("id") == "section-1"]
    refs = [n.get("Ref") for n in section.iter(LEG + "CommentaryRef")]
    note, = [text(n) for n in doc.root.iter(LEG + "Commentary") if n.get("id") == effect]
    require(refs == [effect] and re.fullmatch(r"1[. ]+", text(section)) and
            "S. 1 repealed (1.5.2018)" in note and "S.S.I. 2018/88, art. 2" in note, "Review ellipsis or citation")
    return {"only_ellipsis": True, "commentary": note}


def evidence(sources):
    counts = {item: effects(sources, item) for item in (ACT, REPEAL, FIRST, PRIOR, FULL)}
    require({item: len(rows) for item, rows in counts.items()} == {ACT: 20, REPEAL: 5, FIRST: 0, PRIOR: 0, FULL: 0},
            "Review effects against Acts or orders")
    facts = original(sources)
    order = first_order(sources, counts[ACT])
    repeal_data = repeal(sources, counts[ACT], counts[REPEAL])
    display_data = {day: display(sources, day, repeal_data["repeal_effect"]) for day in ("2011-10-01", str(AS_OF))}
    return {"through": str(AS_OF), "original": facts, "order_2011": order, "repeal": repeal_data,
            "display": display_data, "indexed_effect_counts": {k: len(v) for k, v in counts.items()},
            "source_hashes": dict(sorted(sources.used.items()))}


def proof_source(result):
    original_data, order, end = result["original"], result["order_2011"], result["repeal"]
    require(original_data["amending_section"] is None and original_data["clock_section"] is None
            and not order["section_one_appointment_found"], "Review missing targets or appointment")
    check_schedule(order["schedule"])
    numbers = [int(r["provision"].split("(")[0]) for r in order["schedule"]]
    repeal_day = date.fromisoformat(end["effective"])
    tests = [
        "printed.amending = none", "printed.clock = none", "periods printed fictitious = none",
        f"listed = {numbers}", "listed.contains 1 = false",
        "assent = " + day_term(original_data["assent"]),
        "ScottishMinimumPrice2012.assent = " + day_term(end["assent"]),
        "ScottishMinimumPrice2012.orderPowers = " + day_term(end["prior_limited_section_1"]),
        "ScottishMinimumPrice2012.full = " + day_term(end["effective"]),
        "ScottishMinimumPrice2012.through = " + day_term(result["through"]),
        "history (assent.addDays (-1)) = .beforeAssent",
        "history assent = .noAppointmentFound",
        "history " + day_term(order["schedule"][0]["day"]) + " = .noAppointmentFound",
        "history ScottishMinimumPrice2012.assent = .noAppointmentFound",
        "history ScottishMinimumPrice2012.orderPowers = .noAppointmentFound",
        "history " + day_term(str(repeal_day - timedelta(days=1))) + " = .noAppointmentFound",
        "history " + day_term(end["effective"]) + " = .repealed",
        "history " + day_term(result["through"]) + " = .repealed",
        "history (ScottishMinimumPrice2012.through.addDays 1) = .outsideReview",
        "expiry printed fictitious [] true closeDay = .noIdentifiableExpiry",
        "periods hypothetical (fun _ => none) = none",
        "periods hypothetical fictitious = some ⟨99, five, closeDay⟩",
        "decideExpiry [] true (closeDay.addDays (-1)) = .periodOpen",
        "decideExpiry [] true closeDay = .expired 99", "decideExpiry [] false closeDay = .unresolved",
        "decideExpiry [approved five] true closeDay = .expired 99",
        "decideExpiry [approved (five.addDays 1)] true closeDay = .continued",
        "decideExpiry [approved closeDay] true closeDay = .continued",
        "decideExpiry [approved (closeDay.addDays 1)] true closeDay = .expired 99",
        "decideExpiry [{approved closeDay with draftLaid := .ruledOut}] true closeDay = .expired 99",
        "decideExpiry [{approved closeDay with draftApproved := .unverified}] true closeDay = .unresolved",
        "decideExpiry [{approved closeDay with purpose := .consequential}] true closeDay = .expired 99"]
    code = f"import {MODULE}\n\nopen UKLaw.Legislation {MODULE}\n\nnamespace UKLaw.CheckedAlcoholExpiry2010\n"
    code += """
-- Synthetic controls for an imaginary section 99 commencing in full on 1 June 2013.
def hypothetical : References := ⟨some 99, some 99⟩
def fictitious (n : Nat) : Option Std.Time.PlainDate :=
  if n == 99 then some ⟨2013,6,1,by decide⟩ else none
def five : Std.Time.PlainDate := ⟨2018,5,31,by decide⟩
def closeDay : Std.Time.PlainDate := ⟨2019,5,31,by decide⟩
def approved (day : Std.Time.PlainDate) : Order :=
  ⟨.continuation, day, .established, .established, .established⟩
def decideExpiry := expiry hypothetical fictitious

"""
    for i, test in enumerate(tests, 1):
        code += f"theorem check{i:03} : {test} := by decide +kernel\n"
    return code + "\nend UKLaw.CheckedAlcoholExpiry2010\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    result = evidence(OfficialSources(CACHE / "official", offline=not args.download))
    capture = OUTPUT / "capture.json"
    require(json.loads(capture.read_bytes()) == result["source_hashes"], "Changed source captures")
    result["capture_sha256"] = digest(capture)
    paths = [MODEL, Path("UKLaw/Legislation/ScottishMinimumPrice2012.lean"), Path("UKLaw/Core.lean"),
             Path("UKLaw/Interpretation/Periods.lean")]
    paths.extend(Path("audit") / f"{name}.py" for name in (
        "alcohol_expiry_2010", "commencement_catalogue", "primary_cohort", "primary_scope",
        "primary_cohort_sources", "primary_commencement", "collect_effects", "recovered_appointments",
        "provision_assessment", "provision_commencement", "local_act_prints", "bulk_inputs", "sources"))
    result["model_and_parser_hashes"] = {str(path): digest(path) for path in paths}
    code, checks = proof_source(result)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(proof)], check=True)
        result["proof_sha256"], result["checks"] = digest(proof), checks
        manifest_write(draft / "sources.json", result)
        require(args.expect is None or (draft / "sources.json").read_bytes() == args.expect.read_bytes(),
                "Alcohol expiry replay differs")
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{checks} kernel checks, {len(result['source_hashes'])} captures, repeal {result['repeal']['effective']}.")


if __name__ == "__main__":
    main()
