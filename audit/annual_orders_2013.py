"""Specific 2013 appointments outside the grammar of the bulk instrument reader."""

import json
from datetime import date, timedelta
from pathlib import Path

from . import ni_orders_2013 as ni
from . import social_housing_2013 as housing
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .recovered_appointments import require
from .reviewed_timing_2013 import sections as s
from .sources import LEG, xml_url

REVIEW = Path("audit/annual_orders_2013.json")
EW = ("england", "wales")
SCOTLAND = ("scotland",)
WALES = ("wales",)
NI = ("northernIreland",)

# An appointment of the remainder supplies only an upper bound. Dates in the
# source file are independently recovered from the printed words below.
REMAINDERS = {
    "ssi/2013/136", "ssi/2013/249", "ssi/2014/54", "ssi/2015/108", "ssi/2015/190", "ssi/2015/82",
    "uksi/2013/1482", "uksi/2014/797", "uksi/2014/1810", "uksi/2015/894",
}
SIMPLE = {
    "ssi/2013/262": (s(17, "18/1", 19, 20, 22, 23), SCOTLAND, "whole"),
    "ssi/2013/254": (s(*range(1, 7)), SCOTLAND, "whole"),
    "ssi/2013/303": (s("21/4", "21/5", "21/6"), SCOTLAND, "whole"),
    "ssi/2013/339": (s(6, "7/9"), SCOTLAND, "whole"),
    "ssi/2014/144": (s("8/1", "8/2"), SCOTLAND, "qualified"),
    "ssi/2016/14": (s(32), SCOTLAND, "remainder"),
    "ssi/2016/327": (s(33), SCOTLAND, "remainder"),
    "uksi/2013/2202": (("",), (*EW, *SCOTLAND), "whole"),
    "uksi/2013/2461": (s(4), None, "remainder"),
    "uksi/2014/1531": (s(1) + ("schedule/1",), None, "remainder"),
    "uksi/2014/1912": (s(34), None, "remainder"),
    "uksi/2014/3268": (s(56) + ("schedule/22",), EW, "whole"),
    "uksi/2015/428": (("schedule/9/paragraph/4",), None, "whole"),
    "uksi/2018/161": (s(56) + ("schedule/22",), SCOTLAND, "whole"),
    "uksi/2018/162": (s(56) + ("schedule/22",), NI, "whole"),
    "wsi/2013/1800": (s(38, 39), WALES, "remainder"),
    "wsi/2013/2006": (s(5, 6), WALES, "qualified"),
    "wsi/2013/3024": (("part/4",) + s(*range(84, 88)), WALES, "whole"),
    "wsi/2014/2589": (s(*range(3, 12)), WALES, "whole"),
    "wsi/2014/3089": (s("2/5/b"), WALES, "whole"),
}
SPECIAL = {"uksi/2013/3027", "uksi/2013/1236", "uksi/2013/1489", "uksi/2014/816", "uksi/2021/1018",
           "wsi/2013/2617", "wsi/2015/1679", "ssi/2013/342", *housing.ORDERS}


def scopes(item, index):
    # Date-bearing article, subject limb, included, excluded, territory, quality.
    if item in SIMPLE:
        roots, areas, quality = SIMPLE[item]
        yield "2", "", roots, (), areas, quality
    elif item in REMAINDERS:
        yield "2", "", ("",), (), SCOTLAND if item.startswith("ssi/") else None, "remainder"
    elif item in housing.ORDERS:
        yield "2", "", ("",), s(12), (housing.ORDERS[item][0],), "whole"
    elif item == "uksi/2013/3027":
        # Section 17(6) already commenced ss 15, 16(4)–(8) and 17.
        # Scotland has a separate order for ss 6 and 7(9).
        yield "2", "", ("",), (), EW, "remainder"
        yield "2", "", s(*range(1, 15), "16/1", "16/2", "16/3"), (), EW, "whole"
    elif item == "uksi/2013/1236":
        schedules = tuple(sorted(p for p in index.paths if p.startswith("schedule/") and p.count("/") == 1))
        require(schedules == ("schedule/1", "schedule/2"), "Groceries Code schedules changed")
        yield "2", "", s(*range(1, 22)) + schedules, (), None, "whole"
    elif item == "uksi/2013/1489":
        # Article 3(2) excludes Welsh fishery harbours for sections 5–6.
        yield "3/1", "", s(*range(1, 5)), (), (*EW, *NI), "whole"
        yield "3/1", "", s(5, 6), (), ("england", *NI), "whole"
        yield "3/1", "", s(5, 6), (), WALES, "qualified"
    elif item == "uksi/2014/816":
        # The article 3 saving concerns application to earlier offences.
        yield "2", "", s(13, 14), (), None, "whole"
    elif item == "uksi/2021/1018":
        yield "3", "", s(50) + ("schedule/20",), (), None, "remainder"
    elif item == "ssi/2013/342":
        for letter, roots in (("a", s(*range(23, 29))), ("b", s(30, 31)), ("c", s(*range(34, 38)))):
            yield "2", letter, roots, (), SCOTLAND, "remainder"
    elif item == "wsi/2013/2617":
        for letter, roots in zip("abcdef", (s("3/2", "3/3/c", "3/3/d", "3/5"), s("5/4", "5/10/d"), s("6/2", "6/3"),
                                            s("7/3", "7/4"), s("12/2", "12/9/d"), s("15/1")), strict=True):
            yield "2", letter, roots, (), WALES, "qualified"
        subjects = (s(1), s(2), s(3), s(4), s(5, 6, 7), s(*range(8, 12)), s(12), s(13, 14), s(15),
                    s(*range(16, 27)), s(28), ("schedule",))
        for letter, roots in zip("abcdefghijkl", subjects, strict=True):
            yield "3", letter, roots, s("2/5/b") if letter == "b" else (), WALES, (
                "remainder" if letter in "cegi" else "whole")
    elif item == "wsi/2015/1679":
        yield "2", "a", s(7, 8, 9), (), WALES, "qualified"
        yield "2", "b", s(15), s("15/4/e"), WALES, "whole"
        yield "2", "c", s(20), (), WALES, "whole"
        yield "3", "a", s(3, 4, 5, 6), (), WALES, "whole"
        yield "3", "b", s(7, 8, 9), (), WALES, "remainder"
        yield "3", "c", s(10, 11, 12, 13), (), WALES, "whole"
        yield "3", "d", s(14), s("14/3/b"), WALES, "whole"
        yield "3", "e", s(16, 17, 18, 19), (), WALES, "whole"
    else:
        raise ValueError(f"No reviewed subjects for {item}")


def reviewed(owner, order, index, sources, review):
    item = order["item"]
    receipt = order["appointment_edition"]
    require(review["owner"] == owner == order["parent"] and order["order_xml"] == receipt
            and receipt["url"] == xml_url(item, "made") and receipt["sha256"] == review["sha256"]
            and order["made"] == review["made"], f"Wrong source or making date at {item}")
    capture = pinned(sources, receipt)
    preamble, parents = enabling_sources(capture)
    require(owner in parents and review["preamble"] == preamble, f"Different enabling words at {item}")
    words = {p: plain(" ".join(w)) for p, w in source_words(capture, item).items() if p in review["clauses"]}
    require(words == review["clauses"], f"Recheck article text at {item}")
    if item in housing.ORDERS:
        require(receipt["sha256"] == housing.PINS[item] and housing.order(capture, item)["appointed"] == review["days"]["2"],
                "Review territorial housing order")
    for article, letter, roots, exclusions, territories, quality in scopes(item, index):
        path = f"article/{article}"
        text = words[path]
        day = review["days"][article]
        if "on the day after the day on which this Order is made" in text:
            computed = str(date.fromisoformat(order["made"]) + timedelta(days=1))
        else:
            computed, = printed_date(text)
        require(computed == day and day >= order["made"], f"Changed appointment at {item}/{path}")
        manual = {"section/2/5/b"} if owner == "anaw/2013/2" else set()
        require(all(not p or p in index.paths or p in manual for p in roots + exclusions), f"Invalid scope at {item}/{path}: {roots}")
        for clause in (path, f"{path}/{letter}") if letter else (path,):
            require(bool(words[clause]), f"Missing limb of {item}")
            yield Authority(f"{item}/{clause}", day, tuple(f"{owner}/{p}" if p else owner for p in roots),
                            tuple(f"{owner}/{p}" for p in exclusions), territories, quality), receipt


def food_exception(original):
    # This paragraph has an alphabetical list label in the legislation, but
    # no stand-alone XML provision identifier. Preserve the published count.
    section, = (n for n in original.root.iter() if n.get("id") == "section-2-5")
    listing, = section.iter(LEG + "OrderedList")
    require(listing.attrib == {"Type": "alpha", "Decoration": "parens"}
            and [plain(" ".join(n.itertext())) for n in listing] ==
            ["supplies food direct to consumers, or", "supplies food to another business;"],
            "Recheck the nested exception at section 2(5)(b)")


def supplemental(owner, orders, index, sources, original):
    rules = json.loads(REVIEW.read_bytes())
    require(rules.keys() == REMAINDERS | SIMPLE.keys() | SPECIAL, "Incomplete appointment review")
    if owner == "anaw/2013/2":
        food_exception(original)
    yield from ni.supplemental(owner, orders, index, sources)
    for order in orders:
        item = order["item"]
        if item not in rules:
            continue
        require(order["authority_status"] == "noLaterOrderEffectRecorded" and not order["later_order_effects"]
                and order["order_change_feed"]["complete"] and
                order["order_change_feed"]["path"] == f"/changes/affected/{item}/data.feed",
                f"Check later changes to {item}")
        yield from reviewed(owner, order, index, sources, rules[item])
