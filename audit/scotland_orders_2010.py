"""Scottish instruments appointing dates for 2010 Acts of the Scottish Parliament.

Whole-scope, remaining-purpose and restricted starts are separate. The annual callbacks
accept an instrument only with its own complete, independently re-read changes history.
"""

import argparse
import re
import subprocess
from collections import Counter
from dataclasses import asdict
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import measure_scope_2011 as scope
from .annual_timing_2011 import read
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .measure_scope_2011 import paras, part, span
from .measure_scope_2011 import sections as sec
from .primary_cohort import appointment_sources, authority_passages
from .primary_commencement import read_assent
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .scotland_orders_2011 import LIMITED, REMAINING, Group, appointment, limbs, parts
from .sources import ATOM, CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

OUTPUT = Path("results/2026-12-11/primary-2010/scotland-orders")
REVIEW = OUTPUT / "review.json"
REVIEW_SHA = "60ff43b7a8771e7a0e9e7cf8de560f656aa94ab318180000e1931b528fb1c45b"
POWERS = {1: "35/2", 2: "22/2", 3: "43/3", 5: "168/1", 6: "17/3", 8: "134/7", 10: "58/3",
          13: "206/1", 14: "57/2", 16: "150/2", 17: "166/2", 18: "18/1"}
ACTS = {f"asp/2010/{n}": f"section/{power}" for n, power in POWERS.items()}
TOBACCO = "ssi/2010/345"
ALCOHOL = "ssi/2011/149"
JUSTICE = "ssi/2011/178"
SIX, NINE = "ssi/2010/413", "ssi/2011/354"
HOUSING = "ssi/2012/39"


def schedules(*numbers):
    return tuple(f"schedule/{n}" for n in numbers)


def general(item, index):
    if item == "ssi/2010/195":
        # Art.2(2) excludes statutory arbitration, except for s.17. Art.6 deems
        # only a limited application of s.36 and keeps the same exclusion.
        day = "2010-06-07"
        yield Group("2/2", day, sec(17), date_source="article/2/1")
        yield Group("2/1", day, sec(1, 36) + span(3, 16) + span(18, 30) + schedules(1, 2), LIMITED)
        yield Group("6", day, sec(36), LIMITED)
    elif item == "ssi/2010/70":
        yield Group("2", "2010-04-05", span(1, 18) + schedules(1, 2, 3), REMAINING)
    elif item == TOBACCO:
        # The two changes to arts.3 and 4 leave the appointment table unchanged.
        october, april, later = "2010-10-24", "2011-04-01", "2011-10-01"
        yield Group("2/1", october, sec(24), date_source="schedule")
        yield Group("2/2", october, sec(4, 8, 11, 19, 27) + schedules(1), LIMITED, "schedule")
        yield Group("2/1", april, sec(5, 6, 7, 10, 12, 13, 14, 25, 26) + span(28, 36), date_source="schedule")
        yield Group("2/2", april, sec(4, 8, 11, 27) + schedules(1), REMAINING, "schedule")
        yield Group("2/1", later, span(15, 18) + span(20, 23), date_source="schedule")
        yield Group("2/2", later, sec(19), REMAINING, "schedule")
    elif item == "ssi/2010/372":
        yield Group("2/a", "2010-11-08", sec(38, 39), LIMITED)
        yield Group("2/b", "2010-12-22", span(37, 39), REMAINING)
    elif item == "ssi/2013/38":
        yield Group("2/a", "2013-02-26", span(1, 3), LIMITED)
        yield Group("2/b", "2013-04-29", span(1, 3), LIMITED)
        yield Group("2/c", "2015-04-06", span(1, 3), REMAINING)
    elif item == "ssi/2013/106":
        # Art.2 replaced s.9 before art.3 appointed the new text. A start
        # of the replacement cannot establish one for the original version.
        yield Group("3", "2013-04-29", sec(9), LIMITED)
    elif item == "ssi/2010/314":
        yield Group("3", "2010-09-30", span(1, 6) + sec(8))
        yield Group("4", "2010-10-03", sec(7))
        yield Group("5", "2010-09-07", sec(13))
        yield Group("5", "2010-09-07", sec("9/2", 11), LIMITED)
        yield Group("6", "2010-11-15", part(index, 2), REMAINING)
    elif item == "ssi/2011/17":
        # Art.4 reserves a limited January purpose. Only provisions outside
        # that limited group are here assigned a whole April start.
        january, april = "2011-01-26", "2011-04-06"
        yield Group("4/a", january, sec("27/1", "27/2/a", "27/3"), LIMITED)
        yield Group("4/b", january, span(28, 32), LIMITED)
        yield Group("4/c", january, sec(37), LIMITED)
        yield Group("3/a", april, part(index, 2) + schedules(2), REMAINING)
        yield Group("3/a", april, sec("27/2/b", "27/2/c", "27/2/d", "27/2/e", "27/2/f") +
                    limbs(27, 4, 6) + span(33, 36) + schedules(3, 4))
        yield Group("3/b", april, part(index, 4))
        yield Group("3/c", april, part(index, 5))
        yield Group("3/d", april, sec("55/3"))
    elif item == ALCOHOL:
        # The purpose printed next to s.11(2) names (a) only. Paragraph
        # (b) is separate. Sections 11 and 11(2) do not get a whole date.
        first = "2011-10-01"
        yield Group("2/1", first, span(2, 8) + sec(10, "11/1", "11/2/b") + limbs(11, 5, 7)
                    + span(13, 16), date_source="schedule")
        yield Group("2/2", first, sec(9, "11/2/a", "11/3", "11/4"), LIMITED, "schedule")
        yield Group("2/1", "2012-04-01", sec(12), date_source="schedule")
    else:
        raise ValueError(f"No reviewed Scottish order {item}")


def justice_six():
    # SSI 2010/413. Articles 3–8 preserve earlier events in addition
    # to the column 4 limits. The trigger in Sch.2 para.38 has no fixed date.
    december = "2010-12-13"
    full = sec(28, 30, 31, 34, 39, 40, 41, 56, 59, 60, 64, 71, 93, 99, 101, 104, 105, 111, 112, 113, 114, 173,
               "184/1", "184/3/a/i", "184/3/b", 185, "188/1", 193, "195/1", 198, 199)
    full += paras(6, 1, 3, 4, "6/1", "6/2", 16) + paras(7, 4, 5, 13, 49, 86)
    limited = sec(16, 23, 25, 26, 29, 37, 45, 80, 180, 181, 183, "184/2", "184/3/a/ii", 187, "188/3", 192, 194,
                  "195/2", "195/3", 196) + paras(6, 5, "6/3", 7, 8, 11, 12, 13, 14, 15, 18)
    yield Group("2/1", december, full, date_source="schedule")
    yield Group("2/2", december, limited, LIMITED, "schedule")
    yield Group("2/2", december, schedules(4), LIMITED, "schedule", paras(4, 12))
    yield Group("2/1", "2011-01-10", span(94, 96) + paras(7, 48), date_source="schedule")
    yield Group("2/2", "2011-02-01", sec(14, 17, 20, 21) + schedules(2), LIMITED, "schedule", paras(2, 38))
    yield Group("2/2", "2011-02-28", sec(178, 182), LIMITED, "schedule")
    yield Group("2/2", "2011-04-01", sec("14/1"), LIMITED, "schedule")


def justice_eight():
    # SSI 2011/178 art.2(2) expressly subjects the schedule to both column 4 and
    # arts.3–10. Preserve proceedings and date limits even for otherwise blank cells.
    march, june, august = "2011-03-28", "2011-06-06", "2011-08-01"
    amendments = paras(7, 1, 2, 3, 6, 11, 12, 14, 15, *range(17, 24), 25, *range(27, 32),
                       34, 35, 36, 44, 45, 47, *range(50, 57), 59, 60, 61, 63, 64, 65, 67,
                       68, 69, 72, 74, *range(77, 84))
    full = (sec(19, 27, 32, 33, "35/4", "36/2", "36/3", "42/2", "42/3", 47, 49, 51, 52, 61, 72, 75,
                84, 89, 90, 106, 107, 203) + limbs(24, 1, 3) + limbs(102, 3, 6) + schedules(5) + amendments)
    limits = (sec(15, 22, "24/4", "24/5", "35/1", "35/2", "35/3", "36/1", "36/4", "42/1", 46, 48, 50, 53,
                  55, 57, 58, 62, 73, 74, 76, "77/1", "77/2/a", "77/3", 78, 79, 81, 86, 87, 88, 91,
                  "102/1", "102/2", 115, "172/4/a", "172/5", "172/6", 175, 186, "188/2", 191)
              + span(65, 70) + limbs(172, 1, 3) + paras(7, 24))
    yield Group("2/1", march, full, date_source="schedule")
    yield Group("2/2", march, limits, LIMITED, "schedule")
    yield Group("2/2", "2011-04-15", sec(80), LIMITED, "schedule")
    yield Group("2/1", june, sec(116, 167) + span(150, 165), date_source="schedule")
    yield Group("2/2", june, sec(54, 85, 166) + span(117, 140), LIMITED, "schedule")
    yield Group("3", june, span(141, 149), LIMITED, "schedule")
    yield Group("2/1", august, sec("77/2/b", "77/2/c") + paras(7, 33), date_source="schedule")
    yield Group("2/2", august, sec("77/1", 82), LIMITED, "schedule")
    yield Group("2/2", "2011-10-01", sec(189, 190), LIMITED, "schedule")
    yield Group("2/1", "2012-04-01", sec(176), date_source="schedule")
    # Article 10 preserves some pending applications under the late-hours change.
    yield Group("2/2", "2012-10-01", sec(177), LIMITED, "schedule")


def justice(item):
    if item == "ssi/2010/297":
        yield Group("2", "2010-08-16", sec("178/3/e"), LIMITED)
    elif item == "ssi/2010/339":
        yield Group("2", "2010-10-06", sec(38, 97))
    elif item == "ssi/2010/344":
        yield Group("2/b/i", "2010-10-12", sec("108/1"), LIMITED)
        yield Group("2/b/ii", "2010-10-12", sec("108/4"))
    elif item == "ssi/2010/357":
        yield Group("2/b", "2010-12-01", sec(43, 44, 63))
    elif item == "ssi/2010/385":
        # Arts.3 and 4 provide for pending proceedings separately.
        yield Group("2", "2010-11-05", sec(83))
    elif item == SIX:
        yield from justice_six()
    elif item == "ssi/2011/157":
        yield Group("2/b", "2011-02-28", sec(108), REMAINING, "article/1/2")
    elif item == NINE:
        # SSI 2011/366 removes the s.184 row. Art.5 limits Sch.6 paras.2 and 17.
        day = "2011-11-01"
        full = sec(100, 103, "109/1", "109/2", "109/4", "110/1", "110/3", "110/4", "110/5", 174)
        yield Group("2/1", day, full + paras(7, 7, 9, 10), date_source="schedule")
        yield Group("2/2", day, sec("109/3", "110/2", 195) + paras(6, 2, 9, 10, 17), LIMITED, "schedule")
    elif item == "ssi/2012/160":
        # Art.3 requires proceedings commenced on or after the named date.
        yield Group("3", "2012-06-25", span(168, 171) +
                    paras(7, 8, 16, 32, *range(37, 44), 46, 51, 57, 58, 62, 66, 71, 73, 75, 76, 84, 85, 87), LIMITED)
    elif item == "ssi/2013/214":
        # Art.3(2) saves an earlier class of notification under the inserted text.
        yield Group("2", "2013-07-08", sec("102/1", "102/2"), REMAINING)
    elif item == JUSTICE:
        yield from justice_eight()
    elif item == "ssi/2015/177":
        yield Group("2/a", "2015-05-07", sec("1/1"))
        yield Group("2/b", "2015-05-07", sec("1/2"), LIMITED)
        yield Group("2/c", "2015-05-07", paras(1, 2), LIMITED)
    elif item == "ssi/2021/355":
        yield Group("2", "2021-11-08", sec(98))
    elif item == "ssi/2017/445":
        yield Group("2", "2018-03-30", sec(179))
    elif item == "ssi/2015/336":
        # Paragraphs (c) and (d) are appointments for a different Act.
        yield Group("2/a", "2015-10-19", span(1, 13), REMAINING, "article/1/2")
        yield Group("2/b", "2015-10-19", schedules(1), REMAINING, "article/1/2")
    elif item == "ssi/2018/102":
        yield Group("2/a", "2018-06-29", sec(184), REMAINING)
        # Article 4 preserves outstanding inspections and investigations.
        yield Group("2/b", "2018-06-29", sec(197))
    else:
        raise ValueError(f"No Justice review for {item}")


def groups(owner, item, index):
    if owner == "asp/2010/5":
        return marine(item)
    if owner == "asp/2010/8":
        return public_services(item, index)
    if owner == "asp/2010/13":
        return justice(item)
    if owner == "asp/2010/14":
        return crofting(item)
    if owner == "asp/2010/16":
        return legal_services(item, index)
    if owner == "asp/2010/17":
        return housing(item, index)
    return general(item, index)


def review():
    require(digest(REVIEW) == REVIEW_SHA, "Scottish instrument manifest changed")
    return read(REVIEW)


def parent(owner, row, index, sources):
    enacted = pinned(sources, row["original"])
    key = ACTS[owner]
    words = authority_passages(enacted, owner)[0]
    require(index == provisions(enacted) and words[key] == row["power"]
            and "order" in words[key] and ("appoint" in words[key] or "in accordance with provision" in words[key])
            and enacted.url == xml_url(owner, "enacted") and read_assent(enacted)["day"] == row["assent"],
            f"Check Scottish Act or power at {owner}")
    if owner == "asp/2010/8":
        require("before the expiry of the period of 12 months beginning with Royal Assent" in words["section/134/8"]
                and row["assent"] == "2010-04-28", "Check restrictions on early appointments")
    return enacted


def verify_capture(owner, order, record, sources):
    item = order["item"]
    receipt = record["original"]
    require(order.get("status") == "read" and order["parent"] == record["owner"] == owner
            and order["order_xml"] == order["original"] == order["appointment_edition"] == receipt
            and order["made"] == record["made"], f"Check the accepted edition of {item}")
    original = pinned(sources, receipt)
    preamble, acts = enabling_sources(original)
    number, limb = ACTS[owner].split("/")[1:]
    require(acts == record["parents"] and owner in acts and preamble == record["power"]
            and "Scottish Ministers" in preamble and f"{number}({limb})" in preamble.replace(" ", "")
            and original.url == xml_url(item, "made")
            and identifier(original.root.get("DocumentURI", "")) == item + "/made"
            and [node.get("Date") for node in original.root.iter(META + "Made")] == [record["made"]],
            f"Different subject, maker or power at {item}")
    return source_words(original, item)


def reviewed_scope(owner, item, index, words, made, group):
    if owner == "asp/2010/8" and made < "2011-04-28":
        reserved = sec(3, 130, 131) + schedules(2, 3)
        require(not any(p == q or p.startswith(q + "/") for p in group.includes for q in reserved),
                "Check Public Services Reform s.134(8) waiting period")
    if item == "ssi/2010/385":
        clause = "article/" + group.article
        require(words[clause] == (("Section83 of the 2010 Act comes into force on the day after the day on which "
                                  "this Order is made."),)
                and date.fromisoformat(made) + timedelta(days=1) == date.fromisoformat(group.day),
                "Check relative appointment")
        return scope.authority(owner, index, f"{item}/{clause}", group.day, group.includes, group.exclusions,
                               ("scotland",), group.quality), clause
    return appointment(owner, item, index, words, made, group)


def revised_tobacco(sources, order, refs, original):
    first, second = "ssi/2011/131", "ssi/2013/106"
    item = TOBACCO
    records = changes(sources, order["order_change_feed"], item)
    later = [e for e in records if e["type"] != "coming into force" or e["affecting_act"] != item]
    require(later == order["later_order_effects"] and len(later) == 3, "Wrong change record for " + item)
    keys = set()
    for e in later:
        stage, = e["stages"]
        require(stage["qualification"] == "whole" and not e["savings"] and not stage["commencing_savings"],
                "Review qualification at " + item)
        keys.add((e["affected_label"], e["type"], e["affecting_act"], e["affecting_label"], stage["day"]))
    require(keys == {("art. 4", "words substituted", first, "art. 2", "2011-02-21"),
                     ("art. 3", "revoked", second, "art. 4(a)", "2013-04-29"),
                     ("art. 4", "revoked", second, "art. 4(a)", "2013-04-29")}, "Review Tobacco changes")
    amendment = pinned(sources, refs["tobacco"]["amendment"])
    revocation = pinned(sources, refs["orders"][second]["original"])
    for doc, key in [(amendment, first), (revocation, second)]:
        require(doc.url == xml_url(key, "made") and "asp/2010/3" in enabling_sources(doc)[1]
                and item in {identifier(n.get("URI", "")) for n in doc.root.iter(LEG + "Citation")},
                "Check amending instrument " + key)
    words = source_words(revocation, second)
    require(source_words(amendment, first)["article/2"][0].startswith("In article 4 of the Tobacco")
            and words["article/4"][0] == "The following are revoked—"
            and words["article/4/a"][0].startswith("articles 3 and 4 of the Tobacco")
            and "paragraphs (a) and (b) come into force on 29th April 2013" in words["article/1/2/a"][0],
            "Review changes to the earlier Tobacco order")
    edition = refs["tobacco"]["revised"]
    doc = pinned(sources, edition)
    revised = source_words(doc, item)
    different = {p for p in revised.keys() | original.keys() if revised.get(p) != original.get(p)}
    require(doc.url == xml_url(item, "2026-12-11") and different ==
            {"article/3", "article/3/a", "article/3/b", "article/3/c", "article/4"}
            and all(key not in revised for key in different), "Review amended appointment scope")
    return revised, edition


def accepted(owner, orders, index, sources, amended):
    if owner not in ACTS:
        return ()
    result = {}
    refs = None
    status = "laterOrderEffectsNeedReview" if amended else "noLaterOrderEffectRecorded"
    for order in orders:
        item = order["item"]
        if (order.get("status") != "read" or order.get("authority_status") != status
                or not order.get("order_change_feed", {}).get("complete")
                or (amended and item not in AMENDED)
                or (not amended and (item in AMENDED or order.get("later_order_effects")))):
            continue
        if refs is None:
            refs = review()
            parent(owner, refs["acts"][owner], index, sources)
        require(item in refs["orders"], f"Unreviewed Scottish appointment {item}")
        record = refs["orders"][item]
        words = verify_capture(owner, order, record, sources)
        edition = record["original"]
        if amended:
            words, edition = AMENDED[item](sources, order, refs, words)
        else:
            history = changes(sources, order["order_change_feed"], item)
            require(all(e["type"] == "coming into force" and e["affecting_act"] == item for e in history),
                    f"Later change at {item}")
        for group in groups(owner, item, index):
            rule, _ = reviewed_scope(owner, item, index, words, order["made"], group)
            result[rule] = edition
    return tuple(result.items())


def supplemental(owner, orders, index, sources):
    """Provide replacement scopes only for orders which pass their changes controls."""
    return accepted(owner, orders, index, sources, False)


def reviewed_changes(owner, orders, index, sources):
    """Only amended orders whose later history is independently reconstructed."""
    return accepted(owner, orders, index, sources, True)


def marine(item):
    # The named paragraphs of Schedule 4 are the entire subject of the
    # relevant slice of s.167. Do not assign a single day to the parent.
    if item == "ssi/2010/230":
        july, september, january = "2010-07-01", "2010-09-01", "2011-01-31"
        for letter, roots in zip("abcdefg", (span(3, 18), span(67, 105), sec("131/4"), sec(132), span(134, 149),
                                              span(151, 156), span(162, 164)), strict=True):
            yield Group("2/" + letter, july, roots)
        yield Group("2/h", july, sec(167), LIMITED)
        yield Group("2/h", july, paras(4, *range(5, 10)))
        for letter, roots in zip("abcde", (span(110, 112), span(114, 116), sec(120), span(122, 125),
                                            sec("128/4")), strict=True):
            yield Group("3/" + letter, september, roots)
        for letter, roots in zip("abcdefg", (span(107, 109), sec(113), span(117, 119), sec(121),
                                              sec(126, 127), limbs(128, 1, 3), sec(129, 130)), strict=True):
            yield Group("4/" + letter, january, roots)
    elif item == "ssi/2011/58":
        yield Group("2/a", "2011-02-24", span(158, 161))
        yield Group("2/b", "2011-02-24", sec(167), LIMITED)
        yield Group("2/b", "2011-02-24", paras(4, *range(10, 14)))
        yield Group("3/a", "2011-04-06", span(20, 63))
        yield Group("3/b", "2011-04-06", limbs(131, 1, 3))
        yield Group("3/c", "2011-04-06", sec(150))
        yield Group("3/d", "2011-04-06", sec(167), LIMITED)
        yield Group("3/d", "2011-04-06", paras(4, 1, 2, 3))
    elif item == "ssi/2013/276":
        yield Group("2", "2013-11-01", sec(167), LIMITED)
        yield Group("2", "2013-11-01", paras(4, 4))
    else:
        raise ValueError(f"No Marine review for {item}")


def public_services(item, index):
    if item == "ssi/2010/221":
        yield Group("3/1", "2010-07-01", span(36, 43) + schedules(9, 10))
        yield Group("3/2", "2010-08-01", sec(1, 2) + span(4, 12) + span(14, 30) + sec(107) +
                    span(119, 124) + span(126, 129) + schedules(1, 5, 6, 7, 15))
        yield Group("3/3", "2010-08-01", sec(44, 108, "110/1", 111) + paras(11, *range(1, 15))
                    + schedules(16, 18), LIMITED, "article/3/2")
    elif item == "ssi/2010/321":
        yield Group("3/1", "2010-10-01", span(31, 35) + sec(112, 113, 114, 118) + schedules(8, 13, 19, 20))
        yield Group("3/2", "2010-10-01", span(44, 102) + span(104, 106) + sec(108, 110, 111, 115, 116, 117, 125)
                    + schedules(11, 12, 14, 16, 17, 18), LIMITED, "article/3/1")
    elif item == "ssi/2011/122":
        # Ss.103 and 109 were already in force under s.134(2).
        yield Group("2/1", "2011-04-01", span(44, 102) + span(104, 106) + sec(111, 115, 116, 117)
                    + schedules(11, 12, 14, 16, 17, 18), REMAINING, exclusions=paras(14, "35/a"))
        yield Group("2/2", "2011-04-01", sec(108, 110), LIMITED, "article/2/1")
    elif item == "ssi/2011/278":
        for letter, p in zip("abcde", sec(3, 130, 131) + schedules(2, 3), strict=True):
            yield Group("2/" + letter, "2011-08-15", (p,))
    elif item == "ssi/2011/30":
        # Art.3(3) refers only to paragraph (1), although paragraphs (1)
        # and (2) both make commencement subject to it. Keep both limits.
        for article, day, numbers in [
                ("3/1", "2011-01-31", (2, 3, 8, 10, 11, 12, 13, 15, *range(20, 34))),
                ("3/2", "2011-04-01", (4, 5, 6, 7, 14, 16, 17, 18, 19))]:
            yield Group(article, day, paras(4, *numbers))
            yield Group(article, day, sec(13) + paras(4, 1, 9), LIMITED)
    elif item == "ssi/2012/218":
        # Art.2 says all purposes, following the 2010 subordinate legislation purpose.
        yield Group("2", "2012-11-01", sec(125), REMAINING)
    elif item in ("ssi/2016/22", "ssi/2024/131"):
        # Both pairs retain the independent ambulance service exception.
        # Section 109 was already in force under s.134(2).
        first, next_day = (("2016-04-01", "2017-04-01") if item == "ssi/2016/22"
                           else ("2024-06-19", "2025-06-19"))
        yield Group("2/1", first, sec(108, 110), LIMITED)
        yield Group("2/2", next_day, sec(108, 110), LIMITED)
    else:
        raise ValueError(f"No public services review for {item}")


PUBLIC, FIRST, WATER = "asp/2010/8", "ssi/2010/221", "ssi/2011/278"
EXTENSIONS = ("ssi/2015/234", "ssi/2020/140", "ssi/2025/97")
MODEL = "UKLaw.Legislation.ScotlandOrders2010"


def check_extension(item, doc, previous):
    power, parents = enabling_sources(doc)
    plain = power.replace(",", "")
    require(parents == [PUBLIC] and "Scottish Ministers" in plain and "section 134(4)" in plain
            and "section 133(2)" in plain and "laid before and approved by resolution of the Scottish Parliament" in plain,
            "Review approval recital " + item)
    made, = [e.get("Date") for e in doc.root.iter(META + "Made")]
    stamp, = doc.root.iter(LEG + "MadeDate")
    signature, = doc.root.iter(LEG + "DateSigned")
    require(printed_date(text(stamp)) == printed_date(text(signature)) == (made,) and signature.get("Date") == made,
            "Review dates of making at " + item)
    words = source_words(doc, item)
    a, b = (words["article/" + i][0] for i in ("1", "2"))
    require("comes into force on the day after the day on which it is made" in a
            and "sections 14 to 30" in b and "schedules 5 to 7" in b
            and "extended for the period of 5 years beginning with the date on which this Order is made" in b,
            "Review start, subject or extension period " + item)
    start = date.fromisoformat(made)
    effective = start + timedelta(days=1)
    exclusive = start.replace(year=start.year + 5)
    stated = [n.get("Date") for e in doc.root.iter(META + "ComingIntoForce") for n in e.iter() if n.get("Date")]
    require((not stated or stated == [str(effective)]) and effective < previous < exclusive,
            "Review a late or different extension " + item)
    return {"made": made, "effective": str(effective), "last_included": str(exclusive - timedelta(days=1)),
            "day_after_period": str(exclusive), "recites_approval": True}


def sunset(sources, refs):
    original = pinned(sources, refs["acts"][PUBLIC]["original"])
    dated = pinned(sources, refs["sunset"]["dated"])
    w, d = (authority_passages(doc, PUBLIC)[0] for doc in (original, dated))
    require(dated.url == xml_url(PUBLIC, "2026-12-11") and
            {k: v for k, v in w.items() if k.startswith(("section/133/", "section/134/"))} ==
            {k: v for k, v in d.items() if k.startswith(("section/133/", "section/134/"))}, "Review extension power")
    for clause, fragment in [
            ("133/1/a", "must be exercised by statutory instrument"),
            ("133/2", "laid before, and approved by resolution of, the Parliament"),
            ("133/2/d", "order is to be made under section 134(4)"),
            ("134/2", "Sections 103, 109, 132 and 133 and this section come into force on Royal Assent"),
            ("134/3", "Sections 14 to 30 and schedules 5, 6 and 7 cease to have effect 5 years after the date"),
            ("134/3", "(or the last of them) come into force"),
            ("134/4", "on one or more occasion"),
            ("134/5/a", "must be made before the end of the period"),
            ("134/5/b", "5 years beginning with the day the order is made"),
            ("134/6", "does not affect any order made under section 14 or 17(1)"),
            ("134/8", "section 3, 130 or 131 or schedule 2 or 3")]:
        require(fragment in w["section/" + clause], "Changed Public Services Reform s." + clause)
    base = pinned(sources, refs["orders"][FIRST]["original"])
    table, = base.root.iter("{http://www.w3.org/1999/xhtml}tbody")
    targets = {"Sections 14 to 30", "Schedule 5", "Schedule 6", "Schedule 7"}
    found = [(text(r[0]), text(r[2])) for r in table if text(r[0]) in targets]
    require(len(found) == 4 and set(found) == {(t, "") for t in targets}, "Review initial appointment subjects")
    day, = printed_date(source_words(base, FIRST)["article/3/2"][0])
    require(day == "2010-08-01", "Review last commencement")
    start = date.fromisoformat(day)
    previous = start.replace(year=start.year + 5)
    extensions = {}
    for item in (FIRST, *EXTENSIONS):
        history = changes(sources, refs["sunset"]["controls"][item], item)
        require(all(e["type"] == "coming into force" and e["affecting_act"] == item for e in history),
                f"Review amendments affecting {item}")
        if item == FIRST:
            continue
        doc = pinned(sources, refs["sunset"]["orders"][item])
        require(doc.url == xml_url(item, "made"), "Wrong extension order")
        details = check_extension(item, doc, previous)
        previous = date.fromisoformat(details["day_after_period"])
        extensions[item] = details
    notes = [text(e) for e in dated.root.iter(LEG + "Commentary") if "27.3.2030" in text(e)]
    require(len(notes) == 4 and all(any(n.startswith(p) for n in notes)
            for p in ("Ss. 14-30", "Sch. 5", "Sch. 6", "Sch. 7"))
            and all(all(s in n for s in ("4.6.2020", "5.5.2025", "27.3.2030")) for n in notes),
            "Review editorial dates")
    return {"assent": read_assent(original)["day"], "first_start": day, "extensions": extensions,
            "waiting_order_made": refs["orders"][WATER]["made"],
            "editorial_until": ["2020-06-04", "2025-05-05", "2030-03-27"]}


def sunset_proof(data):
    cases = ["assent = " + day_term(data["assent"]), "firstStart = " + day_term(data["first_start"]),
             "initialCheckThrough = " + day_term("2015-07-31"),
             "waitingPeriodPassed [.sectionNo 3] " + day_term("2011-04-27") + " = false",
             "waitingPeriodPassed [.scheduleNo 3] " + day_term("2011-04-28") + " = true",
             "waitingPeriodPassed [.sectionNo 3, .sectionNo 130, .sectionNo 131, .scheduleNo 2, .scheduleNo 3] "
             + day_term(data["waiting_order_made"]) + " = true"]
    seq = []
    for item in EXTENSIONS:
        details = data["extensions"][item]
        name = "year" + item.split("/")[1]
        seq.append(name)
        cases.extend([name + ".made = " + day_term(details["made"]),
                      name + ".effective = " + day_term(details["effective"]),
                      name + ".lastIncluded = " + day_term(details["last_included"]),
                      name + ".lastIncluded.addDays 1 = " + day_term(details["day_after_period"]),
                      "chain [" + ", ".join(seq) + f"] = some ⟨{name}.effective, {name}.lastIncluded⟩"])
    cases.extend(["chain [year2015, year2025] = none", "chain [year2020] = none",
                  "chain [{year2015 with draftLaidAndApproved := .unverified}] = none",
                  "inspect (.sectionNo 14) (firstStart.addDays (-1)) = .beforeStart",
                  "inspect (.sectionNo 14) firstStart = .sunsetAverted",
                  "inspect (.sectionNo 14) (through.addDays 1) = .beyondReview",
                  "inspect (.sectionNo 13) through = .outsideClause",
                  "inspect (.sectionNo 31) through = .outsideClause",
                  "inspect (.scheduleNo 4) through = .outsideClause",
                  "inspect (.scheduleNo 8) through = .outsideClause",
                  "savedFromThisExpiry .section14 .established = .established",
                  "savedFromThisExpiry .section17sub1 .established = .established",
                  "savedFromThisExpiry .section17sub1 .unverified = .unverified",
                  "savedFromThisExpiry .other .established = .ruledOut"])
    for kind, members in (("sectionNo", range(14, 31)), ("scheduleNo", range(5, 8))):
        cases.extend(f"inspect (.{kind} {n}) through = .sunsetAverted" for n in members)
    code = f"import {MODEL}\n\nopen {MODEL}\n\n"
    return code + "".join(f"example : {t} := by decide +kernel\n" for t in cases), len(cases)


def queries(owner, index, rules):
    paths = {p for p in index.paths if re.fullmatch(r"section/[0-9]+", p)}
    paths.update(p.removeprefix(owner + "/") for rule in rules for p in (*rule.included, *rule.excluded))
    extras = {
        "asp/2010/3": sec("14/4", "14/4/a") + paras(1, 3),
        "asp/2010/5": sec("128/4", "131/4") + schedules(4),
        "asp/2010/8": paras(14, "35", "35/a", "35/b"),
        "asp/2010/10": sec("27/2", "27/2/a"),
        "asp/2010/13": sec("178/3/e") + paras(7, 64),
        "asp/2010/18": sec("11/2", "11/2/a/i", "11/2/b/i"),
    }
    paths.update(extras.get(owner, ()))
    require(paths.issubset(index.paths), f"Invalid scope tests in {owner} {paths.difference(index.paths)}")
    for p in sorted(paths):
        yield f"{owner}/{p}", "scotland"
    yield f"{owner}/section/1", "england"


def revoked_interpretation(sources, refs):
    first, replacement = "ssi/2011/4", "ssi/2011/17"
    old = pinned(sources, refs["superseded"]["original"])
    new = pinned(sources, refs["orders"][replacement]["original"])
    original, revised = source_words(old, first), source_words(new, replacement)
    row, = changes(sources, refs["superseded"]["effects"], first)
    stage, = row["stages"]
    day, = printed_date(original["article/1"][0])
    require(old.url == xml_url(first, "made") and enabling_sources(old)[1] == ["asp/2010/10"]
            and row["type"] == "revoked" and row["affected_label"] == "Order"
            and row["affecting_path"] == replacement + "/article/6" and not row["savings"]
            and stage["qualification"] == "whole" and stage["day"] == "2011-01-19" < day == "2011-01-26"
            and "Order 2011 is revoked" in revised["article/6"][0]
            and first in {identifier(n.get("URI", "")) for n in new.root.iter(LEG + "Citation")},
            "Check Interpretation predecessor")
    return {"item": first, "revocation_recorded": stage["day"], "would_have_started": day,
            "effect": row["id"], "replacement": replacement}


def analyse():
    refs = review()
    sources = OfficialSources(CACHE / "official", offline=True)
    records, checks = {}, {}
    counts = Counter()
    issues = {}
    require(refs["acts"].keys() == ACTS.keys(), "Different ASP roster")
    for owner, power in ACTS.items():
        row = refs["acts"][owner]
        enacted = pinned(sources, row["original"])
        index = provisions(enacted)
        parent(owner, row, index, sources)
        items = {item: r["original"] for item, r in refs["orders"].items() if r["owner"] == owner}
        stages = [e for e in changes(sources, row["effects"], owner)
                  if e["type"] == "coming into force" and e["affecting_act"].startswith("ssi/")]
        require(items.keys() == {r["affecting_act"] for r in stages}, f"Check SSI roster for {owner}")
        controls = {TOBACCO: refs["tobacco"]["changes"], FIRST: refs["sunset"]["controls"][FIRST],
                    SIX: refs["justice"]["six_effects"], NINE: refs["justice"]["nine_effects"],
                    HOUSING: refs["housing"]["changes"]}
        orders = appointment_sources(owner, enacted, items, items, controls, sources, index, {})
        rules, details = [], []
        for order in orders:
            item = order["item"]
            record = refs["orders"][item]
            words = verify_capture(owner, order, record, sources)
            edition = record["original"]
            if item in AMENDED:
                words, edition = AMENDED[item](sources, order, refs, words)
            require(row["assent"] <= record["made"], f"Order predates Royal Assent at {item}")
            emitted = []
            for group in groups(owner, item, index):
                rule, anchor = reviewed_scope(owner, item, index, words, order["made"], group)
                rules.append(rule)
                emitted.append(rule)
                details.append({**asdict(rule), "date_source": f"{item}/{anchor}", "edition": edition})
            observed = sorted({t["day"] for e in stages if e["affecting_act"] == item for t in e["stages"] if t["day"]})
            if item == SIX:
                issues = justice_discrepancies(sources, refs, stages, words, order)
                observed = sorted(set(observed) - {issues["section_16"]["indexed"], issues["paragraph_38"]["indexed"]})
            require(emitted and observed == sorted({r.day for r in emitted}),
                    f"Check observed dates against text at {item} {observed}")
            accepted_original = supplemental(owner, [order], index, sources)
            accepted_amended = reviewed_changes(owner, [order], index, sources)
            expected = tuple((rule, edition) for rule in emitted)
            require(accepted_original == (expected if item in {FIRST, SIX} else ())
                    and accepted_amended == (expected if item in AMENDED else ()),
                    f"Unexpected independent appointment acceptance at {item}")
        cases = []
        for path, territory in queries(owner, index, rules):
            answer = scope.outcome(rules, path, territory)
            require(answer[0] in {"wholeStarted", "fullyStartedBy", "noWholeAuthorityLocated"},
                    f"Conflicting candidate dates at {path}/{territory}")
            cases.append((path, territory, answer))
        checks[owner] = rules, cases
        counts.update({"orders": len(orders), "appointments": len(rules), "checks": len(cases)})
        counts.update(r.quality for r in rules)
        records[owner] = {"power": owner + "/" + power, "appointments": details, "scope_tests": cases}
    require(counts["orders"] == len(refs["orders"]) == 49, "Expected 49 published appointment sources")
    dependencies = (REVIEW, Path("audit/scotland_orders_2010.py"), Path("audit/scotland_orders_2011.py"),
                    Path("audit/primary_scope.py"), Path("audit/primary_commencement.py"), Path("audit/collect_effects.py"),
                    Path(MODEL.replace(".", "/") + ".lean"), Path("UKLaw/Interpretation/Periods.lean"),
                    Path("UKLaw/Core.lean"), *(p for p in scope.DEPENDENCIES if p.suffix in (".lean", ".py")))
    durations = sunset(sources, refs)
    revoked = revoked_interpretation(sources, refs)
    return {"as_of": "2026-12-11", "counts": dict(counts), "in_force_denominator": None,
            "basis": "conditionalOriginalOrderScopesExceptReviewedChanges",
            "change_histories_in_this_review": [TOBACCO, FIRST, SIX, NINE, HOUSING, *EXTENSIONS, revoked["item"]],
            "acts": records, "justice_discrepancies": issues,
            "revoked_predecessor": revoked, "public_services_sunset": durations, "source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(path): digest(path) for path in dependencies}}, checks


def run(output=OUTPUT, expect=False):
    data, checks = analyse()
    with TemporaryDirectory() as temp:
        work = Path(temp)
        sunset_code, count = sunset_proof(data["public_services_sunset"])
        data["counts"]["sunset_checks"] = count
        path = work / "Sunset.lean"
        path.write_text(sunset_code, encoding="utf-8")
        subprocess.run(["lake", "build", MODEL], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        scope.proof(work, checks)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        files = ("Checked.lean", "Sunset.lean", "segments.json", "README.md")
        data["artifact_hashes"] = {name: digest(work / name) for name in files}
        json_file(work / "coverage.json", data)
        for name in (*files, "coverage.json"):
            content = (work / name).read_bytes()
            if expect:
                require((OUTPUT / name).read_bytes() == content, f"Scottish review changed at {name}")
            if not expect or output != OUTPUT:
                output.mkdir(exist_ok=True, parents=True)
                (output / name).write_bytes(content)
    return data


def revised_nine(sources, order, refs, original):
    amender = "ssi/2011/366"
    records = changes(sources, order["order_change_feed"], NINE)
    later = [e for e in records if e["type"] != "coming into force" or e["affecting_act"] != NINE]
    require(later == order["later_order_effects"] and len(later) == 2, "Wrong No.9 changes record")
    keys = set()
    for e in later:
        stage, = e["stages"]
        require(stage["qualification"] == "whole" and stage["day"] == "2011-11-01"
                and e["attributes"]["Comments"] == "Editor: change date in annotation to 31.10.2011"
                and not e["savings"] and not stage["commencing_savings"], "Check No.9 timing comments")
        keys.add((e["affected_label"], e["type"], e["affecting_act"], e["affecting_label"]))
    require(keys == {("art. 4", "revoked", amender, "art. 2(2)"), ("Sch.", "entry revoked", amender, "art. 2(3)")},
            "Review No.9 changes")
    amendment = pinned(sources, refs["justice"]["amendment"])
    words = source_words(amendment, amender)
    require(amendment.url == xml_url(amender, "made") and "asp/2010/13" in enabling_sources(amendment)[1]
            and NINE in {identifier(n.get("URI", "")) for n in amendment.root.iter(LEG + "Citation")}
            and [n.get("Date") for n in amendment.root.iter(META + "Made")] == ["2011-10-25"]
            and printed_date(words["article/1"][0]) == ("2011-10-31",)
            and words["article/2/2"][0] == "Article 4 (transitional provision – section 184) is revoked."
            and words["article/2/3"][0] == "The entry in the Schedule relating to section 184 of the Criminal Justice "
            "and Licensing (Scotland) Act 2010 is revoked.", "Check revocation before 1 November")
    edition = refs["justice"]["revised"]
    doc = pinned(sources, edition)
    revised = source_words(doc, NINE)
    notes = [text(e) for e in doc.root.iter(LEG + "Commentary") if "revoked" in text(e)]
    different = {p for p in revised.keys() | original.keys() if revised.get(p) != original.get(p)}
    table = original["schedule"]
    at = table.index("Section 184")
    require(doc.url == xml_url(NINE, "2026-12-11") and different == {"article/4/1", "article/4/2", "schedule"}
            and "article/4/1" not in revised and "article/4/2" not in revised
            and len(notes) == 2 and all("(31.10.2011)" in n and "2011/366" in n for n in notes)
            and table[at + 2:at + 4] == ("1st November 2011", "For all purposes insofar as not already in force.")
            and revised["schedule"] == table[:at] + (". . .",) * 4 + table[at + 4:],
            "Unreconciled change in No.9")
    return revised, edition


def revised_housing(sources, order, refs, original):
    amender = "ssi/2012/91"
    history = changes(sources, order["order_change_feed"], HOUSING)
    later = [e for e in history if e["type"] != "coming into force" or e["affecting_act"] != HOUSING]
    change, = later
    stage, = change["stages"]
    require(later == order["later_order_effects"] and change["affected_label"] == "Sch. 2 para. 18(f)"
            and change["type"] == "words substituted" and change["affecting_path"] == amender + "/article/4"
            and stage["qualification"] == "whole" and stage["day"] == "2012-04-01"
            and not (stage["additional_scope"] or stage["commencing_savings"] or change["savings"]),
            "Review Housing appointment changes")
    amendment = pinned(sources, refs["orders"][amender]["original"])
    words = source_words(amendment, amender)
    require(amendment.url == xml_url(amender, "made") and "asp/2010/17" in enabling_sources(amendment)[1]
            and HOUSING in {identifier(n.get("URI", "")) for n in amendment.root.iter(LEG + "Citation")}
            and [n.get("Date") for n in amendment.root.iter(META + "Made")] == ["2012-03-14"]
            and printed_date(words["article/1"][0]) == ("2012-04-01",)
            and words["article/4"][0].startswith("In paragraph 18(f) of Schedule 2")
            and words["article/4"][0].endswith("for “schedule 7” substitute “schedule 8”."),
            "Review Housing amendment")
    edition = refs["housing"]["revised"]
    doc = pinned(sources, edition)
    revised = source_words(doc, HOUSING)
    path = "schedule/2/paragraph/18/f"
    require(revised.keys() == original.keys() and revised["schedule/1"] == original["schedule/1"],
            "Check Housing appointment table")
    different = {p for p in revised if "".join(revised[p]).replace(" ", "") != "".join(original[p]).replace(" ", "")}
    require(doc.url == xml_url(HOUSING, "2026-12-11") and different == {path}
            and revised[path][0].replace(" ", "") == original[path][0].replace("schedule 7", "schedule 8").replace(" ", ""),
            "Check Housing text outside the one transitional reference")
    return revised, edition


AMENDED = {TOBACCO: revised_tobacco, NINE: revised_nine, HOUSING: revised_housing}


def justice_discrepancies(sources, refs, stages, words, order):
    """Check the different year, the contingent event and the withdrawn appointment."""
    info = refs["justice"]
    owner = "asp/2010/13"
    doc = pinned(sources, order["original"])
    dated = pinned(sources, info["dated"])
    notes = [text(e) for e in dated.root.iter(LEG + "Commentary")]
    table = words["schedule"]
    at = table.index("Section 16")
    require(table[at + 1:at + 4] == ("Short periods of detention", "13th December 2010",
            "For all purposes in respect of offences committed on or after the date specified in column 3")
            and "date specified in column 3" in words["article/2/1"][0]
            and "only comes into force for that purpose" in words["article/2/2"][0],
            "Check qualified section 16 appointment")
    url = info["print"]["url"]
    pdf = CACHE / "primary-cohorts/2010/scotland-orders/ssi_20100413_en.pdf"
    require(url == TNA + "/" + SIX + "/pdfs/" + pdf.name and digest(pdf) == info["print"]["sha256"]
            and url in {n.get("href", "").replace("http:", "https:", 1) for n in doc.root.iter(ATOM + "link")},
            "Check original print")
    sources.used[url] = digest(pdf)
    pages = subprocess.check_output(["pdftotext", "-layout", str(pdf), "-"], text=True).split("\f")
    printed = " ".join(pages[3].split())
    require("Section 16 Short periods of 13th December 2010 For all purposes in detention respect of offences "
            "committed on or after the date specified in column 3" in printed and
            "13th December 2010:— Section 16 (short periods of detention)" in " ".join(pages[12].split()),
            "Check order print and note")
    section, = [e for e in stages if e["affecting_act"] == SIX and e["affected_path"] == owner + "/section/16"]
    stage, = section["stages"]
    require(stage["day"] == "2011-12-13" and stage["additional_scope"] and
            any("S. 16 in force at 13.12.2011 by S.S.I. 2010/413" in n for n in notes), "Check editorial date")
    paragraph, = [e for e in stages if e["affecting_act"] == SIX and e["affected_label"] == "Sch. 2 para. 38"]
    contingent, = paragraph["stages"]
    require(contingent["qualification"] == "qualified" and contingent["day"] == order["made"] == "2010-11-19"
            and "without ever coming into force" in paragraph["attributes"]["Comments"]
            and any("The day that section25(2) of the Welfare Reform Act 2009" in t for t in table)
            and "For the purpose of bringing into force paragraph 38" in table,
            "Check contingent appointment")
    trigger, repeal, commencement = (pinned(sources, info[k]) for k in ("trigger", "later_act", "later_order"))
    require(trigger.url == xml_url("ukpga/2009/24/section/25", "2026-12-11")
            and any("S. 25 repealed (22.10.2012)" in text(n) for n in trigger.root.iter(LEG + "Commentary"))
            and any("Sch. 2 para. 38 repealed (22.10.2012)" in n for n in notes), "Check recorded repeals")
    subjects = source_words(repeal, "ukpga/2012/5")["schedule/14/part/3"]
    operative = source_words(commencement, "uksi/2012/2530")
    require("Section 25." in subjects[subjects.index("Welfare Reform Act 2009 (c. 24)") + 1:-2]
            and subjects[-2:] == ("Criminal Justice and Licensing (Scotland) Act 2010 (asp 13)",
                                  "In Schedule 2, paragraph 38.")
            and printed_date(operative["article/2/2"][0]) == ("2012-10-22",)
            and operative["article/2/2/g"][0] == "Part 3 of Schedule 14 (repeals), save for the provisions in "
            "relation to sections 20(4) and (6) and 35(1) of the Jobseekers Act.", "Check repeal authority")
    withdrawn, = [e for e in stages if e["affecting_act"] == NINE and e["affected_label"] == "s. 184"]
    require(withdrawn["stages"][0]["day"] == "2011-11-01", "Check superseded section 184 appointment")
    return {"section_16": {"indexed": stage["day"], "effect": section["id"], "appointment": "2010-12-13",
                           "scope": table[at + 3], "pdf_pages": [4, 13]},
            "paragraph_38": {"indexed": contingent["day"], "effect": paragraph["id"], "appointment": None,
                             "both_repealed": "2012-10-22"},
            "section_184": {"withdrawn_entry": withdrawn["id"], "revoked": "2011-10-31",
                            "unreached_day": "2011-11-01", "later_remainder": "2018-06-29"}}


def crofting(item):
    if item == "ssi/2010/437":
        yield Group("3/1", "2010-12-22", sec(51, 56) + paras(4, 1, "3/4", "3/26", "3/27", "3/28", "3/36/a",
                                                            "3/36/i"), date_source="schedule")
        yield Group("3/2", "2010-12-22", sec(34, 39, 55), LIMITED, "schedule")
        yield Group("3/1", "2011-02-01", sec("50/1"), date_source="schedule")
        yield Group("3/1", "2011-07-01", sec(40, 41), date_source="schedule")
    elif item == "ssi/2011/334":
        early, late = "2011-10-01", "2012-04-01"
        subjects = (sec("2/1", 33, 35, 42, 43, 44, 45, "49/1", "49/2", "49/3", "49/5", "49/6", "50/2")
                    + limbs(48, 1, 6) + limbs(48, 8, 12))
        limbs3 = ("1", "3", "5/b", "6", "7", "8/b", "9/b", "10/a", "10/c", "10/d", "10/e", "13", "14/b",
                  "14/c/ii", "14/c/iii", "14/c/iv", "14/f", "14/g", "14/h", "14/i", "15/a", 17, 18, 19, 20, 21, 22,
                  24, 25, 29, 30, "32/b", "32/c", "32/d", 34, 35, "36/h", 37)
        yield Group("3/1/a", early, subjects + paras(4, 2, *(f"3/{n}" for n in limbs3)))
        # Schedule 1 contains a substituted schedule. Internal paragraphs
        # of that substitution have no separate original address.
        yield Group("3/1/a", early, sec("1/3", "2/2", 34, 37, 39, 46, 47, "48/7", "49/4", 55)
                    + schedules(1) + paras(4, "3/8/a", "3/36/d", "3/36/j"), LIMITED)
        yield Group("3/1/b", late, sec("1/1", "1/2", "1/4", 36, 38) + paras(4, "3/2", "3/36/b", 4))
        yield Group("3/1/b", late, sec("1/3", "2/2", 48), REMAINING)
        yield Group("3/1/b", late, sec(55) + schedules(1), LIMITED)
    elif item == "ssi/2012/288":
        early, late = "2012-10-30", "2012-11-30"
        yield Group("3/1/a", early, sec(3, 19, 52) + paras(3, 12))
        yield Group("3/1/a", early, sec(4, 5, 11, 12, 25, 28, 32) + paras(3, 4, 5), LIMITED)
        whole = (sec("4/10", "4/11", "6/2", "7/1", 8, 9, "10/1", "10/2", 13, "14/1", "14/2", 15, 16, 17, 18, 20,
                     "21/1", "21/2", "21/4", "21/5", 22, "24/1/b", "24/2", "24/3", "26/1/b", 30, 31)
                 + limbs(7, 3, 8) + limbs(14, 4, 7) + limbs(26, 3, 14) + limbs(29, 4, 6))
        limbs3 = ("8/c", "8/d", "9/c", "10/b", "11/b", "11/c", "11/d", "12/b", "16/a", "31/a", "31/b", "31/d",
                  "31/e", "31/f", "31/g", "31/h", "32/a", "33", "36/c", "36/f", "36/g")
        yield Group("3/1/b", late, whole + paras(4, *(f"3/{n}" for n in limbs3)))
        yield Group("3/1/b", late, sec("4/2", "4/3", 5, 11, "12/1", "12/2/a", 25, 28, 32, 47, 49)
                    + limbs(12, 3, 10) + schedules(3) + paras(4, "3/36/d", "3/36/j"), REMAINING)
        limits = ("5/a", "11/a", "12/a", "14/a", "14/d", "14/e", "15/c", "16/b", "31/c", "36/e")
        yield Group("3/1/b", late, sec(34, 37, 39, 46, 55) + schedules(2)
                    + paras(4, *(f"3/{n}" for n in limits)), LIMITED)
        # Schedule 2's second table has no own address. The later
        # whole-Act sweep covers the remaining portion of that Schedule.
        yield Group("3/1/c", "2013-11-30", span(1, 52) + sec(55, 56) + schedules(1, 2, 3, 4), REMAINING)
    else:
        raise ValueError(f"No Crofting review for {item}")


def legal_services(item, index):
    if item == "ssi/2011/180":
        april = "2011-04-01"
        full = (part(index, 1) + span(6, 9) + sec("10/1") + span(12, 16) + span(18, 30) +
                sec(42, 44, 45, 47, 59, "67/6", "67/7", 76, 78, 119, 125, "128/1/a/ii", "128/1/b/i",
                    "128/2", "128/3", "129/1/a/i", "129/1/a/ii", "129/2", 130, 131) + span(141, 145))
        limited = (limbs(10, 2, 6) + sec(31, 38, 43, 48, 49, 51, 52, 53, 55, 56, 57, 62, 63, 65, 70, 79, 81,
                          83, 84, 91, 92, 93, 95, 100, 102, 103, 104, 106, 111, 112, 114, 133)
                   + limbs(67, 1, 5) + schedules(1, 2, 3, 4, 5, 6, 8))
        yield Group("3/1", april, full)
        yield Group("3/2", april, limited, LIMITED, "article/3/1")
        yield Group("4/a", "2011-05-01", span(134, 139))
        yield Group("4/b", "2011-05-01", sec(140))
        for letter, n in zip("abc", (120, 121, 122), strict=True):
            yield Group("5/" + letter, "2011-06-01", sec(n))
        yield Group("5/d", "2011-06-01", sec(133), REMAINING)
        yield Group("6", "2011-06-30", sec(132))
        yield Group("7", "2011-09-01", sec(126, 127))
    elif item == "ssi/2012/152":
        roots = (limbs(10, 2, 6) + sec(11, 17) + span(31, 41) + sec(43, 46)
                 + span(48, 58) + span(60, 75) + sec(77) + span(79, 89)
                 + sec(123, 124, "128/1/a/i", "128/1/a/iii", "128/1/b/ii", "128/1/c",
                       "128/1/d", "129/1/a/iii", *(f"129/1/{c}" for c in "bcdefg"), "129/3")
                 + schedules(*range(1, 9)))
        yield Group("2", "2012-07-02", roots, REMAINING)
    else:
        raise ValueError(f"No Legal Services review for {item}")


def housing(item, index):
    if item == "ssi/2010/444":
        yield Group("2", "2011-01-03", sec(143), LIMITED)
    elif item == "ssi/2011/181":
        yield Group("2", "2011-03-20", sec("153/a"), LIMITED)
    elif item == "ssi/2011/339":
        yield Group("2/a", "2011-10-07", sec(157))
        yield Group("2/b", "2011-10-07", sec(158), LIMITED)
    elif item == "ssi/2011/96":
        march, april = "2011-03-01", "2011-04-01"
        yield Group("2/1", march, span(138, 141) + sec(144, 148, 149, 150, 151, "152/1", "152/2", 154, 156, 164)
                    + paras(2, 2), date_source="schedule")
        yield Group("2/1", march, sec(143), REMAINING, "schedule")
        yield Group("2/2", march, sec(162), LIMITED, "schedule")
        whole = (sec(1, 2, "3/2", "5/1/a", "5/2", "5/3", "6/2") + span(7, 12) +
                 sec(15, 16, 17, "18/1", "18/2", 19, 31, 32, 33, 39, "46/2", "47/2") + paras(2, 6, 8, 9, 10))
        yield Group("2/1", april, whole, date_source="schedule")
        yield Group("2/2", april, sec(4, 24, 25, 26, 28, 35, 36, 50, 51, 54, 68, "73/3", "108/3", "109/4", 162),
                    LIMITED, "schedule")
        yield Group("2/1", "2011-04-04", sec("152/3"), date_source="schedule")
        yield Group("2/1", "2011-06-30", sec(142), date_source="schedule")
    elif item == "ssi/2012/19":
        for letter, roots, q in [("a", sec("153/a"), LIMITED), ("b", sec("153/b"), "whole"),
                                 ("c", sec("155/a", "155/b"), LIMITED), ("d", sec("155/c"), "whole")]:
            yield Group("2/" + letter, "2012-02-22", roots, q)
    elif item == "ssi/2012/283":
        yield Group("2", "2013-04-01", sec(145, 146))
        yield Group("3", "2013-06-01", sec(158), REMAINING)
    elif item == "ssi/2012/39":
        # Part 9 excludes a type of disposal under s.110. Part 17
        # contains five sections already in force under s.166(1).
        roots = parts(index, *range(1, 13), 17) + schedules(1, 2)
        # CLML addresses for a Part and its sections are siblings. Keep
        # the qualified Part itself outside the whole-completion bound.
        exclusions = ("part/9",) + sec(110, 161, 163, 165, 166, 167)
        yield Group("2/1", "2012-04-01", roots, REMAINING, exclusions=exclusions)
        yield Group("2/2", "2012-04-01", sec(110), LIMITED, "article/2/1")
    elif item == "ssi/2012/91":
        yield Group("2/a", "2012-08-01", sec(153), REMAINING)
        yield Group("2/b", "2012-08-01", sec(155), REMAINING)
    else:
        raise ValueError(f"No Housing review for {item}")


def report(data):
    counts = data["counts"]
    return f"""# Scottish commencement orders for Acts of 2010

The [scope ledger](coverage.json) follows {counts['orders']} Scottish statutory instruments in
the commencement records of {len(data['acts'])} Acts. Its {counts['appointments']} groups include
{counts['whole']} whole starts, {counts['remainder']} completion bounds and {counts['qualified']}
restricted or unresolved starts. A group can contain several provisions. None of these totals
counts law in force.

[Lean](Checked.lean) checks {counts['checks']:,} queries against those readings, assuming the
address is inside the published extent. A missing whole date can reflect a restriction, an
earlier partial start or a provision commenced by the Act itself. The checks never promote the
dates of several children to a single date for their parent. England controls test the Scottish
scope of the orders. They do not determine the territorial extent of amendments.

## Three important differences in the Criminal Justice and Licensing records

- **Section 16 has a one-year discrepancy.** [The printed order, page 4](https://www.legislation.gov.uk/ssi/2010/413/pdfs/ssi_20100413_en.pdf#page=4)
  and [the made XML](https://www.legislation.gov.uk/ssi/2010/413/made/data.xml) give **13 December 2010** for
  offences committed on or after that date. Page 13 corroborates the year. [The Act's section 16
  annotation](https://www.legislation.gov.uk/asp/2010/13/section/16) and the captured changes feed give
  **13 December 2011**. The order's own changes search returned zero records. The review uses the
  2010 date with its restriction and counts no unconditional start. This is a discrepancy in the editorial record.
- **Schedule 2 paragraph 38 depended on another start.** [SSI 2010/413](https://www.legislation.gov.uk/ssi/2010/413/made)
  tied it to section 25(2) of the Welfare Reform Act 2009. The feed carries 19 November 2010, the
  order's making day, and comments that the trigger never commenced. [The 2012 Act, Schedule 14
  Part 3](https://www.legislation.gov.uk/ukpga/2012/5/schedule/14/part/3/enacted) and
  [SI 2012/2530, article 2(2)(g)](https://www.legislation.gov.uk/uksi/2012/2530/article/2/made)
  establish repeal of both provisions on 22 October 2012. The model leaves the appointment undated.
  It does not independently exclude every possible earlier triggering event.
- **Section 184 was withdrawn from an order.** [SSI 2011/366](https://www.legislation.gov.uk/ssi/2011/366/made)
  removed the appointment and related transitional provision on 31 October 2011, before the
  proposed 1 November start. The order's changes feed carries 1 November with express editorial
  instructions to change the annotation to 31 October. [The revised instrument](https://www.legislation.gov.uk/ssi/2011/354/2026-12-11)
  confirms both removals. The parent feed still includes the withdrawn entry. The 2010 partial
  starts remain separate. [SSI 2018/102, article 2(a)](https://www.legislation.gov.uk/ssi/2018/102/article/2/made)
  supplies a later completion bound of 29 June 2018.

## Five-year extension of the Public Services Reform powers

[Sections 133–134](https://www.legislation.gov.uk/asp/2010/8/section/134/enacted) provide the
order-making and extension timetable. Sections 14–30 and Schedules 5–7 all started on 1 August 2010
under [SSI 2010/221, article 3(2) and Schedule](https://www.legislation.gov.uk/ssi/2010/221/made).
The first extension took effect before the fifth anniversary even on the more restrictive
calculation. No exact answer to the original unextended boundary is necessary. Section 134(5)(b)
and each extension's article 2 count five years beginning with the **making day**. Article 1 makes
the order effective the following day. Each preamble records parliamentary approval.

| Instrument | Made | Effective | Last included day | Following day |
| --- | --- | --- | --- | --- |
| [SSI 2015/234](https://www.legislation.gov.uk/ssi/2015/234/made) | 3 Jun 2015 | 4 Jun 2015 | 2 Jun 2020 | 3 Jun 2020 |
| [SSI 2020/140](https://www.legislation.gov.uk/ssi/2020/140/made) | 5 May 2020 | 6 May 2020 | 4 May 2025 | 5 May 2025 |
| [SSI 2025/97](https://www.legislation.gov.uk/ssi/2025/97/made) | 27 Mar 2025 | 28 Mar 2025 | 26 Mar 2030 | 27 Mar 2030 |

[Four editorial notes](https://www.legislation.gov.uk/asp/2010/8/2026-12-11/data.xml) use
4 June 2020 for the first endpoint. This is one day later than the first following-day calculation.
The other two notes match the corresponding following days. All three orders were made and effective
well before the previous period ended. Under this rule the powers avoided automatic expiry through
11 December 2026. The 2030 endpoint assumes no further legal change.

[The independent model](../../../../UKLaw/Legislation/ScotlandOrders2010.lean) and
[its {counts['sunset_checks']} checks](Sunset.lean) also distinguish the saving for existing section 14
or 17(1) orders from any new power. Section 134(8) required a 12-month wait before making an
order to start sections 3, 130, 131 or Schedules 2 or 3. [SSI 2011/278](https://www.legislation.gov.uk/ssi/2011/278/made)
was made on 21 June 2011, after that period.

## Other limits retained

- [Arbitration](https://www.legislation.gov.uk/ssi/2010/195/made) excludes statutory arbitration
  except for section 17. [The Tobacco amendments](https://www.legislation.gov.uk/ssi/2013/106/made)
  changed articles 3 and 4 of the earlier instrument, leaving the appointment table unchanged.
  Repeal and replacement of section 9 before its appointment prevent a whole start for the original version.
- [Marine](https://www.legislation.gov.uk/ssi/2011/58/made) section 167 starts in slices explicitly
  naming Schedule 4 paragraphs. [Interpretation No. 2](https://www.legislation.gov.uk/ssi/2011/17/made)
  revoked its predecessor before the first appointment and confined January to a limited purpose.
- [Public Services Reform No. 3](https://www.legislation.gov.uk/ssi/2011/30/made) article 3(3)
  refers to paragraph (1), although paragraphs (1) and (2) both make their dates subject to (3).
  The reader keeps the purpose limits in both schedules. [No. 8](https://www.legislation.gov.uk/ssi/2024/131/made)
  preserves an independent ambulance services exception.
- [Criminal Justice No. 8](https://www.legislation.gov.uk/ssi/2011/178/made) limits sections 141–149
  by article 3 even with blank purpose cells. The reader retains the restrictions in articles 3–10.
  [Crofting](https://www.legislation.gov.uk/ssi/2012/288/made) distinguishes powers to make regulations
  from later completion. Internal paragraphs of a substituted schedule do not create new original addresses.
- [Legal Services](https://www.legislation.gov.uk/ssi/2012/152/made) and [Housing](https://www.legislation.gov.uk/ssi/2011/96/made)
  use provision lists. The [Housing correction](https://www.legislation.gov.uk/ssi/2012/91/article/4/made)
  replaces the reference to Schedule 7 with Schedule 8 in a transitional provision, leaving the
  appointments unchanged. No whole-Act sweep is inferred. [Alcohol](../alcohol-expiry/REPORT.md) omits section 1.
  Its appointment for section 11(2)(a) retains the purpose restriction printed against section 11(2).

## Evidence and replay

[The manifest](review.json) pins source texts and selected controls. The reader checks the enacted
powers, addresses, made dates and appointment dates against the Acts' changes records, isolating the
exceptions above. Text extraction and the mapping of clauses to legal scopes take place outside Lean.
The standalone ledger is conditional on the as-made text except for the reconstructed amendments.
Only the annual callbacks use complete order-specific changes histories to admit each authority.
Unreviewed changes and incomplete searches fail closed. Savings and application to particular facts
require their own review.

With the pinned cache and Poppler available, run
`python -B -m audit.scotland_orders_2010 --expect` to recheck the inputs,
regenerate the proofs and compare all outputs byte for byte.
"""


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
