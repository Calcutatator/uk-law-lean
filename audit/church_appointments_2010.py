"""Verify the appointments indexed against all three 2010 Church Measures."""

import argparse
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2010/church-appointments")
MODULE = "UKLaw.Legislation.ChurchAppointments2010"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
MISC, VACANT, CROWN = ACTS = ("ukcm/2010/1", "ukcm/2010/2", "ukcm/2010/3")
FIRST, TABLE, REST, LAST, WHOLE = ("ukci/2010/1", "ukci/2010/2", "ukci/2010/3", "ukci/2010/6", "ukci/2010/7")
POWERS = {FIRST: (VACANT, 4), TABLE: (MISC, 13), REST: (VACANT, 4), LAST: (VACANT, 4), WHOLE: (CROWN, 2)}
REPEAL, ORDER = "ukcm/2014/1", "uksi/2014/1369"
JULY = ["Section 3", "Section 4", "Section 9", "Section 10(1)", "Section 10(3)", "Section 13"]
SEPTEMBER = ["Section 1", "Section 2", "Section 5", "Section 6", "Section 7", "Section 10(2)",
             "Section 11", "Section 12", "Schedule 1", "Schedule 2"]


def application(originals):
    misc, vacancy, crown = (authority_passages(originals[k], k)[0] for k in ACTS)
    for act, count in zip(ACTS, (13, 4, 2), strict=True):
        expected = {f"section-{n}" for n in range(1, count+1)}
        if act == MISC:
            expected.update(f"schedule-1-paragraph-{n}" for n in range(1, 11))
        ids = [e.get("id") for e in originals[act].root.iter(LEG + "P1") if e.get("id")]
        require(len(ids) == len(expected) and set(ids) == expected, "Measure roster changed")
    require({k for k in misc if re.fullmatch("section/10/[0-9]+", k)} == {f"section/10/{n}" for n in (1, 2, 3)},
            "Check split section")
    require([e.get("id") for e in originals[MISC].root.iter(LEG + "Schedule")] == ["schedule-1", "schedule-2"],
            "Check both Schedules")
    for words, key in [(misc, "section/13/3"), (vacancy, "section/4/3"), (crown, "section/2/3")]:
        require("whole of the provinces of Canterbury and York" in words[key] and
                "Isle of Man" in words[key] and "Channel Islands" in words[key], "Check province scope")
    for words, key, phrase in [
            (misc, "section/13/4", "This section and sections 2, 4 and 8 shall extend"),
            (misc, "section/13/4", "sections 3, 5 and 7 shall extend"),
            (misc, "section/13/5", "except sections 2, 5, 8, 10 and 11"),
            (vacancy, "section/4/3/b", "sections 1 and 3 and this section shall extend"),
            (vacancy, "section/4/3/b", "section 2 shall extend"),
            (crown, "section/2/3/b", "if an Act of Tynwald"),
            (misc, "section/5/2", "Subsection (1)(b) and (c) shall have effect"),
            (misc, "section/5/2", "appointment of a chancellor made on or after"),
            (misc, "section/9", "in the absence of any contrary intention"),
            (misc, "section/9", "subject to any trusts or other conditions"),
            (misc, "section/9/b", "takes effect on or after the coming into force of this section"),
            (crown, "section/1/2", "section 7(4) of the Patronage (Benefices) Measure 1986 was sent before")]:
        require(phrase in words[key], "Check application or extent at " + key)
    cutoff, = printed_date(misc["section/5/2"])
    return cutoff


def read_tables(words):
    tables = {}
    for number, expected in [(1, JULY), (2, SEPTEMBER)]:
        cells = words[f"schedule/{number}"]
        require(len(cells) == 2*len(expected) and list(cells[::2]) == expected,
                f"Check No.2 Schedule {number} targets or omissions")
        tables[str(number)] = list(cells[::2])
    return tables


def read_instrument(sources, item, originals):
    parent, section = POWERS[item]
    original = originals[parent]
    title = text(next(original.root.iter(LEG + "Title")))
    power = authority_passages(original, parent)[0][f"section/{section}/2"]
    require("Archbishops of Canterbury and York" in power and "jointly appoint" in power, "Wrong maker")
    doc = sources.document(item, "made")
    require(doc.root.get("DocumentURI") == f"http://www.legislation.gov.uk/{item}/sld/made", "Wrong edition")
    preamble, _ = enabling_sources(doc)
    require(f"section {section}(2) of the {title}" in preamble and
            preamble.startswith("The Archbishops of Canterbury and York") and
            [text(e) for e in doc.root.iter(LEG + "Commentary")] == [f"2010 No. {parent[-1]}."],
            "Check enabling section and Measure identity")
    signed, = [text(e) for e in doc.root.iter(LEG + "SignedSection")]
    made, = [e.get("Date") for e in doc.root.iter(META + "Made")]
    require("Archbishop of Canterbury" in signed and "Archbishop of York" in signed and
            printed_date(signed.split("Archbishop of York")[1]) == (made,), "Check signatures and making")
    assent = read_assent(original)["day"]
    words = source_words(doc, item)
    notes = [text(e) for e in doc.root.iter(LEG + "ExplanatoryNotes")]
    require(notes and "This note is not part of the Instrument" in notes[0], "Check explanatory text")
    entry = {"parent": parent, "power": power, "preamble": preamble, "assent": assent, "made": made,
             "appointments": {}, "provisions": {}, "later_changes_verified": False}
    scope = {FIRST: "sections 1 and 3 of the ", REST: "section 4 of the ", LAST: "sections 2 of the ", WHOLE: "the "}
    for n in ([2, 3] if item == TABLE else [2]):
        line, = words[f"section/{n}"]
        day, = printed_date(line)
        require(assent < made < day <= str(AS_OF), "Check appointment chronology")
        target = (f"the provisions of the Measure specified in Schedule {n-1}" if item == TABLE
                  else scope[item] + title + (", so far as not already in force," if item == REST else ""))
        require(line.split(" is ")[0] == f"The day appointed for the coming into force of {target}",
                "Check appointment scope " + item)
        entry["appointments"][str(n)] = day
        entry["provisions"][str(n)] = line
    if item == TABLE:
        require(title in words["section/1/2"][0] and "except for section 8" in notes[0], "Check table scope")
        entry["tables"] = read_tables(words)
    if item == FIRST:
        require("Measure 2009 received the Royal Assent on the second day of April 2009" in preamble
                and assent == "2010-03-18", "Check extraneous preamble words")
    if item == REST:
        note_day, = printed_date(notes[0])
        require(note_day == made != entry["appointments"]["2"], "Check note date against operative date")
        entry["note_day"] = note_day
    if item == LAST:
        require("section 2 of the " + title in notes[0], "Check singular section in note")
    return entry


def effects(sources, parent):
    feed = feed_for(sources, parent)
    require(feed["complete"], "Incomplete search for " + parent)
    rows = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
    require(len(rows) == len({r["id"] for r in rows}) and all(r["affected_act"] == parent for r in rows),
            "Check effect identity")
    return rows


def repeal_control(sources, rows):
    original = sources.document(REPEAL, "enacted")
    words = source_words(original, REPEAL)
    require("Archbishops of Canterbury and York may by order jointly appoint" in words["section/21/2"][0]
            and words["schedule/2/paragraph/18/1"][0].startswith(
                "Section 8 of the Church of England (Miscellaneous Provisions) Measure 2010")
            and words["schedule/2/paragraph/18/1"][0].endswith("is repealed."), "Review s.8 repeal")
    doc = sources.document(ORDER, "made")
    made, = [e.get("Date") for e in doc.root.iter(META + "Made")]
    order = source_words(doc, ORDER)
    require(read_assent(original)["day"] < made and "section 21(2)" in enabling_sources(doc)[0]
            and "not yet been commenced" in order["article/2/1"][0]
            and "on the day on which this Order is made" in order["article/2/1"][0]
            and [v[0] for k, v in order.items() if k.startswith("article/2/2/")] == [
                "section 2;", "section 7;", "section 12;",
                "paragraphs 7 and 9, and sub-paragraphs (4), (5) and (12) of paragraph 19 of Schedule 2."],
            "Review repeal order exclusions")
    para, = [e for e in effects(sources, REPEAL) if e["affected_label"] == "Sch. 2 para. 18"]
    target, = [e for e in rows if e["affected_label"] == "s. 8"]
    applied, = [t for t in target["stages"] if not t["prospective"]]
    require(not effects(sources, ORDER) and para["type"] == "coming into force" and
            para["affecting_act"] == ORDER and para["affecting_label"] == "art. 2" and
            any(t["day"] == made and t["qualification"] == "whole" for t in para["stages"])
            and target["type"] == "repealed" and target["affecting_act"] == REPEAL
            and target["affecting_label"] == "Sch. 2 para. 18(1)" and applied["day"] == made
            and applied["qualification"] == "whole"
            and [t["path"] for t in applied["commencing_refs"]] == [ORDER + "/article/2"],
            "Review dated and prospective repeal records")
    return {"day": made, "effect": target["id"], "commencement": para["id"],
            "stages": [t["result"] for t in target["stages"]]}


def roster():
    result = {}
    for label in JULY + SEPTEMBER:
        article = "2" if label in JULY else "3"
        if label == "Schedule 1":
            for p in range(1, 11):
                result[(MISC, f"Sch. 1 para. {p}")] = (TABLE, article, [f".firstSchedule {p}"])
        elif label == "Schedule 2":
            result[(MISC, "Sch. 2")] = (TABLE, article, [".secondSchedule"])
        elif label.startswith("Section 10"):
            n = label[-2]
            key = (MISC, "s. 10(2)" if n == "2" else "s. 10(1)(3)")
            result.setdefault(key, (TABLE, article, []))[2].append(f".cathedrals {n}")
        else:
            n = label.split()[1]
            result[(MISC, "s. " + n)] = (TABLE, article, [".misc " + n])
    for n, item in [(1, FIRST), (2, LAST), (3, FIRST), (4, REST)]:
        result[(VACANT, f"s. {n}")] = (item, "2", [f".vacancy {n}"])
    for n in [1, 2]:
        result[(CROWN, f"s. {n}")] = (WHOLE, "2", [f".benefices {n}"])
    return result


def compare_starts(rows, instruments):
    targets = roster()
    checked = []
    for r in rows:
        if r["type"] != "coming into force":
            continue
        key = (r["affected_act"], r["affected_label"])
        require(key in targets, "Duplicate or unexpected start")
        item, article, terms = targets.pop(key)
        expected = instruments[item]["appointments"][article]
        by = "art. " + article + (f" Sch. {int(article)-1}" if item == TABLE else "")
        stage, = r["stages"]
        require(r["affecting_act"] == item and r["affecting_label"] == by and r["attributes"]["AffectedExtent"] == "E"
                and stage["qualification"] == "whole" and stage["day"] == expected, "Check published start")
        checked.append({"id": r["id"], "parent": key[0], "provision": key[1], "instrument": item,
                        "day": expected, "by": by, "terms": terms, "feed_scope": stage["qualification"],
                        "scope": "remainingOnly" if item == REST else "named"})
    require(not targets, "Missing published commencement")
    return sorted(checked, key=lambda x: (x["parent"], x["provision"]))


def evidence(sources):
    originals = {k: sources.document(k, "enacted") for k in ACTS}
    cutoff = application(originals)
    orders = {k: read_instrument(sources, k, originals) for k in POWERS}
    rows = [e for k in ACTS for e in effects(sources, k)]
    starts = compare_starts(rows, orders)
    repeal = repeal_control(sources, [e for e in rows if e["affected_act"] == MISC])
    days = {"first": orders[FIRST]["appointments"]["2"], "remainder": orders[REST]["appointments"]["2"],
            "july": orders[TABLE]["appointments"]["2"], "september": orders[TABLE]["appointments"]["3"],
            "january": orders[LAST]["appointments"]["2"], "repeal": repeal["day"], "chancellorCutoff": cutoff}
    require(days["january"] == orders[WHOLE]["appointments"]["2"], "Check January appointments")
    return {"as_of": str(AS_OF), "dates": days, "instruments": orders, "starts": starts, "repeal_of_8": repeal,
            "effect_counts": dict(Counter(e["affected_act"] for e in rows)),
            "source_hashes": dict(sorted(sources.used.items()))}


def proof_source(result):
    tests = [f"{term} = {day_term(value)}" for term, value in result["dates"].items()]
    for row in result["starts"]:
        for term in row["terms"]:
            tests.append(f"appointment ({term}) = .{row['scope']} {day_term(row['day'])}")
    tests.extend([
        "appointment (.misc 8) = .omittedFromSchedules",
        "appointment (.misc 10) = .split",
        "appointment (.misc 14) = .invalid",
        "appointment (.firstSchedule 0) = .invalid",
        "appointment (.firstSchedule 11) = .invalid",
        "appointment (.vacancy 5) = .invalid",
        "appointment (.benefices 3) = .invalid",
        "newlyAppointed (appointment (.vacancy 4)) .ruledOut = some remainder",
        "newlyAppointed (appointment (.vacancy 4)) .established = none",
        "newlyAppointed (appointment (.vacancy 4)) .unverified = none",
        f"remainder ≠ {day_term(result['instruments'][REST]['note_day'])}",
        "extent (.misc 8) .isleOfMan = .express",
        "extent (.misc 8) .channelIslands = .excluded",
        "extent (.cathedrals 2) .channelIslands = .excluded",
        "extent (.misc 3) .isleOfMan = .requiresLocalInstrument",
        "extent (.vacancy 1) .isleOfMan = .express",
        "extent (.vacancy 2) .isleOfMan = .requiresLocalInstrument",
        "extent (.benefices 1) .channelIslands = .requiresLocalInstrument",
        "extent (.benefices 1) .provincesExceptIslands = .express",
        "extent (.benefices 1) .outside = .excluded",
        "repealOfEightRecorded (repeal.addDays (-1)) = false",
        "repealOfEightRecorded repeal = true",
        "chancellorInWindow (chancellorCutoff.addDays (-1)) = false",
        "chancellorInWindow chancellorCutoff = true",
        "giftConstruction (july.addDays (-1)) .established .established = .ruledOut",
        "giftConstruction july .established .established = .established",
        "giftConstruction july .established .ruledOut = .ruledOut",
        "giftConstruction july .established .unverified = .unverified",
        "priorNoticeExcludes (some (january.addDays (-1))) = .established",
        "priorNoticeExcludes (some january) = .ruledOut",
        "priorNoticeExcludes none = .unverified"])
    code = f"import {MODULE}\n\nopen {MODULE}\n\nnamespace UKLaw.CheckedChurchAppointments2010\n\n"
    for i, test in enumerate(tests, 1):
        code += f"theorem check{i:03} : {test} := by decide +kernel\n"
    return code + "\nend UKLaw.CheckedChurchAppointments2010\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--recheck-instrument-searches", action="store_true",
                        help="Repeat the five online unsuccessful searches separately")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download)
    result = evidence(sources)
    capture = OUTPUT / "capture.json"
    saved = json.loads(capture.read_bytes())
    require(saved["source_hashes"] == result["source_hashes"], "Changed source captures")
    observations = saved["observed_instrument_changes_searches"]
    require(observations == {f"/changes/affected/{item}/data.feed": "HTTPError: HTTP Error 404: Not Found"
                             for item in POWERS}, "Check failed searches")
    if args.recheck_instrument_searches:
        online = OfficialSources(CACHE / "official", offline=False)
        for item in POWERS:
            feed = feed_for(online, item)
            require(not feed["complete"] and observations[feed["path"]] == feed["error"],
                    "Revisit available changes evidence for " + item)
    result["capture_sha256"] = digest(capture)
    paths = [MODEL, Path("UKLaw/Core.lean")]
    paths.extend(Path("audit") / f"{name}.py" for name in (
        "church_appointments_2010", "commencement_catalogue", "primary_cohort", "primary_scope",
        "primary_cohort_sources", "primary_commencement", "collect_effects", "recovered_appointments",
        "provision_assessment", "provision_commencement", "sources"))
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
                "Church appointments replay differs")
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{checks} kernel checks, {len(result['starts'])} start records, {len(result['source_hashes'])} captures.")


if __name__ == "__main__":
    main()
