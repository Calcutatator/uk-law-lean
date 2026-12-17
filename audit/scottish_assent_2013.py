"""Reconcile two 2013 Scottish Act dates and check the rules that depend on them."""

import re
import subprocess
from datetime import date, datetime, timedelta
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK, feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import LEG, META, TNA, xml_url

FOI, FRANCHISE, ORDER = "asp/2013/2", "asp/2013/13", "ssi/2013/136"
INPUTS = WORK / "2013" / "assent"
MODEL = Path("UKLaw/Legislation/ScottishAssent2013.lean")
PARLIAMENT = "https://www.parliament.scot/bills-and-laws/bills/s4/"
PRINT_HASHES = {
    FOI: "b2fbb43fa83409600d7ff4c3c63c581723b696bf3a9824e76346d1867b7ca0a6",
    FRANCHISE: "501c7908679b7436bb4d252ec7605c9cc8427b4d4f928a2c3ab472cf3964493e",
}
BILLS = {
    FOI: ("freedom-of-information-amendment-scotland-bill", None, "2013-02-19"),
    FRANCHISE: ("scottish-independence-referendum-franchise-bill", "2013-07-29", "2013-08-07"),
}


def metadata(capture):
    fields = capture.root.findall(f"{META}Metadata/{META}PrimaryMetadata/{META}EnactmentDate")
    require(len(fields) <= 1, f"Multiple assent fields at {capture.url}")
    return fields[0].attrib["Date"] if fields else None


def bill_history(item, html):
    require(f'href="{TNA}/{item}/contents"' in html, f"Missing Parliament link to {item}")
    rows = re.findall(r"The Bill was passed on (\d+ \w+ 2013) and became an Act on (\d+ \w+ 2013)", html)
    require(len(rows) == 1, f"No unique passage and assent statement for {item}")
    return tuple(datetime.strptime(day, "%d %B %Y").date().isoformat() for day in rows[0])


def reconcile(item, original, directory=INPUTS):
    bill, reported, expected = BILLS[item]
    require(original.url == xml_url(item, "enacted") and metadata(original) == reported,
            f"Review the original assent metadata for {item}")
    preliminary, = original.root.findall(f"{LEG}Primary/{LEG}PrimaryPrelims/{LEG}DateOfEnactment")
    wording = plain("".join(preliminary.itertext()))
    preliminary_day, = printed_date(wording)
    html = directory / (bill + ".html")
    passage, parliament = bill_history(item, html.read_text(encoding="utf-8"))
    number = int(item.rsplit("/", 1)[-1])
    pdf = directory / f"asp_2013{number:04d}_en.pdf"
    uri = f"{TNA}/{item}/pdfs/{pdf.name}"
    alternative, = [e for e in original.root.iter(META + "Alternative")
                    if e.attrib["URI"].replace("http://", "https://") == uri]
    require(digest(pdf) == PRINT_HASHES[item], f"Review the official print again at {uri}")
    page = plain(subprocess.check_output(
        ["pdftotext", "-layout", "-f", "5", "-l", "5", str(pdf), "-"], text=True, stderr=subprocess.PIPE))
    printed, = printed_date(page)
    require(wording in page and f"2013 asp {number} " in page and passage < parliament
            and expected == printed == parliament == preliminary_day, f"Royal Assent evidence differs for {item}")
    return {"day": printed, "printed_dates": [printed], "metadata_day": reported, "original": reference(original),
            "preliminary": wording, "preliminary_day": preliminary_day,
            "print": {"url": uri, "sha256": digest(pdf), "pdf_page": 5, "printed_page": 1, "day": printed,
                      "bytes": pdf.stat().st_size, "xml_reported_bytes": int(alternative.attrib["Size"])},
            "parliament": {"url": PARLIAMENT + bill, "sha256": digest(html), "passed": passage, "day": parliament}}


def effects(sources, item):
    feed = feed_for(sources, item)
    rows = changes(sources, feed, item)
    return [{"type": row["type"], "affected": row["affected_label"], "authority": row["affecting_act"],
             "clause": row["affecting_label"], "stages": row["stages"]} for row in rows]


def section_five(capture):
    section, = capture.root.findall(f".//{LEG}P1[@id='section-5']")
    return plain("".join(section.itertext()))


def appointment(sources, original, first, dated):
    clauses = {
        "section/7/1": ("Section 6, this section and section 8 come into force on the day after Royal Assent.",),
        "section/7/2": ("other provisions of this Act come into force on such day as the Scottish Ministers may by order appoint",),
        "section/7/3": ("order under subsection (2) may include transitional, transitory or saving provision",),
    }
    words = checked(original, FOI, clauses)
    require(all(checked(doc, FOI, clauses) == words for doc in (first, dated)), "FOI commencement differs")
    time_limit = section_five(original)
    require(all(phrase in time_limit for phrase in (
        "65A", "offence under section 65(1)", "6 months beginning with the date",
        "evidence that the prosecutor believes is sufficient", "came to the prosecutor’s knowledge",
        "No such proceedings may be commenced more than 3 years", "after the commission of the offence",
        "continuous contravention, after the last date", "Section 136(3)",
    )), "The time limits for proceedings have changed")
    order = sources.document(ORDER, "made")
    preamble, acts = enabling_sources(order)
    require(acts == [FOI] and "section 7(2) and (3)" in preamble and not effects(sources, ORDER),
            "The commencement order needs further review")
    articles = checked(order, ORDER, {
        "article/1/2": ("This Order comes into force on",),
        "article/1/3": ("Freedom of Information (Amendment) (Scotland) Act 2013",),
        "article/2": ("day appointed for the coming into force of the Act, so far as not already in force",),
        "article/3": ("coming into force of section 5", "of no effect in relation to offences under section 65",
                      "Freedom of Information (Scotland) Act 2002 committed before"),
    })
    day, = printed_date(articles["article/2"])
    require(day == "2013-05-31" and printed_date(articles["article/1/2"]) == printed_date(articles["article/3"]) == (day,),
            "The appointment and saving dates differ")
    rows = effects(sources, FOI)
    require(len(rows) == 5 and {r["affected"] for r in rows} == {f"s. {i}" for i in range(1, 6)}
            and all(r["type"] == "coming into force" and r["authority"] == ORDER and r["clause"] == "art. 2"
                    and len(r["stages"]) == 1 and r["stages"][0]["day"] == day
                    and r["stages"][0]["qualification"] == "whole"
                    and r["stages"][0]["additional_scope"] == (r["affected"] == "s. 5") for r in rows),
            "Section coverage or saving changed")
    return {"commencement": words, "section_5": time_limit, "order": reference(order), "order_changes": [],
            "appointment": day, "articles": articles, "changes": rows}


def franchise(sources, original, first, dated):
    terms = {
        "section/1/2/a": ("paragraph 5A of Part 1 of Schedule 5 to the Scotland Act 1998",),
        "section/1/2/b": ("under an Act of the Scottish Parliament",),
        "section/5/1": ("entitled to be registered", "on the relevant date"),
        "section/5/1/a": ("is not registered in the register of local government electors for the area",),
        "section/5/1/b": ("apart from any requirement as to age",),
        "section/5/1/c": ("attained the age of 16", "will attain that age on or before the date"),
        "section/5/4/a": ("application for registration", "treated as made by virtue of section 10A(2)"),
        "section/5/4/b": ("declaration of local connection or a service declaration", "date on which the declaration was made"),
        "section/13/1": ("This Act comes into force on the day after Royal Assent.",),
        "section/13/2": ("no application for registration in the register of young voters may be made before",),
        "section/14": ("This Act ceases to have effect on",),
    }
    words = checked(original, FRANCHISE, terms)
    opens, = printed_date(words["section/13/2"])
    end, = printed_date(words["section/14"])
    require((opens, end) == ("2013-10-01", "2015-01-01") and checked(first, FRANCHISE, terms) == words,
            "The first-day edition or original dates differ")
    rows = effects(sources, FRANCHISE)
    require(len(rows) == 4 and not source_words(dated, FRANCHISE)
            and {r["affected"] for r in rows if r["authority"] == "asp/2013/14"} == {"s. 7(6)", "s. 7A", "Sch. 1 Pt. 2"},
            "Recheck the subsequent changes to the franchise")
    ending, = [r for r in rows if r["type"] == "ceases to have effect"]
    stage, = ending["stages"]
    require((ending["authority"], ending["clause"], ending["affected"]) == (FRANCHISE, "s. 14", "Act")
            and stage["qualification"] == "whole" and stage["day"] == end and not stage["additional_scope"],
            "The cessation record differs")
    return {"clauses": words, "application_from": opens, "cessation": end, "changes": rows}


def review(sources, item, original):
    assent = reconcile(item, original)
    start = (date.fromisoformat(assent["day"]) + timedelta(days=1)).isoformat()
    first = sources.document(item, start)
    dated = sources.document(item, str(AS_OF))
    revised = assent["day"] if item == FOI else None
    require(metadata(first) == metadata(dated) == revised, f"Revised metadata differs at {item}")
    result = (appointment if item == FOI else franchise)(sources, original, first, dated)
    result.update(assent=assent, next_day=start, first_edition=reference(first), dated=reference(dated),
                  revised_metadata_day=revised)
    return result


def proof_terms(reviews):
    for item in (FOI, FRANCHISE):
        case = reviews[item]
        d = case["assent"]
        meta = d["metadata_day"]
        reported = "none" if meta is None else f"(some {day_term(meta)})"
        result = ".absent" if meta is None else f".conflicts {day_term(meta)}"
        yield (f"reconcile {day_term(d['preliminary_day'])} {day_term(d['print']['day'])} "
               f"{day_term(d['parliament']['day'])} {reported} = some ({day_term(d['day'])}, {result})")
        yield f"Std.Time.PlainDate.addDays {day_term(d['day'])} 1 = {day_term(case['next_day'])}"
    foi = reviews[FOI]
    day = day_term(foi["appointment"])
    for section in range(1, 9):
        expected = day if section <= 5 else day_term(foi["next_day"])
        yield f"foiStart {day_term(foi['assent']['day'])} {day} {section} = some {expected}"
    prior = day_term("2013-05-30")
    yield f"savedEarlierOffence {day} {prior} {prior} = .established"
    yield f"savedEarlierOffence {day} {prior} {day} = .unverified"
    yield f"savedEarlierOffence {day} {day} {day} = .ruledOut"
    for knowledge, proceedings, verdict in (
        ("2013-06-01", "2013-11-30", "established"), ("2013-06-01", "2013-12-01", "ruledOut"),
        ("2016-05-01", "2016-05-31", "established"), ("2016-05-01", "2016-06-01", "ruledOut"),
    ):
        yield f"proceedingsWindow {day} {day} {day} {day_term(knowledge)} {day_term(proceedings)} = .{verdict}"
    franchise_case = reviews[FRANCHISE]
    assent = franchise_case["assent"]["day"]
    opens, end = franchise_case["application_from"], franchise_case["cessation"]
    for on, expected in ((assent, "beforeStart"), (franchise_case["next_day"], "tooEarly"),
                         ("2013-09-30", "tooEarly"), (opens, "withinDates"),
                         ("2014-12-31", "withinDates"), (end, "cessationDay"), (str(AS_OF), "expired")):
        yield f"applicationStage {day_term(assent)} {day_term(opens)} {day_term(end)} {day_term(on)} = .{expected}"
    for basis, expected in (("ordinary", opens), ("treatedAsMade", "2013-10-03"),
                            ("localConnection", "2013-09-30"), ("service", "2013-09-30")):
        yield (f"relevantDay .{basis} {day_term(opens)} (some {day_term('2013-10-03')}) "
               f"(some {day_term('2013-09-30')}) = some {day_term(expected)}")
    for birthday, poll, expected in (
        (opens, None, "established"), ("2014-09-18", None, "unverified"),
        ("2014-09-18", "2014-09-18", "established"), ("2014-09-19", "2014-09-18", "ruledOut"),
    ):
        poll_term = "none" if poll is None else f"(some {day_term(poll)})"
        yield (f"registrationConditions (some {day_term(opens)}) {day_term(birthday)} {poll_term} "
               f".established .established = .{expected}")


def prove(reviews, output):
    terms = list(proof_terms(reviews))
    path = output / "ScottishAssent.lean"
    path.write_text("import UKLaw.Legislation.ScottishAssent2013\nopen UKLaw.Legislation.ScottishAssent2013\n\n"
                    "set_option maxHeartbeats 0\n\ntheorem checkedScottishActs :\n    "
                    + " ∧\n    ".join(terms) + " := by\n  decide +kernel\n", encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.ScottishAssent2013"], check=True)
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
    return {"file": path.name, "sha256": digest(path), "checks": len(terms)}
