"""Read the 46 secondary orders for 15 public general Acts in the 2010 cohort.

Equality and Flood have their own readers. Dates below are transcriptions
from the operative articles, with schedules where specified. The incoming
changes feed is used to test the roster and compare claims, never as the
source of an appointment. Qualified rules cannot supply whole-start dates.
"""

import argparse
import json
import re
import subprocess
from collections import Counter
from dataclasses import asdict, dataclass
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import appointment_capture_2010 as intake
from . import primary_cohort as cohort
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .numbering_2010 import normalized
from .originals_2010 import AS_OF, ROOT, read
from .primary_cohort_sources import appointment_items, document, feed_for
from .provision_commencement import day_term
from .recovered_appointments import provisions, require
from .sources import CACHE, LEG, OfficialSources

OUTPUT = ROOT / "westminster-orders"
PINS = Path("audit/westminster_orders_2010.json")
MODEL = Path("UKLaw/Legislation/WestminsterOrders2010.lean")
AMENDED = "uksi/2010/1937"
OMISSION = "uksi/2010/3037"
OWNERS = {f"ukpga/2010/{n}" for n in (7, 10, 13, 16, 17, 19, 23, 24, 25, 26, 27, 28, 32, 33, 38)}


@dataclass(frozen=True)
class Reading:
    article: str
    day: str
    quality: str
    targets: tuple[str, ...]
    note: str = ""


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def paras(schedule, *numbers):
    prefix = f"schedule/{schedule}" if schedule else "schedule"
    return tuple(f"{prefix}/paragraph/{n}" for n in numbers)


def readings(chapter, item):
    rules = []

    def add(clause, day, targets, quality="whole", note=""):
        require(quality in ("whole", "remainder", "qualified", "removed") and targets
                and (quality == "whole" or note), "Missing authority scope or qualification")
        rules.append(Reading(clause, day, quality, targets, note))

    def each(article, day, *groups):
        for letter, roots in zip("abcdefghijklmnopqrstuvwxyz"[:len(groups)], groups, strict=True):
            add(f"{article}/{letter}", day, roots)

    if chapter == 7:
        if item == "uksi/2013/2936":
            add("2", "2013-12-01", sections(4, 5, 6, 7))
        if item == "uksi/2014/183":
            add("2", "2014-04-06", sections(3))
            add("3", "2014-08-01", sections(1))
    if (chapter, item) == (10, "uksi/2016/550"):
        add("2", "2016-08-01", ("whole",), "remainder", "Only so far as not already in force")
    if chapter == 13:
        if item == "uksi/2010/3019":
            add("2", "2011-01-01", ("schedule/17",), "qualified", "Amendments made by Schedule 17 only")
        if item == "uksi/2011/975":
            add("2/1", "2011-04-06", paras(10, *range(1, 10)), note="Articles 3–5 preserve earlier cases")
            add("2/2", "2011-04-06", paras(10, *range(10, 15)), "qualified",
                "Specified returns and documents from tax year 2011–12, subject to articles 3–5")
        if item == "uksi/2012/736":
            # Event-specific application is distinct from commencement of the
            # paragraph making the amendment. No day is inferred from making.
            for article, numbers in enumerate(((8,), (9,), (10,), (11,), (12,), ("13/2",),
                                               ("13/3", "13/4", "13/5"), ("15/2",), ("15/3",), (16,),
                                               (17,), (18, 19, 20), (21,), (22,), (23,), ("23/6",),
                                               (24,), (26,), (27,), (28,)), 3):
                add(str(article), "", paras(6, *numbers), "qualified",
                    "Amendment or repeal only. Inspect the article for the relevant transaction or tax period")
    if (chapter, item) == (16, "uksi/2010/1726"):
        add("2", "2010-07-05", sections(1, 2))
    if chapter == 17:
        if item in ("nisr/2021/135", "uksi/2021/621"):
            add("2", "2021-06-01", sections(13), "qualified", "Specified purposes of the inserted article only")
        if item == "uksi/2010/2989":
            each("2", "2011-01-31", sections(37), sections(38))
        if item == "uksi/2011/144":
            add("2", "2011-02-10", sections(46))
        if item == "uksi/2011/3016":
            each("2", "2012-01-09", sections(34), sections(35), sections(36), sections(39))
        if item == "uksi/2011/414":
            day = "2011-03-07"
            each("2", day, sections(1), sections(2, 3, 4, 5), sections("6/1"))
            add("2/d", day, sections("6/2"), "qualified", "Insertion excluding paragraphs 4 and 12")
            add("2/e", day, sections("6/3", "6/4"))
            add("2/f", day, sections(7))
        if item == "uksi/2012/1615":
            add("2", "2012-06-30", sections(*range(24, 31)), "qualified", "Three police areas in article 3")
        if item == "uksi/2012/584":
            add("2", "2012-03-26", sections(45))
        if item == "uksi/2014/478":
            add("2/a", "2014-03-08", sections(*range(24, 31)), "remainder", "Earlier territorial pilot")
            add("2/b", "2014-03-08", sections(31))
    if (chapter, item) == (19, "uksi/2010/1705"):
        add("2", "2010-06-30", sections(1, 2, 3), "qualified", "Making regulations under section 2")
        add("2", "2010-10-01", sections(1, 2, 3), "remainder", "All other purposes")
    if (chapter, item) == (23, "uksi/2011/1418"):
        add("2", "2011-07-01", ("whole",), "remainder", "Subject to earlier commencement under section 19(2)")
    if chapter == 24:
        limited = "Specified entries in Schedule 2 and related provisions only"
        if item == "uksi/2011/1170":
            add("2/a", "2011-06-22", sections(29), "qualified", "Amendments made by section 29 only")
            add("2/b", "2011-06-22", ("schedule/2",), "qualified", limited)
            add("2/c", "2011-06-22", sections(45), "qualified", limited)
        if item == "uksi/2012/1164":
            add("2/a", "2012-05-01", sections("41/1"))
            add("2/b", "2012-05-01", paras(1, 2, 3, 4, 6, 7, 8, 9, "10/2"))
            add("2/b", "2012-05-01", sections("41/2"), "qualified", "Only as to the specified paragraphs")
            add("2/c", "2012-05-01", (*sections(45), "schedule/2"), "qualified", limited)
        if item == "uksi/2012/1766":
            add("2/a", "2012-07-30", sections("40/2", "40/3", "40/5", "40/6"))
            add("2/b", "2012-07-30", (*sections(45), "schedule/2"), "qualified", limited)
        if item == "uksi/2014/1659":
            add("2", "2014-06-30", sections(43))
            add("2", "2014-06-30", (*sections(45), "schedule/2"), "qualified", limited)
        if item == "uksi/2023/792":
            add("2", "2023-07-17", sections(19), "qualified", "Consultation and regulations only")
            add("3/a", "2024-04-06", sections(19), "remainder", "Other purposes")
            add("3/b", "2024-04-06", sections(20))
            add("3/c", "2024-04-06", sections(21))
    if chapter == 25:
        parliamentary(item, add, each)
    if chapter == 26:
        if item == "uksi/2010/1817":
            add("2", "2010-07-19", (*sections(5, 6), *paras(3, 2)))
            add("2", "2010-07-19", sections(25), "qualified", "Only as to paragraph 2 of Schedule 3")
            add("3", "2010-09-01", sections(1, 2))
            add("4", "2011-04-01", sections("4/2", "4/3", "4/4"))
        if item == "uksi/2011/1100":
            add("2", "2011-09-01", sections(3))
        if item == "uksi/2013/668":
            add("2", "2013-04-15", sections(8))
        if item == "uksi/2013/1573":
            add("2", "2013-07-03", sections(10))
    if (chapter, item) == (27, "uksi/2012/1841"):
        add("2/a", "2012-07-16", sections(*range(18, 24)))
        add("2/b", "2012-07-16", paras(None, 7, 8))
        add("2/b", "2012-07-16", (*sections(35), *paras(None, 5)), "qualified", "Only as to paragraphs 7 and 8")
    if (chapter, item) == (28, "uksi/2010/2480"):
        day = "2010-10-12"
        each("2", day, sections("2/2", "2/3", "2/4"), sections(13), sections(14), sections(17))
        add("2/e", day, sections("24/1", "24/2"), "qualified", "Only as to article 2(f)")
        add("2/f", day, paras(2, 21, 23, "24/3", "33/2"))
        add("3", "2011-04-01", ("schedule/1",), "qualified", "Only as to three paragraphs of inserted Schedule 1A")
    if chapter == 32:
        if item == AMENDED:
            add("2", "2010-07-29", (*sections(1, "2/1", "2/2", "2/3", "2/4", 3, 4, 5, 6, 8, 9, 10, 11,
                                             "12/1", "12/2", "12/3", 13), "schedule/1",
                                    *paras(2, *range(1, 10), *range(11, 27))))
            add("2", "2010-07-29", sections(14), "qualified", "Schedule 1 column 2")
            add("3", "2010-09-01", sections("2/5", "2/6", 7))
            add("3", "2010-09-01", (*sections(14), *paras(2, 10)), "qualified", "Schedule 2 column 2")
            add("4", "2011-01-01", sections("12/4"), "removed", "Omitted before appointment by SI 2010/3037")
            add("4", "2011-01-01", (*sections(14), "schedule/2"), "remainder", "Schedule 3 column 2")
        if item == "uksi/2011/1149":
            add("2", "2011-08-01", sections("12/4"))
    if chapter == 33:
        finance(item, add)
    if (chapter, item) == (38, "uksi/2011/2835"):
        day = "2012-03-31"
        add("2/a", day, sections(51))
        add("2/b", day, sections(52), "qualified", "Only as to section 51")
        add("2/c", day, paras(1, 11))
        add("2/d", day, ("schedule/2/part/2",), "remainder",
            "The power under section 55(2) covers only the part relating to section 51")
    require(rules, f"No review of {item} for chapter {chapter}")
    return rules


def parliamentary(item, add, each):
    related = "Only in so far as it relates to the provisions named by this article"
    remaining = "Only so far as not already in force"
    if item == "uksi/2010/1277":
        day = "2010-04-19"
        add("2/a", day, sections(26))
        add("2/b", day, sections(38), "qualified", related)
        add("2/c", day, ("schedule/3",))
        for sub, targets in (("i", [1]), ("ii", ["2/b"]), ("iii", ["4/1", "4/2/a"]),
                             ("iv", ["5/1", "5/3"]), ("v", ["7/1"])):
            add("2/d/" + sub, day, paras(5, *targets))
        add("2/d/v", day, paras(5, "7/4/d"), "qualified", "Insertion of paragraph 18(2)(e) only")
        day = "2010-05-07"
        each("3", day, sections(27), sections("28/1", "28/2", "28/3"), sections(30),
             sections("31/6"), sections(32), sections(36), sections(37))
        add("3/h", day, sections(38), "qualified", related)
        for sub, targets in (("i", ["2/a"]), ("ii", [3]), ("iii", ["4/2/b"]), ("iv", ["5/2"]),
                             ("v", [6]), ("vi", ["7/2", "7/3/c", "7/4/c"])):
            add("3/i/" + sub, day, paras(5, *targets))
    if item == "uksi/2010/1931":
        day = "2010-07-27"
        # Articles 4 and 5 affect the consultation requirement if the
        # Committee had not yet been constituted, independently of the day.
        each("3", day, sections("28/4"), sections(*(f"31/{n}" for n in range(1, 6))),
             sections(33), sections(34), sections(35))
        add("3/f", day, sections(38), "qualified", related)
        add("3/g", day, ("schedule/4",))
        add("3/h/i", day, paras(5, "4/3"))
        add("3/h/ii", day, paras(5, "7/3/b", "7/4/b", "7/5"))
        add("3/h/ii", day, paras(5, "7/4/d"), "remainder", remaining)
    if item == "uksi/2010/2703":
        # Part 1 sections 2(2) and 19 expressly give effect to the schedules.
        day = "2010-11-11"
        add("2/a", day, sections(*range(1, 20)))
        add("2/a", day, ("schedule/1", "schedule/2"), note="Via sections 2(2) and 19 of Part 1")
        add("2/b", day, sections(*range(20, 26)))
        add("2/c", day, sections(43, 44))
    if item == "uksi/2011/1274":
        day = "2011-05-24"
        add("2/a", day, sections(29))
        add("2/b", day, (*sections(38), "schedule/5"), "remainder", remaining)
        add("2/c", day, sections(39))
    if item == "uksi/2011/2485":
        day = "2011-10-24"
        add("2/2/a", day, sections(40), "qualified", related)
        add("2/2/b/i", day, paras(6, *range(1, 23)))
        add("2/2/b/ii", day, paras(6, *range(23, 35)))
        add("2/2/c/i", day, paras(6, "35/1", "35/2"))
        add("2/2/c/ii", day, paras(6, 36, 37, 42, 43, 44, 45, 46))
        add("2/2/c/iii", day, paras(6, "47/1"))
        add("2/2/c/iv", day, paras(6, "47/2"), "qualified", "Two textual insertions excluded")
        add("2/2/c/v", day, paras(6, "47/3"))
        add("2/2/c/vi", day, paras(6, 48, 49, 50))
    if item == "uksi/2011/46":
        day = "2011-01-19"
        add("3/a", day, sections("46/1"), "qualified", related)
        add("3/b/i", day, paras(7, 1, 2, 3), note="Article 4 preserves prior requests")
        # In this XML the letters under subparagraph (2) lack /2/ in IdURI.
        for sub, p in (("ii", "5/b"), ("iii", "5/4"), ("iv", 6)):
            add("3/b/" + sub, day, paras(7, p), "qualified", "Partial omission, insertion or exceptions")
    if item == "uksi/2012/3001":
        each("2", "2012-11-30", *(sections(*(f"{n}/{i}" for i in range(2, 6))) for n in (45, 46)))
        add("3/1/a", "2013-01-01", sections("45/1"), "qualified", "Except the scheduled records")
        add("3/1/b", "2013-01-01", (*sections("46/1"), "schedule/7"), "remainder", remaining)
    if item == "uksi/2013/2826":
        day = "2013-11-01"
        add("2/a", day, sections(40), "remainder", remaining)
        add("2/b/i", day, paras(6, "35/3"))
        add("2/b/ii", day, paras(6, 38, 39, 40, 41))
        add("2/b/iii", day, paras(6, "47/2"), "remainder", remaining)
    if item == "uksi/2014/3245":
        add("2", "2015-01-01", sections("45/1"), "remainder", "Remaining purposes")


def finance(item, add):
    if item == "uksi/2011/132":
        add("2/a", "2011-01-25", paras(11, "2/3", "2/5", "2/6", "2/12"))
        add("2/b", "2011-01-25", paras(11, 4, 6))
        add("3", "2011-01-25", paras(11, 10), "qualified", "Specified items of the tax table only")
    if item == "uksi/2011/2391":
        add("2/a", "2011-10-06", paras(10, 1, 5, 6, 10), "qualified",
            "Article 3(1) restricts the whole limb to item 6 and filing dates after 19 October 2011")
    if item == "uksi/2011/703":
        add("2", "2011-04-01", paras(10, 1, 4, 10), "qualified", "Pension returns and specified periods")
        add("2", "2011-04-06", paras(10, 1, 4, 10), "qualified", "Returns of specified kinds and years")
        add("3", "2011-04-06", paras(11, 1, 9), "qualified", "Specified taxes and years")
    if item == "uksi/2011/777":
        add("2", "2011-04-01", ("schedule/13",), "qualified", "Amendments only, subject to articles 3–8")
    if item == "uksi/2022/1277":
        add("2/2/c", "2023-01-01", paras(9, 1, 5), note="Separate application rules in regulation 3")
        add("2/2/d", "2023-01-01", paras(9, 4, 12), "qualified", "VAT scope of regulations 2 and 3")


def finance_parent(capture, original):
    preamble, parents = cohort.enabling_sources(capture)
    first = next(capture.root.iter(LEG + "Footnote"))
    power, = [e for e in original.root.iter(LEG + "P1") if e.get("id") == "section-26"]
    require(not parents and "sections 26(2) to 26(4) of the Finance (No. 3) Act 2010" in preamble
            and normalized(first) == "2010 c. 33 ."
            and "Schedule 10 comes into force on such day as the Treasury may by order appoint" in normalized(power),
            "Check the unlinked Treasury citation")
    return preamble


def remedy(owner, order, original, index, sources):
    """The preamble uses an unlinked footnote. Resolve this one instrument only."""
    item = order["item"]
    if order["status"] != "enablingCitationUnresolved" or item != "uksi/2011/2391":
        return False
    capture = audit.pinned(sources, order["original"])
    require(owner == "ukpga/2010/33" and capture.digest == read(PINS)[item]["sha256"], "Unexpected parent")
    preamble = finance_parent(capture, original)
    _, anchors = cohort.official_evidence(sources, {capture.url: capture.digest}, AS_OF)
    day, basis = cohort.verified_making_day(anchors[item], AS_OF)
    require(day == date(2011, 9, 29), "Treasury order making day changed")
    model = cohort.Order(item, capture, original, index, preamble, day, cohort.source_words(capture, item))
    stages, unresolved = cohort.order_appointments(model)
    order.update(status="read", parent=owner, order_xml=order["original"], appointment_edition=order["original"],
                 made=day.isoformat(), making_day_basis=basis, appointments=stages, unresolved=unresolved,
                 enabling_citation_review="Treasury power in s.26(2)–(4) and footnote 1 give 2010 c.33")
    return True


def academy(sources, changes, capture):
    require(len(changes) == 1, "Reassess the Academies commencement order")
    change, = changes
    stage, = change["stages"]
    require((change["affecting_act"], change["affecting_label"], change["affected_label"], change["type"])
            == (OMISSION, "art. 2", "Sch. 3 Table", "words omitted")
            and stage["qualification"] == "whole" and stage["day"] == "2010-12-22",
            "Review the Academies omission")
    control = feed_for(sources, OMISSION)
    ref = document(sources, OMISSION, "made")
    require(ref["sha256"] == "27ce1b169fdb7268bdad9d150aeb5decc739858bc8a359f3f508fe8890672f9b"
            and control["complete"] and control["unique_entries"] == 0, "Review the amendment order")
    amendment = audit.pinned(sources, ref)
    _, anchors = cohort.official_evidence(sources, {amendment.url: amendment.digest}, AS_OF)
    day, _ = cohort.verified_making_day(anchors[OMISSION], AS_OF)
    table, = [e for e in capture.root.iter(LEG + "Schedule") if e.get("id") == "schedule-3"]
    article, = [e for e in amendment.root.iter(LEG + "P1") if e.get("id") == "article-2"]
    require(cohort.enabling_sources(amendment)[1] == ["ukpga/2010/32"]
            and day and day.isoformat() == stage["day"] < "2011-01-01"
            and "In Column 1 of the table in Schedule 3" in normalized(article)
            and normalized(article).endswith("omit “Section 12(4)”.")
            and "Section 12 (4) Section 14" in normalized(table), "Wrong amendment target or date")
    return {"original": ref, "changes": control, "omitted": stage["day"], "effect": change["id"],
            "target": "section/12/4", "cancelled": "2011-01-01", "later_appointment": "uksi/2011/1149"}


def day_evidence(item, rule, capture, made):
    number = rule.article.split("/")[0]
    kind = "regulation" if item == "uksi/2022/1277" else "article"
    article, = [e for e in capture.root.iter(LEG + "P1") if e.get("id") == f"{kind}-{number}"]
    limb = kind + "-" + rule.article.replace("/", "-")
    require(sum(e.get("id") == limb for e in article.iter()) == 1, f"Unresolved clause {item}/{limb}")
    words = re.sub(r"(\d+)\s*(st|nd|rd|th)\b", r"\1", normalized(article))
    if not rule.day:
        require(item == "uksi/2012/736" and rule.quality == "qualified" and "2012" in words,
                "Unexpected non-calendar trigger")
        return "amendmentScopeOnly"
    day = date.fromisoformat(rule.day)
    require(made <= day <= AS_OF, "Unexpected calendar order")
    if item == "uksi/2012/3001" and number == "2" or item == "uksi/2010/1705" and rule.quality == "qualified":
        require("day after the day on which this Order is made" in words and day == made + timedelta(days=1),
                "Incorrect day after making")
        return "dayAfterMaking"
    require(re.search(r"\b" + day.strftime("%-d %B %Y") + r"\b", words), f"Check date for {item}/{rule.article}")
    return "express"


def split_repeals(sources, capture):
    """Section 55(2) leaves the s.48(1)(c) omission on the general date."""
    owner = "ukpga/2010/38"
    original = read(intake.INTAKE)["acts"][owner]["original"]
    dated = read(intake.DATES)["by_act"][owner]
    for ref in (original, dated):
        doc = audit.pinned(sources, ref)
        words = {e.get("id"): normalized(e) for e in doc.root.iter()
                 if e.get("id") in {"section-48-1-c", "section-55", "schedule-2-part-2"}}
        require("omit sub-paragraph (2)(f)" in words["section-48-1-c"]
                and "In Schedule 7— paragraph 5(2)(f)" in words["schedule-2-part-2"]
                and "including Schedules 1 and 2" in words["section-55"]
                and "Part 2 of Schedules 1 and 2, so far as relating to section 51" in words["section-55"],
                "Review section 55 and the mixed repeals table")
    notes = [normalized(e) for e in doc.root.iter(LEG + "Commentary")]
    require(any("Sch. 2 Pt. 2 in force for specified purposes at 17.12.2010" in n for n in notes)
            and any("Sch. 2 Pt. 2 in force at 31.3.2012" in n for n in notes)
            and "which are not already in force" in normalized(capture.root), "Review mixed commencement")
    return {"first_limb": "2010-12-17", "remaining_limb": "2012-03-31",
            "primary": [original["sha256"], dated["sha256"]]}


def check(owner, order, index, sources):
    item = order["item"]
    pin = read(PINS)[item]
    require(order["status"] == "read" and order["parent"] == owner == pin["owner"]
            and order["original"]["sha256"] == pin["sha256"], f"Check order identity at {item}")
    capture = audit.pinned(sources, order["original"])
    changes = order["later_order_effects"]
    feed = order["order_change_feed"]
    require(feed["complete"] and feed == feed_for(sources, item), f"Order control changed for {item}")
    amendment = None
    if item == AMENDED:
        amendment = academy(sources, changes, capture)
    else:
        require(not changes and order["authority_status"] == "noLaterOrderEffectRecorded", f"Review changes for {item}")
    stage_list = []
    for rule in readings(int(owner.split("/")[-1]), item):
        require(all(p in index.paths or p == "whole" for p in rule.targets), f"Target missing for {rule}")
        basis = day_evidence(item, rule, capture, date.fromisoformat(order["made"]))
        kind = "regulation" if item == "uksi/2022/1277" else "article"
        clause = f"{item}/{kind}/{rule.article}"
        stage_list.append({**asdict(rule), "basis": basis, "clause": clause})
    split = split_repeals(sources, capture) if item == "uksi/2011/2835" else None
    return {"split_repeals": split, "parent": owner, "original": order["original"], "made": order["made"], "changes": feed,
            "amendment": amendment, "readings": stage_list}


def bindings(owner, review):
    for reading in review["readings"]:
        if reading["quality"] == "removed" or not reading["day"]:
            continue
        roots = tuple(owner if r == "whole" else owner + "/" + r for r in reading["targets"])
        yield (audit.Authority(reading["clause"], reading["day"], roots, (), None, reading["quality"]),
               review["original"])


def supplemental(owner, orders, index, sources):
    for order in orders:
        yield from bindings(owner, check(owner, order, index, sources))


def reviewed_changes(owner, orders, index, sources):
    for order in orders:
        if order["item"] == AMENDED:
            yield from bindings(owner, check(owner, order, index, sources))


def roster(sources):
    feeds = read(intake.EFFECTS)["feeds"]
    pins = read(PINS)
    owners = {k for k in feeds if k.startswith("ukpga/") and k not in ("ukpga/2010/15", "ukpga/2010/29")}
    result = {}
    for owner in sorted(owners):
        wanted = appointment_items(sources, {"acts": {owner: {"effects": feeds[owner]}}})
        if wanted:
            result[owner] = wanted
    require(result.keys() == OWNERS and len(pins) == sum(map(len, result.values())) == 46
            and {k: v["owner"] for k, v in pins.items()} == {k: owner for owner, items in result.items() for k in items},
            "Unexpected order roster")
    return result


def read_all(sources):
    orders = {}
    primary = read(intake.INTAKE)["acts"]
    for owner, items in roster(sources).items():
        original = audit.pinned(sources, primary[owner]["original"])
        index = provisions(original)
        refs = {item: document(sources, item, "made") for item in sorted(items)}
        controls = {item: feed_for(sources, item) for item in sorted(items)}
        for order in cohort.appointment_sources(owner, original, items, refs, controls, sources, index, {}):
            remedy(owner, order, original, index, sources)
            orders[order["item"]] = check(owner, order, index, sources)
    return orders


def proof(orders):
    lines = ["import UKLaw.Legislation.WestminsterOrders2010", "",
             "open UKLaw.Legislation.WestminsterOrders2010", ""]
    for order in orders.values():
        for rule in order["readings"]:
            lines.append("-- " + rule["clause"] + " → " + ", ".join(rule["targets"]))
            day = day_term(rule["day"]) if rule["day"] else None
            expected = {"whole": f".firstDay {day}", "remainder": f".byDay {day}"}.get(rule["quality"], ".withheld")
            argument = f"(some {day})" if day else "none"
            lines.append(f'example : project .{rule["quality"]} {argument} = {expected} := by decide +kernel')
            if rule["basis"] == "dayAfterMaking":
                lines.append(f'example : ({day_term(order["made"])} : Std.Time.PlainDate).addDays 1 = {day} '
                             ':= by decide +kernel')
    lines += ["", "-- Boundaries in the reviewed articles"]
    for row in (
        ("academy", "2010-12-22", "(.revokedBeforeStart, .scheduled)"),
        ("academy", "2011-01-01", "(.revokedBeforeStart, .scheduled)"),
        ("academy", "2011-07-31", "(.revokedBeforeStart, .scheduled)"),
        ("academy", "2011-08-01", "(.revokedBeforeStart, .commencedByDay)"),
        ("earlierFOI", "2011-01-18", ".established"), ("earlierFOI", "2011-01-19", ".ruledOut"),
        ("warningSaved", "2010-10-11", ".established"), ("warningSaved", "2010-10-12", ".ruledOut"),
        ("construction .established", "2011-10-19", ".ruledOut"),
        ("construction .established", "2011-10-20", ".established"),
        ("construction .unverified", "2011-10-20", ".unverified"),
    ):
        fn, iso, expected = row
        arg = day_term(iso) if fn == "academy" else f"(some {day_term(iso)})"
        lines.append(f"example : {fn} {arg} = {expected} := by decide +kernel")
    for ruling in ("earlierFOI none = .unverified", "warningSaved none = .unverified",
                   "construction .established none = .unverified", "registry .unverified = none",
                   "mustConsult .established .unverified = .unverified",
                   "mustConsult .established .established = .established"):
        lines.append(f"example : {ruling} := by decide +kernel")
    for purpose, r in zip(("established", "ruledOut"), orders["uksi/2023/792"]["readings"][:2], strict=True):
        lines.append(f'example : registry .{purpose} = some {day_term(r["day"])} := by decide +kernel')
    return "\n".join(lines) + "\n"


def review(sources):
    orders = read_all(sources)
    rules = [r for o in orders.values() for r in o["readings"]]
    require(len(orders) == 46 and {o["parent"] for o in orders.values()} == OWNERS, "Different reviewed set")
    counts = Counter(r["quality"] for r in rules)
    require(counts == {"whole": 92, "remainder": 13, "qualified": 60, "removed": 1}, "Review orders")
    require([(r["targets"], r["day"]) for r in orders["uksi/2011/1149"]["readings"]]
            == [(("section/12/4",), "2011-08-01")], "Check later Academy order")
    return {"as_of": str(AS_OF), "counts": {"orders": len(orders), "acts": len(OWNERS),
            "readings": len(rules), **counts, "target_mentions": sum(len(r["targets"]) for r in rules)},
            "orders": orders, "official_source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in (PINS, MODEL, Path("audit/westminster_orders_2010.py"),
                             Path("audit/numbering_2010.py"), Path("audit/primary_cohort.py"),
                             Path("UKLaw/Interpretation/EventCommencement.lean"), intake.INTAKE, intake.EFFECTS, intake.DATES)}}


def run(output=OUTPUT, expected=None):
    info = review(OfficialSources(CACHE / "official", offline=True))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        code = proof(info["orders"])
        path = work / "Checked.lean"
        path.write_text(code, encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.WestminsterOrders2010"], check=True)
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        info.update(proof_sha256=digest(path), kernel_checks=code.count("example :"))
        json_file(work / "coverage.json", info)
        for name in ("Checked.lean", "coverage.json"):
            content = (work / name).read_bytes()
            if expected:
                require(content == (expected / name).read_bytes(), f"Review Westminster orders at {name}")
            if output != expected:
                output.mkdir(exist_ok=True, parents=True)
                (output / name).write_bytes(content)
    return info


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(json.dumps(run(args.output, args.expect)["counts"], indent=2))
