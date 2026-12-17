"""Reviewed Localism Act appointments under section 240(2)–(4), including the Wales reservations."""

import argparse
import json
from collections import Counter
from dataclasses import asdict, replace
from datetime import date, timedelta
from pathlib import Path

from . import primary_lifecycle as life
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import appointment_sources
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for, manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import (
    Authority,
    authorities,
    index_variants,
    raw_effects,
    within,
)
from .provision_commencement import effect_record
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, OfficialSources, xml_url

ACT = "ukpga/2011/20"
ORIGINAL_SHA = "068a18a1995ec031f62b8765e5b1a02c80f48d59c16a45b174e3b0acd24382d9"
OUTPUT = Path("results/2026-12-11/primary-2011/localism")
ONE, TWO, THREE, FOUR = "uksi/2011/2896", "uksi/2012/57", "uksi/2012/411", "uksi/2012/628"
FIVE, SIX, SEVEN, EIGHT, NINE = "uksi/2012/1008", "uksi/2012/1463", "uksi/2012/2029", "uksi/2012/2913", "uksi/2013/797"
ASSETS, HOMELESS, HOUSING, CONSULT = "uksi/2012/2420", "uksi/2012/2599", "uksi/2013/722", "uksi/2013/2931"
WALES1, WALES2 = "wsi/2012/193", "wsi/2012/887"
EN, CY, EW = ("england",), ("wales",), ("england", "wales")
UK = (*EW, "scotland", "northernIreland")
PINS = {
    ONE: ("2011-12-02", "c7e2f3cec8a874f00c5edadca082bb285af81e7503192f739e9762f9b928f203"),
    TWO: ("2012-01-11", "71a738367af3ade8b9a921f4c6931ca94133f9919e87fc2716b4c77aa0c79e03"),
    THREE: ("2012-02-17", "5b968bbe4674dca16c5602a8a6815d42692c8d47d3bd738579810dfa059212ca"),
    FOUR: ("2012-03-01", "39e9a3462784d9e4d66a1e1313146785c2bc8692718924cf64495e9a9a0c6278"),
    FIVE: ("2012-04-03", "71c35ed96b75e704d4485ccb26c6f6f672481b3008e47e5b822f3260c48145ba"),
    SIX: ("2012-06-06", "fbb83dbf28afe9d917bdef0d74a398c4cca11258b1622847b387b1d8d20141a9"),
    SEVEN: ("2012-08-02", "79c5ba1ed4d8a420aadea6f5ef3b25791ef4daf3d89124d6f5cba9853751360f"),
    EIGHT: ("2012-11-20", "a6aa667cc36d1ecceb1cdb158e2f648d5a624574958db4c0cbe1cfe9d8cf8090"),
    NINE: ("2013-04-05", "bdf3bcbad4ffd49d82a4f51c83e9f8c3c557b4c823d218181dd528df4678cb20"),
    ASSETS: ("2012-09-20", "c6457474f735b8ea8a0548711d0debb2da3591f379cc236eb6a2f6edf6a98b4f"),
    HOMELESS: ("2012-10-11", "92b438315157639a71c734b30ce8b35c92e63ac330f5c7034f58b605e6662a16"),
    HOUSING: ("2013-03-26", "f3e65443b1f87be712a1bce0f63ed53b0361277bf5f9049a6be0cfb9919a5c82"),
    CONSULT: ("2013-11-19", "b52067cbdea1f489032d492eacec7033cce8662fa77558d3cc587c56eeac03f5"),
    WALES1: ("2012-01-25", "f75a38b90afba031bb1f631f75bb376d383823a68fa3f0a70687542c8fda9e91"),
    WALES2: ("2012-03-14", "095da72dc891712e88be45c2a870011118501384edad029847dcf2a548a48b77"),
}


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def schedules(*numbers):
    return tuple(f"schedule/{n}" for n in numbers)


def paragraphs(schedule, *numbers):
    return tuple(f"schedule/{schedule}/paragraph/{n}" for n in numbers)


def parent(doc, index):
    require(doc.digest == ORIGINAL_SHA and doc.url == xml_url(ACT, "enacted"), "Original Localism Act changed")
    words = source_words(doc, ACT)
    require("Subject to subsections (1) and (3) to (6)" in words["section/240/2"][0]
            and "so far as relating to Wales" in words["section/240/3"][0]
            and "Welsh Ministers" in words["section/240/4"][0]
            and "section 69" in words["section/240/3/d"][0]
            and "except so far as it is brought into force by subsection (5)(f) and (g)" in words["section/240/3/e"][0]
            and "148, 149 and 162(3)(b) and (c)" in words["section/240/3/f"][0]
            and "different days for different purposes" in words["section/240/7/a"][0]
            and "cross-border pipelines" in words["section/239/3"][0], "Review territorial and purpose allocations")
    require(index.chapters["part/1/chapter/4"] == sections(*range(15, 21))
            and index.chapters["part/1/chapter/8"] == sections(*range(38, 44))
            and index.chapters["part/5/chapter/3"] == sections(*range(87, 109)), "Chapter membership changed")


def groups(item):
    """Reviewed article limbs. 'remainder' yields an upper bound and 'qualified' yields no whole date."""
    s, p, sch = sections, paragraphs, schedules
    if item == ONE:
        for limb, roots in (("a", s("8/2")), ("b", s(15)), ("c", s(19)), ("g", s(*range(72, 80))),
                            ("h", p(3, 70)), ("i", sch(5, 6, 7))):
            yield f"2/{limb}", "2011-12-03", roots, (), None, "whole"
        yield "2/f", "2011-12-03", s("69/8"), (), EN, "whole"
        yield "2/d", "2011-12-03", s(20), (), None, "qualified"
        yield "2/e", "2011-12-03", s(21) + sch(2), (), None, "qualified"
        yield "2/h", "2011-12-03", s(22), (), None, "qualified"
    elif item == TWO:
        day = "2012-01-15"
        yield "3/a", day, s(68), (), EN, "whole"
        yield "3/b", day, s(*(f"69/{i}" for i in range(1, 8))), (), EN, "qualified"
        for limb, roots in (
            ("a", s(*range(15, 21))), ("c/ii", p(3, *range(30, 33))), ("c/iii", p(3, *range(35, 39))),
            ("c/iv", p(3, *range(40, 54))), ("c/v", p(3, 66, 67)), ("d", s(24)), ("e", s("36/a")),
            ("f", s(70)), ("g", s(115)), ("h", p(12, 22)), ("l", s("147/1", "147/6")), ("n", s(151, 152)),
            ("s", s(176)), ("t/i", p(16, 1)), ("t/iii", p(16, "53/6", 54)), ("v", s("187/1", "187/2")),
            ("x", s(190)), ("y", s(*(f"191/{i}" for i in range(2, 6)))), ("z", s(193, 194)), ("aa", p(19, 3)),
            ("bb", s("197/3/e", "197/3/f", "197/5")), ("cc", s(223, 224)), ("dd", s(230)),
        ):
            yield f"4/1/{limb}", day, roots, (), EW, "remainder"
        yield "4/1/m", day, s(150), s("150/3"), EW, "remainder"
        for limb, numbers in (("a", (5, 6)), ("b", ("10/3/a",)), ("d", ("13/4",)), ("i", range(21, 31)),
                              ("j", (33, 34)), ("l", ("43/6",)), ("o", ("48/3/a",))):
            yield f"5/2/{limb}", "2012-01-31", p(4, *numbers), (), EW, "whole"
    elif item == THREE:
        day = "2012-02-18"
        yield "2/a", day, s(1), s("1/7"), EW, "remainder"
        yield "2/b", day, s(*range(2, 9)), (), EW, "remainder"
        yield "2/c", day, s("9/4", "9/5", "9/8"), (), EW, "remainder"
        yield "2/e", day, s(*range(11, 15)), (), EW, "remainder"
        # A restriction to certain fire authorities or order-making powers does not resolve a whole territorial start.
        yield "2/c", day, s("9/1", "9/2", "9/7/b"), (), EW, "qualified"
        yield "2/d", day, s("10/1", "10/2", "10/3", "10/5"), (), EW, "qualified"
    elif item == FOUR:
        for limb, roots in (("b/i", p(3, 56, 57)), ("b/iii", p(3, "68/2/c", "68/3"))):
            yield "2/" + limb, "2012-03-09", roots, (), EW, "whole"
        yield "3/a", "2012-03-30", s(233), (), EW, "remainder"
        yield "3/b", "2012-03-30", sch(24), (), EW, "remainder"
        for limb, roots in (("a", s("191/1")), ("b", s("195/2")), ("c", sch(20))):
            yield "4/" + limb, "2012-03-31", roots, (), EW, "whole"
        day = "2012-04-01"
        yield "5/a", day, s(46), (), EN, "remainder"
        yield "5/b", day, s(69), (), EN, "remainder"
        for limb, roots in (
            ("a", s(*range(154, 162))), ("b", s("162/1", "162/2", "162/3/a", "162/4", "162/5")),
            ("c", s(*range(163, 167))), ("d", s(178, 179)), ("e", s(185, 186, 187)), ("f", s(189)),
            ("g", s("195/1")), ("h", p(4, 1, 2, 3, 17, 53, 54)), ("i", sch(16, 17, 19)),
        ):
            yield "6/" + limb, day, roots, (), EW, "remainder"
        yield "7/a", day, s(*range(128, 143)) + sch(13), (), EW, "remainder"
        yield "7/a", day, s("128/1", "128/3", "128/4", "128/5", "128/6"), (), ("scotland",), "remainder"
        yield "7/a", day, s(129), (), ("scotland",), "qualified"
        yield "8/a", "2012-04-06", s(116, 121) + sch(9, 10, 11, 12), (), EW, "qualified"
        for limb, roots in (("b", s(*range(123, 128))), ("c", s(184)), ("d", s(232))):
            yield "8/" + limb, "2012-04-06", roots, (), EW, "remainder"
    elif item == FIVE:
        for limb, roots in (("a", s("1/7")), ("b", sch(1)), ("c", sch(14))):
            yield "2/" + limb, "2012-04-04", roots, (), EW, "whole"
        for limb, roots in (("a", s(188)), ("b", s(192)), ("c", s(*range(225, 230))),
                            ("d", s(231)), ("e", sch(23))):
            yield "3/" + limb, "2012-05-03", roots, (), EW, "whole"
        yield "4/a", "2012-05-04", s(21, 22), (), EW, "remainder"
        yield "4/b", "2012-05-04", sch(2, 3), (), EW, "remainder"
        yield "5", "2012-05-31", s(*range(48, 58)), (), UK, "whole"
        yield "6", "2013-01-15", s("150/3"), (), EW, "whole"
    elif item == SIX:
        yield "2/f", "2012-06-07", s(35), (), EW, "remainder"
        yield "2/g", "2012-06-07", s(153), (), EW, "remainder"
        yield "3", "2012-06-18", s(145, 146, 147), (), EW, "remainder"
        yield "4", "2012-06-27", s(*range(81, 86)), (), EW, "remainder"
        yield "5/a", "2012-07-01", s(26) + sch(4), (), EW, "qualified"
        yield "5/b", "2012-07-01", s(27), s("27/6/k"), EW, "remainder"
        yield "5/c", "2012-07-01", s(*range(28, 35)), (), EW, "remainder"
    elif item == SEVEN:
        yield "3/a", "2012-08-03", s(116, 121) + sch(9, 10, 11, 12), (), EW, "qualified"
    elif item == EIGHT:
        yield "2/a", "2012-11-22", s(36), (), EW, "remainder"
        yield "2/b", "2012-11-22", s(26) + sch(4), (), EW, "qualified"
    elif item == NINE:
        yield "2", "2013-04-06", s(116, 121) + sch(9, 10, 11, 12), (), EW, "remainder"
        yield "3", "2013-10-01", s(167) + sch(15), (), None, "whole"
    elif item == ASSETS:
        # The definitions in ss.88(6) and 108(1) lack child addresses. Exclude their containing subsections.
        # Sections 103 and 104 already commenced directly under s.240(5)(g).
        roots = s(*range(87, 103), *range(105, 109))
        yield "2/1", "2012-09-21", roots, s("88/6", "89/2/b/ii", "101/4/b", "106/3", "106/4", "108/1"), EN, "remainder"
    elif item == HOMELESS:
        yield "2", "2012-11-09", s(148, 149), (), EN, "whole"
    elif item == HOUSING:
        yield "2/a", "2013-04-01", s("180/1"), (), EN, "qualified"
        for limb, roots in (("b", s("180/2", "180/3")), ("c", s(181)), ("d", s(182))):
            yield "2/" + limb, "2013-04-01", roots, (), EN, "whole"
    elif item == CONSULT:
        yield "2", "2013-12-17", s(122), (), None, "remainder"
    elif item == WALES1:
        yield "2/a", "2012-01-31", s(*range(38, 44)), (), CY, "whole"
        yield "2/b", "2012-01-31", s(69), (), CY, "whole"
    elif item == WALES2:
        for limb, roots in (("a", s("9/1")), ("b", s("9/2")), ("d", s("9/7/b")),
                            ("e", s("9/7/b")), ("f", s("10/1", "10/2", "10/3", "10/5"))):
            yield "2/" + limb, "2012-04-01", roots, (), EW, "qualified"
        yield "2/c", "2012-04-01", s("9/3", "9/6", "9/7/a", "9/7/c"), (), EW, "whole"
        yield "2/g", "2012-04-01", s("10/4"), (), EW, "whole"
        yield "3/a", "2012-04-01", s(46), (), CY, "whole"
        yield "3/b", "2012-04-01", s("162/3/b", "162/3/c"), (), CY, "whole"


def order_text(item, sources):
    doc = sources.document(item, "made")
    made, pin = PINS[item]
    require(doc.url == xml_url(item, "made") and doc.digest == pin, f"Original instrument changed at {item}")
    preamble, acts = enabling_sources(doc)
    welsh = item in (WALES1, WALES2)
    require(acts == [ACT] and ("Welsh Ministers" if welsh else "Secretary of State") in preamble
            and ("240(3)" if welsh else "240(2)") in preamble
            and (item != WALES2 or "240(3), (4)" in preamble), f"Review the maker's powers at {item}")
    require([e.get("Date") for e in doc.root.iter(META + "Made")] == [made] ==
            [e.get("Date") for e in doc.root.iter(LEG + "DateSigned")]
            and [printed_date(text(e)) for e in doc.root.iter(LEG + "MadeDate")] == [(made,)],
            f"Review the making date at {item}")
    words = {p.removeprefix("article/"): " ".join(v) for p, v in source_words(doc, item).items()}
    if item == ONE:
        require(words["2/f"] == "section 69(8);" and "in relation to England only" in
                text(next(doc.root.iter(LEG + "ExplanatoryNotes"))), "Review s.69(8)")
    if item == WALES1:
        require(words["1"].endswith("it applies in relation to Wales.") and "sections 38 to 43" in words["2/a"]
                and "section 69" in words["2/b"], "Review the Wales limit in article 1")
    if item == WALES2:
        require("so far as relating to England and Wales" in words["2"]
                and "so far as relating to Wales" in words["3"] and "subject to article 4" in words["3/b"]
                and "previous tenant died before" in words["4/3"], "Review WSI 887 territorial scope and saving")
    if item == ASSETS:
        require("for England only" in words["2/1"] and all(f"2/2/{c}" in words for c in "abcdef"),
                "Review the community asset exceptions")
    if item == HOMELESS:
        require("for England only" in words["2"] and "do not apply to a case" in words["3"],
                "Review the homelessness transition")
    return doc, words


def appointment_day(item, limb, words):
    article = limb.split("/")[0]
    if item == TWO and article in ("4", "5"):
        article += "/1"
    if item == ASSETS:
        article = "2/1"
    require(limb in words and "into force" in words[article], f"Missing limb {item}/{limb}")
    anchor = words[article]
    if "on the commencement date" in anchor:
        anchor = words["2" if item == SEVEN else "1/2"]
    made = date.fromisoformat(PINS[item][0])
    if "day after" in anchor and "Order is made" in anchor:
        return str(made + timedelta(days=1))
    day, = printed_date(anchor)
    require(day > str(made), f"Review chronology for {item}/{limb}")
    return day


def candidates(item, index, sources):
    capture, words = order_text(item, sources)
    for limb, day, roots, excluded, areas, quality in groups(item):
        require(appointment_day(item, limb, words) == day, f"Appointment date differs at {item}/{limb}")
        require(set(roots + excluded) <= set(index.paths) and all(any(within(r, p) for r in roots) for p in excluded),
                f"Invalid scope at {item}/{limb}")
        yield Authority(f"{item}/article/{limb}", day, tuple(f"{ACT}/{p}" for p in roots),
                        tuple(f"{ACT}/{p}" for p in excluded), areas, quality), reference(capture)


AMEND = "uksi/2012/1714"
CHANGES = {
    # Only the transitional articles identified here change. Compare both revised selections to the made text.
    FOUR: (21, SEVEN, "2012-08-03", "revoked", "12", "4", "2",
           "591e53e60974d0ad4f5157986bef484e74d69f5f245813c2078e0c0750c4e51d",
           "0aa23ed2eb9e1db0cbdfcdce4e73f967744be23fea8346f41b61c1080558c49e"),
    SIX: (8, AMEND, "2012-07-03", "inserted", "7(2A)(2B)", "2/2", "1/1",
          "e1084b45f5301c0c9973538439779a9b4042cb3adde30d07b8898e629b6d20b9",
          "d1d79e0b039a59e5a88164ff377cd271ce132538b62554094000713560bb09f2"),
    SEVEN: (6, NINE, "2013-04-06", "revoked", "5", "4", "1/2",
            "d71865abd480499623c12955e3a9541bfb7bfee14f7b33960da35222a2f59a47",
            "8c387fc435afc0b89910777cd59f132143e064c7883c6b12f67eccd5fb07f57c"),
}


def check_change(item, change, sources):
    _, later, day, operation, label, clause, trigger, first, last = CHANGES[item]
    changed = ("7/2A", "7/2B") if item == SIX else (label,)
    require(change["affected_act"] == item and change["affecting_act"] == later
            and change["type"] == operation and change["affected_label"] == f"art. {label}"
            and [r["path"] for r in change["affected_refs"]] == [f"{item}/article/{p}" for p in changed]
            and change["affecting_path"] == f"{later}/article/{clause}"
            and [r["path"] for r in change["commencement_authority_refs"]] == [f"{later}/article/{trigger}"]
            and not change["savings"] and [(e["day"], e["qualification"], e["additional_scope"], e["result"])
                for e in change["stages"]] == [(day, "whole", False, "recordedWholeByDay")],
            f"Review later changes at {item}")
    made = source_words(sources.document(item, "made"), item)
    if item == SIX:
        document = sources.document(later, "made")
        words = source_words(document, later)
        require(document.digest == "305eadc4c3f8ffd2dba5de97710c3c93729d6f19618dfbdcd1b98a5f432e6b5a"
                and document.url == xml_url(later, "made") and enabling_sources(document)[1] == [ACT]
                and [n.get("Date") for n in document.root.iter(META + "Made")] == ["2012-07-02"]
                and "the day after the day on which it is made" in words["article/1/1"][0]
                and str(date(2012, 7, 2) + timedelta(days=1)) == day
                and "Commencement No. 6" in words["article/1/2"][0] and "Article 7" in words["article/2/1"][0]
                and words["article/2/2"] == ("After paragraph (2) insert—",), "Check the transitional amendment")
        insertion, = document.root.iter(LEG + "BlockAmendment")
        additions = ("article/7/2A", "article/7/2B", "article/7/2B/a", "article/7/2B/b")
    else:
        _, words = order_text(later, sources)
        require(words["4"].startswith(f"Article {label} of the Localism Act 2011")
                and words["4"].endswith("is revoked with effect from the commencement date.")
                and appointment_day(later, "3/a" if item == FOUR else "2", words) == day,
                f"Check the transitional revocation at {item}")
        removed = {f"article/{label}"} | ({"article/12/a", "article/12/b", "article/12/c"} if item == FOUR else set())
    for when, pin in ((day, first), (str(AS_OF), last)):
        edition = sources.document(item, when)
        require(edition.digest == pin and edition.url == xml_url(item, when), "Changed revised order")
        notes = [text(e) for e in edition.root.iter(LEG + "Commentary") if e.get("Type") == "F"]
        require(len(notes) == 1 and f"Art. {label} {operation}" in notes[0]
                and f"S.I. {later.removeprefix('uksi/')}" in notes[0], "Check published amendment annotation")
        revised = source_words(edition, item)
        if item == SIX:
            require(set(revised) - set(made) == set(additions)
                    and all(revised.get(p) == words for p, words in made.items())
                    and " ".join(f"{p.split('/')[-1]} {revised[p][0]}" for p in additions) == text(insertion),
                    "Check the amended article 7 and all retained appointment articles")
        else:
            require(set(made) - set(revised) == removed
                    and {p: w for p, w in made.items() if p not in removed} == revised,
                    "Check the revoked transition and all retained appointment articles")


def controlled(owner, orders, index, sources, *, changed):
    if owner != ACT:
        return ()
    result = []
    checked_parent = False
    expected = "laterOrderEffectsNeedReview" if changed else "noLaterOrderEffectRecorded"
    for order in orders:
        item = order["item"]
        feed = order.get("order_change_feed") or {}
        if (item not in PINS or (item in CHANGES) != changed or order.get("status") != "read"
                or order.get("authority_status") != expected or not feed.get("complete") or not feed.get("pages")
                or (not changed and order.get("later_order_effects") != [])
                or (changed and len(order.get("later_order_effects", [])) != 1)):
            continue
        if not checked_parent:
            parent(sources.document(ACT, "enacted"), index)
            checked_parent = True
        require(order["parent"] == ACT and order["enabling_acts"] == [ACT]
                and order["made"] == PINS[item][0] and order["order_xml"] == order["appointment_edition"]
                == reference(sources.document(item, "made")), f"Recheck the instrument at {item}")
        require(feed["path"] == f"/changes/affected/{item}/data.feed" and feed == feed_for(sources, item)
                and feed["unique_entries"] == (CHANGES[item][0] if changed else 0), f"Review order feed at {item}")
        checked = tuple(candidates(item, index, sources))
        if changed:
            records = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
            changes = [r for r in records if r["type"] != "coming into force" or r["affecting_act"] != item]
            require(len(records) == feed["unique_entries"] and all(r["affected_act"] == item for r in records)
                    and changes == order["later_order_effects"], "Order changes differ from the captured feed")
            check_change(item, changes[0], sources)
        if item not in (WALES1, CONSULT):
            require(not order["appointments"], f"Check new generic appointments at {item}")
            result.extend(checked)
    return tuple(result)


def supplemental(owner, orders, index, sources):
    return controlled(owner, orders, index, sources, changed=False)


def reviewed_changes(owner, orders, index, sources):
    return controlled(owner, orders, index, sources, changed=True)


def adjust_bindings(owner, bindings, original, sources):
    """Apply WSI 193 article 1 to both article 2 limbs and the two date-clause aliases."""
    if owner != ACT:
        return
    keys = [k for k in bindings if within(WALES1, k)]
    if not keys:
        return
    index = provisions(original)
    parent(original, index)
    allowed = list(candidates(WALES1, index, sources))
    allowed.extend((replace(a, clause=f"{WALES1}/article/2"), ref) for a, ref in tuple(allowed))
    corrected = {}
    for key in keys:
        corrected[key] = [(replace(a, territories=CY), ref) for a, ref in bindings[key]]
        require(all(a.clause == key and a.territories in (None, CY) for a, _ in bindings[key])
                and all(pair in allowed for pair in corrected[key]), "Review Welsh order or appointment alias")
    bindings.update(corrected)


def scope_counts(doc, rules):
    """Count addresses once across territories, before applying the separate extent and lifespan controls."""
    origins = {p for p, *_ in index_variants(doc.root, ACT, "")[0]}
    all_by_root = life.path_index([life.SourceRule(a, "order", ref["url"]) for a, ref in rules])
    counts = Counter()
    for path in sorted(origins):
        root = path
        ids = set()
        while root != ACT:
            ids.update(all_by_root.get(root, ()))
            root = root.rpartition("/")[0]
        scope = set()
        for territory in UK:
            hits = [rules[i][0] for i in ids if life.scope_covers(rules[i][0], path, territory)]
            scope.update(a.quality for a in hits)
            exact = {a.day for a in hits if a.quality == "whole"}
            by = {a.day for a in hits if a.quality == "remainder"}
            require(len(exact) <= 1 and (not by or not exact or min(exact) <= min(by)),
                    f"Conflicting order dates for {path} in {territory}")
        counts[next((k for k in ("whole", "remainder", "qualified") if k in scope), "other")] += 1
    return dict(counts)


def verify(sources):
    doc = sources.document(ACT, "enacted")
    index = provisions(doc)
    feed = feed_for(sources, ACT)
    require(feed["complete"] and feed["unique_entries"] == 1423, "Check Localism effects feed")
    records = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
    starts = [r for r in records if r["type"] == "coming into force"]
    require(len(starts) == 1028 and {r["affecting_act"] for r in starts} == set(PINS)
            and all(r["affected_act"] == ACT for r in records), "Review Localism commencement sources")
    controls = {item: feed_for(sources, item) for item in PINS}
    captures = {item: reference(sources.document(item, "made")) for item in PINS}
    orders = appointment_sources(ACT, doc, set(PINS), captures, controls, sources, index, {})
    accepted = [o for o in orders if o["status"] == "read" and o["authority_status"] == "noLaterOrderEffectRecorded"]
    fresh = supplemental(ACT, accepted, index, sources)
    revised = reviewed_changes(ACT, orders, index, sources)
    row = {"act": ACT, "readings": [], "whole_act_appointments": []}
    bindings = authorities(row, accepted, index, sources)
    for a, ref in fresh + revised:
        bindings[a.clause].append((a, ref))
    adjust_bindings(ACT, bindings, doc, sources)
    aliases = bindings.pop(f"{WALES1}/article/2")
    pairs = [pair for values in bindings.values() for pair in values]
    checked = []
    calendar = {}
    for item in PINS:
        candidates_here = list(candidates(item, index, sources))
        checked.extend(candidates_here)
        calendar[item] = dict(Counter(stage["day"] for r in starts if r["affecting_act"] == item for stage in r["stages"]))
        require(set(calendar[item]) == {a.day for a, _ in candidates_here}, f"Check recorded stage dates at {item}")
    require(len(pairs) == len(checked) == 116 and all(pairs.count(p) == 1 for p in checked)
            and len(aliases) == 2 and all(a.territories == CY for a, _ in aliases),
            "Review integrated appointment bindings")
    result = {
        "act": ACT, "as_of": str(AS_OF), "act_feed": feed, "order_controls": controls,
        "recorded_stages_by_instrument_and_day": calendar,
        "later_effects": {o["item"]: o["later_order_effects"] for o in orders if o["later_order_effects"]},
        "authorities": [asdict(a) for a, _ in checked], "welsh_date_aliases": [asdict(a) for a, _ in aliases],
        "groups": dict(Counter(a.quality for a, _ in checked)), "addresses_before_extent": scope_counts(doc, checked),
        "official_source_hashes": dict(sorted(sources.used.items())), "reader_sha256": digest(Path(__file__)),
    }
    return json.loads(json.dumps(result))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(OfficialSources(CACHE / "official", offline=True))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "Localism replay differs")
    args.output.mkdir(parents=True, exist_ok=True)
    manifest_write(args.output / "sources.json", receipt)
    print(receipt["groups"], receipt["addresses_before_extent"])
