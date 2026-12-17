"""Separate first-start review for the four historical Schedule 8 paragraph 13 conflicts."""

import argparse
import gzip
import json
import subprocess
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import crime_appointments_2013 as crime
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import WORK, feed_for, manifest_write
from .primary_commencement import AS_OF, effect_evidence
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, OfficialSources, xml_url

ACT = crime.ACT
TARGET = "schedule/8/paragraph/13"
PATH = f"{ACT}/{TARGET}"
TERRITORIES = ("england", "wales", "scotland", "northernIreland")
FIRST, INTERIM, SECOND = "2013-05-08", "2013-05-27", "2013-10-07"
EARLY, LATE, NI = "uksi/2013/1042", "uksi/2013/1682", "uksi/2013/2326"
ROOT = Path("results/2026-12-11")
PREVIOUS = ROOT / "primary-span-conflicts/coverage.json"
ANNUAL = ROOT / "primary-2013/provision-assessment"
OUTPUT = ROOT / "primary-2013/courts-repetition"
MODULE = "UKLaw.Legislation.CourtsRepetition2013"
MODEL = Path("UKLaw/Legislation/CourtsRepetition2013.lean")
INPUTS = {
    PREVIOUS: "3481e3143a6c53e0147298ec73b6392f1eaa17e89fba61957bd70036f5b4838b",
    ANNUAL / "sources.json": "f590ca61d9716d81cc7215c444775032cf8713d42b37773c491a6fd887a00a54",
    ANNUAL / "coverage.json": "22f5caa131873bdb30127da1fef6bfb17848d8e794e560babf49dfddceadb5b9",
    ANNUAL / "lifecycle.jsonl.gz": "8a1ba806df830c4ea29fd41fd8eb1d18304512f63f3798c610d1d5a537614f0d",
}
EDITIONS = {
    "enacted": "cbc2e3aa92cea8660c45f921f7add3ffa9c8083af2b4000dca1a6c59405d2643",
    FIRST: "91b8dbe1e4c056d0ebc683e005a732f35eef1b9dc6ac0ad676b368fe4ba3b326",
    INTERIM: "8d5db359b0b30390fe7b96c96ca294e9e081768371aa89c3abed06a52190d2f0",
    SECOND: "e0312a9d37595f5cf8faf31a0605117026a669a7860229680e742fd3c5006632",
    "2026-12-11": "1ed007d4e22edc4554b3000b5ebeb0c7c6614a1088a436d180e21ccb9fffcf70",
}
MADE = {
    EARLY: ("2013-05-01", "6e6f89677bd26266a91661ae3d61805d173e42953b62e0343e5c2641d53f9142"),
    LATE: ("2013-07-04", "c2246911ad06e2309aca93123e609e9031d36dad7d1fb96f5728e8d3072698fc"),
    NI: ("2013-09-11", "1433ffc4d877dd934c74837c706bde03c1fa7ed6d9b675b67ecc9b91faacc491"),
}
EARLIER_LIST = [1, 2, 3, 4, 5, 13]
LATER_LIST = [*range(6, 11), *range(12, 101), *range(104, 191)]
MAY_ENTRY = ["Schedule 8, paragraphs 1 to 5 and 13", "8th May 2013", "2013/1042"]
ALREADY = "except for paragraph 11 of Schedule 8 and those provisions that are already in force."


def read(path):
    return json.loads(path.read_bytes())


def original_orders(sources):
    result = {}
    for item, (made, pin) in MADE.items():
        doc = sources.document(item, "made")
        preamble, acts = enabling_sources(doc)
        expected = "paragraphs 2 and 3 of Schedule 24" if item == NI else "sections 60 and 61(2)"
        require(doc.url == xml_url(item, "made") and doc.digest == pin and acts == [ACT]
                and expected in preamble and "Secretary of State" in preamble
                and [n.get("Date") for n in doc.root.iter(META + "Made")] == [made]
                == [n.get("Date") for n in doc.root.iter(LEG + "DateSigned")]
                and [printed_date(text(e)) for e in doc.root.iter(LEG + "MadeDate")] == [(made,)],
                "Check order identity and maker")
        result[item] = {p: " ".join(v) for p, v in source_words(doc, item).items()}
    a, b = result[EARLY], result[LATE]
    require(MADE[EARLY][0] < FIRST < MADE[LATE][0] < SECOND and printed_date(a["article/2"]) == (FIRST,)
            and printed_date(b["article/3"]) == (SECOND,) and printed_date(a["article/3"]) == (INTERIM,)
            and a["article/2/g"] == "section 15(3) for the purposes of sub-paragraph (n) of this article;"
            and b["article/3/u"] == "section 15(3) for the purposes of sub-paragraph (v) of this article; and"
            and a["article/2/n"] == crime.PRINTS[1042][2] and b["article/3/v"] == crime.PRINTS[1682][2]
            and a["article/3/a"] == "section 1(1) and (2);" and b["article/3/a"] == "section 1(3) to (11);"
            and "section 1(12) for the purposes" in a["article/3/b"]
            and "to the extent not already in force" in b["article/3/b"], "Review the appointed days and scope")
    return result


def territorial_review(w, ni, sources):
    require("extends to England and Wales, Scotland and Northern Ireland" in w["section/61/12"]
            and "Schedule 24" in w["section/61/18"] and "Schedule 25" in w["section/61/19"]
            and not any("Schedule 8" in v for p, v in w.items()
                        if p.startswith(("section/61/13/", "schedule/25/")))
            and w["schedule/24/paragraph/1/1"] == "The relevant NCA provisions do not extend to Northern Ireland."
            and w["schedule/24/paragraph/9"].endswith(
                "Schedule 8 the provisions of Part 2 and Part 3 so far as they relate to transferred matters"),
            "Review the extent of Part 1 of Schedule 8")
    require(printed_date(ni["article/1"]) == (SECOND,)
            and "relevant NCA provisions that are contained in Schedule 8" in ni["article/3/1"]
            and "last entry in the table in paragraph 9 of Schedule 24" in ni["article/3/2"]
            and "is repealed" in ni["article/3/2"], "Review the Northern Ireland order")
    control = feed_for(sources, NI)
    require(control["complete"] and control["unique_entries"] == 7, "Check later Northern Ireland changes")
    later = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, control)]
    require(sorted((r["affected_label"], r["type"], r["affecting_act"], t["day"]) for r in later
                   if r["affecting_act"] != NI for t in r["stages"]) == [
                       (f"art. {n}", "revoked", "uksi/2015/798", "2015-03-20") for n in (4, 5)],
            "Check later changes to the Northern Ireland instrument")
    return {"schedule_8_part": 1, "schedule_24_original_reserved_parts": [2, 3],
            "northern_ireland_order": NI, "effective": SECOND, "control": control}


def edition_review(doc, day, expected):
    require(doc.digest == EDITIONS[day] and doc.url == xml_url(ACT, day), "Review selected edition")
    require(source_words(doc, ACT)[TARGET] == expected, "Review the interpretation paragraph")
    parents = {child: node for node in doc.root.iter() for child in node}
    n, = [node for node in doc.root.iter(LEG + "P1") if node.get("id") == "schedule-8-paragraph-13"]
    started = n.get("RestrictStartDate")
    route = []
    while n in parents:
        route.append(n.get("id"))
        if day != "enacted":
            require(n.get("RestrictStartDate", "") <= day < n.get("RestrictEndDate", "9999")
                    and not n.get("Status") and n.get("RestrictExtent") in (None, "E+W+S+N.I."),
                    "Check suppression, time or territory at paragraph 13")
        if n.get("id") == "schedule-8" and day in (FIRST, INTERIM, SECOND):
            require(n.get("RestrictExtent") == "E+W+S+N.I.", "Review the historical extent")
        n = parents[n]
    require("schedule-8-part-1" in route and "schedule-8" in route, "Wrong Schedule or Part")
    if day == "enacted":
        return None
    notes = [text(e) for e in doc.root.iter(LEG + "Commentary") if text(e).startswith("Sch. 8 para. 13 in force")]
    require(started == FIRST and notes == ["Sch. 8 para. 13 in force at 8.5.2013 by S.I. 2013/1042, art. 2(n)"],
            "Review the published date")
    return {"paragraph_version_start": started, "annotation": notes[0]}


def notes(sources, orders):
    doc = sources.document(LATE, "made")
    note = text(next(doc.root.iter(LEG + "ExplanatoryNotes")))
    table = [[text(y) for y in x if y.tag.endswith("td")] for x in doc.root.iter() if x.tag.endswith("}tr")]
    pdf = WORK / "2013/crime/uksi_20131682_en.pdf"
    pages = [plain(p) for p in subprocess.check_output(["pdftotext", "-layout", str(pdf), "-"], text=True).split("\f")]
    require(ALREADY in note and "This note is not part of the Order" in note and MAY_ENTRY in table
            and digest(pdf) == crime.PRINTS[1682][0] and ALREADY in pages[3] and " ".join(MAY_ENTRY) in pages[3]
            and "Section 15(3) (partially) 8th May 2013 2013/1042" in pages[3], "Review page 4 and its table")
    # Later non-operative tables are inconsistent. Inventory the lists without treating a note as legislation.
    presentations = {}
    for order in orders:
        item = order["item"]
        if item in (EARLY, LATE):
            continue
        made = sources.document(item, "made")
        require(order["order_xml"]["sha256"] == made.digest, "Review later order identity")
        values = " ".join(text(x) for x in made.root.iter() if x.tag.endswith("}tr"))
        broad = "Schedule 8, paragraphs 6 to 10, 12 to 100 and 104 to 190" in values.replace("and104", "and 104")
        split = "Schedule 8, paragraphs 6 to 10, 12, 14 to 100 and 104 to 190" in values
        require(broad != split and MAY_ENTRY[0] in values, f"Review table in {item}")
        presentations[item] = "split" if split else "literal"
    require(len(presentations) == 20 and {k for k, v in presentations.items() if v == "split"} ==
            {"uksi/2017/4", "uksi/2017/236"}, "Review later notes")
    return {"item": LATE, "print_page": 4, "already_in_force": ALREADY,
            "earlier_table": MAY_ENTRY, "later_tables": presentations}


def map_decisions(conflicts, rows, rules):
    selected = [r for r in conflicts if r["reviewed_start"] == "unresolved"]
    require(len(rows) == len(selected) == 4 and [r["territory"] for r in selected] == list(TERRITORIES)
            and selected == [dict(r, reviewed_start="unresolved") for r in rows], "Unexpected conflict ledger")
    result = []
    for r in selected:
        require(r["act"] == ACT and r["path"] == PATH and r["whole_days"] == [FIRST, SECOND]
                and r["extent_reading"] == "insidePublishedExtent" and r["start"] == ["conflictingWholeDates"]
                and r["remainder_days"] == [] and r["reported_later_effects"], "Check the four historical rows")
        matched = [rules[i] for i in r["primary_authority_indexes"]]
        expected = [(EARLY, "2", FIRST, EARLIER_LIST), (EARLY, "2/n", FIRST, EARLIER_LIST),
                    (LATE, "3", SECOND, LATER_LIST), (LATE, "3/v", SECOND, LATER_LIST)]
        for rule, (item, limb, day, numbers) in zip(matched, expected, strict=True):
            require(rule["source"] == xml_url(item, "made") and rule["basis"] == "appointmentWithOrderChangesChecked"
                    and rule["authority"] == {"clause": f"{item}/article/{limb}", "day": day, "quality": "whole",
                        "included": [f"{ACT}/schedule/8/paragraph/{n}" for n in numbers],
                        "excluded": [], "territories": None}, "Appointment scope or alias changed")
        result.append(dict(r, first_start=FIRST))
    return result


def proof(result):
    tests = [f"may = {day_term(FIRST)}", f"october = {day_term(SECOND)}",
             f"(List.range 191).filter earlier = {result['may_list']}",
             f"(List.range 191).filter later = {result['october_list']}",
             f"(List.range 191).filter laterDistinct = {result['published_october_list']}",
             "initial 11 = none", "initial 12 = some october", "initial 13 = some may", "initial 14 = some october",
             "reserved .northernIreland 2 true = true", "reserved .northernIreland 3 true = true",
             "reserved .northernIreland 3 false = false"]
    for row in result["decisions"]:
        for transferred in ("false", "true"):
            tests.append(f"paragraph13 .{row['territory']} {transferred} = some {day_term(row['first_start'])}")
    code = f"import {MODULE}\nopen {MODULE}\n\n"
    return code + "".join(f"example : {t} := by decide +kernel\n" for t in tests), len(tests)


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    require(all(pin == digest(path) for path, pin in INPUTS.items()), "Review prior evidence")
    previous = read(PREVIOUS)
    capture = read(ANNUAL / "sources.json")
    receipt = read(ANNUAL / "coverage.json")
    act, = (r for r in receipt["acts"] if r["act"] == ACT)
    with gzip.open(ANNUAL / "lifecycle.jsonl.gz") as file:
        ledger = [json.loads(line) for line in file if b"conflictingWhole" in line]
    decisions = map_decisions(previous["conflicts"], ledger, act["direct_authorities"])
    made = original_orders(sources)
    doc = sources.document(ACT, "enacted")
    words = source_words(doc, ACT)
    w = {k: " ".join(v) for k, v in words.items()}
    require("Secretary of State may by order appoint" in w["section/61/2"]
            and "different days may be appointed for different purposes" in w["section/61/2"]
            and "Schedule 8" in w["section/15/3"] and "has effect" in w["section/15/3"]
            and "time when section 1 comes into force" in w[TARGET] and "SOCA" in w["schedule/8/paragraph/2/1/a/i"]
            and "NPIA" in w["schedule/8/paragraph/2/1/b"], "Review the power and definitions")
    editions = {d: edition_review(sources.document(ACT, d), d, words[TARGET]) for d in EDITIONS}
    controls = {}
    for item in (EARLY, LATE):
        order, = [o for o in act["orders"] if o["item"] == item]
        control = feed_for(sources, item)
        require(control["complete"] and control["pages"] and control["unique_entries"] == 0
                and control == order["order_change_feed"] and order["later_order_effects"] == []
                and order["parent"] == ACT and order["made"] == MADE[item][0]
                and order["appointment_edition"]["sha256"] == MADE[item][1], "Changes to a commencement order")
        controls[item] = control
    feed = capture["acts"][ACT]["effects"]
    require(feed["complete"] and feed == feed_for(sources, ACT), "Review parent effect coverage")
    starts = effect_evidence(sources, feed)
    reviewed = crime.compare(sources, capture, sources.document(ACT, str(AS_OF)), act["orders"], starts)
    require(reviewed == act["review"]["repeated_appointments"] and reviewed["overlap"] == [13],
            "Earlier review could not be reproduced")
    reported = sorted(int(r["affected_label"].split()[-1]) for r in starts
                      if r["affecting_act"] == LATE and r["affecting_label"] == "art. 3(v)")
    require(reported == [n for n in LATER_LIST if n != 13], "Wrong October publication set")
    effects = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
    matches = {(r["affected_label"], r["type"], r["affecting_act"], r["affecting_label"], t["day"], t["qualification"])
               for r in effects if r["affected_label"] in ("Sch. 8", "Sch. 8 para. 13", "s. 15(3)") for t in r["stages"]}
    require(matches == {
        ("Sch. 8", "modified", NI, "art. 3-5", SECOND, "whole"),
        ("Sch. 8 para. 13", "coming into force", EARLY, "art. 2(n)", FIRST, "whole"),
        ("s. 15(3)", "coming into force", EARLY, "art. 2(g)", FIRST, "qualified"),
        ("s. 15(3)", "coming into force", EARLY, "art. 3(h)", INTERIM, "qualified"),
        ("s. 15(3)", "coming into force", LATE, "art. 3(u)", SECOND, "qualified"),
    }, "Review effects on paragraph 13 or the introducing section")
    result = {
        "as_of": str(AS_OF), "path": PATH, "decisions": decisions,
        "inputs": {str(k): v for k, v in INPUTS.items()},
        "models": {str(p): digest(p) for p in (MODEL, Path("UKLaw/Core.lean"), Path("audit/courts_repetition_2013.py"),
                   Path("audit/crime_appointments_2013.py"), Path("audit/provision_commencement.py"))},
        "editions": editions, "powers_and_scope": {k: w[k] for k in ("section/61/2", "section/61/12", "section/15/3", TARGET)},
        "order_controls": controls, "extent": territorial_review(w, made[NI], sources), "notes": notes(sources, act["orders"]),
        "operative_prints": {i: reviewed["prints"][i] for i in (EARLY, LATE)},
        "may_list": EARLIER_LIST, "october_list": LATER_LIST, "published_october_list": reported,
        "official_source_hashes": dict(sorted(sources.used.items())),
    }
    code, checks = proof(result)
    result.update(proof_sha256=sha256(code.encode()).hexdigest(), checks=checks)
    return json.loads(json.dumps(result))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = evidence()
    code, _ = proof(receipt)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        checks = draft / "Checked.lean"
        checks.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(checks)], check=True)
        require(args.expect is None or (receipt == read(args.expect) and
                digest(args.expect.parent / "Checked.lean") == receipt["proof_sha256"]), "Court review replay differs")
        manifest_write(draft / "coverage.json", receipt)
        for file in ("Checked.lean", "coverage.json"):
            (draft / file).replace(args.output / file)
    print(receipt["path"], len(receipt["decisions"]), FIRST, receipt["checks"])
