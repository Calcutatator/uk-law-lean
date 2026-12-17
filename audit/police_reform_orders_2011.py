"""Police Reform and Social Responsibility Act 2011. Appointments, purposes and timing only."""

import argparse
import json
import re
from collections import Counter
from dataclasses import asdict, replace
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

ACT = "ukpga/2011/13"
ORIGINAL = "3f37050c743ee0a95a59f57d03729432dafeb8c94a8c9f14bc73af478e9eadba"
OUTPUT = Path("results/2026-12-11/primary-2011/police-reform")
ONE, TWO, THREE, CORRECTION = "uksi/2011/2515", "uksi/2011/2834", "uksi/2011/3019", "uksi/2012/75"
FOUR, FIVE, SIX, SEVEN = "uksi/2012/896", "uksi/2012/1129", "uksi/2012/2670", "uksi/2012/2892"
PINS = {
    ONE: ("2011-10-20", "412e066c81c58ca0510893f4423d5c670edb6d86954382a8e2760d6ec2244dc6"),
    TWO: ("2011-11-23", "811ac62bc4ee15bd9ea73290b178e5473dc543ee7757ef2960e695de9c85c8b9"),
    THREE: ("2011-12-14", "09011fcf760876c1a15c6ea63530c5369ba697c57101152a277754e45a99b3ef"),
    FOUR: ("2012-03-20", "afbc081b36f07212c6aa4c5814dccf803f73cd38d7e3e9ed59586502e7270ca1"),
    FIVE: ("2012-04-23", "34febd9890f22e926ffd09595f52dbe1d0ebdb5f98c4960237d4ce0d6a36fc33"),
    SIX: ("2012-10-23", "d229fd335d4baf66c3d5d201c6037a6e64adc7fa868acf94d9b96dedc650bc03"),
    SEVEN: ("2012-11-14", "70936e77f00ab65ae795cbe6bd94ab81f26505424503685b512b75f4f7c5e7d2"),
    CORRECTION: ("2012-01-12", "3dd04b0ef09e7b6ae96db9c1b59665c662f60482415a471b7b31cdd3838596dc"),
}
ORDERS = tuple(k for k in PINS if k != CORRECTION)
DAY = "2012-01-16"
REVISED = {
    "2012-01-12": "c6c6dd60f38b618e27487949ced2f38b48ad915be79884a4f32827b2e9747ddc",
    DAY: "ab48136f3e1d153908f076f592f2350cdb48fe007613fa5623ad76e47d118f36",
    "2012-11-14": "3745b0bfa4632d893d1792c325f5e896072c404a072cdb95962ae740232a6c79",
    "2026-12-11": "b8234a227d9c91d894ab6a4ca4760ae089dee669a5a18ca0cc744a45499fb64a",
}
FIXES = {
    "yy": ("paragraph (kkk)", "paragraph (lll)"),
    "bbb": ("paragraph (lll)", "paragraph (mmm)"),
    "ccc": ("paragraph (mmm)", "paragraph (nnn)"),
    "iii": ("paragraph 4", "paragraphs 2(2) and 4"),
}
PREFIX = "schedule/1/paragraph/"


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def paragraphs(schedule, *numbers):
    return tuple(f"schedule/{schedule}/paragraph/{n}" for n in numbers)


def parent(doc, index):
    require(doc.digest == ORIGINAL and doc.url == xml_url(ACT, "enacted"), "Review the original 2011 Act")
    w = source_words(doc, ACT)
    require("Secretary of State may by order appoint" in w["section/157/1"][0]
            and "subject to subsections (3) and (4)" in w["section/157/2"][0]
            and "section 58" in w["section/157/3/a"][0]
            and "byelaws made by local authorities in Wales" in w["section/157/4"][0]
            and "Welsh Ministers" in w["section/157/4"][0]
            and "different cases, areas or purposes" in w["section/154/5/c"][0], "Review the powers")
    for chapter, low, high in (("1/chapter/6", 50, 76), ("2/chapter/1", 103, 124),
                               ("2/chapter/2", 125, 139), ("2/chapter/3", 140, 140)):
        require(index.chapters["part/" + chapter] == sections(*range(low, high + 1)), "Review chapter members")
    part2, = [e for e in doc.root.iter(LEG + "Part") if e.get("id") == "schedule-16-part-2"]
    require([e.get("id") for e in part2.iter(LEG + "P1")] ==
            [f"schedule-16-paragraph-{n}" for n in range(48, 60)], "Check Schedule 16 Part 2")


def made_order(item, sources):
    doc = sources.document(item, "made")
    day, pin = PINS[item]
    require(doc.digest == pin and doc.url == xml_url(item, "made"), f"Review the made order {item}")
    preamble, acts = enabling_sources(doc)
    require(acts == [ACT] and "Secretary of State" in preamble and "157(1)" in preamble
            and [e.get("Date") for e in doc.root.iter(META + "Made")] == [day]
            == [e.get("Date") for e in doc.root.iter(LEG + "DateSigned")]
            and [printed_date(text(e)) for e in doc.root.iter(LEG + "MadeDate")] == [(day,)],
            f"Review the power or making date of {item}")
    return doc, {p: " ".join(v) for p, v in source_words(doc, item).items()}


def fixed(words, corrections):
    result = words.copy()
    for letter, (limb, (before, after)) in zip("abcd", FIXES.items(), strict=True):
        clause = corrections[f"article/2/2/{letter}"]
        path = PREFIX + limb
        require(f"in paragraph ({limb}), for “{before}” substitute “{after}" in clause
                and words[path].count(before) == 1, "Review correction wording")
        result[path] = words[path].replace(before, after)
    return result


def checked_revision(made, sources):
    correction, edits = made_order(CORRECTION, sources)
    _, transition = made_order(SEVEN, sources)
    require("Commencement No. 3" in edits["article/2/1"] and edits["article/2/2"] == "In Schedule 1—"
            and "corrects drafting errors in Schedule 1" in text(next(correction.root.iter(LEG + "ExplanatoryNotes")))
            and "Commencement No. 3" in transition["article/8/1"]
            and "In article 7" in transition["article/8/2"] and "In article 8" in transition["article/8/3"],
            "Review the amending instruments")
    expected = fixed(made, edits)
    editions = {}
    for when, pin in REVISED.items():
        doc = sources.document(THREE, when)
        require(doc.url == xml_url(THREE, when) and doc.digest == pin, "Review revised order")
        w = {p: " ".join(v) for p, v in source_words(doc, THREE).items()}
        delta = {p for p in set(w) | set(expected) if w.get(p) != expected.get(p)}
        require(delta == (set() if when <= DAY else {"article/7/4", "article/8/1", "article/8/1A", "article/8/1B"}),
                "Revision affects other wording")
        notes = [text(e) for e in doc.root.iter(LEG + "Commentary") if e.get("Type") == "F"]
        require(sum("S.I. 2012/75" in n for n in notes) == 4, "Review the correction history")
        editions[when] = doc
    return editions[DAY], expected


def listed_paragraphs(sentence, part):
    """Expand only the closed list syntax in limbs (nnn)(i) and (iii)."""
    match = re.fullmatch(rf"paragraphs (.+) of Part {part}[;.]", sentence)
    require(match is not None, "Check paragraph list syntax")
    members = []
    current = None
    for term in re.split(r", (?:and )?| and ", match[1]):
        if pair := re.fullmatch(r"(\d+) to (\d+)", term):
            require(int(pair[1]) < int(pair[2]), "Check range")
            members.extend(range(int(pair[1]), int(pair[2]) + 1))
            current = None
        elif term.isdecimal():
            members.append(int(term))
            current = None
        else:
            sub = re.fullmatch(r"(\d*)\(([a-z]|\d+)\)", term)
            require(sub is not None and (sub[1] or current), "Check sub-paragraph")
            current = sub[1] or current
            members.append(f"{current}/{sub[2]}")
    require(len(members) == len(set(members)), "Repeated paragraph in list")
    return paragraphs(16, *members)


def schedule(words):
    """Order No. 3 article 3, read with the corrected Schedule 1."""
    s, p = sections, paragraphs
    explicit = {
        "d": (s(7), s("7/6/a")), "e": (s(8), s("8/1", "8/2", "8/7/a")),
        "n": (s(17), ()), "s": (s("24/1", "24/7", "24/9"), ()),
        "t": (s("25/1", "25/2", "25/3", "25/4/b", "25/5"), ()),
        "u": (s("27/1", "27/2"), ()), "jj": (s("79/2"), ()), "kk": (s("81/b", "81/c"), ()),
        "ll": (s(82), s("82/12")), "mm": (s(83), s("83/3")), "rr": (s(88), ()),
        "yy": (s(95), ()), "aaa": (s(97), s("97/3")), "bbb": (s(98), ()), "ccc": (s(99), ()),
        "fff": (s("102/1", "102/4", "102/5", "102/6"), ()),
        "iii": (("schedule/11",), p(11, "2/2", 4)),
        "lll": (p(14, 4, 7, "8/1", "8/2", "8/3"), ()), "mmm": (("schedule/15",), ()),
        "nnn/i": (listed_paragraphs(words[PREFIX + "nnn/i"], 1), ()),
        "nnn/ii": (p(16, *range(48, 56), 57, 58, 59), ()),
        "nnn/iii": (listed_paragraphs(words[PREFIX + "nnn/iii"], 3), ()),
    }
    require("paragraphs 2(2) and 4" in words[PREFIX + "iii"] and "paragraph 56" in words[PREFIX + "nnn/ii"]
            and "Schedule 16" in words[PREFIX + "nnn"] and "subsection (12)" in words[PREFIX + "ll"],
            "Check corrected appointments")
    for key, wording in words.items():
        if not key.startswith(PREFIX) or key == PREFIX + "nnn":
            continue
        label = key.removeprefix(PREFIX)
        if label in explicit:
            included, excluded = explicit[label]
        else:
            simple = re.fullmatch(r"(section|Schedule) (\d+)(?:, in the metropolitan police district only)?;", wording)
            require(simple is not None, f"Check Schedule 1 paragraph {label}")
            included, excluded = (f"{simple[1].lower()}/{simple[2]}",), ()
        restricted = "district only" in wording or "in so far as necessary" in wording
        yield key, included, excluded, "qualified" if restricted else "whole"


def direct(item):
    """Manually resolved article limbs. Qualifications here describe limits on the appointment itself."""
    s, p = sections, paragraphs
    if item == ONE:
        for label, roots in (("2/a", s(31)), ("2/d", ("schedule/7",)), ("2/e", p(15, 24)),
                             ("3/a", s(78)), ("3/b", s(80)), ("3/d", s(151)), ("3/e", s(152)),
                             ("3/f", p(14, 1, 2, 3)), ("3/g", ("schedule/17",))):
            yield label, roots, (), "whole"
        yield "2/b", s(79), s("79/2"), "whole"
        yield "2/c", s(98), (), "qualified"
        yield "3/c", s(95), (), "qualified"
    elif item == TWO:
        yield "2/a", s("141/1"), (), "qualified"
        for label, number in zip("bcdefghi", range(142, 150), strict=True):
            yield "2/" + label, s(number), (), "whole"
        yield "2/j", s("150/1", "150/3"), (), "whole"
        yield "2/k", s("150/2"), (), "qualified"
        yield "3", s("141/1"), (), "remainder"
        yield "3", s("141/2"), (), "whole"
    elif item == THREE:
        yield "2/a", s("11/1", "11/2"), (), "whole"
        yield "2/b", s("17/4", "17/5", "17/6", "17/7"), (), "qualified"
        yield "2/c", s("82/1", "82/12"), (), "whole"
    elif item == FOUR:
        for label, number, subs in (("a", 105, (1, 3)), ("b", 106, (1, 2, 4, 6)), ("c", 107, (1, 3)),
                                    ("d", 108, (1, 3)), ("e", 113, (1, 3)), ("f", 114, (1, 7)),
                                    ("g", 115, (1, 2)), ("h", 118, (1, 3))):
            yield "2/" + label, s(*(f"{number}/{sub}" for sub in subs)), (), "qualified"
    elif item == FIVE:
        yield "2/a", s("28/1", "28/10"), (), "whole"
        yield "2/b", s(*range(50, 58), *range(59, 77)), (), "remainder"
        yield "2/c", s(77), (), "whole"
        yield "2/d", s(*range(103, 119), 120, 122, 123, 124), (), "remainder"
        yield "2/e", ("schedule/6",), (), "whole"
        yield "2/f", ("schedule/9",), (), "whole"
        yield "2/g", ("schedule/10",), p(10, 12), "whole"
    elif item == SIX:
        yield "2/a", s(119), (), "whole"
        yield "2/b", s(*range(125, 140)), (), "whole"
        yield "2/c", s(140), (), "whole"
    elif item == SEVEN:
        yield "2/a", s(*range(1, 58), *range(59, 103)), (), "remainder"
        for label, n in zip("bcdefghi", (1, 2, 5, 8, 11, 14, 15, 16), strict=True):
            yield "2/" + label, (f"schedule/{n}",), (), "whole" if n < 11 else "remainder"


def day_readings(item, words):
    dates = {
        ONE: ("2011-10-31", "2011-11-15"), TWO: ("2011-12-19", "2012-03-30"),
        THREE: ("2011-12-15", DAY), FOUR: ("2012-03-22",), FIVE: ("2012-04-25",),
        SIX: ("2012-10-31",), SEVEN: ("2012-11-22",),
    }[item]
    for i, day in enumerate(dates, 2):
        clause = words[f"article/{i}"]
        require(printed_date(clause) == (day,) and day > PINS[item][0] and "into force" in clause,
                "Review appointment day")
    if item == TWO:
        require("byelaws made by local authorities in England" in words["article/2/k"]
                and "section 141(1) of the Act insofar as it has not already" in words["article/3"]
                and "and section 141(2)" in words["article/3"], "Review the split appointment")
    if item == THREE:
        require("listed in Schedule 1" in words["article/3"] and "subject to articles 4 to 10" in words["article/3"]
                and words["article/2/c"] == "section 82(1) and (12).", "Review the two appointments")
    if item == FOUR:
        require(all("for the purposes of making regulations" in words[f"article/2/{c}"] for c in "abcdefgh"),
                "Check regulation-making limits")
    if item == FIVE:
        require("exception of sections 119 and 121" in words["article/2/d"]
                and "exception of paragraph 12" in words["article/2/g"], "Check express exclusions")
    if item == SEVEN:
        require(words["article/2/a"] == "Part 1 (police reform), in so far as it is not already in force;",
                "Review the Part 1 remainder")
    return dates


def candidates(item, index, sources):
    doc, words = made_order(item, sources)
    days = day_readings(item, words)
    rows = [(limb, roots, exclude, quality, doc) for limb, roots, exclude, quality in direct(item)]
    if item == THREE:
        revision, corrected = checked_revision(words, sources)
        rows.extend(("3", roots, exclude, quality, revision) for _, roots, exclude, quality in schedule(corrected))
    for label, roots, excluded, quality, edition in rows:
        day = days[int(label[0]) - 2]
        require("article/" + label in words and set(roots + excluded) <= set(index.paths)
                and all(any(within(r, p) for r in roots) for p in excluded), f"Invalid scope at {item}/{label}")
        yield Authority(f"{item}/article/{label}", day, tuple(f"{ACT}/{p}" for p in roots),
                        tuple(f"{ACT}/{p}" for p in excluded), ("england",) if item == TWO and label == "2/k" else None,
                        quality), reference(edition)


def verify_changes(changes):
    expected = {
        (SEVEN + "/article/8/2", "inserted", "art. 7(4)", "2012-11-14"),
        (SEVEN + "/article/8/3", "substituted for art. 8(1)", "art. 8(1)-(1B)", "2012-11-14"),
    }
    for letter, key in zip("abcd", FIXES, strict=True):
        expected.add((CORRECTION + "/article/2/2/" + letter, "words substituted", f"Sch. 1 para. ({key})", "2012-01-12"))
    require(len(changes) == len(expected) and all(e["affected_act"] == THREE and len(e["stages"]) == 1
            and e["stages"][0]["result"] == "recordedWholeByDay" and not e["stages"][0]["additional_scope"]
            for e in changes) and {
                (e["affecting_path"], e["type"], e["affected_label"].replace("para (", "para. ("), e["stages"][0]["day"])
                for e in changes} == expected, "Review changes to the third order")


def controlled(owner, orders, index, sources, *, changed):
    if owner != ACT:
        return ()
    result = []
    checked_parent = False
    expected = "laterOrderEffectsNeedReview" if changed else "noLaterOrderEffectRecorded"
    for order in orders:
        item = order["item"]
        feed = order.get("order_change_feed") or {}
        if (item not in ORDERS or (item == THREE) != changed or order.get("status") != "read"
                or order.get("authority_status") != expected or not feed.get("complete") or not feed.get("pages")
                or (not changed and order.get("later_order_effects") != [])
                or (changed and len(order.get("later_order_effects", [])) != 6)):
            continue
        if not checked_parent:
            parent(sources.document(ACT, "enacted"), index)
            checked_parent = True
        require(order["parent"] == ACT and order["enabling_acts"] == [ACT]
                and order["made"] == PINS[item][0] and order["order_xml"] == order["appointment_edition"]
                == reference(sources.document(item, "made")), f"Recheck the instrument at {item}")
        require(feed["path"] == f"/changes/affected/{item}/data.feed" and feed == feed_for(sources, item)
                and feed["unique_entries"] == (98 if changed else 0), f"Review order feed at {item}")
        if changed:
            records = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
            changes = [r for r in records if r["type"] != "coming into force" or r["affecting_act"] != item]
            require(len(records) == 98 and all(r["affected_act"] == item for r in records)
                    and changes == order["later_order_effects"], "Order changes differ from the captured feed")
            verify_changes(changes)
            for amender in (CORRECTION, SEVEN):
                search = feed_for(sources, amender)
                require(search["complete"] and search["pages"] and search["unique_entries"] == 0,
                        "Check the amendment instrument")
        result.extend(candidates(item, index, sources))
    return tuple(result)


def supplemental(owner, orders, index, sources):
    return controlled(owner, orders, index, sources, changed=False)


def reviewed_changes(owner, orders, index, sources):
    return controlled(owner, orders, index, sources, changed=True)


def adjust_bindings(owner, bindings, original, sources):
    """Remove s.58, expressly commenced by s.157(3)(a), from both generic Part 1 aliases."""
    if owner != ACT:
        return
    generic = tuple(f"{ACT}/{p}" for p in ("part/1", *sections(*range(1, 103))))
    for clause in (SEVEN + "/article/2/a", SEVEN + "/article/2"):
        if clause not in bindings:
            continue
        parent(original, provisions(original))
        doc, words = made_order(SEVEN, sources)
        day, = day_readings(SEVEN, words)
        revised = []
        for a, ref in bindings[clause]:
            if f"{ACT}/part/1" in a.included or f"{ACT}/section/58" in a.included:
                require(a == Authority(clause, day, generic, (), None, "remainder") and ref == reference(doc),
                        "Check Part 1 aliases")
                a = replace(a, included=tuple(p for p in generic[1:] if p != f"{ACT}/section/58"))
            if (a, ref) not in revised:
                revised.append((a, ref))
        bindings[clause] = revised


def coverage(doc, pairs):
    """Count original addresses in the appointment text before separately checking the statutory extent."""
    index = life.path_index([life.SourceRule(a, "order", ref["url"]) for a, ref in pairs])
    result = Counter()
    conflicts = {}
    residual = []
    for path in sorted({p for p, *_ in index_variants(doc.root, ACT, "")[0]}):
        cursor = path
        ids = set()
        while cursor != ACT:
            ids.update(index.get(cursor, ()))
            cursor = cursor.rpartition("/")[0]
        # All readings are unrestricted as to territory except the qualified English byelaw limb.
        hits = [pairs[i][0] for i in ids if life.scope_covers(pairs[i][0], path, "england")]
        whole = sorted({a.day for a in hits if a.quality == "whole"})
        by = sorted({a.day for a in hits if a.quality == "remainder"})
        if len(whole) > 1 or (whole and by and by[0] < whole[0]):
            conflicts[path] = {"whole": whole, "remainder": by}
            result["conflict"] += 1
        else:
            result["whole" if whole else "remainder" if by else "qualified" if hits else "other"] += 1
        if not (whole or by):
            residual.append(path)
    return dict(result), conflicts, residual


def verify(sources):
    doc = sources.document(ACT, "enacted")
    index = provisions(doc)
    feed = feed_for(sources, ACT)
    require(feed["complete"] and feed["unique_entries"] == 1284, "Review Act feed")
    records = [effect_record(e, AS_OF) for *_, e in raw_effects(sources, feed)]
    starts = [r for r in records if r["type"] == "coming into force"]
    require(len(starts) == 847 and {r["affecting_act"] for r in starts} == set(ORDERS)
            and all(r["affected_act"] == ACT for r in records), "Review commencement instruments")
    controls = {item: feed_for(sources, item) for item in PINS}
    captures = {item: reference(sources.document(item, "made")) for item in ORDERS}
    orders = appointment_sources(ACT, doc, set(ORDERS), captures, controls, sources, index, {})
    accepted = [o for o in orders if o["status"] == "read" and o["authority_status"] == "noLaterOrderEffectRecorded"]
    fresh = supplemental(ACT, accepted, index, sources)
    revised = reviewed_changes(ACT, orders, index, sources)
    require(len(fresh) == 52 and len(revised) == 71, "Check order controls")
    checked = fresh + revised
    row = {"act": ACT, "readings": [], "whole_act_appointments": []}
    bindings = authorities(row, accepted, index, sources)
    for a, ref in checked:
        if (a, ref) not in bindings[a.clause]:
            bindings[a.clause].append((a, ref))
    adjust_bindings(ACT, bindings, doc, sources)
    require(all((a, ref) in bindings[a.clause] for a, ref in checked), "Missing appointment")
    for key, bound in bindings.items():
        for a, ref in bound:
            require(any(within(key, b.clause) and a == replace(b, clause=key) and ref == source for b, source in checked),
                    "Generic reading or date alias differs from the checked scope")
    calendar = {}
    for item in ORDERS:
        calendar[item] = dict(Counter(stage["day"] for r in starts if r["affecting_act"] == item for stage in r["stages"]))
        require(set(calendar[item]) == {a.day for a, _ in checked if within(item, a.clause)},
                f"Check recorded stage dates at {item}")
    counts, conflicts, residual = coverage(doc, checked)
    require(conflicts == {ACT + "/section/82/1": {"whole": ["2011-12-15", DAY], "remainder": ["2012-11-22"]}}
            and sum(counts.values()) == 4157, "Review the overlap on section 82(1)")
    _, before = made_order(THREE, sources)
    revised_order, after = checked_revision(before, sources)
    clauses = [k for k in before if before[k] != after[k]]
    rows = list(schedule(after))
    require(len(rows) == 68 and [len(a) for k, a, _, _ in rows if "/nnn/" in k] == [38, 11, 253],
            "Review Schedule 1 coverage")
    result = {
        "act": ACT, "as_of": str(AS_OF), "act_feed": feed, "order_controls": controls,
        "recorded_stages_by_instrument_and_day": calendar,
        "later_effects": {o["item"]: o["later_order_effects"] for o in orders if o["later_order_effects"]},
        "corrections": {k: {"made": before[k], "revised": after[k]} for k in clauses},
        "schedule_1_at_appointment": reference(revised_order),
        "schedule_1_limbs": [{"clause": k, "words": after[k], "included": a, "excluded": x, "quality": q}
                             for k, a, x, q in rows],
        "authorities": [{**asdict(a), "source": ref} for a, ref in checked],
        "groups": dict(Counter(a.quality for a, _ in checked)), "addresses_before_extent": counts,
        "conflicts": conflicts, "no_unqualified_order_reading": residual,
        "official_source_hashes": dict(sorted(sources.used.items())), "reader_sha256": digest(Path(__file__)),
    }
    return json.loads(json.dumps(result))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(OfficialSources(CACHE / "official", offline=True))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "Police Reform replay differs")
    args.output.mkdir(parents=True, exist_ok=True)
    manifest_write(args.output / "sources.json", receipt)
    print(receipt["groups"], receipt["addresses_before_extent"])
