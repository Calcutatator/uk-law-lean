"""Northern Ireland appointments in the 2011 cohort, with provision and purpose limits."""

import json
import re
from copy import deepcopy
from pathlib import Path
from typing import NamedTuple

from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .recovered_appointments import require, text
from .sources import LEG, META, identifier, xml_url

REVIEW = Path("audit/ni_orders_2011.json")
NI = ("northernIreland",)
DOGS = {"nisr/2011/332", "nisr/2012/131"}
TOURISM = "nisr/2011/106"
PLANNING = "nisr/2015/49"
AMENDMENT = "nisr/2016/159"
CHANGE = "key-e22468a211a24ab3985b9cb7d8b24eae"
AUTOMATIC = frozenset({"nisr/2012/388", TOURISM, "nisr/2011/215", "nisr/2012/334", "nisr/2012/9",
                       "nisr/2022/89", "nisr/2011/386"})


def verified_parent(owner, authority, root):
    """Missing CLML citation links, despite explicit titles, powers and footnotes."""
    if owner != "nia/2011/9" or authority not in DOGS or root is None:
        return False
    if (identifier(root.get("IdURI", "")) != authority
            or identifier(root.get("DocumentURI", "")) != authority + "/made"):
        return False
    preamble = root.find(f"./{LEG}Secondary/{LEG}SecondaryPrelims/{LEG}SecondaryPreamble")
    if preamble is None:
        return False
    references = [n.get("Ref") for n in preamble.iter(LEG + "FootnoteRef")]
    notes = [text(n) for n in root.iter(LEG + "Footnote") if n.get("id") in references]
    return (len(references) == 1 and notes == ["2011 C. 9"] and text(preamble) ==
            "The Department of Agriculture and Rural Development makes the following Order in exercise of the "
            "powers conferred on it by Section 18 of the Dogs (Amendment) Act (Northern Ireland) 2011.")


def s(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def sch(*numbers):
    return tuple(f"schedule/{n}" for n in numbers)


def section_range(lower, upper, except_for=()):
    return s(*(n for n in range(lower, upper + 1) if n not in except_for))


class Scope(NamedTuple):
    article: str
    included: tuple
    quality: str = "whole"
    excluded: tuple = ()


def justice(item):
    if item == "nisr/2011/224":
        # The parser already captures art 2(i). The earlier s 111(1)(e)
        # commencement of Sch 6 must be assessed separately.
        yield Scope("2/g", s(109), "qualified")
        yield Scope("2/k", sch("8/part/5"), "qualified")
        yield Scope("3/a", s(35) + sch(3), "qualified")
        yield Scope("3/b", ("part/4/chapter/2",) + section_range(36, 39))
        yield Scope("3/d", s(50), "qualified")
    elif item == "nisr/2011/370":
        yield Scope("3/c", s(35) + sch(3), "remainder")
        yield Scope("3/d", ("part/4/chapter/4",) + section_range(41, 49))
        yield Scope("3/e", s(50), "remainder")
        yield Scope("3/i", sch("8/part/1"))
    elif item == "nisr/2012/142":
        yield Scope("2/a", ("part/3",) + section_range(20, 34) + sch(1, 2))
        yield Scope("2/b", s(81))
        yield Scope("2/c", s(110), "qualified")
        yield Scope("2/d", sch(*(f"7/paragraph/{n}" for n in (4, 6, 8, 9, 10))))
        yield Scope("2/e", sch("8/part/2"))
    elif item == "nisr/2012/214":
        # Distinguish an enumerated paragraph exception from "except as
        # it relates to" a particular sentence or penalty. Article 5
        # modifies the transitional wording, without appointing another day.
        yield Scope("2/a", s("1/1"), excluded=s("1/1/e"))
        yield Scope("2/b", s("1/2"), "qualified")
        yield Scope("2/c", s(*(f"1/{n}" for n in (3, 4, 5, 7, 8, 9))))
        for letter, n in zip("def", (2, 3, 4), strict=True):
            yield Scope(f"2/{letter}", s(n))
        yield Scope("2/g", s("5/1"), excluded=s("5/1/a"))
        yield Scope("2/h", s("5/2", "5/3"))
        yield Scope("2/i", s("5/4"), "qualified")
        yield Scope("2/j", s("6/1"), excluded=s("6/1/c"))
        yield Scope("2/k", s("6/2"), "qualified")
        yield Scope("2/l", s("6/3", "6/4"))
        yield Scope("2/m", ("part/6/chapter/1",) + section_range(59, 70) + sch(4))
        yield Scope("3/a", s("83/1", "83/3"))
        yield Scope("3/b", s(91))
    elif item == "nisr/2012/449":
        yield Scope("2/a", s(82))
        yield Scope("2/b", s(86))
    elif item in ("nisr/2013/125", "nisr/2013/252", "nisr/2015/158", "nisr/2017/6"):
        # Geography, mode of trial or court still qualify each stage.
        yield Scope("2", s(12), "qualified")
    elif item == "nisr/2016/424":
        yield Scope("2/a", s("5/1/a"))
        yield Scope("2/b", s("5/4"), "qualified")
        yield Scope("2/c", s("5/5"))
        yield Scope("2/d", s("5/6"))
        yield Scope("2/e", s("6/2"), "qualified")
    else:
        raise ValueError(f"Unreviewed Justice appointment {item}")


def planning(item, index):
    # Section 254(2) required affirmative procedure for Part 3. See
    # the Assembly resolution of 27 January 2015 in the review report.
    if item == "nisr/2015/25":
        require(index.parts["part/3"] == section_range(23, 79), "Check the Part 3 provisions")
        for article, quality in (("2", "qualified"), ("3/1", "remainder")):
            yield Scope(article, index.parts["part/3"], quality, s("63/1/d"))
    elif item == "nisr/2015/49":
        # Schedule 1 lists Part 4 except Chapter 4 (s 129). Part 12
        # and Schedules 2-3 are absent. Part 14 ss 247-249 are earlier.
        roots = ()
        for n in (1, 2, 5, 6, 7, 8, 9, 10, 11, 13):
            part = f"part/{n}"
            roots += (part, *index.parts[part])
        roots += section_range(80, 130, (129,)) + section_range(228, 246) + s(252) + sch(1, 4, 5, 6)
        yield Scope("2", roots + s(253) + sch(7), "qualified")
        yield Scope("3", roots, "remainder")
        yield Scope("3", s(253) + sch(7), "qualified")
    else:
        raise ValueError(f"Unreviewed Planning appointment {item}")


def scopes(item, index):
    # A parent Act and its commencement order are pinned together. Expand
    # only the provisions within the power, even where an order says "Act".
    if item == "nisr/2012/367":
        yield Scope("2", section_range(1, 8))
    elif item == "nisr/2011/312":
        yield Scope("2", s(3, 6, 10) + sch("1/paragraph/1", "1/paragraph/4"))
        yield Scope("2", s("11/1", "11/2") + sch(2), "qualified")
    elif item == "nisr/2013/34":
        yield Scope("2/a", s(1))
        yield Scope("2/b", s(2))
    elif item == "nisr/2022/289":
        yield Scope("2/a", s(4))
        yield Scope("2/b", s(5))
    elif item == "nisr/2011/95":
        yield Scope("2/1", section_range(1, 35, (31, 32)) + ("schedule",))
    elif item == "nisr/2012/338":
        yield Scope("2/1", section_range(1, 14), "remainder", s("3/5", "7/1/b"))
    elif item == "nisr/2011/281":
        yield Scope("2", s(1, 3, 5, 6, 7, 9, 10, 15, 16, 17) + sch(1, 2))
    elif item == "nisr/2011/332":
        yield Scope("2", s(4, 8, 11, 12, 13, 14))
    elif item == "nisr/2012/131":
        yield Scope("2", s(2))
    elif item == "nisr/2011/306":
        earlier = (2, 3, 13, 17, 18, 19, 20, 22, 25, 27, 31)
        direct = (35, 36, 42, 43, 44, 47, 48)
        yield Scope("2/1", s(*earlier), "qualified")
        yield Scope("2/2", s(13), "qualified")
        yield Scope("2/3", s(*earlier), "remainder")
        yield Scope("2/3", section_range(1, 48, direct + earlier) + sch(1, 2))
    elif item == "nisr/2013/104":
        yield Scope("2/o", s("47/2") + sch(2), "qualified")
    elif item == "nisr/2015/277":
        yield Scope("2", s(1, 4, 5, 8, 13, 14), "qualified")
    elif item == "nisr/2015/284":
        # Paragraphs (2)-(3) preserve treatment of specified existing
        # licences. The Schedule's remaining-purpose wording is retained.
        yield Scope("2/1", s(1, 4, 5, 8, 13, 14, 31, 47) + sch(1, 2), "remainder")
        yield Scope("2/1", s("2/2", 3, 6, 7, 9, 10, 11, 12, *range(16, 29), 30, 34))
    elif item == "nisr/2011/159":
        # Article 3 and the Schedule govern pre-existing cases.
        yield Scope("2", section_range(1, 14) + s(16) + sch(1, 2, 4))
    elif item == "nisr/2011/285":
        yield Scope("2", section_range(1, 39, (11, 35)) + sch(1, 2, "3/part/2", "3/part/3"))
        yield Scope("2", sch("3/part/1"), "qualified")
    elif item == "nisr/2012/21":
        yield Scope("2/1", s(11), "qualified")
        yield Scope("2/2/a", s(11), "remainder")
        # Article 2(2)(b) is already parsed as limited to the 1972 Act.
    elif item == "nisr/2011/245":
        # Only the specified 1972 Act entries in Sch 5. Section 57(2)
        # reappears with a stated purpose in the second order.
        yield Scope("2", section_range(1, 58, (5, 6, 10, 27, 29, 45, 56, 57)) +
                    s("5/5/a/iv", "5/6", "6/16", "6/17", "57/1") + sch(2, 3, 4))
        yield Scope("2", s("57/2") + sch(5), "qualified")
    elif item == "nisr/2012/154":
        # Section 5 was partly commenced on 11 July 2011. Do not assign
        # its previously commenced limbs a second first day.
        yield Scope("2/a", s(5), "remainder")
        yield Scope("2/a", s(10, 27, 29, 45))
        yield Scope("2/b", s("57/2") + sch(5), "qualified")
    elif item == "nisr/2012/386":
        yield Scope("2/a", s(6), excluded=s("6/16", "6/17"))
        yield Scope("2/b", sch(1))
    elif item == "nisr/2012/28":
        yield Scope("2", s(2, 3, 6, 8, 9, 15, 17))
    elif item == "nisr/2012/48":
        yield Scope("2", sch(1, 2), "qualified")
        yield Scope("2", sch(3, 4))
    elif item == "nisr/2012/405":
        yield Scope("2", s(4, 10) + sch(1, 2), "qualified")
    elif item == "nisr/2012/420":
        yield Scope("2", s(1, 7))
        yield Scope("2", sch(1, 2), "qualified")
    elif item == "nisr/2012/41":
        yield Scope("2", s(4, 5, 12, 16) + sch(2), "qualified")
    elif item == "nisr/2012/90":
        yield Scope("2/1", section_range(1, 16, (8, 9, 14)) + sch(1, 2), "remainder")
    elif item == "nisr/2011/323":
        yield Scope("2/a", s("1/1", "1/2", "1/3/a", "1/5"))
        yield Scope("2/b", s(5))
        yield Scope("2/c", s(6))
        yield Scope("2/d", s("9/1", "9/2", "9/3", "9/4/a", "9/6"))
        yield Scope("2/e", s(12))
        yield Scope("2/f", s(18))
    elif item == "nisr/2012/406":
        yield Scope("2", s("1/3/b", "1/4", 2, 3, 4, 7, 8, "9/4/b", "9/5", 10, 11, 13, 14, 15, 16, 17)
                    + section_range(19, 31) + s(33) + sch(1, 2))
    elif item == "nisr/2012/20":
        earlier = s("4/1", "4/4", "7/7")
        yield Scope("2/1", earlier, "qualified")
        yield Scope("2/2", section_range(1, 19), excluded=earlier)
        yield Scope("2/2", earlier, "remainder")
    elif item == "nisr/2011/241":
        # Section 24 gives effect to the sole Schedule.
        yield Scope("2/1", s(3, 4, 5, 6, 8, 10, 11, 14, 15, 17, 18, 19, 20, 21, 22, 23, 24) + ("schedule",))
        yield Scope("2/2", s(12, 13, 16))
    elif item == "nisr/2012/13":
        # Schedule 1 distinguishes two whole sections from limited
        # purposes. Schedule 2 expressly uses the remainder wording.
        limited = (4, 7, 8, 22, 27, 30, 33, 40, 42, 44, 53, 61, 63, 65, 67)
        split = (12, 13, 16)
        early = (41, 59)
        yield Scope("2/1", s(*limited, "12/4", "13/4", "16/1", "16/3") + sch(2), "qualified")
        yield Scope("2/1", s(*early))
        yield Scope("2/2", s(*limited, *split) + sch(2), "remainder")
        yield Scope("2/2", section_range(1, 74, limited + split + early) + s(77) + sch(1, 3, 4))
    elif item == "nisr/2011/409":
        # Sections 1 and 2 have separately qualified retrospective effect
        # under s 4(2)-(3). Section 4(1) and s 5 are outside the power.
        yield Scope("2", s(1, 2), "qualified")
        yield Scope("2", s(3, "4/2", "4/3"))
    else:
        raise ValueError(f"Unreviewed appointment {item}")


def appointments(owner, item, index):
    if item in AUTOMATIC:
        return
    if owner == "nia/2011/24":
        yield from justice(item)
    elif owner == "nia/2011/25":
        yield from planning(item, index)
    else:
        yield from scopes(item, index)


def day_source(item, clause, words):
    # The 2022 waste order prints the common date at the end of limb (b).
    # In the Planning Order the transfer date is defined in article 1.
    if item == "nisr/2022/289":
        clause = "article/2/b"
    elif item == "nisr/2015/49" and clause == "article/3":
        require("on the transfer date" in words[clause], "Check the Planning transfer day")
        clause = "article/1/2"
    while clause.startswith("article/"):
        wording = words[clause]
        normal = re.sub(r"(\d(?:st|nd|rd|th))(?=[A-Z])", r"\1 ", wording).replace("day of ", "")
        normal = re.sub(r"([a-z])(?=20\d\d)", r"\1 ", normal)
        dates = printed_date(normal)
        if item == "nisr/2011/306" and clause == "article/2/2":
            require(dates == ("2011-11-01", "2012-04-01") and
                    wording.startswith("1st November 2011 is the day appointed") and
                    "financial year commencing on 1st April 2012" in wording, "Check the two borrowing references")
            return clause, dates[0]
        if dates:
            day, = dates
            return clause, day
        clause = clause.rpartition("/")[0]
    raise ValueError(f"No reviewed appointment day for {item}")


def eligible(order):
    """Only orders admitted by the cohort's later-effect controls."""
    item = order["item"]
    feed = order.get("order_change_feed", {})
    return (order.get("status") == "read" and order.get("authority_status") == "noLaterOrderEffectRecorded"
            and order.get("later_order_effects") == [] and feed.get("complete")
            and feed.get("path") == f"/changes/affected/{item}/data.feed")


def parent(sources, owner, review):
    spec = review["acts"][owner]
    doc = sources.document(owner, "enacted")
    require(doc.digest == spec["sha256"], f"Different enactment for {owner}")
    words = checked(doc, owner, {spec["power"]: ("order appoint",)})
    require(words[spec["power"]] == spec["wording"], f"Check enabling power for {owner}")
    return doc


def made_text(owner, item, sources, spec):
    ref = {"url": xml_url(item, "made"), "sha256": spec["sha256"]}
    capture = pinned(sources, ref)
    preamble, parents = enabling_sources(capture)
    require(spec["owner"] == owner and preamble == spec["preamble"] and
            (owner in parents or verified_parent(owner, item, capture.root)), f"Check enabling citation in {item}")
    made = capture.root.find(f".//{META}Made")
    require(made is not None and made.get("Date") == spec["made"], f"Check making date in {item}")
    words = {p: " ".join(w) for p, w in source_words(capture, item).items()}
    require(all(words[p] == expected for p, expected in spec["date_clauses"].items()), f"Check date wording at {item}")
    return ref, words


def checked_scopes(owner, item, index, sources, spec):
    """Compare the provision selections with the actual made edition and the enacted index."""
    ref, words = made_text(owner, item, sources, spec)
    known = set(index.paths)
    for scope in appointments(owner, item, index):
        clause = "article/" + scope.article
        require(clause in words, f"Wrong appointing clause {item}/{clause}")
        day_clause, day = day_source(item, clause, words)
        require(day_clause in spec["date_clauses"] and day == spec["days"][day_clause] and day >= spec["made"],
                f"Check date binding for {item}/{clause}")
        require(scope.included and set(scope.included + scope.excluded) <= known and
                len(set(scope.included)) == len(scope.included), f"Wrong enacted provisions in {item}/{clause}")
        require(scope.quality in ("whole", "qualified", "remainder"), "Invalid appointment quality")
        yield Authority(f"{item}/{clause}", day, tuple(f"{owner}/{p}" for p in scope.included),
                        tuple(f"{owner}/{p}" for p in scope.excluded), NI, scope.quality), ref


def matches_order(owner, order, spec):
    item = order["item"]
    require(owner == order["parent"] == spec["owner"] and order["made"] == spec["made"]
            and order["appointment_edition"] == order["order_xml"] ==
            {"url": xml_url(item, "made"), "sha256": spec["sha256"]},
            f"Review appointment edition and making day for {item}")


def tourism_trigger(owner, orders, index, sources):
    """Return only the proved s 1(2) day for the separate s 6(3) calculation."""
    if owner != "nia/2011/3":
        return None
    review = json.loads(REVIEW.read_bytes())
    spec = review["orders"][TOURISM]
    for order in orders:
        if order["item"] != TOURISM or not eligible(order):
            continue
        matches_order(owner, order, spec)
        doc = parent(sources, owner, review)
        checked(doc, owner, {
            "section/6/3": ("Section 1(3) comes into operation 3 years after the day appointed under subsection (4)",
                            "coming into operation of section 1(2)"),
            "section/1/2": ("in every period of 4 years",),
            "section/1/3": ("47 months",),
        })
        _, words = made_text(owner, TOURISM, sources, spec)
        _, day = day_source(TOURISM, "article/2", words)
        require(day == "2011-04-11" and "section 1(1), (2) and (4), and sections 2 and 3" in words["article/2"]
                and {"section/1/2", "section/1/3"} <= set(index.paths), "Check the Tourism trigger")
        stage, = order["appointments"]
        require(stage["clause"] == "article/2" and stage["day"] == day
                and stage["included"] == list(s("1/1", "1/2", "1/4", 2, 3))
                and not (stage["requirements"] or stage["excluded"] or stage["remainder"]), "Tourism scope changed")
        return day
    return None


def supplemental(owner, orders, index, sources):
    if not owner.startswith("nia/2011/"):
        return ()
    review = json.loads(REVIEW.read_bytes())
    result = {}
    original = None
    for order in orders:
        item = order["item"]
        spec = review["orders"].get(item)
        if not spec or spec["owner"] != owner or item in AUTOMATIC or item == PLANNING or not eligible(order):
            continue
        matches_order(owner, order, spec)
        if original is None:
            original = parent(sources, owner, review)
        parsed = {stage["clause"] for stage in order["appointments"]}
        for rule, ref in checked_scopes(owner, item, index, sources, spec):
            if rule.clause.removeprefix(item + "/") in parsed:
                continue
            result[rule] = ref
    return tuple(result.items())


def verify_substitution(change):
    rows = ("/schedule/2", "/schedule/2/paragraph/10", "/schedule/2/paragraph/11")
    stage, = change["stages"]
    require(change["id"] == CHANGE and change["type"] == "substituted" and change["affected_act"] == PLANNING
            and change["affecting_act"] == AMENDMENT and change["affecting_path"] == AMENDMENT + "/article/2"
            and [r["path"] for r in change["affected_refs"]] == [PLANNING + p for p in rows]
            and [r["path"] for r in change["commencement_authority_refs"]] == [AMENDMENT + "/article/1"]
            and not change["savings"] and not stage["commencing_savings"] and not stage["additional_scope"]
            and stage["qualification"] == "whole" and stage["day"] == "2016-03-16",
            "Review changes to the Planning Order")


def planning_change(sources):
    """Check that the amending text only substitutes two transition paragraphs."""
    made = sources.document(PLANNING, "made")
    dated = sources.document(PLANNING, str(AS_OF))
    amendment = sources.document(AMENDMENT, "made")
    require(dated.digest == "609109435a6c8c02925aa9a70bb9b4480e0bf08ad6f2b9234cbc300728218958"
            and amendment.digest == "fe9c08316f31474f09537bbd83154c8830477f9b9adf86805d3462a47aeacf59"
            and dated.root.get("RestrictStartDate") == "2016-03-16"
            and amendment.root.find(f".//{META}Made").get("Date") == "2016-03-15", "Check Planning editions")
    preamble, parents = enabling_sources(amendment)
    require(parents == ["nia/2011/25"] and "sections 247(6) and 254(1)" in preamble, "Check Planning power")
    checked(amendment, AMENDMENT, {
        "article/1": ("shall come into operation on 16th March 2016",),
        "article/2": ("In Schedule 2 to the Planning (2011 Act)", "Order (Northern Ireland) 2015",
                      "for paragraphs 10 and 11 substitute"),
    })
    note, = (n for n in dated.root.iter(LEG + "Commentary") if n.get("id") == CHANGE)
    require("Sch. 2 paras. 10 11 substituted (16.3.2016)" in text(note), "Unexpected Planning annotation")

    def node(doc, key):
        selected, = (n for n in doc.root.iter() if n.get("id") == key)
        return selected

    def compact(element):
        return "".join(text(element).split()).replace("’", "'")

    for number in (1, 2, 3):
        key = f"article-{number}"
        require(compact(node(made, key)) == compact(node(dated, key)), f"Check appointment article {number}")
    # Original XML uses an automatic roman list. The dated XML instead
    # renders the five markers as text in Pnumber elements.
    original = node(made, "schedule-1")
    roman, = original.iter(LEG + "OrderedList")
    current = deepcopy(node(dated, "schedule-1"))
    numbers = list(current.iter(LEG + "Pnumber"))
    require(roman.get("Type") == "roman" and len(roman) == 5
            and [text(p) for p in numbers] == ["i", "ii", "iii", "iv", "v"], "Check Schedule 1 numbering")
    for p in numbers:
        p.text = ""
    require(compact(original) == compact(current), "The appointed provisions have changed")
    block, = amendment.root.iter(LEG + "BlockAmendment")
    for n, body in zip((10, 11), block.iter(LEG + "P1"), strict=True):
        key = f"schedule-2-paragraph-{n}"
        require(compact(body) == compact(node(dated, key)) != compact(node(made, key)),
                f"Check the substitution for paragraph {n}")


def reviewed_changes(owner, orders, index, sources):
    """Permit only the separately checked Planning transition amendment."""
    if owner != "nia/2011/25":
        return ()
    result = {}
    for order in orders:
        if (order["item"] != PLANNING or order.get("status") != "read"
                or order.get("authority_status") != "laterOrderEffectsNeedReview"):
            continue
        feed = order.get("order_change_feed", {})
        if not feed.get("complete") or feed.get("path") != f"/changes/affected/{PLANNING}/data.feed":
            continue
        require(feed["unique_entries"] == 1, "Review Planning order changes")
        change, = complete_changes(sources, feed)
        require([change] == order["later_order_effects"], "Planning controls differ from the official feed")
        verify_substitution(change)
        review = json.loads(REVIEW.read_bytes())
        spec = review["orders"][PLANNING]
        matches_order(owner, order, spec)
        parent(sources, owner, review)
        planning_change(sources)
        for rule, ref in checked_scopes(owner, PLANNING, index, sources, spec):
            result[rule] = ref
    return tuple(result.items())
