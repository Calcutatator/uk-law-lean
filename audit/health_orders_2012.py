"""Reviewed article 2 lists in Health and Social Care Act 2012 orders 1–12.

The date findings are outer bounds on commencement. Savings and transitory
modifications in the other articles remain relevant to application.
"""

from datetime import date

from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned, raw_effects
from .provision_commencement import effect_record
from .recovered_appointments import provisions, require
from .sources import CACHE, LEG, META, OfficialSources, identifier, xml_url

ACT = "ukpga/2012/7"
ACT_PIN = "8c53be865243369a194035886c68fb67b0264e447d821793f2786aed29cdb89b"
ONE, TWO, THREE, FOUR, FIVE = ("uksi/2012/1319", "uksi/2012/1831", "uksi/2012/2657",
                               "uksi/2013/160", "uksi/2013/671")
SIX, SEVEN, EIGHT, NINE = "uksi/2013/2896", "uksi/2014/39", "uksi/2014/1454", "uksi/2015/409"
TEN, ELEVEN, TWELVE = "uksi/2016/81", "uksi/2018/617", "uksi/2026/852"
ORDERS = {
    ONE: ("2012-05-17", "0639d7dc188c1992c65688e326c6e7bea70bac93279afc8cbf1ab6d9629bc765"),
    TWO: ("2012-07-11", "c23d38881d23e4b329ff79768f5b8b1000279b47fd317b690bbdfb0aefc102e5"),
    THREE: ("2012-10-22", "86862d94d38f319ace39a01c191cb3d3b632c9e02a5d49649442f39a04bd5fdb"),
    FOUR: ("2013-01-28", "e64022776f4632b476d8aab17ff171b55fdf0df1a57c6745140a49ad67e4a8ca"),
    FIVE: ("2013-03-19", "9cb6576224967d721bbe443239908425c2b0aacb13be54e53dbed75abca1f886"),
    SIX: ("2013-11-11", "d6c9ed7638e7f7b7e4ac16efe05e721ccd5c585f4f9eb5518bb5168aeeec2208"),
    SEVEN: ("2014-01-09", "e20c967fdb811e341be6f2ca53690f8a6d2ff3cd643ba6e6acbe0490c9f7dcd0"),
    EIGHT: ("2014-06-04", "bf83ff68d8c82291b1583a0ac385f590787a7312d98aa599d3f6174cef61cf2f"),
    NINE: ("2015-02-26", "a0c79fac3be19a89c0a229b4caeae25e43c3a53ff1c491cbefb11512da8284ba"),
    TEN: ("2016-01-27", "e5797eece041fdfac96afc569010eab3db0fc5af607ed8e4fbbbb8fe9536f526"),
    ELEVEN: ("2018-05-22", "8af170ce334b01eb626abdbc669efcbab8560e042230b2eb729de926e688de2e"),
    TWELVE: ("2026-07-15", "cf34d39fd21d30867b5512919cc0474d011c0cbf5f319ef2c1921238703d53ee"),
}
# The first entry is article 2(2), then 2(3), etc. The relative instant
# in No.5 article 2(2) is not itself a named-day appointment.
DAYS = {
    ONE: ("2012-06-01", "2012-07-01", "2012-08-01"),
    TWO: ("2012-10-01", "2012-10-31"),
    THREE: ("2012-11-01", "2012-12-01", "2013-02-01"),
    FOUR: ("2013-04-01",),
    FIVE: (None, "2013-04-01", "2013-07-01", "2013-09-01"),
    SIX: ("2013-12-01", "2014-01-01"),
    SEVEN: ("2014-03-01", "2014-04-01"),
}
SIMPLE = {
    EIGHT: ("2014-06-09", ("Insofar as it is not already in force, the day appointed for the coming into force of "
            "section 226(2)(a) of the Health and Social Care Act 2012 is 9th June 2014.")),
    NINE: ("2015-03-16", ("Insofar as they are not already in force, the day appointed for the coming into force of "
           "sections 224 and 225 of the Health and Social Care Act 2012 is 16th March 2015.")),
    TEN: ("2016-02-01", ("The day appointed for the coming into force of section 223(4) of the Health and Social "
          "Care Act 2012 is 1st day of February 2016.")),
    ELEVEN: ("2018-06-04", ("Insofar as they are not already in force, 4th June 2018 is the day appointed for the "
             "coming into force of the following provisions of the Health and Social Care Act 2012—")),
    TWELVE: ("2026-10-01", ("The day appointed for the coming into force of section 208 of the Health and Social "
             "Care Act 2012, in so far as it is not already in force, is the 1st October 2026.")),
}
PREAMBLE = ("The Secretary of State for Health makes the following Order in exercise of the powers conferred "
            "by sections 304(10) and 306 of the Health and Social Care Act 2012.")
CONSULT = " In accordance with section 307 of that Act, the Secretary of State has consulted the Scottish Ministers."
REVISIONS = {
    "2012-10-22": "907193baede6ace4fff11949fc96c744c5fab6a19ae9d07d1a21ce5bb3d9fb63",
    "2026-12-11": "a466e652b0e3d351110ea2e80696924c4c3ec253fdc6193042a2f6af4622c5c2",
}
ARTICLE_TEN = {
    "key-8029631cbef84e5e79573e6ef6e9bf1e": ("2", "a", "words inserted"),
    "key-a31ce48a1bb41a6f6eb9b385af4cf331": ("2/b", "b", "words inserted"),
    "key-385c0f23d4a182bdf78b3d75acb4291d": ("2A", "c", "inserted"),
}


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def schedules(*numbers):
    return tuple(f"schedule/{n}" for n in numbers)


def paragraphs(schedule, *numbers):
    return tuple(f"schedule/{schedule}/paragraph/{n}" for n in numbers)


def part(index, schedule, number):
    root = f"schedule/{schedule}/part/{number}"
    return (root, *index.parts[root])


def group(limb, paths, excluded=(), territories=None, quality="remainder"):
    return str(limb), paths, excluded, territories, quality


def limited(limb, paths):
    return group(limb, paths, quality="qualified")


def first(index):
    s, p = sections, paragraphs
    yield group(2, s(8, 299))
    yield limited(2, s("64/1", "64/3", "64/4", "64/5"))
    yield group(3, s(39, 42, 44, 59, "61/1", "64/3", "64/4", "64/5", 79, 160, 201, "207/8", "207/10",
                     227, 231, 278, 283, "288/1", "288/2/a", "289/2", "289/4/a", "289/6") +
                part(index, 15, 4) + part(index, 20, 1) + p(4, 112, 115) + p(6, "2/1"))
    yield limited(3, s("64/1", "289/1", "289/3", 300, 301, 302, "55/1", "55/3", "150/5") +
                  schedules(22, 23) + p(6, "1/4"))
    # The Schedule 13 entry is an unnumbered list item containing an
    # alphabetic list. Retain the limbs for the published paragraph links.
    for letter, refs in (("a", range(1, 8)), ("c", range(11, 14)), ("e", (18, 19))):
        yield group("3/" + letter, p(13, *refs))
    yield limited("3/b", p(13, "9/1"))
    yield limited("3/d", p(13, 8))
    # Section 230(1) introduces three Parts. The Part 3 purpose is withheld.
    yield group(4, s(209, 210, 211, "212/2", "212/3", *range(213, 219), 220, 221,
                     "223/1", "223/2", "223/5", "223/9", "223/10", "223/14", 230) +
                part(index, 15, 1) + part(index, 15, 2), s("230/1"))
    yield limited(4, s("230/1"))


def second(index):
    s, p = sections, paragraphs
    # The exceptions to s.181(4) and (5) are internal to inserted text.
    # No whole bound for either subsection follows here.
    yield group(2, s(21, "151/1", "151/9", 154, 158, "164/1", "164/2", "164/3", "164/6", 165, 181, "212/1",
                     "223/3", "223/6", 281, "290/1", "290/2", "290/3/a", "290/3/d", "290/4", "290/5",
                     "290/6", "290/7", "290/8", 291, 294, 298), s("181/4", "181/5"))
    yield group(2, p(4, "6/2/a", "7/a", 13, "18/2/a", "18/2/d", "18/2/e", "18/3", "18/4/a", "18/6/a",
                     "104/2", "104/3/a", "109/a", "110/2/a", "110/3/a", "111/3/a", "111/4/a", "111/4/c",
                     112, 115, "117/1", "125/4", "125/5", "125/6", 137, "138/2/a", "138/2/c", "138/4",
                     "138/5", "139/2"))
    yield group(2, p(5, "5/a", "5/c", 6, "7/b", "10/a/i", "10/b/i", "12/2/a", "14/a", "20/c", "22/a", "23/b",
                     "44/a", "68/c", "74/a", "75/a", "76/a", 96, "99/b", "100/a", "147/a", "147/b/i",
                     "182/a", "184/c") + p(6, 1, "2/2", *range(3, 14)))
    yield limited(2, s(1, "9/1", "9/2", 10, "17/13", 22, 23, 24, "25/1", "25/2", 26, 27, 147,
                       "181/4", "181/5", 295, 296, 300, 301, 302, "55/1", "55/2", "55/3") +
                  schedules(1, 2, 22, 23) + p(4, 1, "18/1", "104/1", "110/1", "111/1", "113/a", "139/1") +
                  p(5, "8/a/i", "8/b/i", 11, "12/1", 21, 67, 72, "175/3/c", 173, "175/1", 180))
    yield group(3, s(279) + part(index, 20, 2))


def third(index):
    s, p = sections, paragraphs
    yield group(2, s("61/2", 63, 64, 67, 70, 71, "94/7", "94/8", "94/9", "94/10", "94/11/b", "94/11/c",
                     "98/4", "98/7", "101/8", "104/1", "104/2/a", "104/2/f", "104/3", "104/4/a", "104/4/d",
                     "144/3/b", "144/6", 148, 149, "150/1", "150/3", "156/1", "156/2", 166, *range(173, 179)) +
                schedules(8, 10) + p(13, 9, 10), s("67/3", "148/6/a", "173/2"))
    yield limited(2, s(62, 66, "68/1", "68/2", "68/3", *(f"94/{n}" for n in range(1, 7)), 95, 96, 97,
                       "98/1", "98/2", "101/1", "101/2", "101/5", "101/6", "103/1", "103/2", "108/1",
                       "108/2", "108/3", "108/4", "150/5") + p(13, 8))
    yield group(3, s(222, "226/2/b", "226/5", 228, 229, "230/1", "230/2", "230/3", "230/4", "230/6") +
                part(index, 15, 3))
    yield limited(3, s("226/1"))
    yield group(4, s("13/8", 15, 20, 78) + p(4, "2/3") +
                p(21, "2/3/a", "2/3/b", "2/3/c", "2/3/e", "2/3/h", 6, "13/c", "13/d", "13/e", "13/f",
                  18, 19, 20, 21, 33, "38/1/a", "38/1/b", "38/2", "43/2/c", "43/2/d", "43/2/e", "43/3"))
    yield limited(4, s(9, 10, "13/1", "13/2", "13/3", "13/4", "13/5", 14, "17/10", 23, 26, "40/1", "40/2",
                       "40/3", "40/4", "40/8", "55/1", 297) + p(4, "2/1", 9) + p(21, 1, 5, 12, "43/1", "43/2/b"))


def fourth(index):
    s, p = sections, paragraphs
    # Sections 35–37 use the separate England and Wales authorities in
    # s.306(2)–(3). Here the express geographical limit matches the maker.
    yield group(2, s(35, 36, 37), s("35/6"), ("england",))
    yield group(2, s(*range(1, 8), *range(9, 15), *range(16, 20), *range(22, 35), 38, 40, 41, 43,
                     *range(45, 55), "55/1", 56, 57, 58, 60, 62, 72, 73, *(f"74/{n}" for n in range(1, 7)),
                     75, 76, 77, 80, "104/2/e", 147, 151, 152, 153, 157, 161, 162, "163/3", "163/4",
                     "163/5", "163/6", 167, *range(181, 201), *range(202, 208), *range(232, 278),
                     280, 282, *range(284, 288), "288/3", 290, 292, 293, 295, 296, 300, 301, 302),
                s("151/7", "190/9"))
    yield group(2, schedules(1, 2, 3, 4, 5, 7, 9, 13, 16, 17, 18, 19, 22, 23) + part(index, 20, 3),
                p(5, 154, "157/b", "157/c", "159/b", 163, 164) + p(13, 10))
    yield group(2, p(21, "2/2", "2/3/d", "2/3/g", "2/3/i", "2/3/j", "2/4", 3, "4/a", "4/c", 7, 11,
                     *range(13, 18), *range(22, 33), *range(34, 43), "43/2/a/i", "43/2/a/ii", "43/2/f"))
    yield limited(2, s("104/4/b", 116, "117/1", "117/2", "117/3", 118, 119, "163/1", "55/2", "150/5", 297) +
                  p(5, 154) + p(21, 1, 5, 12, "43/1"))


def fifth():
    s, p = sections, paragraphs
    # Article 2(2) uses "immediately before". The later remainder of
    # section 172 in (3) supplies a bound without inventing a start day.
    yield group(3, s(66, 67, 68, 69, 74, 82, *range(88, 96), 97, 98, 99, 102, "104/2/b", "104/4/c",
                     "105/1/b", "105/1/c", "105/2/b", "105/2/c", "105/3", 106, *range(108, 115), 148,
                     "156/5", "156/6", 159, "163/2", "163/7", "163/8", "163/9", 164,
                     *range(168, 174), "289/4/b", "289/5"),
                s("90/1/a", "91/1/a", "92/1/a", "95/1/b", "95/6", "106/1/a", "159/4"))
    yield group(3, p(11, 1, "2/1", "2/2", "2/3/a", "2/3/b", "2/3/d", "2/3/e", 3, "4/a", "4/c",
                     5, 6, "7/1", "7/2/b", "8/b", *range(9, 15)), p(11, "3/2/c"))
    yield limited(3, s(81, 85, 86, 87, 103, 107, "289/1"))
    yield group(4, s(95, "96/1/c", 100, 101, 103, "105/2/a", "105/4", "105/5", 107) + schedules(11))
    yield limited(5, s(120, 121, 122, 123) + schedules(12))


def reviewed_groups(item, index):
    if item == ONE:
        yield from first(index)
    elif item == TWO:
        yield from second(index)
    elif item == THREE:
        yield from third(index)
    elif item == FOUR:
        yield from fourth(index)
    elif item == FIVE:
        yield from fifth()
    elif item == SIX:
        yield group(2, sections(116, "117/1", "117/2", "117/3", 127))
        yield limited(2, sections("104/4/b"))
        yield group(3, sections(85, 86))
    elif item == SEVEN:
        yield group(2, sections(124, 125, 126))
        yield group(3, sections(81, 83, 84, 87, 90, 91, 92, 96, "104/2/c", "104/2/d", 105, 106, 115,
                                "117/4", "117/5", 118, 119, 120, 121, 122, 123, 288, 289) + schedules(12))
        yield limited(3, sections("104/4/b"))
    elif item == EIGHT:
        yield group("", sections("226/2/a"))
    elif item == NINE:
        # Section 307(1)(d)–(f) names these four provisions for particular
        # Scottish purposes. The preamble does not evidence consultation.
        # Leave the affected provisions open without assuming a failure.
        yield group("", sections("224/2", "224/3", "225/2", "225/3"))
        yield limited("", sections("224/1", "224/4", "224/5", "225/1"))
    elif item == TEN:
        # The same limitation for section 307(1)(c).
        yield limited("", sections("223/4"))
    elif item == ELEVEN:
        yield group("a", sections(223), sections("223/4"))
        yield group("b", sections(226))
    elif item == TWELVE:
        yield group("", sections(208))
    else:
        raise ValueError(f"Unknown health order {item}")


def check_dates(item, words):
    if item in SIMPLE:
        day, wording = SIMPLE[item]
        require(words["article/2"] == wording and printed_date(wording.replace(" day of ", " ")) == (day,)
                and ORDERS[item][0] <= day, f"Review article 2 at {item}")
        if item == ELEVEN:
            require(words["article/2/a"] == "section 223 (functions of the Authority);"
                    and words["article/2/b"] == "section 226 (accountability and governance).",
                    "Review the No.11 appointment subjects")
            return {"a": day, "b": day}
        return {"": day}
    label = "the 2012 Act" if item in (FOUR, FIVE) else "the Act"
    verb = "are to" if item in (FIVE, SIX, SEVEN) else "shall"
    require(f"“{label}” means the Health and Social Care Act 2012" in words["article/1/2"]
            and words["article/2/1"] == f"Insofar as they are not already in force, the following provisions of "
            f"{label} {verb} come into force in accordance with this Order.", f"Review article 2(1) at {item}")
    dates = {}
    for paragraph, expected in enumerate(DAYS[item], 2):
        text = words[f"article/2/{paragraph}"]
        if expected is None:
            require(item == FIVE and "immediately before the coming into force of section 173" in text,
                    "Review the relative appointment in No.5")
            continue
        if item == FIVE and paragraph == 5:
            require(text.startswith("Insofar as they relate to consultation under section 118 and 119"),
                    "Review tariff consultation limitation")
        head = text.partition(" is the day appointed for the coming into force of")
        require(head[1] and printed_date(head[0]) == (expected,) and
                date.fromisoformat(ORDERS[item][0]) <= date.fromisoformat(expected),
                f"Check appointed day at {item} article 2({paragraph})")
        dates[str(paragraph)] = expected
    return dates


def check_order(capture, item):
    made, expected = ORDERS[item]
    preamble, parents = enabling_sources(capture)
    consultation = CONSULT if item in (ONE, THREE, FOUR) else ""
    expected_intro = PREAMBLE + consultation
    if item in (SIX, EIGHT, NINE, TEN, TWELVE):
        expected_intro = PREAMBLE.replace("sections 304(10) and 306", "section 306")
    if item == ELEVEN:
        expected_intro = (PREAMBLE.replace("for Health", "for Health and Social Care") +
                          CONSULT.replace("section 307", "section 307(1)(g)"))
    if item == TWELVE:
        expected_intro = expected_intro.replace(" for Health makes the following", " makes this")
    require(capture.digest == expected and capture.url == xml_url(item, "made")
            and parents == [ACT] and preamble == expected_intro,
            f"Review the authority for {item}")
    metadata = [n.get("Date") for n in capture.root.iter(META + "Made")]
    printed = [d for n in capture.root.iter(LEG + "MadeDate") for d in printed_date(plain(" ".join(n.itertext())))]
    signed = [n.get("Date") for n in capture.root.iter(LEG + "DateSigned")]
    require(metadata == printed == signed == [made], f"Review making date for {item}")
    words = {k: plain(" ".join(v)) for k, v in source_words(capture, item).items()}
    if item == ONE:
        clause, = capture.root.findall(f".//{LEG}P2[@id='article-2-3']")
        outer, = [node for node in clause.iter(LEG + "ListItem")
                  if plain(" ".join(node.itertext())).startswith("in Schedule 13 ")]
        nested, = outer.iter(LEG + "OrderedList")
        require(nested.get("Type") == "alpha" and len(nested) == 5 and
                [plain(" ".join(t.itertext())) for t in nested][::2] ==
                ["paragraphs 1 to 7,", "paragraphs 11 to 13,", "paragraphs 18 and 19,"],
                "Review Schedule 13 list numbering")
    if item == FOUR:
        require("section 35, other than subsection (6), and sections 36 and 37" in words["article/2/2"]
                and "in relation to England only" in words["article/2/2"], "Review fluoridation extent")
    return check_dates(item, words)


def candidates(item, index, sources):
    """Pinned made-text readings for review. Production separately requires cleared order controls."""
    source = {"url": xml_url(item, "made"), "sha256": ORDERS[item][1]}
    dates = check_order(pinned(sources, source), item)
    available = set(index.paths)
    for limb, included, excluded, territories, quality in reviewed_groups(item, index):
        missing = (set(included) | set(excluded)) - available
        require(not missing and len(set(included)) == len(included), f"Review target at {item}/{limb} {missing}")
        require(all(any(p.startswith(root + "/") for root in included) for p in excluded),
                f"Exception outside scope at {item}/{limb}")
        day = dates[limb.partition("/")[0]]
        clause = f"{item}/article/2" + (f"/{limb}" if limb else "")
        yield Authority(clause, day, tuple(f"{ACT}/{p}" for p in included),
                        tuple(f"{ACT}/{p}" for p in excluded), territories, quality), source


def parent(sources):
    original = sources.document(ACT, "enacted")
    require(original.digest == ACT_PIN, "Review the Health and Social Care Act 2012 as enacted")
    words = source_words(original, ACT)
    require(words["section/306/2"] == (("Sections 35 to 37 come into force on such day as the appropriate "
                                       "authority may by order appoint."),)
            and words["section/306/3/a"] == ("in relation to England, the Secretary of State;",)
            and words["section/306/3/b"] == ("in relation to Wales, the Welsh Ministers.",)
            and words["section/306/4"] == (("The other provisions of this Act come into force on such day as "
                                           "the Secretary of State may by order appoint."),)
            and words["section/307/1"] == (("The Secretary of State must consult the Scottish Ministers before "
                                           "making an order under section 306(4) relating to—"),),
            "Check appointed powers, consultation and territorial split")
    return original


def check_control(order, sources):
    item = order["item"]
    made, sha = ORDERS[item]
    controls = order["order_change_feed"]
    require(order["parent"] == ACT and order["made"] == made and order["enabling_acts"] == [ACT]
            and order["order_xml"] == order["appointment_edition"] == {"url": xml_url(item, "made"), "sha256": sha}
            and controls == feed_for(sources, item) and controls["path"] == f"/changes/affected/{item}/data.feed",
            f"Check order controls, date or subject at {item}")
    rows = [effect_record(t, AS_OF) for *_, t in raw_effects(sources, controls)]
    require(all(r["affected_act"] == item for r in rows), f"Unexpected changes target for {item}")
    later = [r for r in rows if r["type"] != "coming into force" or r["affecting_act"] != item]
    require(later == order["later_order_effects"], f"Order control changed at {item}")
    return rows


def supplemental(owner, orders, index, sources):
    """Use only previously unparsed orders whose original dates and later effects have cleared review."""
    if owner != ACT:
        return ()
    result = {}
    for order in orders:
        item = order["item"]
        controls = order.get("order_change_feed", {})
        if (item not in ORDERS or order.get("status") != "read" or order.get("appointments")
                or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or order.get("later_order_effects") != [] or not controls.get("complete")):
            continue
        check_control(order, sources)
        if not result:
            parent(sources)
        for rule, source in candidates(item, index, sources):
            result[rule] = source
    return tuple(result.items())


def normalized(node):
    return plain(" ".join(node.itertext())).replace("’", "'").replace(" ,", ",").replace(" .", ".").replace(" ;", ";")


def articles(doc):
    return {t.get("id"): normalized(t) for t in doc.root.iter(LEG + "P1") if t.get("id")}


def check_insertions(original, amendment, revised):
    """Reconstruct the transitory insertions from the signed order and verify each revised XML link."""
    before, after = articles(original), articles(revised)
    require(before.keys() == after.keys() == {f"article-{n}" for n in range(1, 15)}
            and {key for key, text in before.items() if after[key] != text} == {"article-10"},
            "The appointments or another article changed")
    words = source_words(amendment, THREE)
    require("the Second Commencement Order" in " ".join(words["article/1/2"])
            and "Commencement No.2 and Transitional, Savings and Transitory Provisions" in " ".join(words["article/1/2"])
            and "In article 10 of the Second Commencement Order" in " ".join(words["article/15"])
            and "Subject to paragraph (2A)" in " ".join(words["article/15/a"]),
            "Review the amending provisions in Order No.3")
    provision, = revised.root.findall(f".//{LEG}P1[@id='article-10']")
    additions = list(provision.iter(LEG + "Addition"))
    require(len(additions) == len(list(revised.root.iter(LEG + "Addition")))
            and {t.get("CommentaryRef") for t in additions} == ARTICLE_TEN.keys(),
            "An insertion is absent or outside article 10")
    for key, (target, limb, _) in ARTICLE_TEN.items():
        note, = [t for t in revised.root.iter(LEG + "Commentary") if t.get("id") == key]
        links = [identifier(t.get("URI")) for t in note.iter() if t.get("URI")]
        require(links == [f"{TWO}/article/10/{target}", THREE, f"{THREE}/article/15/{limb}"]
                and "inserted (22.10.2012)" in normalized(note), "Review amendment source or date")
        if limb == "a":
            expected = "Subject to paragraph (2A)"
        else:
            block, = amendment.root.findall(f".//{LEG}P3[@id='article-15-{limb}']//{LEG}BlockAmendment")
            expected = normalized(block)
        addition = plain(" ".join(normalized(t) for t in additions if t.get("CommentaryRef") == key)).replace(" ,", ",")
        require(addition == expected, f"The applied text differs from article 15({limb})")


def reviewed_changes(owner, orders, index, sources):
    """Clear article 2 of No.2 alone after reconciling all three changes to article 10."""
    if owner != ACT:
        return ()
    selected = [o for o in orders if o["item"] == TWO]
    if not selected:
        return ()
    order, = selected
    if (order.get("status") != "read" or order.get("appointments")
            or order.get("authority_status") != "laterOrderEffectsNeedReview"
            or not order.get("order_change_feed", {}).get("complete")):
        return ()
    rows = check_control(order, sources)
    own = [r for r in rows if r["type"] == "coming into force" and r["affecting_act"] == TWO]
    require(len(rows) == 17 and len(own) == 14 and
            {r["affected_path"] for r in own} == {f"{TWO}/article/{n}" for n in range(1, 15)} and
            all([t["day"] for t in r["stages"]] == ["2012-07-11"] for r in own), "Review No.2 self-commencements")
    changes = order["later_order_effects"]
    require(len(changes) == 3 and {r["id"] for r in changes} == ARTICLE_TEN.keys(), "Review later changes to No.2")
    for row in changes:
        target, limb, kind = ARTICLE_TEN[row["id"]]
        stage, = row["stages"]
        require(row["affected_path"] == f"{TWO}/article/10/{target}" and row["type"] == kind
                and row["affecting_act"] == THREE and row["affecting_path"] == f"{THREE}/article/15/{limb}"
                and stage["day"] == "2012-10-22" and stage["result"] == "recordedWholeByDay"
                and stage["attributes"]["Applied"] == "true", "Review limits of the article 10 amendments")
    parent(sources)
    original = pinned(sources, order["appointment_edition"])
    amendment = sources.document(THREE, "made")
    check_order(amendment, THREE)
    for edition, sha in REVISIONS.items():
        revised = sources.document(TWO, edition)
        require(revised.digest == sha, f"Review revised No.2 edition {edition}")
        check_insertions(original, amendment, revised)
    return tuple(candidates(TWO, index, sources))


def verify_discrepancies(sources, index):
    """Reproduce two editorial differences without inferring the legal status of the affected text."""
    feed = feed_for(sources, ACT)
    require(feed["complete"], "Incomplete effects search for Health and Social Care Act 2012")
    ids = ("key-afc2642d9d55055fa835fef58147f9c9", "key-6a88dc6fa2f2d76b87297ce940c634ca")
    found = {}
    for *_, row in raw_effects(sources, feed):
        key = row.get("EffectId")
        if key not in ids:
            continue
        require(key not in found and row.get("AffectingURI") == f"http://www.legislation.gov.uk/id/{FOUR}"
                and row.get("AffectingProvisions") == "art. 2(2)" and row.get("Type") == "coming into force"
                and row.get("AffectedURI") == f"http://www.legislation.gov.uk/id/{ACT}"
                and [node.get("Date") for node in row.iter(META + "InForce")] == ["2013-04-01"],
                f"Review effect {key}")
        found[key] = [t.get("Ref") for t in row.find(META + "AffectedProvisions").iter() if t.get("Ref")]
    require(found.get(ids[0]) == ["section-288-2-b", "section-288-3", "section-288-4"]
            and "schedule-21-paragraph-2-3-g-i-j" in found.get(ids[1], []), "Check the two editorial referrals")
    order = sources.document(FOUR, "made")
    check_order(order, FOUR)
    passage = " ".join(source_words(order, FOUR)["article/2/2"])
    require(passage.count("288") == 1 and "section 288(3)" in passage
            and "paragraph 2(2), (3)(d), (g), (i) and (j) and (4)" in passage
            and "schedule/21/paragraph/2/3/g/i/j" not in index.paths
            and set(paragraphs(21, "2/3/g", "2/3/i", "2/3/j")) <= set(index.paths),
            "Review original order wording and targets")
    dated = sources.document(ACT, "2026-12-11")
    require(dated.digest == "359fe65f4d648334acbbe68573f1f72f97ffe91fca6f86a40294b3c8839192cc"
            and any(plain(" ".join(t.itertext())).startswith("S. 288(2)(b) (3) (4) in force at 1.4.2013 by S.I. 2013/160")
                    for t in dated.root.iter(LEG + "Commentary")), "Review the publisher's annotation")
    return found


def preflight():
    """Offline checks against made texts only. Never substitutes for production order controls."""
    sources = OfficialSources(CACHE / "official", offline=True)
    index = provisions(parent(sources))
    rules = [r for item in ORDERS for r, _ in candidates(item, index, sources)]
    findings = verify_discrepancies(sources, index)
    print(f"Checked {len(ORDERS)} made orders and {len(rules)} candidate groups. "
          f"Reproduced {len(findings)} editorial referrals. No order controls inferred.")


if __name__ == "__main__":
    preflight()
