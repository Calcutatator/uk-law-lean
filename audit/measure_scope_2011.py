"""Reviewed historical commencement scopes for the seven Welsh Measures of 2011."""

import argparse
import json
import re
import subprocess
from collections import Counter
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import welsh_orders_2011 as welsh
from .annual_timing_2011 import ROOT, WELSH, read
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import appointment_sources, authority_passages
from .primary_cohort_sources import feed_for
from .primary_lifecycle import HEADER, SourceRule, lean_tagged, read_start, scope_covers
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .provision_versions import lean_list
from .recovered_appointments import provisions, require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources, xml_url

OUTPUT = ROOT / "measure-scope"
ORIGINALS = WELSH / "sources.json"
TIMING = ROOT / "primary-timing/coverage.json"
ORDERS = welsh.OUTPUT / "sources.json"
DATES = welsh.OUTPUT / "coverage.json"
PINS = {
    ORIGINALS: "777b46091418066138cfc518d276a93205ad056528975753dc4b25fa603b99ff",
    TIMING: "5dd6d166c3a35f1e64728c95706ec97553b74805b543b48a9ef8988491c43162",
    ORDERS: "f942ac05742cfd10d648faeba9d47c26258b1f835f6979a62670eb1dd6398386",
    DATES: "007886f4804ca1f1079d096add9ec1d99462516b9123d1ae186f426d457970fa",
}
HOUSING, COUNCILS, FOURTH = "wsi/2011/2475", "wsi/2012/1187", "wsi/2012/969"
CLOCK, TERRITORY = welsh.CLOCK, welsh.TERRITORY
EDUCATION_REVIEW = {"wsi/2012/2656", "wsi/2013/2090"}
CY = {
    HOUSING: "ba0b7e652d27fec68637e0dc12ede9232a9cee0b8b24e0b4801b8dc4b23fcef5",
    COUNCILS: "64870b8cfc7bfed9e176c95835544b69fdca259322150461c9f3643b9234514d",
    TERRITORY: "1c0bee2c7ee9f93a1ab661d512985ea407e2a16f39780a895c4ad16dfdf55d54",
    FOURTH: "f06ed69ed069373fb41a7e59253f02791379cbd3d537a114cfc5e6570a10ddd4",
    "wsi/2012/2656": "ee875c214d46a1d1b89d192b30bd91b6b466bbbbdc623138f330b120f78065db",
    "wsi/2013/2090": "cb73a2ceb8b87e5ea5540840c2e7760586a60741c643f45060b7be41dcd291d2",
    CLOCK: "c06afca2e56b7483e8029ac3c1e05922318c7491c6923e1ef4c2d290578962d7",
}
LIMITED = {"wsi/2011/1586", "wsi/2011/2011", HOUSING, "wsi/2012/2091", *welsh.EDUCATION}
DEPENDENCIES = (*PINS, *map(Path, ("audit/measure_scope_2011.py", "audit/welsh_orders_2011.py",
                                "audit/primary_cohort.py", "audit/primary_lifecycle.py",
                                "audit/provision_assessment.py", "audit/recovered_appointments.py",
                                "audit/remote_gambling_2014.py", "audit/commencement_catalogue.py",
                                "audit/primary_cohort_sources.py", "audit/sources.py",
                                "audit/provision_commencement.py", "audit/provision_versions.py",
                                "UKLaw/Interpretation/ProvisionLifecycle.lean", "UKLaw/Interpretation/ProvisionAssessment.lean")))


def checked(path):
    require(digest(path) == PINS[path], f"Measure scope input changed at {path}")
    return read(path)


def sections(*numbers):
    return tuple(f"section/{n}" for n in numbers)


def span(first, last):
    return sections(*range(first, last + 1))


def paras(schedule, *numbers):
    stem = f"schedule/{schedule}" if schedule else "schedule"
    return tuple(f"{stem}/paragraph/{n}" for n in numbers)


def part(index, number):
    path = f"part/{number}"
    return (path, *index.parts[path])


def chapters(index, number, *units):
    result = []
    for unit in units:
        chapter = f"part/{number}/chapter/{unit}"
        result.extend((chapter, *index.chapters[chapter]))
    return tuple(result)


def authority(owner, index, clause, day, roots, excluded=(), territories=None, quality="whole"):
    require(roots and len(set(roots)) == len(roots)
            and all(not p or p in index.paths for p in (*roots, *excluded)), f"Invalid subjects at {clause}")
    require(quality in {"whole", "remainder", "qualified"}, f"Wrong quality at {clause}")
    return Authority(clause, day, tuple(f"{owner}/{p}" if p else owner for p in roots),
                     tuple(f"{owner}/{p}" for p in excluded), territories, quality)


def direct(owner, row, original, dated, index, sources):
    """Only unconditional limbs. A rule about particular powers cannot start a whole section."""
    if not owner.startswith("mwa/"):
        return ()
    receipt = checked(ORIGINALS)["measures"][owner]
    timing = checked(TIMING)["acts"][owner]
    require(all(json.loads(json.dumps(row[key])) == timing[key] for key in
                ("act", "maker", "event", "day", "passed", "authority_text", "welsh_authority_text", "readings")),
            f"Different bilingual timing at {owner}")
    require(index == provisions(original), f"Wrong provision index at {owner}")
    for name, doc in (("original", original), ("dated", dated)):
        require(doc and {"url": doc.url, "sha256": doc.digest} == receipt[name], f"Wrong {name} at {owner}")
    english = authority_passages(original, owner)[0]
    cymraeg = authority_passages(pinned(sources, receipt["original_cy"]), owner)[0]
    dated_en = authority_passages(dated, owner)[0]
    dated_cy = authority_passages(pinned(sources, receipt["dated_cy"]), owner)[0]
    days = {}
    for entry in timing["readings"]:
        head = entry["clause"]
        require(english[head] == timing["authority_text"][head]
                and cymraeg[head] == timing["welsh_authority_text"][head], "Timing wording changed")
        for path in (p for p in english if p == head or p.startswith(head + "/")):
            require(cymraeg[path] and english[path], f"Missing list member at {owner}/{path}")
            if owner == "mwa/2011/3":
                require(not dated_en.get(path) and not dated_cy.get(path), "Check the repealed Measure")
            else:
                require(dated_en.get(path) == english[path] and dated_cy.get(path) == cymraeg[path],
                        f"Reassess the changed clause at {owner}/{path}")
        if entry["outcome"][:2] == ["dated", "commencement"]:
            days[head] = entry["outcome"][2]
    rules = []

    def add(number, roots, excepted=()):
        path = f"section/{number}"
        head = path if path in days else path.rpartition("/")[0]
        require(path in english and path in cymraeg, f"Missing bilingual limb at {path}")
        rule = authority(owner, index, f"{owner}/{path}", days[head], roots, excepted)
        rules.append(SourceRule(rule, "bilingualMeasureAsEnacted", original.url))

    match owner:
        case "mwa/2011/1":
            require("section/156" in index.parts["part/11"], "Review the final Part")
            add("156/1/a", part(index, 1))
            add("156/1/b", part(index, 11))
        case "mwa/2011/2":
            add("11", ("",))
        case "mwa/2011/3":
            require("only for the purpose" in english["section/9/2/a"] and
                    "ond dim ond at ddiben" in cymraeg["section/9/2/a"], "Review prescribing powers")
            add("9/2/b", sections(6, 7, 8))
            add("9/2/c", sections(9))
        case "mwa/2011/4":
            require("section/178" in index.parts["part/10"] and "ac eithrio adran 176" in cymraeg["section/178/1/b"],
                    "Review local government exceptions")
            add("178/1/a", sections(58, 77, 79, 80, 159))
            add("178/1/b", tuple(p for p in index.parts["part/10"] if p != "section/176"))
            add("178/1/c", ("schedule/4/part/E",))
            add("178/2/a", part(index, 3) + part(index, 4))
            add("178/2/b", sections(55, 76))
            add("178/2/c", chapters(index, 7, *range(2, 10)))
            add("178/2/d", ("schedule/4/part/B", "schedule/4/part/C"))
        case "mwa/2011/5":
            require("section/90" in index.parts["part/3"], "Review housing Part 3")
            add("90/1", part(index, 3))
        case "mwa/2011/6":
            add("16/1", sections(1))
            add("16/2", ("",), sections(1))
        case "mwa/2011/7":
            add("33/1", span(26, 34))
        case _:
            raise ValueError(f"Unreviewed Measure {owner}")
    return tuple(rules)


def housing_lists(document):
    """CLML reuses article/a, etc. Both lists are sibling blocks following their own article."""
    groups = {2: [], 3: []}
    header = None
    body, = document.root.iter(LEG + "Body")
    unit = None
    for block in body.iter():
        if block.tag == LEG + "P1":
            header = int(block.findtext(LEG + "Pnumber"))
            unit = None
        elif block.tag == LEG + "Pblock":
            title = block.findtext(LEG + "Title")
            chapter = re.match(r"(?:Chapter|Pennod) (\d+)", title)
            require(chapter or "Schedule" in title or "Atodlen" in title, "Unknown Housing heading")
            unit = int(chapter[1]) if chapter else 0
        elif block.tag == LEG + "P3":
            require(unit is not None, "Missing Housing list heading")
            content = " ".join(" ".join(block.find(LEG + "P3para").itertext()).split())
            groups[header].append((unit, tuple(re.findall(r"\d+", content))))
    require([len(groups[n]) for n in (2, 3)] == [22, 11], "Wrong Housing list structure")
    return groups


def bilingual(item, doc, sources, made):
    if item not in CY:
        return
    cy = sources.document(item, "made/welsh")
    require(cy.digest == CY[item] and cy.root.get("{http://www.w3.org/XML/1998/namespace}lang") == "cy"
            and [m.get("Date") for m in cy.root.iter(META + "Made")] == [made], f"Wrong Welsh order at {item}")
    # Some Welsh orders use /section rather than /article in the CLML.
    wording = {p.replace("section/", "article/", 1): " ".join(v) for p, v in source_words(cy, item).items()}
    if item == HOUSING:
        require(housing_lists(doc) == housing_lists(cy) and "18 Hydref 2011" in wording["article/1/2"]
                and "2 Rhagfyr 2011" in wording["article/1/2"], "Housing lists or dates differ")
    elif item == COUNCILS:
        require("30 Ebrill 2012" in wording["article/2/1"] and "nad ydynt eisoes" in wording["article/2/2"]
                and "1 Ebrill 1 2012" in wording["article/3/3"], "Review saving and date fragment")
    elif item == TERRITORY:
        require("Alban a Gogledd Iwerddon" in wording["article/2"] and "Rhan 5" in wording["article/3/c"],
                "Review territorial and Part 5 scope")
    elif item == CLOCK:
        require("16:00 ar 25 Mawrth 2015" in wording["article/2"], "Different clock")
    elif item == FOURTH:
        require("eithrio adran 69" in wording["article/2/i/iii"] and "ac eithrio" in wording["article/2/d"],
                "Check exceptions")
    else:
        require(item in EDUCATION_REVIEW and "adran 32" in enabling_sources(cy)[0]
                and "gymwys o ran Cymru" in wording["article/1/2"], "Check Education power")


def language_rules(item, index, put):
    s = sections
    if item == "wsi/2011/1586":
        put("2/a", paras(1, 3, 7, 8, 13, 21))
        put("2/a", s("2/2", "2/3"), "qualified")
        put("2/b", s(138))
        put("2/c", s(139))
        put("2/d", paras(12, 1, 2, 6))
        put("2/d", s(146), "qualified")
    elif item == "wsi/2012/46":
        put("2/a", s("23/4"))
        put("2/b", paras(4, 1, 5, 10, 11))
        put("2/b", s("23/1"), "qualified")
    elif item == "wsi/2012/223":
        put("2/a", s(148))
        put("2/b", s(149))
    elif item == FOURTH:
        put("2/a", s(2, 23, 138, 139, 146), "remainder")
        put("2/b", ("schedule/1", "schedule/4", "schedule/12"), "remainder")
        put("2/c", s(3, 5, 6))
        # Reserve the entire subsection wherever only one of its purposes is excluded.
        put("2/d", s(7), excepted=s("7/2", "7/6", "7/3/b", "7/4", "7/8", "7/10"))
        put("2/e", ("schedule/2",), excepted=paras(2, "8/2/a"))
        put("2/f", span(8, 10) + span(12, 15))
        put("2/g", s(16), excepted=s("16/2/a", "16/2/b"))
        put("2/h", span(17, 19))
        put("2/i/i", chapters(index, 4, 2, 3, 4, 5))
        put("2/i/ii", chapters(index, 4, 8))
        # Section addresses do not inherit their chapter prefix in CLML.
        put("2/i/iii", tuple(p for p in index.chapters["part/4/chapter/9"] if p != "section/69"))
        put("2/j", tuple(f"schedule/{n}" for n in range(5, 10)))
        put("2/k", part(index, 6))
        put("2/l", paras(11, 9, 18))
        put("2/l", s("120/4"), "qualified")
        put("2/m", span(134, 137))
        put("2/n", s(140), excepted=s("140/1/c", "140/1/d", "140/1/e"))
        put("2/o", s(141), "qualified")
        put("2/p", s(142, 143, "144/3/b", 147))
    elif item == "wsi/2012/1096":
        put("2/a", s(22), excepted=s("22/2/b", "22/2/c", "22/2/d", "22/9"))
        put("2/b", s(24))
        put("2/c", s(44))
    elif item == "wsi/2012/1423":
        put("2/a", s(4, 11))
        put("2/b", s("144/1"), "qualified")
        put("2/c", s("144/3/a"), "qualified")
    elif item == "wsi/2013/3140":
        for letter, n in zip("abcdefghij", ("120/2", "120/3", "120/4", 123, 124, 125, 127, 128, 131, 133), strict=True):
            put(f"2/{letter}", s(n), "remainder" if letter == "c" else "whole")
        put("2/k", ("schedule/11",), "remainder")
    elif item == CLOCK:
        put("2", s(108), "qualified")
    elif item == "wsi/2015/1217":
        put("2", part(index, 7), "remainder")
    elif item == TERRITORY:
        sn = ("scotland", "northernIreland")
        put("2/a", s("144/3/a"), "remainder", territory=sn)
        put("2/b", s("145/2"), "remainder", territory=sn)
        put("3/a", part(index, 2), "remainder", slot=1)
        put("3/b", part(index, 4), "remainder", slot=1)
        # Part 5 includes s 108, already appointed at 16:00 by Order 985.
        # Do not let a general reference supply a new day for that section.
        require("section/108" in index.parts["part/5"], "Check earlier instant")
        put("3/c", tuple(p for p in index.parts["part/5"] if p != "section/108"), slot=1)
        put("3/d", part(index, 8), "remainder", slot=1)
        put("3/e", s("144/1", "144/2", "144/3/a"), "remainder", slot=1)
        put("3/f", ("schedule/2",), "remainder", slot=1)
        put("3/g", ("schedule/3",), slot=1)
        put("3/h", ("schedule/10",), slot=1)
    else:
        raise ValueError(f"Unknown Welsh language order {item}")


def local_rules(item, put):
    s = sections
    if item == "wsi/2011/2011":
        put("2/a", span(1, 3))
        for letter, n in (("b", 141), ("e", 144), ("g", 146), ("q", 158), ("r", 161)):
            put("2/" + letter, s(n))
        for letter, n in zip("cdfhijklmop", (142, 143, 145, 148, 149, 150, 151, 152, 154, 156, 157), strict=True):
            put("2/" + letter, s(n), "qualified")
        put("2/n", s("155/2", "155/3", "155/4"), "qualified")
        put("2/s", span(162, 171))
        put("2/t", ("schedule/2",))
    elif item == COUNCILS:
        for i, roots in enumerate((span(5, 7), span(8, 22), span(23, 33), s(56, 57), s(61), s(62),
                                   span(63, 65), span(66, 75), s(78), span(81, 87), span(88, 99),
                                   s(147), s(153), s("155/1"), s(160), s("176/1"), ("schedule/3",))):
            put(f"2/1/{chr(97+i)}", roots)
        # The second list lacks its own operative date. Both explanatory
        # notes link the article to 30 April. Keep that proposed date qualified.
        for i, roots in enumerate((s(142, 143), s(145), s(148), s(149), s(150), s(151), s(152), s(154),
                                   s("155/2", "155/3", "155/4"), s(156), s(157), s("176/2"), ("schedule/4",))):
            put(f"2/2/{chr(97+i)}", roots, "qualified")
    elif item == "wsi/2014/453":
        put("2/a", s(4))
        put("2/b", s("155/5"))
    else:
        raise ValueError(f"Unknown Local Government order {item}")


def housing_rules(index, put):
    # The repeated CLML IDs /article/a, /article/b etc do not prove which
    # commencement date applies. Bind to the two distinct parent articles.
    require(index.chapters["part/2/chapter/2"] == sections(41)
            and index.chapters["part/2/chapter/3"] == span(42, 49), "Check Housing chapter ranges")
    limited = sections(35, 36, 52, 57, 64, 72, 76)
    put("2", limited + sections(88), "qualified")
    put("2", sections(37, 39, 40, 41) + span(43, 51) + span(53, 56) + span(58, 63)
        + span(65, 71) + span(73, 75) + span(77, 87) + paras(None, 1, 2, 3, *range(9, 21)))
    put("3", sections(38, 42) + paras(None, *range(4, 9)), slot=1)
    put("3", limited, "remainder", slot=1)
    put("3", sections(88), "qualified", slot=1)


def validated(order, owner, sources, record, capture):
    item = order["item"]
    receipt = capture["original"]
    require(order["status"] == "read" and order["parent"] == record["owner"] == owner
            and order["authority_status"] == "noLaterOrderEffectRecorded"
            and not order["later_order_effects"] and order["made"] == record["made"]
            and order["order_xml"] == order["appointment_edition"] == order["original"] == receipt
            and order["order_change_feed"] == capture["changes"] == feed_for(sources, item),
            f"Appointment not accepted as made at {item}")
    control = changes(sources, capture["changes"], item)
    if item == FOURTH:
        require(len(control) == 2 and all(r["type"] == "coming into force" and r["affecting_act"] == item
                and [t["day"] for t in r["stages"]] == [record["made"]] for r in control),
                "Check the two self-commencement effects")
    else:
        require(not control, f"Later effects at {item}")
    doc = pinned(sources, receipt)
    preamble, acts = enabling_sources(doc)
    words = source_words(doc, item)
    days, _ = welsh.appointments(item, words)
    require(acts == [owner] and preamble == record["power"] and "Welsh Ministers" in preamble
            and doc.url == xml_url(item, "made") and days == record["days"] and record["made"] <= days[0]
            and [e.get("Date") for e in doc.root.iter(META + "Made")] == [record["made"]],
            f"Different appointment evidence at {item}")
    limited = any("applies in relation to Wales" in v for p, line in words.items()
                  if p.startswith("article/1") for v in line)
    require(limited == (item in LIMITED), f"Check order application at {item}")
    bilingual(item, doc, sources, record["made"])
    return words, days


def order_rules(owner, item, index, words, days):
    area = ("wales",) if item in LIMITED else None
    rules = []

    def put(article, roots, quality="whole", *, slot=0, territory=None, excepted=()):
        clause = f"article/{article}"
        require(clause in words, f"Missing operative text at {item}/{clause}")
        rules.append(authority(owner, index, f"{item}/{clause}", days[slot], roots, excepted,
                               territory or area, quality))

    if owner == "mwa/2011/1":
        language_rules(item, index, put)
    elif item == "wsi/2013/2727":
        # Property classes split across two dates with express exceptions on both.
        for slot in (0, 1):
            for letter, roots in (("a", sections("1/1", "1/2", "1/3")), ("b", sections("1/4")),
                                  ("c", sections("1/5"))):
                put(f"2/1/{letter}", roots, "qualified", slot=slot)
    elif owner == "mwa/2011/4":
        local_rules(item, put)
    elif item == HOUSING:
        housing_rules(index, put)
    elif item == "wsi/2012/2091":
        put("2", part(index, 1))
    elif item in welsh.EDUCATION:
        put("2", sections(*welsh.EDUCATION[item][1]), "qualified" if item in EDUCATION_REVIEW else "whole")
    else:
        raise ValueError(f"Unsupported order {item}")
    return rules


def supplemental(owner, orders, index, sources):
    """Replace generic readings for these Measures. Exclude qualified rules from day-level findings."""
    if not owner.startswith("mwa/"):
        return
    receipts = checked(ORDERS)
    review = checked(DATES)["orders"]
    for order in orders:
        item = order["item"]
        require(item in review, f"Unreviewed Measure order {item}")
        words, days = validated(order, owner, sources, review[item], receipts[item])
        for rule in order_rules(owner, item, index, words, days):
            yield rule, receipts[item]["original"]


def outcome(rules, path, territory):
    def days(quality):
        return tuple(sorted({r.day for r in rules if r.quality == quality and scope_covers(r, path, territory)}))
    return read_start("insidePublishedExtent", days("whole"), days("remainder"))


def queries(owner, index):
    # Test every numbered section against the Wales scope, then exercise
    # individual exclusions, split territories and cross-date lists.
    for path in index.paths:
        if re.fullmatch(r"section/[0-9]+", path):
            yield path, "wales"
    extra = {
        "mwa/2011/1": {
            "wales": sections("7/2", "7/3/a", "7/3/b", "16/2/b", "16/2/c", "22/2/a", "22/2/b",
                              "22/9", "140/1/b", "140/1/c", "144/3/a", "145/2") + paras(2, "8/2/a", "8/2/b"),
            "england": sections(138, "144/3/a", "145/2"),
            "scotland": sections("144/3/a", "145/2"),
            "northernIreland": sections("144/3/a", "145/2"),
        },
        "mwa/2011/3": {"wales": sections("1/1", "1/4", "3/1")},
        "mwa/2011/4": {"wales": sections("155/1", "155/2", "155/5", "176/1", "176/2")
                          + tuple(f"schedule/4/part/{k}" for k in "ABCDEF"), "england": sections(1, 142)},
        "mwa/2011/5": {"wales": paras(None, 1, 4, 8, 9, 20), "england": sections(1, 35, 38, 89)},
        "mwa/2011/7": {"england": sections(1, 10, 16, 22)},
    }
    for area, paths in extra.get(owner, {}).items():
        for path in paths:
            require(path in index.paths, "Invalid scope query")
            yield path, area


def analyse():
    refs = checked(ORDERS)
    times = checked(TIMING)["acts"]
    dates = checked(DATES)["orders"]
    sources = OfficialSources(CACHE / "official", offline=True)
    records, check_data = {}, {}
    counts, sections_by_result = Counter(), Counter()
    for owner, entry in checked(ORIGINALS)["measures"].items():
        original, dated = (pinned(sources, entry[k]) for k in ("original", "dated"))
        index = provisions(original)
        originals = {k: refs[k]["original"] for k, r in dates.items() if r["owner"] == owner}
        feeds = {k: refs[k]["changes"] for k in originals}
        orders = appointment_sources(owner, original, originals, originals, feeds, sources, index, {})
        enacted = [r.authority for r in direct(owner, times[owner], original, dated, index, sources)]
        appointments = [a for a, _ in supplemental(owner, orders, index, sources)]
        require({a.clause.split("/article/")[0] for a in appointments} == originals.keys(), "Dropped instrument")
        rules = enacted + appointments
        cases = []
        for leaf, area in queries(owner, index):
            path = f"{owner}/{leaf}"
            verdict = outcome(rules, path, area)
            require(verdict[0] in {"wholeStarted", "fullyStartedBy", "noWholeAuthorityLocated"},
                    f"Disputed or future scope at {path}/{area}")
            cases.append((path, area, verdict))
            if area == "wales" and re.fullmatch(r"section/[0-9]+", leaf):
                sections_by_result[verdict[0]] += 1
        check_data[owner] = rules, cases
        counts.update({"direct": len(enacted), "orders": len(orders), "appointments": len(appointments),
                       "checks": len(cases)})
        counts.update(a.quality for a in appointments)
        records[owner] = {"direct": [asdict(r) for r in enacted], "appointments": [asdict(r) for r in appointments],
                          "conditional_scope_checks": cases}
    require(len(records) == 7 and counts["orders"] == 19, "Review Welsh roster")
    return {"as_of": str(welsh.AS_OF), "counts": dict(counts), "in_force_denominator": None,
            "if_inside_extent_wales_sections": dict(sections_by_result), "measures": records,
            "welsh_order_editions": sorted(CY), "source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(path): digest(path) for path in DEPENDENCIES}}, check_data


def proof(work, check_data):
    labels = set()
    for rules, cases in check_data.values():
        for r in rules:
            for path in (*r.included, *r.excluded):
                labels.update(path.split("/"))
        for path, _, _ in cases:
            labels.update(path.split("/"))
    ids = {v: i for i, v in enumerate(sorted(labels))}
    json_file(work / "segments.json", ids)

    def encode(path):
        return str([ids[v] for v in path.split("/")])

    def paths(addresses):
        return "[" + ", ".join(map(encode, addresses)) + "]"

    lines = [*HEADER, """-- Tests assume the address is inside the stated territory's extent.
-- Extent, changes, savings and actual application are separate enquiries.
private def evaluate (rows : List (IndexedScope × PlainDate)) (path : List Nat)
    (area : Territory) : StartReading :=
  let matching := rows.filter fun (scope, _) => scope.covers path area
  let days := fun kind => (matching.filter fun (scope, _) => scope.quality == kind).map Prod.snd
  readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent (days .whole) (days .remainder)
"""]
    for i, (owner, (rules, cases)) in enumerate(check_data.items()):
        lines += [f"-- {owner}", f"private def rules{i} : List (IndexedScope × PlainDate) := ["]
        for rule in rules:
            territory = f"(some {lean_list(rule.territories)})" if rule.territories else "none"
            lines.append(f"  -- {rule.clause}")
            lines.append(f"  (⟨{paths(rule.included)}, {paths(rule.excluded)}, {territory}, .{rule.quality}⟩, "
                         f"{day_term(rule.day)}),")
        lines += ["]", ""]
        for j in range(0, len(cases), 16):
            lines.append(f"private def cases{i}_{j} : List (List Nat × Territory × StartReading) := [")
            for path, area, verdict in cases[j:j+16]:
                lines.append(f"  ({encode(path)}, .{area}, {lean_tagged(verdict)}),")
            lines += ["]", (f"example : cases{i}_{j}.all (fun (p, t, v) => evaluate rules{i} p t == v) = true "
                      ":= by decide +kernel"), ""]
    path = work / "Checked.lean"
    path.write_text("\n".join(lines))
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)


def report(record):
    c = record["counts"]
    wales = record["if_inside_extent_wales_sections"]
    return f"""# Commencement scopes for the seven Welsh Assembly Measures of 2011

The [scope ledger](coverage.json) records {c['direct']} direct rules and {c['appointments']} groups of provisions
from {c['orders']} orders. Of those appointed groups, {c['whole']} specify a whole start for the stated scope,
{c['remainder']} give a day by which the remainder had started, and {c['qualified']} stay outside day-level findings.
A group can name several sections. Exclusions prevent a finding for both the excepted provision and its parent.

[Lean](Checked.lean) checks {c['checks']} queries against the encoded rules, using the [address dictionary](segments.json).
The checks include all {sum(wales.values())} numbered sections with Wales as the query territory. Conditional on the
section extending there, {wales['wholeStarted']} have a whole day, {wales['fullyStartedBy']} have only a completion
bound and {wales['noWholeAuthorityLocated']} lack a whole-day answer. The other queries exercise exceptions and territories.
These tests leave extent, repeal, savings, individual application and present force to separate enquiries.

## How the evidence was read

The [primary timing review](../primary-timing/coverage.json) supplies dates tied to approval in Council. The reader
checks the English and Welsh commencement clauses and listed limbs against their originals and dated editions.
It uses the original clauses for the domestic fire safety Measure, whose two dated texts omit them. Provision
addresses in this ledger follow the English edition. The [paired address review](../welsh-addresses/coverage.json)
retains differences between the two languages, including the learner transport end-date discrepancy.

For each [order](../welsh-orders/coverage.json), the reader checks the English made edition, authority, date and
changes feed. It also checks the Welsh made editions of seven orders for the specific issues below. It does
not certify translation equivalence. The assignment of the legal text to provision addresses is a reviewed
input to the proofs. Generic order readings are excluded from this calculation.

## Limits on the findings

- [Welsh Language Measure](https://www.legislation.gov.uk/mwa/2011/1/section/155/enacted).
  Section 155(3) preserves the extent of the 1993 provisions repealed.
  [Order 1413](https://www.legislation.gov.uk/wsi/2015/1413/made) appoints the remaining parts of sections
  144(3)(a) and 145(2) for Scotland and Northern Ireland on 6 July 2015. Article 3(e) includes section 144(3)(a)
  in the next day's remaining appointments and omits section 145(2). The rule for Part 5 excludes section 108.
  [Order 985](https://www.legislation.gov.uk/wsi/2015/985/article/2/made) already specifies 16:00 on 25 March 2015.
  [Order 969](https://www.legislation.gov.uk/wsi/2012/969/made) has two recorded effects about its own commencement.
  Its appointment list excludes section 69, among other exceptions. A partly excluded definition or purpose
  leaves the relevant parent open until a later sufficient rule is found.
- [Domestic fire safety](https://www.legislation.gov.uk/wsi/2013/2727/article/2/made).
  The 2014 and 2016 dates depend on the class of building and five exclusions. Neither establishes a whole
  day. The original power to prescribe particular matters in sections 1 and 3 cannot commence those sections
  in full.
- [Local government](https://www.legislation.gov.uk/wsi/2012/1187/article/2/made).
  The first list names 30 April 2012. The second list starts with a remaining-purposes qualification and
  gives no independent date in either language. Both explanatory notes support the same day. The model
  reserves the second list. Article 3 preserves certain earlier claims. Its [English text](https://www.legislation.gov.uk/wsi/2012/1187/article/3/made)
  reads “1 April 2012” and the [Welsh CLML](https://www.legislation.gov.uk/wsi/2012/1187/article/3/made/welsh)
  reads “1 Ebrill 1 2012”. This is a publication discrepancy. The model draws no conclusion on the saving.
  The original section 178 limits each early start of section 176(2) to specific Schedule 4 Parts.
- [Housing](https://www.legislation.gov.uk/wsi/2011/2475/made).
  The two lists reuse XML identifiers. Document order, chapter numbers and the two languages distinguish
  articles 2 and 3. Consultation and other limited starts do not supply whole days. The two appointments of
  section 88 each concern only the specified Schedule paragraphs. These orders apply in relation to Wales.
- [Education](https://www.legislation.gov.uk/mwa/2011/7/section/33/enacted).
  Both languages of [Order 2656](https://www.legislation.gov.uk/wsi/2012/2656/made) and
  [Order 2090](https://www.legislation.gov.uk/wsi/2013/2090/made) cite the general section 32 power.
  Section 33 addresses commencement. The model records their dates as qualified without ruling on validity.
  [Order 1066](https://www.legislation.gov.uk/wsi/2014/1066/made) cites section 33 and names sections 10–15
  and 17–21 in relation to Wales. No reviewed order includes section 16.

With the captured XML cache, run `python -m audit.measure_scope_2011 --expect` to recheck the inputs,
regenerate all four files, run the Lean kernel and compare the bundle byte for byte.
"""


def run(output=OUTPUT, expect=False):
    data, checks = analyse()
    with TemporaryDirectory() as temp:
        work = Path(temp)
        proof(work, checks)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        files = ("Checked.lean", "segments.json", "README.md")
        data["artifact_hashes"] = {name: digest(work / name) for name in files}
        json_file(work / "coverage.json", data)
        names = (*files, "coverage.json")
        if expect:
            for name in names:
                require((OUTPUT / name).read_bytes() == (work / name).read_bytes(), f"Scope differs at {name}")
        if not expect or output != OUTPUT:
            output.mkdir(exist_ok=True, parents=True)
            for name in names:
                (output / name).write_bytes((work / name).read_bytes())
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
