"""Scottish instruments appointing dates for 2011 ASPs, except the separate Property Factors review.

An as-made test of the scopes is deliberately separate from accepting an authority. The annual
assessment must supply independent, complete order change histories to supplemental().
"""

import argparse
import re
from collections import Counter
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory
from typing import NamedTuple

from . import measure_scope_2011 as scope
from .annual_timing_2011 import ROOT, read
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .measure_scope_2011 import paras, part, span
from .measure_scope_2011 import sections as sec
from .primary_cohort import appointment_sources, authority_passages
from .primary_scope import printed_date
from .provision_assessment import pinned
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources, identifier, xml_url

OUTPUT = ROOT / "scotland-orders"
REVIEW = Path("audit/scotland_orders_2011.json")
REVIEW_SHA = "4abd46bd70946fe9b2aefda59ea5c9ff189f56153d7fcd4713a365f5e4977c6e"
WILDLIFE = "ssi/2011/433"
AUTHORITY = {
    "1": "206/2", "2": "80/2", "3": "33/2", "5": "26/3", "6": "43/1",
    "7": "19/3", "9": "116/1", "10": "21/1", "11": "32/3", "12": "16/1",
    "14": "41/3", "15": "19/2", "16": "17/3",
}
ACTS = {f"asp/2011/{n}": f"section/{power}" for n, power in AUTHORITY.items()}
REMAINING, LIMITED = "remainder", "qualified"
SCOTLAND = ("scotland",)


class Group(NamedTuple):
    article: str
    day: str
    includes: tuple
    quality: str = "whole"
    date_source: str = ""
    exclusions: tuple = ()


def parts(index, *numbers):
    return sum((part(index, n) for n in numbers), ())


def general(item, index):
    if item == "ssi/2011/38":
        # The Act itself starts sections 77 and 79 to 81. Section 80(3) requires
        # sections 1 to 7 to commence together. No schedules appear in the table.
        require(index.parts["part/1"][:7] == span(1, 7) and index.parts["part/10"] == span(72, 81),
                "Check the Forth Crossing subject")
        yield Group("2", "2011-02-03", parts(index, 3, 4, 5, 6), date_source="schedule")
        yield Group("2", "2011-02-03", sec(72, 73, 74, 75, 76, 78), REMAINING, "schedule")
        yield Group("2", "2011-03-18", parts(index, 1, 2, 7, 8, 9), date_source="schedule")
    elif item == "ssi/2011/174":
        # Column 3 of the Schedule limits six entries to making regulations.
        yield Group("2/1", "2011-06-30", sec(1, 5, 7, 8, 9, 11, 12, 13, 27, "29/1", 30))
        yield Group("2/2", "2011-06-30", sec(6, 15, 20, 23, 24, 26), LIMITED)
    elif item == "ssi/2011/372":
        yield Group("2", "2011-12-01", sec(2, 3, 4, 6, 10, *range(14, 27), 28), REMAINING)
    elif item == "ssi/2011/268":
        yield Group("3", "2011-07-07", span(1, 17) + ("schedule/1", "schedule/2"), REMAINING)
    elif item == "ssi/2011/277":
        yield Group("2/a", "2011-06-29", part(index, 1))
        yield Group("2/b", "2011-06-29", part(index, 2))
    elif item == "ssi/2011/352":
        yield Group("2", "2011-11-28", span(1, 18))
    elif item == "ssi/2011/365":
        yield Group("3", "2011-11-28", span(1, 16) + ("schedule",), REMAINING)
    elif item == "ssi/2012/21":
        yield Group("2", "2012-02-24", sec("1/4", "1/5", "1/6", 2, 3, "8/1", "8/2", 13))
    elif item == "ssi/2012/247":
        yield Group("2", "2013-01-01", parts(index, 1, 2), REMAINING)
    elif item == "ssi/2012/35":
        yield Group("2/a", "2012-04-01", span(1, 7) + span(14, 21) + sec(23) + ("schedule",))
        # Sections 22 and 24 to 26 are already in force under section 26(2).
        yield Group("2/b", "2012-10-01", span(8, 13), REMAINING)
    elif item == "ssi/2013/159":
        yield Group("2", "2013-06-08", sec("1/1", "1/2", 21, 22), LIMITED)
        yield Group("2", "2013-06-08", sec("1/3", 20, 26, 27, 31) + ("schedule/1",))
    elif item == "ssi/2015/115":
        yield Group("2", "2015-03-25", sec("4/8", "18/4", "19/4", 25), LIMITED)
        yield Group("3", "2015-05-13", span(1, 27) + sec(30, 31) + ("schedule/1", "schedule/2"), REMAINING)
    else:
        raise ValueError(f"No reviewed Scottish order {item}")


def wildlife(item):
    if item == "ssi/2011/279":
        day = "2011-06-29"
        for letter, n in zip("abcehjkmnopq", (2, 3, 5, 7, 10, 18, 19, 33, 37, 38, 39, 40), strict=True):
            yield Group(f"2/1/{letter}", day, sec(n))
        yield Group("2/1/d", day, sec("6/2", "6/5"), LIMITED)
        for letter, n in zip("fgi", (8, 9, 12), strict=True):
            yield Group(f"2/1/{letter}", day, sec(n), LIMITED)
        yield Group("2/1/l", day, sec(25) + ("schedule/part/2",), LIMITED)
        yield Group("2/1/l/i", day, ("schedule/part/1", "schedule/paragraph/1"))
        yield Group("2/2", "2011-08-01", sec(34))
    elif item == WILDLIFE:
        day = "2012-01-01"
        yield Group("2/1/a", day, sec(4))
        yield Group("2/1/b", day, sec(6, 8, 9, 12), REMAINING)
        yield Group("2/1/b", day, sec(11))
        yield Group("2/1/c/i", day, sec("13/1", "13/2"))
        yield Group("2/1/c/ii", day, sec("13/3"), LIMITED)
        yield Group("2/1/c/iii", day, sec("13/4"))
        for letter, numbers in zip("defghi", ((15,), (21, 23, 24), (26, 27, 28, 30, 31, 32),
                                             (35,), (36,), (41,)), strict=True):
            yield Group(f"2/1/{letter}", day, sec(*numbers))
        yield Group("2/2", "2012-01-02", sec(20))
        yield Group("2/3", "2012-04-01", sec(29))
        # Added by SSI 2012/281 before the appointed day in paragraph (4).
        yield Group("2/3A/a", "2012-11-22", sec("13/3"), LIMITED)
        yield Group("2/3A/b", "2012-11-22", sec("13/5"))
        yield Group("2/4", "2013-04-01", sec(13), REMAINING)
    elif item == "ssi/2012/116":
        for path, numbers in (("a/i", ("14/2/a",)), ("a/ii", ("14/3",)), ("a/iii", ("14/5",)),
                              ("b/i", ("17/6/b/ii", "17/6/b/iii")), ("b/ii", ("17/6/c",))):
            yield Group("2/" + path, "2012-05-01", sec(*numbers), LIMITED)
    elif item == "ssi/2012/175":
        day = "2012-07-02"
        for letter, n in zip("abcd", (14, 16, 17, 22), strict=True):
            yield Group(f"2/1/{letter}", day, sec(n), REMAINING if n in (14, 17) else "whole")
        yield Group("2/1/e", day, sec(25) + ("schedule/part/2",), LIMITED)
    else:
        raise ValueError(f"No Wildlife reading for {item}")


def children(item, index):
    if item == "ssi/2011/8":
        yield Group("2/a", "2011-01-19", sec(1))
        yield Group("2/b", "2011-01-19", paras(1, "8/7"))
    elif item == "ssi/2011/111":
        paragraphs = paras(1, *range(1, 8), *(f"8/{n}" for n in (*range(1, 7), 8, 9, 10)), 9, 11,
                           *(f"15/{n}" for n in range(1, 6)), 16, "17/1", *range(18, 26))
        yield Group("2/1", "2011-04-18", sec(2, 10, 11, 12, 13) + paragraphs)
        yield Group("2/1", "2011-04-18", sec(3), LIMITED)
    elif item == "ssi/2012/1":
        # Column 4 concerns insertions into the Legal Aid (Scotland) Act 1986.
        # Even 'For all purposes' in one row cannot start section 191 as a whole.
        for day in ("2012-01-31", "2012-03-26"):
            yield Group("2/1", day, sec(191), LIMITED, "schedule")
        yield Group("2/2", "2012-01-31", sec("203/1"), LIMITED)
    elif item == "ssi/2012/23":
        yield Group("2", "2012-02-13", sec(32))
    elif item == "ssi/2012/246":
        p = paras(1, "10/1", "10/3", "10/6", "12/1", "12/2", "12/3", "12/7", "13/1", "13/2",
                  "13/3", "13/4", "13/7", "14/2", "14/6", "14/7", "14/8")
        yield Group("2/1", "2012-09-19", sec(3, 4), LIMITED)
        yield Group("2/1", "2012-09-19", p + paras(2, "1/1", 4))
    elif item == "ssi/2012/252":
        yield Group("2", "2012-09-19", paras(1, "10/2/a"))
    elif item == "ssi/2013/98":
        p = paras(1, "10/2/b", "10/4", "10/5", "10/7", "10/8", "10/9", "12/4", "12/5", "12/6",
                  "14/1", "14/3", "14/4", "14/5", "17/2")
        yield Group("2/1", "2013-03-31", sec(3, 4), LIMITED)
        yield Group("2/1", "2013-03-31", sec(6) + p + paras(2, *(f"1/{n}" for n in range(2, 7)), 3))
    elif item == "ssi/2013/190":
        # A future condition on the regulations made under the 1995 Act accompanies this purpose.
        yield Group("2/1", "2013-06-12", sec("203/1") + paras(5, "2/8"), LIMITED)
    elif item == "ssi/2013/195":
        # Article 3(a)-(c) excludes entire sections. Paragraphs (d)-(e) also leave
        # holes in the amendments and repeals. Do not assign those wholes a date.
        roots = span(1, 121) + span(123, 186) + span(189, 192) + tuple(f"schedule/{i}" for i in range(1, 6))
        yield Group("2/1", "2013-06-24", roots, REMAINING, exclusions=paras(5, "2/10"))
        yield Group("2/1", "2013-06-24", sec("203/1", "203/2") + paras(5, "2/10") + ("schedule/6",), LIMITED)
    elif item == "ssi/2020/243":
        yield Group("2/a", "2020-09-07", sec("122/4", "122/5", "122/6", "122/7"))
        yield Group("2/b", "2020-11-21", sec("122/1", "122/2", "122/3"))
    else:
        raise ValueError(f"No Children's Hearings reading for {item}")


def housing(item, index):
    if item == "ssi/2011/270":
        yield Group("2/1", "2011-08-31", sec(2, "4/b", 7, 10, "13/1", "13/3", "13/6", 14, 15,
                                               16, 34, 36, 37))
        yield Group("2/2", "2011-08-31", sec("4/a", 33), LIMITED)
    elif item == "ssi/2012/2":
        yield Group("2/1", "2012-01-31", sec("13/2", "13/4", "13/5"), date_source="article/1/2")
        yield Group("2/2", "2012-01-31", sec(17, 19, 29, "32/2"), LIMITED, "article/1/2")
    elif item == "ssi/2012/150":
        yield Group("2/1", "2012-07-01", sec(1))
        yield Group("2/2", "2012-07-01", sec("4/a"), REMAINING)
    elif item == "ssi/2012/267":
        yield Group("2", "2012-11-30", sec(32), REMAINING)
    elif item == "ssi/2013/19":
        yield Group("2", "2013-05-01", sec(33), REMAINING)
    elif item == "ssi/2013/82":
        yield Group("2/1", "2013-04-01", sec(3, 5, 8, 9, 11, 12) + ("schedule",))
        yield Group("2/2", "2013-06-01", sec(6))
    elif item == "ssi/2015/326":
        for letter, n in zip("abc", (1, 4, 8), strict=True):
            yield Group(f"2/2/{letter}", "2015-09-22", sec(f"35/{n}"),
                        LIMITED if n == 4 else "whole", "article/2/1")
        yield Group("2/3", "2015-12-01", sec("35/2", "35/5", "35/6", "35/7"))
        yield Group("2/3", "2015-12-01", sec("35/4"), REMAINING)
    else:
        raise ValueError(f"No Private Rented Housing reading for {item}")


def limbs(n, first, last):
    return sec(*(f"{n}/{i}" for i in range(first, last + 1)))


def reservoirs(item):
    if item == "ssi/2014/348":
        day = "2015-01-01"
        full = sec(6, "10/2", "11/3", 14, "15/4", "22/4", "23/8", "24/7", 25, "28/7", "28/8",
                   "30/2", "31/1/b", "31/2", "51/2", 54, 55, "64/1", "69/7", "69/8", *range(73, 77),
                   *range(82, 89), 90, 102, 104, 105, 107, 109, "110/2", "112/5", 113)
        yield Group("2/1", day, full)
        yield Group("2/1", day, sec(12, "27/a", "32/4/b", "35/1/d", "38/3/c", "51/1/e", "56/3",
                                   "57/2", "57/3", 89), LIMITED)
        # Official editors say the schedule started with section 115 on 13 April 2011.
        yield Group("2/1", day, ("schedule",), LIMITED)
    elif item == "ssi/2015/43":
        yield Group("2/2/a", "2015-02-20", sec("27/a"), REMAINING, "article/2/1")
        yield Group("2/2/b", "2015-02-20", sec("31/1/a"), date_source="article/2/1")
    elif item == "ssi/2015/63":
        day = "2015-04-01"
        full = (sec(4, "5/2", "5/3", "5/4", 9, "11/1", "11/2", "16/2", "16/6") + limbs(28, 1, 6)
                + sec(29, "30/1", "91/1", "91/2/a", "91/2/l", 92) + limbs(93, 2, 5)
                + sec(94, "95/1", "95/2", "95/3", 96, "98/1", "98/2/b", "99/1/b", "99/2", "99/3",
                      100, 106, 108, "110/1", 111) + limbs(110, 3, 9))
        yield Group("2/1", day, full)
        yield Group("2/1", day, sec("5/1/o"))
        yield Group("2/1", day, sec(27, 31), REMAINING)
        yield Group("2/1", day, sec("10/1", 13, "15/1", "15/2", "15/3", 17), LIMITED)
    elif item == "ssi/2015/314":
        for letter, roots in zip("abcdefghi", (sec(18), sec(19), sec(20), sec(21), limbs(22, 1, 3),
                                                limbs(23, 1, 7), limbs(24, 1, 6), sec("26/1"), sec("91/2/b")),
                                 strict=True):
            yield Group("2/" + letter, "2015-10-01", roots)
    elif item == "ssi/2016/42":
        day = "2016-04-01"
        full = (sec(8, "16/1", "16/3", "16/4", "16/5", "26/2", 33, 34, 36, 37, *range(39, 44),
                    "44/1", "44/2", "44/6", *range(45, 51), 52, 53, "57/4", "57/5", "57/6",
                    *range(59, 64), "64/2", *range(65, 69)) + limbs(69, 1, 6)
                + sec(70, 71, 72, 77, "93/1", "95/4", 97, 101, 103) + limbs(112, 1, 4))
        yield Group("2/1", day, full)
        yield Group("2/1", day, sec("5/1", "10/1", 13, "15/1", "15/2", "15/3", 32, 35, 38, 51, 56, 89,
                                   91, "98/2", "99/1"), REMAINING)
        yield Group("2/1", day, sec(58), LIMITED)
    else:
        raise ValueError(f"No Reservoirs reading for {item}")


def review():
    require(digest(REVIEW) == REVIEW_SHA, "Scottish instrument manifest changed")
    return read(REVIEW)


def parent(owner, index, sources):
    row = scope.checked(scope.TIMING)["acts"][owner]
    enacted = pinned(sources, row["original"])
    key = ACTS[owner]
    words = authority_passages(enacted, owner)[0]
    require(index == provisions(enacted) and words[key] == row["authority_text"][key]
            and "appoint" in words[key] and "order" in words[key]
            and enacted.url == xml_url(owner, "enacted"), f"Check Scottish Act or power at {owner}")
    return row


def verify_capture(owner, item, order, record, sources):
    receipt = record["original"]
    require(order.get("status") == "read" and order["parent"] == record["owner"] == owner
            and order["order_xml"] == order["original"] == order["appointment_edition"] == receipt
            and order["made"] == record["made"], f"Check the accepted edition of {item}")
    original = pinned(sources, receipt)
    preamble, acts = enabling_sources(original)
    number, limb = ACTS[owner].split("/")[1:]
    require(acts == [owner] and preamble == record["power"] and "Scottish Ministers" in preamble
            and f"{number}({limb})" in preamble.replace(" ", "")
            and original.url == xml_url(item, "made")
            and identifier(original.root.get("DocumentURI", "")) == item + "/made"
            and [node.get("Date") for node in original.root.iter(META + "Made")] == [record["made"]],
            f"Different subject, maker or power at {item}")
    return source_words(original, item)


def groups(owner, item, index):
    if owner == "asp/2011/1":
        return children(item, index)
    if owner == "asp/2011/6":
        return wildlife(item)
    if owner == "asp/2011/9":
        return reservoirs(item)
    if owner == "asp/2011/14":
        return housing(item, index)
    return general(item, index)


def appointment(owner, item, index, words, made, group):
    clause = f"article/{group.article}"
    require(clause in words, f"Missing operative article at {item}/{clause}")
    anchor = group.date_source or clause
    while True:
        value = " ".join(words.get(anchor, ()))
        # Scottish CLML sometimes has no space between an ordinal and its month.
        days = printed_date(re.sub(r"(\d(?:st|nd|rd|th))(?=[A-Z])", r"\1 ", value))
        if days or group.date_source or anchor.count("/") == 1:
            break
        anchor = anchor.rsplit("/", 1)[0]
    require(made <= group.day and group.day in days, f"Date {group.day} not established in {item}/{anchor}")
    rule = scope.authority(owner, index, f"{item}/{clause}", group.day, group.includes, group.exclusions,
                           SCOTLAND, group.quality)
    return rule, anchor


def supplemental(owner, orders, index, sources):
    """Replace the generic readings only for independently checked appointments."""
    if owner not in ACTS:
        return ()
    reviewed = review()["orders"]
    parent(owner, index, sources)
    result = {}
    for order in orders:
        item = order["item"]
        if (order.get("status") != "read" or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or order.get("later_order_effects") or item == WILDLIFE):
            continue
        control = order.get("order_change_feed", {})
        if not control.get("complete"):
            continue
        require(item in reviewed, f"Unreviewed Scottish appointment {item}")
        history = changes(sources, control, item)
        require(all(e["type"] == "coming into force" and e["affecting_act"] == item for e in history),
                f"Later change at {item}")
        record = reviewed[item]
        words = verify_capture(owner, item, order, record, sources)
        for group in groups(owner, item, index):
            rule, _ = appointment(owner, item, index, words, order["made"], group)
            result[rule] = record["original"]
    return tuple(result.items())


def revised_wildlife(sources, order, record, controls, original):
    """Check both date replacements before their proposed day and the new partial appointment."""
    feed = order["order_change_feed"]
    require(feed == controls["changes"], "Wildlife control receipt changed")
    history = changes(sources, feed, WILDLIFE)
    later = [e for e in history if not (e["type"] == "coming into force" and e["affecting_act"] == WILDLIFE)]
    first, second = "ssi/2011/437", "ssi/2012/281"
    one, two = "2011-12-26", "2012-11-22"
    require(later == order["later_order_effects"] and len(history) == 5 and len(later) == 3 and
            {(e["type"], e["affecting_path"], e["affected_path"], tuple(v["day"] for v in e["stages"]))
             for e in later} == {
                ("words substituted", first + "/article/2", WILDLIFE + "/article/2", (one,)),
                ("words substituted", second + "/article/2/3", WILDLIFE + "/article/2/4", (two,)),
                ("inserted", second + "/article/2/2", WILDLIFE + "/article/2/3A", (two,)),
            }, "Check Wildlife amendments")
    substitutions = {}
    for item, made, effective, path in ((first, "2011-12-08", one, "article/2/2"),
                                         (second, "2012-10-22", two, "article/2/3")):
        doc = pinned(sources, controls[item])
        words = source_words(doc, item)
        power, owners = enabling_sources(doc)
        require(doc.url == xml_url(item, "made") and owners == [record["owner"]]
                and "section43(1)" in power.replace(" ", "")
                and WILDLIFE in {identifier(n.get("URI", "")) for n in doc.root.iter(LEG + "Citation")}
                and [n.get("Date") for n in doc.root.iter(META + "Made")] == [made] and made <= effective
                and printed_date(words["article/1"][0].replace("22ndNovember", "22nd November")) == (effective,),
                f"Check the authority and commencement of {item}")
        substitutions[item] = words[path][0].replace(" ", "")
        if item == second:
            insertion, = [text(n) for n in doc.root.iter(LEG + "BlockAmendment")]
    require(substitutions[first].endswith("inparagraph(4),for“1stApril2013”substitute“1stJanuary2013”.")
            and substitutions[second] == "Inparagraph(4),for“1stJanuary2013”substitute“1stApril2013”."
            and one < two < "2013-01-01", "Recheck the two substitutions")
    edition = controls["revised"]
    doc = pinned(sources, edition)
    words = source_words(doc, WILDLIFE)
    inserted = ["article/2/3A", "article/2/3A/a", "article/2/3A/b"]
    different = {p for p in words.keys() | original.keys() if words.get(p) != original.get(p)}
    require(doc.url == xml_url(WILDLIFE, "2026-12-11") and different == {*inserted, "article/2/4"}
            and insertion == f"3A {words[inserted[0]][0]} a {words[inserted[1]][0]} b {words[inserted[2]][0]}"
            and words["article/2/4"][0].replace("1stApril", "1st April") == original["article/2/4"][0],
            "Unreconciled revised text in Wildlife article 2")
    return words, edition


def reviewed_changes(owner, orders, index, sources):
    """Only SSI 2011/433 has this independently reconstructed chain of amendments."""
    if owner != "asp/2011/6":
        return ()
    result = {}
    for order in orders:
        if (order["item"] != WILDLIFE or order.get("status") != "read"
                or order.get("authority_status") != "laterOrderEffectsNeedReview"
                or not order.get("order_change_feed", {}).get("complete")):
            continue
        parent(owner, index, sources)
        references = review()
        record = references["orders"][WILDLIFE]
        original = verify_capture(owner, WILDLIFE, order, record, sources)
        words, edition = revised_wildlife(sources, order, record, references["wildlife"], original)
        for group in groups(owner, WILDLIFE, index):
            rule, _ = appointment(owner, WILDLIFE, index, words, order["made"], group)
            result[rule] = edition
    return tuple(result.items())


def queries(owner, index, rules):
    extras = {
        "asp/2011/1": paras(1, "10/2/b", "15/6") + sec("203/1"),
        "asp/2011/2": ("schedule/1",),
        "asp/2011/3": sec("29/2"),
        "asp/2011/6": sec("13/5/a", "14/2/a"),
        "asp/2011/12": sec("1/1", "8/3"),
        "asp/2011/14": sec("4/a", "4/b"),
    }
    paths = {p for p in index.paths if re.fullmatch(r"section/[0-9]+", p)}
    paths.update(p.removeprefix(owner + "/") for rule in rules for p in (*rule.included, *rule.excluded))
    paths.update(extras.get(owner, ()))
    require(paths.issubset(index.paths), f"Invalid scope tests in {owner} {paths.difference(index.paths)}")
    for p in sorted(paths):
        yield f"{owner}/{p}", "scotland"
    yield f"{owner}/section/1", "england"


def analyse():
    refs = review()
    sources = OfficialSources(CACHE / "official", offline=True)
    records, checks = {}, {}
    counts = Counter()
    require(refs["acts"].keys() == ACTS.keys(), "Different ASP roster")
    acts = scope.checked(scope.TIMING)["acts"]
    for owner, power in ACTS.items():
        enacted = pinned(sources, acts[owner]["original"])
        index = provisions(enacted)
        row = parent(owner, index, sources)
        items = {item: r["original"] for item, r in refs["orders"].items() if r["owner"] == owner}
        stages = [e for e in changes(sources, refs["acts"][owner], owner)
                  if e["type"] == "coming into force" and e["affecting_act"].startswith("ssi/")]
        require(items.keys() == {r["affecting_act"] for r in stages}, f"Check SSI roster for {owner}")
        controls = {WILDLIFE: refs["wildlife"]["changes"]} if WILDLIFE in items else {}
        orders = appointment_sources(owner, enacted, items, items, controls, sources, index, {})
        rules, details = [], []
        for order in orders:
            item = order["item"]
            record = refs["orders"][item]
            words = verify_capture(owner, item, order, record, sources)
            edition = record["original"]
            if item == WILDLIFE:
                words, edition = revised_wildlife(sources, order, record, refs["wildlife"], words)
            else:
                require(order["authority_status"] == "orderEffectCoverageIncomplete",
                        "Preflight should not assume any other instrument passed changes checks")
            require(row["day"] <= record["made"], f"Order predates Royal Assent at {item}")
            emitted = []
            for group in groups(owner, item, index):
                rule, anchor = appointment(owner, item, index, words, order["made"], group)
                rules.append(rule)
                emitted.append(rule)
                details.append({**asdict(rule), "date_source": f"{item}/{anchor}", "edition": edition})
            observed = sorted({t["day"] for e in stages if e["affecting_act"] == item for t in e["stages"] if t["day"]})
            require(emitted and observed == sorted({r.day for r in emitted}),
                    f"Check observed dates against text at {item} {observed}")
            if item == WILDLIFE:
                expected = tuple((rule, edition) for rule in emitted)
                require(expected == reviewed_changes(owner, [order], index, sources), "Changed authority mismatch")
            require(not supplemental(owner, [order], index, sources), f"Unreviewed appointment accepted at {item}")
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
    require(counts["orders"] == len(refs["orders"]) == 38, "Expected 38 published appointment sources")
    dependencies = (REVIEW, scope.TIMING, Path("audit/scotland_orders_2011.py"), Path("audit/primary_scope.py"),
                    *(path for path in scope.DEPENDENCIES if path.suffix in (".lean", ".py")))
    return {"as_of": "2026-12-11", "counts": dict(counts), "in_force_denominator": None,
            "basis": "conditionalOriginalOrderScopesExceptReconstructedWildlife",
            "change_histories_in_this_review": [WILDLIFE], "acts": records,
            "source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(path): digest(path) for path in dependencies}}, checks


def run(output=OUTPUT, expect=False):
    data, checks = analyse()
    with TemporaryDirectory() as temp:
        work = Path(temp)
        scope.proof(work, checks)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        files = ("Checked.lean", "segments.json", "README.md")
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


def report(data):
    c = data["counts"]
    return f"""# Scottish commencement orders for 2011 Acts

The [scope ledger](coverage.json) follows {c['orders']} Scottish statutory instruments cited by the
commencement records of 13 Acts. The Property Factors Act is covered separately. The ledger contains
{c['appointments']} groups of provisions. Of these, {c['whole']} specify a date for the whole stated
scope, {c['remainder']} give a day by which remaining provisions had started and {c['qualified']} stay
out of whole-day findings. Each entry points to its article, date source and official XML edition.

These are conditional readings of the orders, assuming the tested address falls within the published
extent. The [Lean file](Checked.lean) checks {c['checks']} queries against those readings. It treats
England as outside this model's Scotland-only scope. A missing date here leaves open a direct start
under the Act, a different authority, or an earlier partial start. The model tests each address on its
own and never combines several child dates into a single day for their parent.

## Evidence boundary

The reader checks the enacted powers, made editions and original provision addresses. It compares
the set of dates for each instrument with the captured changes to its parent Act. The legal reading
of the text remains a human interpretation. This test assumes the orders as made except for the
Wildlife amendments reconstructed below. For use in the annual assessment, each other order must
independently pass a complete changes check. Unresolved subsequent changes block that order. This
report gives no totals for law in force. It does not determine individual application, validity,
later repeal or the effect of savings.

## Scope decisions

- [Forth Crossing](https://www.legislation.gov.uk/ssi/2011/38/made) appoints Parts, with a separate
  remainder in Part 10. Sections 1–7 share a day under section 80(3). No dates are inferred here
  for schedules from the sections introducing them.
- [Historic Environment No. 1](https://www.legislation.gov.uk/ssi/2011/174/made) limits six entries
  to making regulations. Section 29(1) appears, while [No. 2](https://www.legislation.gov.uk/ssi/2011/372/made)
  supplies no entry for section 29(2). Neither order gives a day for all of section 29.
- [Children’s Hearings No. 9](https://www.legislation.gov.uk/ssi/2013/195/made) excludes sections 122,
  187 and 188, with further qualifications on section 203 and Schedules 5 and 6. The two dates in
  [No. 10](https://www.legislation.gov.uk/ssi/2020/243/made) apply to different subsections of section 122.
  The legal aid purposes in [No. 3](https://www.legislation.gov.uk/ssi/2012/1/made) cannot start all of
  section 191. The [No. 8](https://www.legislation.gov.uk/ssi/2013/190/made) power is conditional on
  the timing of regulations. Neither limited start counts as an unconditional day.
- [Wildlife No. 2](https://www.legislation.gov.uk/ssi/2011/433/article/2) is checked against its
  original and dated texts and both amending instruments. [SSI 2011/437](https://www.legislation.gov.uk/ssi/2011/437/made)
  replaced 1 April 2013 with 1 January 2013. [SSI 2012/281](https://www.legislation.gov.uk/ssi/2012/281/made)
  restored 1 April before January arrived. It also commenced section 13(5) and a limited part of
  section 13(3) on 22 November 2012. The model leaves section 25 and individual repeal-table entries
  outside whole-start findings.
- [Reservoirs](https://www.legislation.gov.uk/asp/2011/9/section/116/enacted) section 116(1)
  uses the spelling “Scottish Minsters”. Section 114(2)(a) and all five orders identify the Scottish
  Ministers in connection with this power. See the [print comparison](reservoirs-print/README.md).
  The official editor reports the Schedule already in force under section 115. The purported
  2015 appointment stays qualified. Separate limits for 1975 Act reservoirs, regulation-making
  and section 58 remain explicit. The transitional capacity modification in
  [SSI 2016/42](https://www.legislation.gov.uk/ssi/2016/42/made) is outside the date calculation.
- [Private Rented Housing No. 6](https://www.legislation.gov.uk/ssi/2013/82/made) includes separate
  advertising and offence savings. [No. 7](https://www.legislation.gov.uk/ssi/2015/326/made) does not
  appoint section 35(3). The [Damages order](https://www.legislation.gov.uk/ssi/2011/268/made)
  contains transitional rules for earlier deaths. A date for a provision does not resolve those facts.

With the captured source cache, run `python -m audit.scotland_orders_2011 --expect` to validate the
inputs, regenerate these four files, check the proof with Lean and compare the files byte for byte.
"""


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
