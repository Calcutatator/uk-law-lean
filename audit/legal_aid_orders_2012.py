"""Reviewed appointments under LASPO section 151. Keep application savings separate."""

import argparse
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort import appointment_sources
from .primary_cohort_events import checked
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, overlapping, pinned, within
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources, xml_url

ACT = "ukpga/2012/10"
FOURTH = "uksi/2012/2906"
SIXTH = "uksi/2013/453"
ACT_DIGEST = "f7df0726b231d61484ec4b8057fed9da7a8daec38549b6fbe91191f7828e1f84"
ORDERS = {
    FOURTH: ("2012-11-17", "f7a6d6af2ea5ace34119e90b558ce8f2f3b56a9fc84f0917951040e5a7e949e3", "151(1) and (5)(b)"),
    SIXTH: ("2013-02-28", "d9a1ac4ddf4026f1bab4ef440a3d9812d497ec2792e6ec42ca7a4938020d7e1c", "151(1) and (5)"),
}
# The paths in a chapter are not children of the chapter's URL. Check
# membership against the original XML nodes before expanding any range.
CHAPTERS = ((63, 89), (90, 90), (91, 107), (108, 121), (122, 128), (129, 131))
CHAPTER_EXCEPTIONS = {
    1: ("67/2/a", "67/5/a", "76", "77", "78/3", "85", "86", "87", "88"),
    4: ("119",),
    6: ("129",),
}


def sections(numbers):
    return tuple(f"section/{n}" for n in numbers)


def division(original, tag, node_id, lower, upper):
    node, = (n for n in original.root.iter(LEG + tag) if n.get("id") == node_id)
    members = tuple(p.get("id").replace("-", "/") for p in node.iter(LEG + "P1") if p.get("id"))
    require(members == sections(range(lower, upper + 1)), f"Review membership of {node_id}")
    return members


def parent(sources):
    doc = sources.document(ACT, "enacted")
    require(doc.digest == ACT_DIGEST, "Check the enacted LASPO text")
    checked(doc, ACT, {
        "section/151/1": ("the Lord Chancellor or the Secretary of State may appoint",),
        "section/151/2/a": ("section 77",), "section/151/2/b": ("section 119",),
        "section/151/3": ("does not apply to section 76",),
        "section/151/5/a": ("different days for different purposes",),
        "section/151/5/b": ("transitional, transitory or saving provision",),
        "section/152/1": ("England and Wales only", "subject to subsections (2) to (8)"),
        "section/152/2": ("130 and 131(1)", "Scotland"),
        "section/152/3": ("Northern Ireland",), "section/152/3/a": ("section 22",),
        "section/152/3/b": ("section 33",), "section/152/3/c": ("section 40",),
        "section/152/3/d": ("sections 41 to 43",),
        "section/152/6": ("same extent", "amended, repealed or revoked"),
        "section/152/9": ("same extent",), "section/152/9/f": ("Schedule 15",),
    })
    return doc


def fourth_scopes(original, words):
    # Articles 3–7 preserve the treatment of specified earlier events or
    # proceedings. They do not give those provisions another commencement day.
    require(words["article/2"] == "Subject to articles 3 to 7, the following provisions of the Act "
            "come into force on 3rd December 2012—" and
            words["article/2/a/i"].startswith("section 67(2)(a) and (5)(a)") and
            words["article/2/a/ii"].startswith("sections 76 and 77") and
            words["article/2/a/iii"].startswith("section 78(3) so far as it relates to alcohol abstinence") and
            words["article/2/a/iv"].startswith("sections 85 to 88") and
            "except section 119" in words["article/2/d"] and "except section 129" in words["article/2/f"],
            "Check the exclusions in article 2")
    for path, phrase in {
        "3/1": "an offence committed before", "3/2": "last of those days",
        "4/1": "where the failure took place before", "4/2": "last of those days",
        "5/1": "community order made before", "5/2": "youth rehabilitation order made before",
        "6": "person convicted before", "7/1": "except section 105(1)",
        "7/2": "a pre-commencement remand", "7/3/a": "commenced before",
    }.items():
        require(phrase in words["article/" + path], f"Check saving at article {path}")
    for chapter, (lo, hi) in enumerate(CHAPTERS, 1):
        limb = "article/2/" + "abcdef"[chapter - 1]
        require(words[limb].startswith(f"Chapter {chapter} of Part 3 "), f"Check {limb}")
        roots = division(original, "Chapter", f"part-3-chapter-{chapter}", lo, hi)
        excluded = sections(CHAPTER_EXCEPTIONS.get(chapter, ()))
        if not excluded:
            roots += (f"part/3/chapter/{chapter}",)
        yield limb, roots, excluded, "whole"
        if chapter == 1:
            # The alcohol exception concerns part of subsection (3) only.
            yield limb, ("section/78/3",), (), "qualified"
    for number, letter in enumerate("ghijklmnopqrst", 9):
        limb = f"article/2/{letter}"
        require(words[limb].startswith(f"Schedule {number} ("), f"Check schedule at {limb}")
        yield limb, (f"schedule/{number}",), (), "whole"


def sixth_scopes(original, words):
    require(words["article/3"] == "The following provisions of the Act come into force on 1st April 2013—" and
            words["article/3/a"] == "Part 1 (legal aid), in so far as it is not already in force, except "
            "section 19(4) (appeals against determinations by a court);" and
            words["article/2/a"].startswith("section 38(2)") and
            printed_date(words["article/2"]) == ("2013-03-04",), "Check the Part 1 remainder")
    # Section 38(2) has its own March date. The April upper bound covers all
    # of section 38 without displacing any earlier start within that section.
    yield "article/3/a", division(original, "Part", "part-1", 1, 43), ("section/19/4",), "remainder"


def review(order, original, index, sources):
    """Preflight pinned text. Production readings also require controls."""
    item = order["item"]
    made, digest, power = ORDERS[item]
    receipt = order["appointment_edition"]
    require(receipt == order["order_xml"] == {"url": xml_url(item, "made"), "sha256": digest}
            and order["made"] == made and order["parent"] == ACT and original.digest == ACT_DIGEST,
            f"Wrong source or dates at {item}")
    capture = pinned(sources, receipt)
    preamble, parents = enabling_sources(capture)
    require(parents == order["enabling_acts"] == [ACT] and preamble ==
            f"The Secretary of State makes the following Order in exercise of the powers conferred by section {power} "
            "of the Legal Aid, Sentencing and Punishment of Offenders Act 2012.", f"Wrong enabling powers at {item}")
    require(capture.root.find(f".//{META}Made").get("Date") == made and
            {n.get("Date") for n in capture.root.iter(LEG + "DateSigned")} == {made}
            and printed_date(text(capture.root.find(f".//{LEG}MadeDate"))) == (made,), f"Wrong made date at {item}")
    words = {k: " ".join(v) for k, v in source_words(capture, item).items()}
    require("Legal Aid, Sentencing and Punishment of Offenders Act 2012" in words["article/1/2"],
            "Check definition of the Act")
    day, = printed_date(words["article/2" if item == FOURTH else "article/3"])
    require(day > made and day == ("2012-12-03" if item == FOURTH else "2013-04-01"),
            f"Review appointed day at {item}")
    scopes = fourth_scopes if item == FOURTH else sixth_scopes
    known = set(index.paths)
    for limb, included, excluded, quality in scopes(original, words):
        require(set(included + excluded) <= known, f"Unresolved enacted target at {item}/{limb}")
        # Neither article adds a territorial condition. None means only the
        # extent separately proved for each address under s 152, including
        # amendments with inherited extent and the Scottish and NI exceptions.
        yield Authority(f"{item}/{limb}", day, tuple(f"{ACT}/{p}" for p in included),
                        tuple(f"{ACT}/{p}" for p in excluded), None, quality), receipt


def self_starts(item, events):
    """The order's own start differs from the day appointed for the Act."""
    own = [r for r in events if r["type"] == "coming into force" and r["affecting_act"] == item]
    expected = {f"art. {n}" for n in range(1, 8 if item == FOURTH else 5)}
    if own:
        require({r["affected_label"] for r in own} == expected and len(own) == len(expected)
                and all(r["affected_act"] == item and len(r["stages"]) == 1
                        and r["stages"][0]["day"] == ORDERS[item][0] and r["stages"][0]["qualification"] == "whole"
                        for r in own), f"Review self-commencement of {item}")
    return [r for r in events if r not in own]


def modified_saving(sources, changes):
    change, = changes
    require(change["id"] == "key-2a36c7dffa218ff4d840c65f67da91ea" and change["type"] == "modified"
            and change["affected_path"] == FOURTH + "/article/7/3" and change["affecting_act"] == "ukpga/2020/9"
            and change["affecting_label"] == "Sch. 2 para. 138", "Different modification to Order 4")
    pending, applied = change["stages"]
    ref, = applied["commencing_refs"]
    require(pending["prospective"] and not pending["day"] and applied["day"] == "2020-12-01"
            and applied["qualification"] == "qualified" and "immediately before" in applied["attributes"]["OtherQualification"]
            and ref["path"] == "uksi/2012/1236/regulation/2" and ref["attributes"]["Missing"] == "true"
            and "S.I. 2020/1236, reg. 2" in change["attributes"]["Notes"], "Review the conflicting year references")
    pre = sources.document("ukpga/2020/9", "enacted")
    code = sources.document("ukpga/2020/17", "enacted")
    date_order = sources.document("uksi/2020/1236", "made")
    mistaken = sources.document("uksi/2012/1236", "made")
    title = mistaken.root.findtext(".//{http://purl.org/dc/elements/1.1/}title")
    require(title and title.startswith("The A38 Trunk Road (Marsh Mills to Forder Valley, Plymouth)"),
            "Check the instrument cited by the erroneous reference")
    checked(pre, "ukpga/2020/9", {
        "section/3/1": ("the consolidation date", "sentencing consolidation"),
        "section/5/2": ("do not come into force unless",),
        "section/5/3/a": ("immediately before the consolidation date",),
        "section/5/3/b": ("convicted on or after that date",),
        "schedule/2/paragraph/138/1": ("paragraph (2)(h) of article 7", "S.I. 2012/2906", "paragraph 51 of Schedule 12"),
        "schedule/2/paragraph/138/2": ("paragraph (3) of that article", "or committal"),
        "schedule/2/paragraph/138/2/a": ("opening words",),
        "schedule/2/paragraph/138/2/b": ("sub-paragraph (b)",),
    })
    checked(code, "ukpga/2020/17", {"section/416/1": ("date specified by the Secretary of State by regulations",),
                                     "section/413/1": ("Schedule 28", "repealed or revoked"),
                                     "section/416/7": ("convicted of the offence on or after",)})
    schedule, = (n for n in code.root.iter(LEG + "Schedule") if n.get("id") == "schedule-28")
    row, = ([text(c) for c in r] for r in schedule.iter()
            if r.tag.endswith("}tr") and "Pre-consolidation Amendments" in text(r))
    require(row[1] == "Schedule 2, apart from paragraphs 45, 114, 115, 121, 123(1), (2), (3), (4), (5) and (7) and 136.",
            "Review the pre-consolidation repeal")
    date_clause = checked(date_order, "uksi/2020/1236", {"regulation/2": ("section 416(1) of the Sentencing Act 2020",)})
    require(printed_date(date_clause["regulation/2"]) == (applied["day"],), "Check the consolidation date")
    made = sources.document(FOURTH, "made")
    at_start = sources.document(FOURTH, "2012-12-03")
    current = sources.document(FOURTH, str(AS_OF))
    require(source_words(made, FOURTH) == source_words(at_start, FOURTH) == source_words(current, FOURTH)
            and any("Art. 7(3) modified" in text(n) and "S.I. 2012/1236, reg. 2" in text(n)
                    for n in current.root.iter(LEG + "Commentary")), "Review the dated text of Order 4")
    return (at_start, current, pre, code, date_order, mistaken)


def eligible(order):
    feed = order.get("order_change_feed", {})
    return (order.get("status") == "read" and feed.get("complete")
            and feed.get("path") == f"/changes/affected/{order['item']}/data.feed")


def reviewed_changes(owner, orders, index, sources):
    """Only the later article 7(3) modification, with no change to article 2."""
    if owner != ACT:
        return ()
    result = {}
    for order in orders:
        if (order["item"] != FOURTH or not eligible(order)
                or order.get("authority_status") != "laterOrderEffectsNeedReview"):
            continue
        feed = order["order_change_feed"]
        require(feed["unique_entries"] == 8, "Unexpected Order 4 change inventory")
        changes = self_starts(FOURTH, complete_changes(sources, feed))
        require(changes == order["later_order_effects"], "Order 4 controls differ")
        modified_saving(sources, changes)
        for rule, ref in missing(order, parent(sources), index, sources):
            result[rule] = ref
    return tuple(result.items())


def missing(order, original, index, sources):
    covered = {stage["clause"] for stage in order.get("appointments", ())}
    for rule, ref in review(order, original, index, sources):
        path = rule.clause.removeprefix(order["item"] + "/")
        if path not in covered and path.rpartition("/")[0] not in covered:
            yield rule, ref


def supplemental(owner, orders, index, sources):
    if owner != ACT:
        return ()
    result = {}
    for order in orders:
        item = order["item"]
        if (item != SIXTH or not eligible(order) or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or order.get("later_order_effects") != []):
            continue
        feed = order["order_change_feed"]
        if feed.get("unique_entries") not in (0, 4):
            continue
        if feed["unique_entries"] and self_starts(item, complete_changes(sources, feed)):
            continue
        for rule, ref in missing(order, parent(sources), index, sources):
            result[rule] = ref
    return tuple(result.items())


REPORT = Path("results/2026-12-11/primary-2012/legal-aid-orders/REPORT.md")
PRINTS = {
    "uksi_20122906_en.pdf": "4bab0b6f8097cdc84a09234b4872c0d922bd67d89f901a13d31d5acdad5fbe3e",
    "ukpga_20120010_en.pdf": "c9a50807dbb685de397a1095babfe92a2a18c5e67d38c1f60b7d9a937eca608d",
    "ukpgacs_20120010_en.pdf": "f532451ac370bc941874d5e50ea2a1c5c63108ce541cb350a70098742ce6222b",
    "ukpgacs_20120010_en_001.pdf": "fc7f1e9c4d4b9337d54aa27aae9ba000dfe911934cc937e2c5a7632a4cd30f4f",
    "ukpgacs_20120010_en_002.pdf": "0aa6978598f91719ab87374f608ed2900464ff965d9dbcfe4c8bfc81b0ecd9ee",
}
SLIPS = (
    ("ukpgacs_20120010_en.pdf", 13, "section/5/1/a", "section 1(4)", "section 1(3)"),
    ("ukpgacs_20120010_en_001.pdf", 160, "schedule/1/paragraph/17/3", "2001/2003", "2201/2003"),
    ("ukpgacs_20120010_en_002.pdf", 176, "schedule/1/paragraph/44/1", "2002/8/EC", "2003/8/EC"),
)


def check_target(doc):
    section, = (n for n in doc.root.iter(LEG + "P1") if n.get("id") == "section-105")
    para, = section.findall(LEG + "P1para")
    require([n.tag for n in para] == [LEG + "Text"] and text(para) ==
            "Schedule 12 (remands of children otherwise than on bail: minor and consequential amendments) has effect.",
            f"Review section 105 at {doc.url}")


def check_prints(original, made):
    docs = {}
    for d, key in ((original, ACT), (made, FOURTH)):
        listed = {n.get("URI").replace("http:", "https:") for n in d.root.iter(META + "CorrectionSlip")}
        require(listed == ({f"{TNA}/{ACT}/pdfs/{s[0]}" for s in SLIPS} if key == ACT else set()),
                "Check the correction slip inventory")
        url, = [n.get("href").replace("http:", "https:") for n in d.root.iter() if n.get("title") == "Original PDF"]
        for link in {url, *listed}:
            name = link.rsplit("/", 1)[-1]
            path = CACHE / "legal-aid-orders-2012" / name
            require(link == f"{TNA}/{key}/pdfs/{name}" and digest(path) == PRINTS[name], "Incorrect official print")
            raw = subprocess.check_output(["pdftotext", "-layout", path, "-"], text=True)
            docs[name] = [plain(p) for p in raw.split("\f")]
    require(docs.keys() == PRINTS.keys(), "Incomplete print check")
    order, act = docs["uksi_20122906_en.pdf"], docs["ukpga_20120010_en.pdf"]
    require("7.—(1) Chapter 3 of Part 3 of the Act (except section 105(1))" in order[2]
            and "105 Minor and consequential amendments Schedule 12 (remands of children otherwise than on bail: "
            "minor and consequential amendments) has effect. 106 Regulations" in act[95], "Recheck the printed referral")
    words = source_words(original, ACT)
    for name, page, clause, old, new in SLIPS:
        require(old in act[page - 1] and old in docs[name][0] and new in docs[name][0]
                and new in " ".join(words[clause]) and "105" not in docs[name][0], "Recheck published corrections")


def compare_feed(sources, index, rules):
    feed = feed_for(sources, ACT)
    changes = complete_changes(sources, feed)
    linked = [r for r in changes if r["type"] == "coming into force" and
              (r["affecting_act"] == FOURTH or r["affecting_path"] == SIXTH + "/article/3/a")]
    require(Counter(r["affecting_act"] for r in linked) == {FOURTH: 402, SIXTH: 43}
            and len({r["id"] for r in linked}) == 445, "Review the commencement entries")
    coverage = set()
    for row in linked:
        stage, = row["stages"]
        refs = {r["path"] for r in row["affected_refs"] if r["path"]}
        # Check tagged leaves and range endpoints. These do not enumerate a
        # whole range. Chapter membership comes from the original Act above.
        leaves = [p for p in refs if not any(p != q and within(p, q) for q in refs)]
        require(leaves and all(p.removeprefix(ACT + "/") in index.paths for p in leaves), "Review tagged targets")
        for p in leaves:
            rule, = (r for r in rules if r.clause == row["affecting_path"] and r.day == stage["day"]
                     and any(within(k, p) for k in r.included) and not any(overlapping(k, p) for k in r.excluded))
            require(stage["qualification"] == ("qualified" if rule.quality == "qualified" else "whole"),
                    "Review recorded appointment quality")
            coverage.add(rule)
    require(coverage == set(rules) and sum(bool(r["savings"]) for r in linked) == 74, "Check all saving references")
    target, = (r for r in changes if r["affected_label"].startswith("s. 105"))
    require(target["type"] == "coming into force" and target["affecting_path"] == FOURTH + "/article/2/c" and
            [r["text"] for r in target["savings"]] == ["art. 7(1)", "(3)"], "Recheck the section 105 change")
    return sha256("".join(p["sha256"] for p in feed["pages"]).encode()).hexdigest()


def preflight(sources):
    original = parent(sources)
    index = provisions(original)
    captures = {key: {"url": xml_url(key, "made"), "sha256": v[1]} for key, v in ORDERS.items()}
    controls = {item: feed_for(sources, item) for item in ORDERS}
    orders = appointment_sources(ACT, original, ORDERS, captures, controls, sources, index, {})
    require(all(o["status"] == "read" for o in orders) and
            {o["item"]: len(o["appointments"]) for o in orders} == {FOURTH: 0, SIXTH: 18},
            "Review changes to the general parser")
    accepted = [o for o in orders if o["authority_status"] == "noLaterOrderEffectRecorded"]
    reviewed = reviewed_changes(ACT, orders, index, sources)
    additional = supplemental(ACT, accepted, index, sources)
    rules = [r for r, _ in reviewed + additional]
    require(len(reviewed) == 21 and len(additional) == 1 and len(set(rules)) == 22 and
            not complete_changes(sources, controls[SIXTH]), "Recheck production controls")
    modified = modified_saving(sources, next(o["later_order_effects"] for o in orders if o["item"] == FOURTH))
    historical = sources.document(ACT + "/section/105", "2012-12-03")
    current = sources.document(ACT, str(AS_OF))
    for doc in (original, historical, current):
        check_target(doc)
    check_prints(original, sources.document(FOURTH, "made"))
    pins = {doc.url: doc.digest for doc in modified}
    pins.update({p["url"]: p["sha256"] for feed in controls.values() for p in feed["pages"]})
    return historical.digest, current.digest, compare_feed(sources, index, rules), pins


def report(receipts):
    history, snapshot, changes, pins = receipts
    control_rows = "\n".join(f"| [{url.removeprefix(TNA)}]({url}) | `{pin}` |" for url, pin in pins.items())
    prints = "\n".join(f"| [{name}]({TNA}/{ACT if name.startswith('ukpga') else FOURTH}/pdfs/{name}) | `{pin}` |"
                       for name, pin in PRINTS.items())
    return f"""# Legal Aid, Sentencing and Punishment of Offenders Act 2012

## A printed reference to a missing subsection

[Article 7(1) of S.I. 2012/2906, print and PDF page 3]({TNA}/{FOURTH}/pdfs/uksi_20122906_en.pdf#page=3) refers to **section 105(1)** in an exception concerning a child remanded before commencement. [Section 105 of the Act, print page 86 and PDF page 96]({TNA}/{ACT}/pdfs/ukpga_20120010_en.pdf#page=96) consists of a single sentence giving effect to Schedule 12. It has no numbered subsection.

The same structure appears in the [enacted text]({TNA}/{ACT}/section/105/enacted), the [text on 3 December 2012]({TNA}/{ACT}/section/105/2012-12-03) and the [audit edition]({TNA}/{ACT}/section/105/{AS_OF}). The changes feed records one commencement for section 105, with references to article 7(1) and (3). The order's original metadata lists no correction slip. The three Act slips address different provisions.

The [order as at {AS_OF}]({TNA}/{FOURTH}/article/7/{AS_OF}) still contains the mismatch. The exception might have meant all of section 105. The review leaves that interpretation, any effect on individual proceedings and the present operation of the saving open.

## Corrections already incorporated in the enacted XML

| Act provision | Original PDF page | Printed reference | Corrected reference | Correction slip |
| --- | ---: | --- | --- | --- |
| Section 5(1)(a) | 13 | section 1(4) | section 1(3) | [July 2012]({TNA}/{ACT}/pdfs/{SLIPS[0][0]}) |
| Schedule 1 paragraph 17(3) | 160 | 2001/2003 | 2201/2003 | [October 2012]({TNA}/{ACT}/pdfs/{SLIPS[1][0]}) |
| Schedule 1 paragraph 44(1) | 176 | 2002/8/EC | 2003/8/EC | [November 2012]({TNA}/{ACT}/pdfs/{SLIPS[2][0]}) |

## Commencement checks

[Order 4, article 2]({TNA}/{FOURTH}/article/2/made) appoints 3 December 2012 for specified parts of Chapters 1–6 of Part 3 and Schedules 9–22. The reader retains the exclusions for sections 67(2)(a), 67(5)(a), 76, 77, 85–88, 119 and 129. Section 78(3) has a purpose limitation. Articles 3–7 preserve particular cases involving earlier offences, breaches, orders, convictions and remands. Those qualifications concern application.

[Order 6, article 3(a)]({TNA}/{SIXTH}/article/3/made) covers the remainder of Part 1 by 1 April 2013, except section 19(4). The earlier appointment of section 38(2) on 4 March remains distinct. Neither reviewed article adds a territorial condition. The annual assessment must establish the extent of each provision separately, including the exceptions and inherited extent under [section 152]({TNA}/{ACT}/section/152/enacted).

The [reader](../../../../audit/legal_aid_orders_2012.py) checks 445 publication entries against the original dates, cited limbs, tagged targets and range endpoints. These include 74 entries citing savings. It derives chapter membership directly from the Act's XML. It keeps the 43 published dates under article 3(a) as upper bounds.

## Later changes and an editorial citation

The Order 6 search returned zero changes. Order 4 has seven entries for commencement of its own articles on 17 November 2012 and one modification of article 7(3). [Schedule 2 paragraph 138 of the 2020 Act]({TNA}/ukpga/2020/9/schedule/2/paragraph/138/enacted) adjusts the remand definition only for article 7(2)(h) as it concerns LASPO Schedule 12 paragraph 51. The original, 3 December 2012 and audit editions agree on articles 2 and 7(1). The review retains the historical appointments and leaves the application of the consolidation and its [repeals]({TNA}/ukpga/2020/17/section/413/enacted) to individual cases open.

The [article 7 editorial note]({TNA}/{FOURTH}/article/7/{AS_OF}) and change record `key-2a36c7dffa218ff4d840c65f67da91ea` refer to S.I. **2012**/1236, an [A38 traffic order]({TNA}/uksi/2012/1236/made). The change record also contains the correct year in its notes. [Regulation 2 of S.I. **2020**/1236]({TNA}/uksi/2020/1236/regulation/2/made) sets 1 December 2020 for [section 416(1)]({TNA}/ukpga/2020/17/section/416/enacted). The pre-consolidation provision operates immediately before that date under [section 5(3)]({TNA}/ukpga/2020/9/section/5/enacted). The incorrect year is an editorial error separate from the printed reference to section 105(1).

## Source digests

| Source | SHA-256 |
| --- | --- |
| Enacted Act XML | `{ACT_DIGEST}` |
| Section 105 XML on commencement | `{history}` |
| Audit edition XML | `{snapshot}` |
| Order 4 as made XML | `{ORDERS[FOURTH][1]}` |
| Order 6 as made XML | `{ORDERS[SIXTH][1]}` |
| Concatenated Act change-feed page digests | `{changes}` |
{control_rows}
{prints}

Run from the root with the XML cache, the five original documents in `.audit-cache/legal-aid-orders-2012` and pdftotext.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.legal_aid_orders_2012 --expect {REPORT}
```
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    rendered = report(preflight(OfficialSources(CACHE / "official", offline=True)))
    if args.expect:
        require(args.expect.read_bytes() == rendered.encode(), "The legal aid source report differs")
    else:
        REPORT.parent.mkdir(parents=True, exist_ok=True)
        REPORT.write_text(rendered, encoding="utf-8")
    print("Verified the printed section 105 mismatch, three other corrections and 445 published appointment entries.")


if __name__ == "__main__":
    main()
