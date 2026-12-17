"""Reviewed UK commencement provisions for 2011 Acts, including two Scottish Energy orders."""

from datetime import date, timedelta
from pathlib import Path

from .annual_timing_2011 import ROOT, read
from .commencement_catalogue import enabling_sources, source_words
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .recovered_appointments import require
from .sources import xml_url

REVIEW = Path("audit/uk_orders_2011.json")
ACTS = {f"ukpga/2011/{n}" for n in (4, 5, 6, 7, 8, 12, 16, 18, 21, 24)}
SCOTLAND = ("scotland",)


def s(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def sch(*numbers):
    return tuple(f"schedule/{n}" for n in numbers)


def para(number, *paragraphs):
    return tuple(f"schedule/{number}/paragraph/{p}" for p in paragraphs)


def limbs(section, *numbers):
    return s(*(f"{section}/{n}" for n in numbers))


def budget_and_post(item, index, put):
    if item == "uksi/2011/892":
        put("2", "2011-03-23", s(1, 2, 10))
        put("3", "2011-04-04", s(*range(3, 10)) + sch(1))
    elif item == "uksi/2011/2576":
        first, second = "2011-11-01", "2012-01-01"
        put("2/a", first, s(19))
        put("2/b", first, limbs(20, 1, 2))
        put("2/c", first, s("20/3"), "qualified")
        put("2/d", first, para(2, 1, "2/1"), "qualified")
        put("2/e", first, ("schedule/2/part/2", *index.parts["schedule/2/part/2"]))
        put("2/f", first, s(25))
        put("3/a", second, s(13))
        put("3/b", second, s(17), "qualified")
        put("3/c", second, s("20/3") + sch(2), "remainder")
        put("3/d", second, s(22), "qualified")
        put("3/e", second, para(3, 1, "6/1", "6/2", 10, 11, 12))
        put("3/f", second, para(3, "2/1", "2/3", "2/4", 3), "qualified")
        put("3/g", second, para(3, "8/1", "8/2", "8/3"), "qualified")
        put("3/h", second, s(23), "qualified")
        put("3/i", second, s("26/1"), "qualified")
        put("3/j", second, para(4, 1, 5, 9))
        # Article 5 refers expressly to Part 2. Do not silently add the
        # whole of Schedules 3–5 through their introducing sections.
        require(index.parts["part/2"] == s(*range(11, 28)), "Check extent of Part 2")
        put("5", "2012-04-01", ("part/2", *index.parts["part/2"]), "remainder")
    elif item == "uksi/2011/2329":
        put("2", "2011-09-15", limbs(64, *range(2, 7)), "qualified", clock="made")
        put("3/1", "2011-10-01", ("",), "remainder", s(1) + ("part/1",) + para(12, 38, 39, 40, 41, 147))
    elif item == "uksi/2011/3044":
        put("2", "2011-12-20", s(1))
    elif item == "uksi/2012/1095":
        # Paragraph 39(2) amends two subsections. Article 3(2) makes one
        # amendment depend on commencement of a separate postal scheme.
        put("3/1", "2012-04-23", para(12, 38, 39, 40, 41, 147), "whole", para(12, "39/2"), clock="2")


def energy(item, put):
    green = s(1, 2, 4, 5, 7, 8, 9, 11, 12, 13, 29) + limbs(14, 1, 2, 3, 4, 5, 9)
    if item == "ssi/2012/191":
        put("2/2", "2012-06-22", s(10, "14/6", "14/7", "14/8", "15/4", "35/6", 75),
            areas=SCOTLAND, clock="2/1")
    elif item == "ssi/2019/181":
        put("2", "2019-07-01", s(*range(54, 66)), areas=SCOTLAND)
    elif item == "uksi/2012/873":
        day = "2012-03-21"
        put("2/a", day, s(3, 6, *range(16, 23), *range(30, 35), 36, *range(38, 42)) +
            limbs(15, 1, 2, 3, 5) + limbs(35, 1, 2, 3, 4, 5, 7), clock="next")
        put("2/b", day, s(*range(82, 93)) + sch(2), clock="next")
        # Article 2(b)(iii) describes s.108 under Part 2, but the enacted
        # section is in Part 3. Preserve the mismatch for separate review.
        put("2/b/iii", day, s(108), "qualified", clock="next")
        put("2/c", day, s(118), clock="next")
        put("3/1", day, green, "qualified", clock="next")
    elif item == "uksi/2013/125":
        put("2", "2013-01-28", green, "remainder")
        put("3", "2013-01-28", s(*range(23, 29)))
    elif item == "uksi/2015/880":
        roots = s(42, 43, 44, 46, 47, 49, 50, 52, 53, 115, 116)
        roots += limbs(45, 1, 2, 3, 4, "5/a", "5/b", "5/d", "5/e", "5/f", "6/a", "6/b", "6/c", 8)
        roots += limbs(48, 1, 2, 3, "7/a", 8)
        roots += limbs(51, 1, 2, 3, "4/a", "4/b", "4/d", "4/e", "4/f", "5/a", "5/b", "5/c", 7)
        put("2", "2015-03-26", roots)
        put("2", "2015-03-26", s("45/7", "51/6"), "qualified")


def education(item, put):
    if item == "uksi/2011/2750":
        put("2", "2011-11-17", s(44))
    elif item == "uksi/2012/84":
        put("2", "2012-01-15", s(5, 51) + para(8, 15))
        put("2", "2012-01-15", s("26/1") + para(8, 11, 22, 26), "qualified")
        put("3", "2012-02-01", s(18, 19, 20, 22, "28/5", 32, 34, 35, 36, "40/4", "42/8", 43, 46,
                                  52, 55, 56, 59, 60, 62, 63, 64, 65, 74) + sch(10, 14, 15) + para(11, *range(3, 12)))
        put("3", "2012-02-01", s("29/1", "29/2", "29/8", 37, 53) + para(11, 1, 2), "qualified")
    elif item == "uksi/2012/924":
        put("2", "2012-04-01", s(2, 3, *range(7, 13), *range(14, 18), 21, 25, 27, 49, 54, 57, 66, 67, 68,
                                   71, 72, "73/3") + sch(2, 3, 5, 6, 7, 9, 12, 13, 16, 17), "whole", para(13, "17/2"))
        put("2", "2012-04-01", s(26, 53) + sch(8), "remainder")
        put("2", "2012-04-01", s("73/1"), "qualified")
        put("3", "2012-05-01", s(23, 24))
    elif item == "uksi/2012/1087":
        put("2", "2012-08-01", s(45, "73/2/a", "73/2/b"))
        put("2", "2012-08-01", s("73/2/c", "73/1"), "qualified")
        put("3", "2012-09-01", s("1/3", "1/4", 4, 38, 39, 69, 70) + sch(1, 18))
        put("3", "2012-09-01", s(28, 29), "remainder")
        put("3", "2012-09-01", s("1/1", "1/2", 50), "qualified")
    elif item == "uksi/2012/2213":
        put("2", "2012-09-01", s(37) + para(11, 1, 2), "qualified")
        put("3", "2012-10-01", s(13) + sch(4))
        put("4", "2013-08-01", s(73), "remainder")
        put("5", "2013-09-01", s(1), "remainder")


def armed_forces(item, put):
    if item == "uksi/2012/669":
        put("3/a", "2012-03-08", s(6, 8, "16/2", "23/1", 24))
        for letter, n in zip("bcdefg", (10, "11/1", "17/1", 29, "30/1", "30/2"), strict=True):
            put(f"3/{letter}", "2012-03-08", s(n), "qualified")
        put("3/e", "2012-03-08", para(3, 23))
        put("3/f", "2012-03-08", para(4, 14, 15))
        put("4/a", "2012-04-02", s(2, 3, 5, 12, 13, 15, 18, 19, 20, 27))
        put("4/b", "2012-04-02", s(14) + sch(1))
        put("4/c", "2012-04-02", s(26) + sch(2))
        put("4/d", "2012-04-02", s(29) + sch(3), "remainder")
        put("4/e", "2012-04-02", para(4, 1, 2, 9))
    elif item == "uksi/2012/2921":
        put("3/a", "2012-12-14", s(7, 22))
        put("3/b", "2012-12-14", para(4, 5, 6, 7))
    elif item == "uksi/2013/2501":
        put("3/a", "2013-11-01", s(9))
        put("3/b", "2013-11-01", s(10, 11), "remainder")
        put("3/c", "2013-11-01", s("16/1"))
        put("3/d", "2013-11-01", para(4, "3/1", "3/2", "3/4", 4, 8, 10, 11, 12, 13))
    elif item == "uksi/2013/784":
        put("3", "2013-04-06", s(25))
    elif item == "uksi/2014/1444":
        put("3", "2014-06-04", s(4))
    elif item == "uksi/2016/1232":
        put("2", "2016-12-23", s(21))


def other(item, index, put):
    if item == "uksi/2011/2597":
        put("2", "2011-11-01", ("",), "remainder")
    elif item == "uksi/2011/2913":
        day = "2012-02-01"
        rule, = [v for v in read(ROOT / "primary-timing/coverage.json")["acts"]["ukpga/2011/7"]["readings"]
                 if v["clause"] == "section/4/3"]
        require(rule["outcome"][:2] == ["dated", "earliestAppointment"] and rule["outcome"][2] <= day,
                "Appointment before the end of the minimum period")
        put("2", day, s(1, 2, 3))
    elif item == "uksi/2015/133":
        put("2/1", "2015-02-05", s(1), "qualified")
        put("3", "2015-04-14", ("",), "remainder")
    elif item == "uksi/2011/3043":
        put("2", "2011-12-16", limbs(30, 9, 10, 11))
    elif item == "uksi/2012/1662":
        put("2/1", "2012-07-01", limbs(30, *range(4, 9)))
        # The intraday start is not a whole-day authority.
        put("2/2", "2012-07-01", limbs(30, 1, 2), "qualified", clock="00:02")
        put("2/2", "2012-07-01", s("30/3") + sch(6), "qualified")
    elif item == "uksi/2011/1984":
        require(index.parts["part/1"] == s(*range(1, 15)), "Different EU Act Part 1")
        put("2", "2011-08-19", ("part/1", *index.parts["part/1"], "schedule/1"))
    elif item == "uksi/2011/1985":
        put("2", "2011-09-19", ("",), "remainder")


def rules(owner, item, index, sources, spec):
    ref = {"url": xml_url(item, "made"), "sha256": spec["sha256"]}
    capture = pinned(sources, ref)
    preamble, parents = enabling_sources(capture)
    require(spec["owner"] == owner and owner in ACTS and owner in parents and spec["made"],
            f"Missing enabling or date evidence for {item}")
    if item == "uksi/2012/2213":
        require("consulted the Welsh Ministers" in preamble, "Check Education Act s.82(5)")
    if item == "uksi/2012/924":
        require("consent of the Welsh Ministers" in preamble, "Check Education Act s.82(6)")
    words = {p: " ".join(v) for p, v in source_words(capture, item).items()}
    output = []

    def put(limb, day, included, quality="whole", excluded=(), areas=None, clock=None):
        path = "article/" + limb
        require(path in words and included and spec["made"] <= day and quality in {"whole", "remainder", "qualified"},
                f"Check timing or limb at {item}/{path}")
        require(all(not p or p in index.paths for p in included + excluded)
                and len(set(included)) == len(included), f"Invalid or duplicate subject at {item}/{path}")
        head = "article/" + limb.split("/")[0]
        if clock == "made":
            require("on the making of this Order" in words[path] and day == spec["made"], "Different making day")
        elif clock == "00:02":
            require("at 0.02 a.m." in words[path] and day in printed_date(words[path]),
                    "Check Public Bodies intraday appointment")
        elif clock == "next":
            require("day after this Order is made" in words.get(head, words[path]) and
                    (date.fromisoformat(spec["made"]) + timedelta(days=1)).isoformat() == day, "Check day after making")
        else:
            text = words["article/" + clock] if clock else words.get(head, words[path])
            require(day in printed_date(text), f"Check appointment date at {item}/{path}")
        a = Authority(f"{item}/{path}", day, tuple(f"{owner}/{p}" if p else owner for p in included),
                      tuple(f"{owner}/{p}" for p in excluded), areas, quality)
        output.append((a, ref))

    budget_and_post(item, index, put)
    energy(item, put)
    education(item, put)
    other(item, index, put)
    armed_forces(item, put)
    require(output, f"Missing disposition at {item}")
    return output


def supplemental(owner, orders, index, sources):
    if owner not in ACTS:
        return
    specs = read(REVIEW)
    for order in orders:
        item = order["item"]
        require(item in specs, f"Unreviewed order at {item}")
        spec = specs[item]
        require(order["status"] == "read" and order["parent"] == owner and order["made"] == spec["made"]
                and order["authority_status"] == "noLaterOrderEffectRecorded"
                and order["order_change_feed"]["complete"] and not order["later_order_effects"],
                f"Order control changed for {item}")
        require(order["original"]["sha256"] == spec["sha256"], "Wrong source for appointment")
        yield from rules(owner, item, index, sources, spec)


def reviewed_changes(owner, orders, index, sources):
    """The Education appointment provisions survived a 2018 revocation of a separate transition."""
    item = "uksi/2012/1087"
    if owner != "ukpga/2011/21":
        return
    for order in orders:
        if order["item"] != item or order.get("status") != "read" or not order.get("order_change_feed", {}).get("complete"):
            continue
        change, = order["later_order_effects"]
        stage, = change["stages"]
        require(order["authority_status"] == "laterOrderEffectsNeedReview" and change["type"] == "revoked"
                and change["affected_path"] == item + "/article/5" and stage["day"] == "2018-07-09"
                and change["affecting_path"] == "uksi/2018/809/article/2", "Different Education order amendment")
        later = sources.document("uksi/2018/809", "made")
        require(later.digest == "63df8c65a932874a0a6944042e9a627265223a259e4fde4faa87b7235e4fd6f2"
                and source_words(later, "uksi/2018/809")["article/2"][0].startswith("Article 5 of the Education Act"),
                "Check the article revoked in 2018")
        original = source_words(pinned(sources, order["original"]), item)
        revised = source_words(sources.document(item, str(AS_OF)), item)
        def appointments(text):
            return {p: v for p, v in text.items() if "/".join(p.split("/")[:2]) in ("article/2", "article/3")}

        require({"article/2", "article/3"} <= original.keys() and appointments(original) == appointments(revised)
                and not revised.get("article/5"),
                "Review Education commencement and saving provisions")
        spec = read(REVIEW)[item]
        require(order["made"] == spec["made"] and order["parent"] == owner
                and order["original"] == {"url": xml_url(item, "made"), "sha256": spec["sha256"]},
                "Education order identity")
        yield from rules(owner, item, index, sources, spec)
