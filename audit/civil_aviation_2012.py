"""Civil Aviation Act 2012 s 110. Additional appointments by the two orders."""

from .commencement_catalogue import enabling_sources
from .primary_cohort_events import checked
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned, within
from .recovered_appointments import require, text
from .sources import LEG, META, xml_url

ACT = "ukpga/2012/19"
FIRST = "uksi/2013/589"
SECOND = "uksi/2014/262"
ACT_DIGEST = "55708bf29f74be431eb6513a2d57757ec29086f5faa0a83381761cbe86de6444"
ORDERS = {
    FIRST: ("2013-03-13", "110fff2b70f874ef6752af029871cf941c4c89d0c4015458cd6f671c350443aa",
            "110(1), (4), (5) and (6)"),
    SECOND: ("2014-02-10", "303a01fd0415a2e2f57abbae52ff1f967e4bf8b860667cea7ab0830ff2fb4818",
             "110(1) and (6)(a)"),
}


def parent(sources):
    doc = sources.document(ACT, "enacted")
    require(doc.digest == ACT_DIGEST, "Review enacted Civil Aviation Act")
    gateways = ("13", "30/1", "47", "49", "55", "59/2", "72/6", "76/3", "76/4", "76/5", "78/6", "82/4")
    checked(doc, ACT, {
        "section/110/1": ("Secretary of State may by order appoint", "subject to subsections (2) to (4)"),
        "section/110/2": ("on the day on which this Act is passed",),
        "section/110/2/a": ("paragraphs 1 and 7 of Schedule 10 and section 76(5) so far as",),
        "section/110/4": ("section 3 must fall on or after 1 April 2014", "unless paragraph 3 of Schedule 10",
                          "comes into force on or before the appointed day"),
        "section/110/6/a": ("different days for different purposes",),
        "section/110/6/b": ("transitional, transitory or saving provision",),
        "section/111/1": ("England and Wales, Scotland and Northern Ireland", "subject to subsection (2)"),
        "section/111/2": ("section 76 and Schedules 8 and 9", "same extent"),
        **{f"section/{s}": (f"Schedule {n} (", "has effect.") for n, s in enumerate(gateways, 1)},
    })
    return doc


def first_scopes(capture, index):
    words = checked(capture, FIRST, {
        "article/2/1": ("Part 1 of the 2012 Act (AIRPORTS) comes into force", "subject to paragraphs (2) to (3)"),
        "article/2/2": ("section 76(1)", "only so far as it relates to the repeal", "Part IV of the 1986 Act"),
        "article/2/3": ("only the following provisions of Schedule 9", "section 76(4)", "only to the extent"),
        "article/2/3/a": ("paragraph 2,",),
        "article/2/3/b": ("paragraph 3(2)(b) and (3)(b)",),
        "article/2/3/c": ("paragraphs 5 to 8",),
        "article/2/3/d": ("paragraphs 10 to 13, 14(1), (2)(b) and (3)(b), 15 and 16",),
        "article/2/3/e": ("paragraph 17 so far as it relates to the repeal",),
        "article/3/1": ("During the interim period", "Part IV of the 1986 Act"),
        "article/4/1": ("Despite the commencement of the revocation", "continue to have effect"),
        "article/4/2": ("for the purposes of the 2011 Regulations",),
        "article/5/1": ("In so far as they are not already in force", "provisions of Part 1"),
        "article/5/1/a": ("section 76(1)",),
        "article/5/1/b": ("section 76(4) and Schedule 9",),
        "article/6/1": ("Despite the commencement of the repeal", "continue to have effect"),
        "article/6/2": ("for the purposes of the 2011 Regulations",),
    })
    early, = printed_date(words["article/2/1"])
    late, = printed_date(words["article/5/1"])
    require((early, late) == ("2013-04-06", "2014-04-01")
            and all(printed_date(words[f"article/2/{n}"]) == (early,) for n in (2, 3)),
            "Check the two appointed days")
    sections = index.parts["part/1"]
    require(sections == tuple(f"section/{n}" for n in range(1, 78)), "Check Part 1 membership")
    # Each schedule has its own 'has effect' provision in Part 1. Section
    # 110(2)(a) already started two paragraphs and part of the s 76(5) gateway.
    complete = tuple(p for p in sections if p != "section/76") + ("section/76/2", "section/76/3")
    complete += tuple(f"schedule/{n}" for n in range(1, 9))
    complete += tuple(f"schedule/10/paragraph/{n}" for n in range(2, 19) if n != 7)
    # Section 110(4) permits this early s 3 date because Sch 10 para 3
    # commences under the same article on that day.
    require({"section/3", "schedule/10/paragraph/3"} <= set(complete), "Check s 110(4) precondition")
    yield "2/1", early, complete, "whole"
    yield "2/1", early, ("section/76/5",), "remainder"
    yield "2/2", early, ("section/76/1",), "qualified"
    paras = (2, "3/2/b", "3/3/b", 5, 6, 7, 8, 10, 11, 12, 13, "14/1", "14/2/b", "14/3/b", 15, 16)
    yield "2/3", early, tuple(f"schedule/9/paragraph/{p}" for p in paras), "whole"
    yield "2/3", early, ("section/76/4", "schedule/9/paragraph/17"), "qualified"
    yield "5/1/a", late, ("section/76/1",), "remainder"
    yield "5/1/b", late, ("section/76/4", "schedule/9"), "remainder"


def second_scopes(capture):
    words = checked(capture, SECOND, {"article/2": ("Section 82 (transfer schemes)", "and Schedule 12 (",
                                                    "come into force on 11th March 2014.")})
    day, = printed_date(words["article/2"])
    yield "2", day, ("section/82", "schedule/12"), "whole"


def supplemental(owner, orders, index, sources):
    """Supply additional scopes only for unchanged, reviewed orders."""
    if owner != ACT:
        return ()
    result = {}
    for order in orders:
        item = order["item"]
        feed = order.get("order_change_feed", {})
        if (item not in ORDERS or order.get("status") != "read" or order.get("later_order_effects") != []
                or order.get("authority_status") != "noLaterOrderEffectRecorded"
                or feed.get("path") != f"/changes/affected/{item}/data.feed"
                or not feed.get("complete") or feed.get("unique_entries") != 0):
            continue
        parent(sources)
        made, digest, power = ORDERS[item]
        ref = order["appointment_edition"]
        require(order["parent"] == ACT and order["made"] == made
                and ref == order["order_xml"] == {"url": xml_url(item, "made"), "sha256": digest},
                f"Check source identity for {item}")
        capture = pinned(sources, ref)
        preamble, parents = enabling_sources(capture)
        require(parents == order["enabling_acts"] == [ACT] and preamble ==
                f"The Secretary of State makes the following Order in exercise of the powers conferred by section "
                f"{power} of the Civil Aviation Act 2012.", f"Wrong enabling powers for {item}")
        require(capture.root.find(f".//{META}Made").get("Date") == made and
                {n.get("Date") for n in capture.root.iter(LEG + "DateSigned")} == {made}
                and printed_date(text(capture.root.find(f".//{LEG}MadeDate"))) == (made,), "Check making date")
        checked(capture, item, {"article/1/2": ("“the 2012 Act” means the Civil Aviation Act 2012",)})
        parsed = {stage["clause"] for stage in order["appointments"]}
        scopes = first_scopes(capture, index) if item == FIRST else second_scopes(capture)
        for limb, day, roots, quality in scopes:
            clause = f"article/{limb}"
            if any(within(path, clause) for path in parsed):
                continue
            require(day > made and set(roots) <= set(index.paths), f"Check targets and date of {item}/{clause}")
            # Neither article adds a territorial condition. Section 111(2)
            # leaves inherited extent to the per-provision extent assessment.
            rule = Authority(f"{item}/{clause}", day, tuple(f"{ACT}/{p}" for p in roots), (), None, quality)
            result[rule] = ref
    return tuple(result.items())
