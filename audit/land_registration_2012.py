"""Trace the designated day, its limited exceptions and Scottish electronic-document appointments."""

import argparse
import subprocess
from collections import Counter
from dataclasses import asdict
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_events import reference
from .primary_cohort_sources import WORK, feed_for, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources, xml_url

ACT, SOCIETIES = "asp/2012/5", "ukpga/2014/14"
FIRST, SECOND, DESIGNATION, THIRD = "ssi/2012/265", "ssi/2014/41", "ssi/2014/127", "ssi/2021/472"
OUTPUT = Path("results/2026-12-11/primary-2012/land-registration")
STORE = WORK / "2012" / "land-registration"
MODULE = "UKLaw.Legislation.LandRegistration2012"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT_DIGEST = "096318667d970411eb373edd5176d453ebad5b7ae2f3dfe046a98cce50da33de"
ORDERS = {
    FIRST: ("2012-09-27", "2012-11-01", "ff89808b6898caa6d2c89075f53ca21d6ceaf008ce8804451978ead190620272"),
    SECOND: ("2014-02-19", "2014-03-22", "96d2fe6b62dcabddd6330d7893eab97147202b71d4961304ba875a950093deb5"),
    DESIGNATION: ("2014-05-14", "2014-05-28", "1a9616c8d9351a89eb097521a9cda9a5373920cf276b18a2cace20b02f65f931"),
    THIRD: ("2021-12-14", "2022-04-01", "bb683ba3dd3c5fc52ddd19bcfa4c03087f9f288fe5052d4fd7531d7222af3ecc"),
}
DESIGNATED = "2014-12-08"
WITHHELD = ("schedule/5/paragraph/15", "schedule/5/paragraph/32", "schedule/5/paragraph/18/7/a")


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def sch3(*numbers):
    return tuple(f"schedule/3/paragraph/{n}" for n in numbers)


def check_act(doc, index):
    require(doc.digest == ACT_DIGEST and doc.url == xml_url(ACT, "enacted"), "Original Act changed")
    actual = provisions(doc)
    require(actual.parts == index.parts and actual.paths == index.paths, "Section inventory changed")
    require(tuple(p for i in range(1, 10) for p in index.parts[f"part/{i}"]) ==
            sections(*range(1, 96)), "Review Parts 1 to 9")
    words = source_words(doc, ACT)
    require("not less than 6 months after the order is made" in words["section/122"][0]
            and "on the designated day" in words["section/123/2"][0]
            and "other than sections 53(4) and 64" in words["section/123/2/a"][0]
            and "by order, appoint" in words["section/123/3"][0]
            and "different purposes" in words["section/116/1"][0], "Check designation powers")


def subjects(item, day):
    """The designated day is available to Order No.2 Part 3 only with its own supporting instrument."""
    if item == DESIGNATION:
        included = sections(*range(1, 96), *range(101, 107), 111, 112, "114/2", 115, 118, 119, 120, 121)
        yield "article/2", DESIGNATED, "whole", included + ("schedule/1", "schedule/2", "schedule/4", "schedule/5"), (
            *sections("53/4", 64), *WITHHELD)
    elif item == FIRST:
        yield "article/2", "2012-11-01", "whole", sections("53/4", 64, 107, 108, 109, 110), ()
    elif item == THIRD:
        yield "article/2", "2022-04-01", "qualified", sections(97), ()
    elif item == SECOND:
        yield "schedule/part/1", "2014-03-22", "qualified", sections(97), ()
        yield "schedule/part/1", "2014-03-22", "whole", sections(99, 100), ()
        may = sections("96/1", "96/2/a/ii", "96/2/a/iii", "96/2/b/ii", "96/2/b/iii", "96/3", "96/4", 97, 98)
        may += sch3(1, 3, 4, 6, 8, 9, 10, *(f"11/{c}" for c in "bcdefg"), 18, "19/a/ii", "19/a/vii", "19/b",
                    20, 21, 22, 27)
        yield "schedule/part/2", "2014-05-11", "qualified", may, ()
        if day:
            require(day == DESIGNATED, "Unverified designated day")
            december = sections("96/1", "96/2/a/i", "96/2/a/iv", "96/2/b/i", "96/2/c", 98)
            december += sch3(1, 2, 5, 7, "11/a", *range(12, 18),
                             *(f"19/a/{n}" for n in ("i", "iii", "iv", "v", "vi", "viii", "ix")), *range(23, 27))
            yield "schedule/part/3", day, "qualified", december, ()


def clear_interval(made, selected):
    start = date.fromisoformat(made)
    extra_year, month = divmod(start.month - 1 + 6, 12)
    return date.fromisoformat(selected) > start.replace(year=start.year + extra_year, month=month + 1)


def order_text(item, sources):
    made, effective, expected = ORDERS[item]
    capture = sources.document(item, "made")
    require(capture.digest == expected, f"Original instrument changed for {item}")
    preamble, parents = enabling_sources(capture)
    power = "section122" if item == DESIGNATION else "123(3)"
    require(parents == [ACT] and power in preamble.replace(" ", "")
            and "The Scottish Ministers make" in preamble, f"Check enabling provision for {item}")
    printed, = [printed_date(text(e)) for e in capture.root.iter(LEG + "MadeDate")]
    require([e.get("Date") for e in capture.root.iter(META + "Made")] == [made] ==
            [e.get("Date") for e in capture.root.iter(LEG + "DateSigned")] and printed == (made,),
            f"Check making day for {item}")
    words = {k: " ".join(v) for k, v in source_words(capture, item).items()}
    require(printed_date(words["article/1/1" if item == SECOND else "article/1"]) == (effective,)
            and made <= effective, f"Check effective day for {item}")
    if item == DESIGNATION:
        require("The designated day for the purposes" in words["article/2"]
                and printed_date(words["article/2"]) == (DESIGNATED,)
                and clear_interval(made, DESIGNATED), "Review the designated day")
    elif item == SECOND:
        require(printed_date(words["article/2/1/a"]) == (effective,) and
                printed_date(words["article/2/1/b"]) == ("2014-05-11",)
                and words["article/2/1/c"].endswith("is the designated day.")
                and "for that purpose only" in words["article/2/2"]
                and "Only for the purpose of making regulations" in words["schedule/part/1"]
                and "inserting section 9G(6)" in words["schedule/part/2"]
                and "(viii) and (ix)" in words["schedule/part/3"]
                and all("codicil" in words[f"schedule/part/{part}"] for part in (2, 3))
                and "ending with the day before the designated day" in words["article/3/1"]
                and "ARTL" in words["article/3/2"], "Check the conditional schedule or transitions")
    else:
        scope = ("sections 53(4), 64, 107, 108, 109 and 110" if item == FIRST else
                 "for the purpose of inserting section 9G(6)")
        require(scope in words["article/2"] and printed_date(words["article/2"]) == (effective,),
                f"Check target at {item}")
    return capture, words


def reviewed(item, capture, index, designated):
    for clause, day, quality, incl, excl in subjects(item, designated):
        require(set(incl + excl) <= set(index.paths), f"Invalid targets for {item}/{clause}")
        yield Authority(f"{item}/{clause}", day, tuple(f"{ACT}/{p}" for p in incl), tuple(f"{ACT}/{p}" for p in excl),
                        ("scotland",), quality), reference(capture)


def supplemental(owner, orders, index, sources):
    """Production requires complete negative later-change controls. No inferred control from a missing feed."""
    if owner != ACT:
        return ()
    cleared = {}
    for order in orders:
        item = order["item"]
        if item not in ORDERS:
            continue
        feed = order.get("order_change_feed") or {}
        if (order.get("status") != "read" or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or order.get("later_order_effects") != [] or not feed.get("complete")
                or not feed.get("pages")):
            continue
        capture, _ = order_text(item, sources)
        require(order["parent"] == owner and order["made"] == ORDERS[item][0] and order["enabling_acts"] == [ACT]
                and order["order_xml"] == order["appointment_edition"] == reference(capture)
                and feed["path"] == f"/changes/affected/{item}/data.feed", f"Review authority for {item}")
        require(feed == feed_for(sources, item), f"Order control changed for {item}")
        if feed["unique_entries"]:
            continue
        cleared[item] = (capture, order.get("appointments"))
    if not cleared:
        return ()
    check_act(sources.document(ACT, "enacted"), index)
    return tuple(pair for item, (capture, parsed) in cleared.items() if not parsed
                 for pair in reviewed(item, capture, index, DESIGNATED if DESIGNATION in cleared else None))


def print_checks(sources):
    results = {}
    for item, path, anchors in [
            (ACT, STORE / "asp_20120005_en.pdf", {
                68: ("not less than 6 months", "Parts 1 to 9 (other than sections 53(4) and 64)"),
                86: ("15 (1) The Industrial and Provident Societies Act 1965", "section 29D(1)")}),
            (SECOND, STORE / "ssi_20140041_en.pdf", {
                3: ("Only for the purpose of making regulations", "inserting section 9G(6)"),
                4: ("19(a)(i), (iii) to", "(vi), (viii) and (ix)")}),
            (DESIGNATION, STORE / "ssi_20140127_en.pdf", {
                1: ("14th May 2014", "28th May 2014", "8th December 2014")}),
            (SOCIETIES, WORK / "2014/ukpga-2014-14.pdf", {
                90: ("The provisions listed in Schedule 7 are repealed",),
                91: ("This Act comes into force on 1 August 2014",),
                130: ("Until paragraph 15 of Schedule 5 to the Land Registration etc. (Scotland) Act 2012 comes into force",),
                132: ("Land Registration etc. In Schedule 5, paragraph 15. (Scotland) Act 2012 (asp 5)",)})]:
        edition = sources.document(item, "made" if item in ORDERS else "enacted")
        filename = "ukpga_20140014_en.pdf" if item == SOCIETIES else path.name
        url = f"{TNA}/{item}/pdfs/{filename}"
        require(any(e.get("URI", "").replace("http:", "https:") == url for e in edition.root.iter(META + "Alternative")),
                "Original print identity changed")
        content = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True)
        pages = [" ".join(p.split()) for p in content.split("\f")]
        for n, fragments in anchors.items():
            require(all(part in pages[n - 1] for part in fragments), f"Review {item} PDF page {n}")
        results[item] = {"url": url, "sha256": digest(path), "pdf_pages": list(anchors)}
    return results


def removals(sources):
    trigger = "Until paragraph 15 of Schedule 5 to the Land Registration etc. (Scotland) Act 2012 comes into force—"
    for version in ("enacted", str(AS_OF)):
        doc = sources.document(SOCIETIES, version)
        words = source_words(doc, SOCIETIES)
        require(words["schedule/6/paragraph/3"] == (trigger,) and "subject to its context" in
                words["schedule/5/paragraph/3/2"][0] and "Schedule 7 are repealed" in words["section/151/4"][0],
                "Review construction and transitory provisions")
        schedule = doc.root.find(".//*[@id='schedule-7']")
        require(any(node.tag.endswith("}tr") and len(node) == 2 and
                    text(node[0]) == "Land Registration etc. (Scotland) Act 2012 (asp 5)" and
                    text(node[1]) == "In Schedule 5, paragraph 15." for node in schedule.iter()),
                "Check the actual repeal row")
        repeal, = printed_date(words["section/154"][0])
        require(repeal == "2014-08-01", "Check repeal date")
    omission = source_words(sources.document("uksi/2013/1575", "made"), "uksi/2013/1575")
    require("Land Registration etc. (Scotland) Act 2012" in omission["schedule/paragraph/16"][0]
            and "omit paragraph 32" in omission["schedule/paragraph/16"][0], "Check the original omission")
    omitted, = printed_date(omission["article/1"][0])
    incidental = source_words(sources.document("ssi/2014/190", "made"), "ssi/2014/190")
    require("paragraph 18 of schedule 5" in incidental["article/2/2"][0]
            and "sub-paragraph (7)(a) is repealed" in incidental["article/2/2/b"][0], "Recheck same-day repeal")
    same_day, = printed_date(incidental["article/1/2"][0])
    require(omitted < repeal < same_day == DESIGNATED, "Recheck timing")
    for day in ("2014-12-07", DESIGNATED, str(AS_OF)):
        doc = sources.document(ACT, day)
        for key in WITHHELD:
            node = doc.root.find(f".//*[@id='{key.replace('/', '-')}']")
            require((". . . . ." in text(node)) == (key != WITHHELD[2] or day >= same_day),
                    "Check omitted or repealed text against the dated edition")
    return {"societies_trigger": trigger, "removed": dict(zip(WITHHELD, (repeal, omitted, same_day), strict=True))}


def publication(sources):
    feed = feed_for(sources, ACT)
    require(feed["complete"], "Incomplete publisher control")
    rows = [effect_record(x, AS_OF) for *_, x in raw_effects(sources, feed)]
    starts = [r for r in rows if r["type"] == "coming into force"]
    dates = Counter((r["affecting_act"], t["day"], t["qualification"]) for r in starts for t in r["stages"])
    require(dates == Counter({(FIRST, "2012-11-01", "whole"): 6, (DESIGNATION, DESIGNATED, "whole"): 222,
                              (SECOND, "2014-03-22", "qualified"): 1, (SECOND, "2014-03-22", "whole"): 2,
                              (SECOND, "2014-05-11", "qualified"): 18, (SECOND, DESIGNATED, "qualified"): 19,
                              (THIRD, "2022-04-01", "qualified"): 1}), "Review published starts")
    event, = [e for e in rows if e["type"] == "Appointed Day(s)"]
    require(event["affected_label"] == "s. 122" and event["stages"][0]["day"] == ORDERS[DESIGNATION][1]
            and "8.12.2014 designated" in event["attributes"]["SuggestedCommentary"], "Check the two dates")
    gap, = [r for r in starts if r["affected_label"] == "sch. 3 para. 19(a)(i)(iii)-(vi)(ix)"]
    require(gap["affecting_act"] == SECOND and gap["stages"][0]["day"] == DESIGNATED
            and not any("19(a)(viii)" in r["affected_label"] for r in starts)
            and any(q["path"].endswith("/a/i/iii") for q in gap["affected_refs"]), "Review composite index paths")
    contrary, = [r for r in starts if r["affected_label"] == "sch. 5 para. 15"]
    require(contrary["stages"][0]["day"] == DESIGNATED, "Check the repealed paragraph's recorded start")
    return {"events": len(rows), "commencements": len(starts), "order_effective_record": event["id"],
            "repealed_paragraph_start": contrary["id"], "index_gap": {"id": gap["id"], "label": gap["affected_label"],
            "paths": [r["path"] for r in gap["affected_refs"]], "missing": "schedule/3/paragraph/19/a/viii"}}


def preflight(sources):
    doc = sources.document(ACT, "enacted")
    index = provisions(doc)
    check_act(doc, index)
    assent, = [e.get("Date") for e in doc.root.iter(META + "EnactmentDate")]
    require(assent == "2012-07-10" and "received Royal Assent on 10th July 2012" in
            text(next(doc.root.iter(LEG + "DateOfEnactment"))), "Review assent")
    words = source_words(doc, ACT)
    require("continuous period which has expired before the designated day" in words["section/120/1"][0]
            and "signature-creation data" in words["schedule/3/paragraph/19/a/viii"][0], "Review statutory targets")
    insertion = doc.root.find(".//*[@id='section-97']")
    paragraph, = [n for n in insertion.iter(LEG + "P1") if text(n).startswith("9G")]
    require(any(text(n).startswith("6 Subsection (1) above does not apply") for n in paragraph.iter(LEG + "P2")),
            "Missing inserted section 9G(6)")
    readings, clauses = [], {}
    for item in ORDERS:
        capture, clauses[item] = order_text(item, sources)
        for rule, pin in reviewed(item, capture, index, DESIGNATED):
            readings.append({"authority": asdict(rule), "original": pin})
    return {"assent": assent, "s123": {k: v for k, v in words.items() if k.startswith("section/123/")},
            "as_made": readings, "orders": clauses, "exceptions": removals(sources),
            "publisher": publication(sources), "prints": print_checks(sources),
            "official_source_hashes": dict(sorted(sources.used.items()))}


def evidence(sources):
    from .primary_cohort import appointment_sources

    result = preflight(sources)
    original = sources.document(ACT, "enacted")
    index = provisions(original)
    pins = {k: reference(sources.document(k, "made")) for k in ORDERS}
    controls = {k: feed_for(sources, k) for k in ORDERS}
    records = appointment_sources(ACT, original, ORDERS, pins, controls, sources, index, {})
    require(all(r["authority_status"] == "noLaterOrderEffectRecorded" and r["status"] == "read"
                for r in records), "Order changes need review")
    generic, = [r for r in records if r["appointments"]]
    entry, = generic["appointments"]
    first = result["as_made"][0]["authority"]
    require(generic["item"] == FIRST and entry["day"] == first["day"] and not entry["requirements"]
            and not entry["excluded"] and tuple(ACT + "/" + n for n in entry["included"]) == first["included"],
            "Review the ordinary No.1 reading")
    additional = supplemental(ACT, records, index, sources)
    require(len(additional) == 6 and all(item in [asdict(a) for a, _ in additional]
            for item in (row["authority"] for row in result["as_made"][1:])), "Review supplemental scope")
    result["verified_supplemental"] = [asdict(a) for a, _ in additional]
    result["order_controls"] = controls
    result["official_source_hashes"] = dict(sorted(sources.used.items()))
    return result


def proof_source(result):
    tests = [f"assent = {day_term(result['assent'])}",
             f"immediate = {day_term(str(date.fromisoformat(result['assent']) + timedelta(days=1)))}",
             f"made = {day_term(ORDERS[DESIGNATION][0])}", f"orderEffective = {day_term(ORDERS[DESIGNATION][1])}",
             f"designated = {day_term(DESIGNATED)}", f"first = {day_term(ORDERS[FIRST][1])}",
             f"second = {day_term(ORDERS[SECOND][1])}", f"third = {day_term(ORDERS[THIRD][1])}",
             f"electronic = {day_term('2014-05-11')}", "designationEvidence made orderEffective designated = .established",
             "designationEvidence made orderEffective (made.addMonthsClip 6) = .unverified",
             "designationEvidence made orderEffective (made.addMonthsClip 5) = .ruledOut"]
    appointed = {p: a["day"] for a in [r["authority"] for r in result["as_made"]] if a["quality"] == "whole"
                 for p in a["included"] if p not in a["excluded"]}
    immediate = str(date.fromisoformat(result["assent"]) + timedelta(days=1))
    for n in range(1, 125):
        if n in (53, 114):
            expected = ".split"
        elif n in (96, 97, 98):
            expected = ".limitedPurposes"
        else:
            day = immediate if n in (113, 116, 117, 122, 123, 124) else appointed[f"{ACT}/section/{n}"]
            expected = ".whole " + day_term(day)
        tests.append(f"start {n} = {expected}")
    for n in range(1, 6):
        tests.append(f"subdivision 53 {n} = .whole {'first' if n == 4 else 'designated'}")
    tests.extend(["subdivision 114 1 = .whole immediate", "subdivision 114 2 = .whole designated",
                  "section97 .regulations = some second", "section97 .ordinaryNonTestamentary = some electronic",
                  "section97 .insertSection9G6 = some third", "section97 .testamentaryOnly = none",
                  "inTransition (electronic.addDays (-1)) = false", "inTransition electronic = true",
                  "inTransition (designated.addDays (-1)) = true", "inTransition designated = false",
                  "transitionalExclusion electronic .established .established = .established",
                  "transitionalExclusion electronic .established .ruledOut = .ruledOut",
                  "transitionalExclusion electronic .established .unverified = .unverified",
                  "excludedPeriod 2 (some (designated.addDays (-1))) = .established",
                  "excludedPeriod 4 (some designated) = .ruledOut", "excludedPeriod 4 none = .unverified",
                  "excludedPeriod 3 (some (designated.addDays (-1))) = .ruledOut"])
    for key, day in result["exceptions"]["removed"].items():
        expected = "unverified" if key.endswith("18/7/a") else "ruledOut"
        tests.append(f"originalSurvived {day_term(day)} = .{expected}")
    code = f"import {MODULE}\n\nopen {MODULE}\n\nnamespace UKLaw.CheckedLandRegistration2012\n\n"
    for i, test in enumerate(tests, 1):
        code += f"theorem check{i:03} : {test} := by decide +kernel\n"
    return code + "\nend UKLaw.CheckedLandRegistration2012\n", len(tests)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(OfficialSources(CACHE / "official", offline=True))
    paths = [MODEL, Path("UKLaw/Core.lean"), Path("audit/land_registration_2012.py"),
             Path("audit/commencement_catalogue.py"), Path("audit/primary_scope.py"),
             Path("audit/primary_cohort_sources.py"), Path("audit/provision_commencement.py")]
    result["model_and_parser_hashes"] = {str(path): digest(path) for path in paths}
    code, checks = proof_source(result)
    args.output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.output) as directory:
        draft = Path(directory)
        proof = draft / "Checked.lean"
        proof.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        result["proof_sha256"], result["checks"] = digest(proof), checks
        manifest_write(draft / "sources.json", result)
        require(args.expect is None or (draft / "sources.json").read_bytes() == args.expect.read_bytes(),
                "Land registration replay differs")
        for file in ("Checked.lean", "sources.json"):
            (draft / file).replace(args.output / file)
    print(f"{checks} kernel checks, 124 sections, {len(result['verified_supplemental'])} supplemental authorities.")


if __name__ == "__main__":
    main()

