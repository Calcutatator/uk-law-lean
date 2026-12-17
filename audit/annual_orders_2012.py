"""2012 appointments with scopes that a generic provision list does not capture."""

import json
import re
from datetime import date, timedelta
from pathlib import Path

from .annual_timing_2012 import sections as s
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .recovered_appointments import require
from .sources import xml_url

REVIEW = Path("audit/annual_orders_2012.json")
SCOTLAND = ("scotland",)
EW = ("england", "wales")
FULL = ("",)
# An order for all remaining purposes establishes an upper bound. An
# instrument-making power standing alone establishes no whole start.
SIMPLE = {
    "ssi/2012/20": ("2", FULL, SCOTLAND, "remainder"),
    "ssi/2013/1": ("2", FULL, SCOTLAND, "remainder"),
    "ssi/2017/402": ("2", s(1), SCOTLAND, "qualified"),
    "ssi/2018/88": ("2", FULL, SCOTLAND, "remainder"),
    "ssi/2012/249": ("3", FULL, SCOTLAND, "remainder"),
    "ssi/2013/47": ("2", ("schedule/7/paragraph/33/15",), SCOTLAND, "whole"),
    "ssi/2013/51": ("2", FULL, SCOTLAND, "remainder"),
    "uksi/2012/2115": ("2", FULL, None, "whole"),
    "uksi/2012/1432": ("2", FULL, None, "whole"),
    # Article 3 keeps particular 2007 Act rules alive for earlier information.
    "uksi/2012/1651": ("2", s("133/6"), None, "whole"),
    "uksi/2013/2534": ("2", s(66), None, "remainder"),
    "uksi/2013/450": ("2", s(*range(2, 12)) + ("schedule/1", "schedule/2"), None, "whole"),
    "wsi/2012/2499": ("2/1", s(56) + ("schedule/4",), ("wales",), "whole"),
    "wsi/2013/1566": ("2", s(26, 27, 28), ("wales",), "qualified"),
    "wsi/2018/550": ("2", ("schedule/2/paragraph/9/4",), ("wales",), "whole"),
    "uksi/2013/279": ("2", ("schedule/38",), None, "whole"),
    "uksi/2014/1847": ("2", s(100, 101, 102), None, "remainder"),
    "uksi/2014/3323": ("2", s("96/1", "96/2", "96/5", "96/6", 98, 99), None, "whole"),
}
OTHER = {"wsi/2015/1025", "uksi/2012/1896", "uksi/2012/1901", "uksi/2012/2075", "uksi/2013/113", "uksi/2013/178",
         "uksi/2013/423", "uksi/2013/651", "uksi/2013/1180", "uksi/2013/1814", "uksi/2014/3315"}


def paras(schedule, *numbers):
    return tuple(f"schedule/{schedule}/paragraph/{n}" for n in numbers)


def scopes(item, index):
    # Day source, additional subject reference, subjects, territory, quality.
    def part(schedule, n):
        path = f"schedule/{schedule}/part/{n}"
        return (path, *index.parts[path])

    if item in SIMPLE:
        article, roots, areas, quality = SIMPLE[item]
        yield article, "", roots, areas, quality
    elif item == "wsi/2015/1025":
        # Article 3 keeps the older procedure for byelaws which had
        # already reached specified steps before the appointed day.
        for letter, n in zip("abcdefghijklmnopqr", (*range(1, 9), *range(10, 16), *range(17, 21)), strict=True):
            roots = s(n)
            if letter == "f":
                roots += part(1, 1)
            if letter == "r":
                roots += paras(2, *range(1, 9), "9/1", "9/2", "9/3", "9/5", *range(10, 19))
            yield "2", letter, roots, ("wales",), "remainder" if letter in "klp" else "whole"
        yield "2", "k", part(1, 2), ("wales",), "whole"
    elif item == "uksi/2013/113":
        # Part 1 only. Instruments, appointments and other limited purposes
        # under Parts 2–4 cannot establish ordinary whole commencement.
        roots = s(7, 8, 9, "48/1/d", "48/1/j", "48/1/n", "48/2", "48/3", 49, 50, 51, 52, 57, 64, 67, 83,
                  93, 94, "119/1", "119/2") + ("schedule/20", "schedule/21")
        yield "2/1", "a", roots, None, "whole"
    elif item == "uksi/2013/423":
        yield "2", "", ("schedule/4",), None, "qualified"
        yield "3", "schedule", s(*range(1, 7), *range(10, 49), *range(53, 57), *range(58, 64), 65, 66,
                                 *range(68, 83), *range(84, 93), 95, 97, *range(103, 108), *range(110, 113),
                                 114) + tuple(f"schedule/{n}" for n in range(1, 20)), None, "remainder"
    elif item == "uksi/2013/651":
        yield "2", "a", s(17, 18), None, "qualified"
        yield "2", "b", s(39), None, "qualified"
    elif item == "uksi/2013/178":
        # An early regulations-only date in (2) and the separate (3)
        # commencement exclude the description of April as the first day.
        yield "2/1", "", s(120), None, "remainder"
        yield "2/2", "", s("120/2"), None, "qualified"
        yield "2/3", "", s("120/4"), None, "whole"
    elif item in {"uksi/2012/1896", "uksi/2012/1901"}:
        number, subjects = (7, ("7/2", 11, 12, 29)) if item.endswith("1896") else (8, ("6/2", 8, 9))
        for letter, n in zip("abcd"[:len(subjects)], subjects, strict=True):
            yield "2", letter, paras(number, n), None, "whole"
    elif item == "uksi/2012/2075":
        yield "2", "a", s(78), None, "qualified"
        yield "2", "b", paras(7, "3/2", "14/4"), None, "qualified"
        for letter, n in (("a", 54), ("b", 55), ("c", 56)):
            yield "3", letter, s(n), ("england",) if n == 56 else None, "whole"
        yield "3", "f", ("schedule/4",), ("england",), "whole"
        yield "3", "g", part(9, 4), None, "whole"
        yield "3", "h", part(10, 3), None, "whole"
        yield "4", "a", s(37), None, "whole"
        yield "4", "b", s(38), None, "whole"
        yield "4", "d", paras(9, *range(6, 15), 16, 17), None, "whole"
        yield "4", "e", paras(9, 15), None, "qualified"
        yield "5", "a", s(111), None, "whole"
        yield "5", "b", s(112), None, "whole"
        yield "5", "d", part(9, 11), None, "whole"
    elif item == "uksi/2013/1180":
        yield "2", "a", s(79), EW, "remainder"
        yield "2", "b", s(83), EW, "whole"
        for letter, numbers in (("i", [108]), ("ii", range(109, 112)), ("iii", [113]),
                                ("iv", [118]), ("v", range(119, 129))):
            yield "2", "e/" + letter, paras(9, *numbers), EW, "remainder" if letter in ("ii", "iv") else "whole"
        yield "2", "f", part(10, 6), EW, "remainder"
    elif item == "uksi/2013/1814":
        for letter, roots in {
            "a": s(*range(1, 13)), "b": s(13), "c": s(14), "d": s(*range(15, 20)), "e": s(20),
            "f": s(21), "g": s(23, 24, 25), "h": paras(1, "1/1", "1/2", "1/3"), "i": paras(1, "1/4"),
            "j": paras(1, "1/5", "1/6", "1/7", "1/8"), "k": paras(1, 2, 3, 4, 5, 6),
        }.items():
            quality = "qualified" if letter in "bci" else ("remainder" if letter == "e" else "whole")
            yield "2", letter, roots, None, quality
        yield "3", "a", s(13), None, "remainder"
        yield "3", "b", paras(1, "1/4"), None, "qualified"
    elif item == "uksi/2014/3315":
        yield "2", "", part(1, 7), None, "whole"
    else:
        raise ValueError(f"No reviewed appointment at {item}")


def appointed(text, made):
    if "on the day after the day on which this Order is made" in text:
        return str(date.fromisoformat(made) + timedelta(days=1))
    normalized = re.sub(r"(\d(?:st|nd|rd|th))(?=[A-Z])", r"\1 ", text)
    day, = printed_date(normalized)
    require(day >= made, "Appointment predates the making day")
    return day


def reviewed(owner, order, index, sources, review):
    item = order["item"]
    receipt = order["appointment_edition"]
    require(review["owner"] == owner == order["parent"] and order["order_xml"] == receipt
            and receipt == {"url": xml_url(item, "made"), "sha256": review["sha256"]}
            and order["made"] == review["made"], f"Wrong source or making date at {item}")
    capture = pinned(sources, receipt)
    preamble, parents = enabling_sources(capture)
    require(owner in parents and review["preamble"] == preamble, f"Different enabling words at {item}")
    words = {p: plain(" ".join(w)) for p, w in source_words(capture, item).items()}
    require(all(words[p] == text for p, text in review["clauses"].items()), f"Check source clauses for {item}")
    for article, letter, roots, areas, quality in scopes(item, index):
        path = f"article/{article}"
        day = appointed(words[path], order["made"])
        require(review["days"][article] == day and path in review["clauses"], "Unexpected appointment day")
        require(roots and all(not p or p in index.paths for p in roots), f"Invalid subjects in {item}: {roots}")
        limbs = [path]
        if letter:
            limbs.append(letter if letter.startswith("schedule") else f"{path}/{letter}")
        if item == "uksi/2013/113":
            limbs.append("schedule/part/1")
        for limb in limbs:
            require(review["clauses"][limb], f"Missing limb of {item}")
            yield Authority(f"{item}/{limb}", day, tuple(f"{owner}/{p}" if p else owner for p in roots),
                            (), areas, quality), receipt


def supplemental(owner, orders, index, sources):
    rules = json.loads(REVIEW.read_bytes())
    require(rules.keys() == SIMPLE.keys() | OTHER, "Incomplete appointment review")
    for order in orders:
        item = order["item"]
        if item not in rules or order.get("authority_status") != "noLaterOrderEffectRecorded":
            continue
        require(order["status"] == "read" and not order["later_order_effects"]
                and order["order_change_feed"]["complete"] and
                order["order_change_feed"]["path"] == f"/changes/affected/{item}/data.feed",
                f"Check later changes to {item}")
        yield from reviewed(owner, order, index, sources, rules[item])
