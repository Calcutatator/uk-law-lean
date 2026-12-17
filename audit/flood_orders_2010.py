"""Section 49 appointments of the Flood and Water Management Act 2010."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from datetime import date, datetime, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import originals_2010 as originals
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import appointment_sources
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier, xml_url

OUTPUT = originals.ROOT / "flood-orders"
ACT = "ukpga/2010/29"
AMENDED = "uksi/2011/694"
AMENDING = "wsi/2013/755"
CAPTURE_SHA = "990b97d618a6dc42f5e4c0831b53989d9be29cf2378d58dbb3577f4c01c3fdfe"
DEPENDENCIES = set(originals.DEPENDENCIES) | set(map(Path, (
    "audit/flood_orders_2010.py", "audit/primary_cohort.py", "audit/primary_scope.py",
    "audit/commencement_catalogue.py", "audit/provision_assessment.py", "audit/remote_gambling_2014.py",
    "UKLaw/Legislation/FloodOrders2010.lean", "UKLaw/Core.lean",
)))
# Stage, source, operative date clause, section 49(3) powers used by that order.
LAYOUT = {
    "firstPowers": ("uksi/2010/2169", "3/1", "abcdehij"),
    "october": ("uksi/2010/2169", "4", "abcdehij"),
    "controls": ("uksi/2011/95", "2", "hi"),
    "committees": ("uksi/2011/694", "3", "abcfghi"),
    "investigations": ("uksi/2011/694", "4/1", "abcfghi"),
    "welshSanctions": ("uksi/2011/694", "4/2", "abcfghi"),
    "englishCoast": ("uksi/2011/1770", "3", "h"),
    "reservoirPowers": ("uksi/2011/2204", "3/1", "adehi"),
    "welshCoast": ("uksi/2011/2204", "3/2", "adehi"),
    "strategies": ("uksi/2011/2204", "4", "adehi"),
    "incidental": ("uksi/2011/2856", "3", "hi"),
    "drainage": ("uksi/2012/879", "3", "hi"),
    "features": ("uksi/2012/2000", "2", "hi"),
    "agreements": ("wsi/2012/2048", "2/1", "e"),
    "englishReservoirs": ("uksi/2013/1590", "3", "h"),
    "charges": ("wsi/2014/3155", "2", "e"),
    "welshReservoirs": ("wsi/2016/79", "2", "i"),
    "sustainablePowers": ("wsi/2018/557", "2", "i"),
    "sustainableRest": ("wsi/2018/557", "3", "i"),
    "administration": ("uksi/2024/35", "2", "a"),
    "administrationLast": ("uksi/2024/363", "2", "a"),
}
ITEMS = sorted({row[0] for row in LAYOUT.values()})
TERRITORIES = {"E": ["england"], "W": ["wales"], "S": ["scotland"],
               "EW": ["england", "wales"], "EWS": ["england", "wales", "scotland"]}
WHOLE, REST, LIMIT = "whole", "remainder", "qualified"
LATE = {2, 4, 7, 10, 12, 22, 25, 27, 33}
APPLICABLE = {12, 15, 16, 17, 18, 19}
WELSH = ("Ionawr", "Chwefror", "Mawrth", "Ebrill", "Mai", "Mehefin", "Gorffennaf",
         "Awst", "Medi", "Hydref", "Tachwedd", "Rhagfyr")


def sections(*nums):
    return [f"section/{n}" for n in nums]


def paras(number, *nums):
    return [f"schedule/{number}/paragraph/{n}" for n in nums]


def scope(stage):
    """The reviewed original addresses. Keep subjects distinct from feed groupings."""
    rows = []
    _, base, _ = LAYOUT[stage]

    def add(limb, roots, quality=WHOLE, area="EW", targets=None):
        at = limb[1:] if limb.startswith("/") else "/".join(filter(None, (base, limb)))
        rows.append((at, roots, quality, area, targets))

    if stage == "firstPowers":
        for path, number in zip(("3/1", "3/2/a", "3/2/b", "3/2/c", "3/2/d", "3/3"), (4, 1, 2, 3, 6, 36), strict=True):
            add("/" + path, sections(number), LIMIT)
    elif stage == "october":
        add("", sections(1, 2, 3, 4, 6, 36), REST)
        add("", sections(5, 13, "16/3", 20, "22/2", 24, 26, 28, 29, 40, 41, 47))
        add("", sections(7, 9, "16/1"), WHOLE, "E")
        add("", sections(8, 10, "16/2"), WHOLE, "W")
        add("", sections("17/2", "17/3"), LIMIT, targets=["s. 17(2)(3)"])
        add("", sections("22/1/b", "22/1/c", 31, 34, 35, 42, 43, 45), LIMIT)
        # 46(1) is expressly Scottish. Subsections (2)–(5) follow the provisions amended.
        add("", sections("46/1"), WHOLE, "S", ["s. 46"])
        add("", sections("46/2", "46/3", "46/4", "46/5"), LIMIT, "EWS", [])
        add("", paras(2, 25, 28))
        add("", [*paras(2, 54), *paras(5, 3, 5, 6)], LIMIT)
    elif stage == "controls":
        for limb, n in zip("abc", (15, 38, 39), strict=True):
            add(limb, sections(n), LIMIT)
    elif stage == "committees":
        add("a", sections("17/1", "17/4"), targets=["s. 17(1)(4)"])
        add("a", sections("17/2", "17/3"), REST, targets=["s. 17(2)(3)"])
        add("b", sections("22/1/a"))
        add("b", sections("22/1/b", "22/1/c"), REST, targets=["s. 22(1)(b)(c)"])
        add("c", sections(23))
        add("d", sections(25))
        add("e", sections(31), LIMIT)
        add("f", sections(34), LIMIT)
        add("g", paras(2, 40, 41, 43, 44, 48))
        add("h", paras(2, 50))
        add("i", paras(2, 51, 52, 53))
        add("j", paras(5, 1, 2, 4, 7))
    elif stage == "investigations":
        for limb, n in zip("abcdef", (14, 19, 21, 30, 31, 37), strict=True):
            add(limb, sections(n), LIMIT if n in (30, 31) else WHOLE)
        add("g", paras(1, 15, 16), LIMIT)
        add("h", paras(1, 17))
        add("i", paras(2, 37))
        add("j", paras(2, 54), REST)
    elif stage == "welshSanctions":
        add("", sections(15), REST, "W")
    elif stage in ("englishCoast", "welshCoast"):
        area = "E" if stage == "englishCoast" else "W"
        if area == "E":
            add("a", sections(11), WHOLE, area)
            add("b", sections(18), WHOLE, area)
        a, b, c, d = "cdef" if area == "E" else "abcd"
        add(a, sections(31), LIMIT, area)
        add(b, paras(2, *range(1, 25)), WHOLE, area)
        add(c, paras(2, 29, 30, 35, 36, 38, 39), WHOLE, area)
        add(d, paras(2, 45, 46, 47, 49), WHOLE, area)
    elif stage == "reservoirPowers":
        add("a", sections(27))
        add("b", sections(33), LIMIT)
        add("c", sections(44))
        add("d", paras(4, 1))
        add("e", paras(4, 2, 4, 7, 10, 12, 25, 27, 30, 32, 33, 37), LIMIT)
        add("f", paras(4, 22, 31), LIMIT)
        for limb, n in zip("ghijk", (38, 39, 40, 42, 43), strict=True):
            add(limb, paras(4, n), WHOLE, "EWS" if n == 43 else "EW")
    elif stage == "strategies":
        add("a", sections(11), WHOLE, "W")
        add("b", sections(12))
        add("c", sections(18), WHOLE, "W")
    elif stage == "incidental":
        add("a", sections(38), REST)
        add("b", sections(39), REST)
    elif stage == "drainage":
        add("a", sections(31), LIMIT)
        add("b", paras(2, 26, 27, 31, 33, 34))
        add("b", paras(2, "32/1", "32/2", "32/3", "32/5", "32/6", "32/7"),
            targets=["Sch. 2 para. 32(1)-(3)(5)-(7)"])
    elif stage == "features":
        add("a", sections(30), REST)
        add("b", paras(1, *range(1, 15)))
        add("b", paras(1, 15, 16), REST)
    elif stage in ("agreements", "charges"):
        # Undertaker area, not geographic location.
        add("", sections(42 if stage == "agreements" else 45), LIMIT)
    elif stage in ("englishReservoirs", "welshReservoirs"):
        area = "E" if stage == "englishReservoirs" else "W"
        add("a", sections(33), LIMIT, area)
        limited = {2, 10, 25} if area == "E" else APPLICABLE
        rows_by_scope = defaultdict(list)
        for n in [*range(2, 30), 33, 34, 35, 36, 41]:
            limb = "b" if area == "E" or (n < 15 and n != 12) else "c" if n in APPLICABLE else "d"
            kind = LIMIT if n in limited else REST if n in LATE else WHOLE
            rows_by_scope[limb, kind].append(n)
        for (limb, kind), nums in rows_by_scope.items():
            add(limb, paras(4, *nums), kind, area)
    elif stage in ("sustainablePowers", "sustainableRest"):
        kind = LIMIT if stage == "sustainablePowers" else REST
        add("a", sections(32), kind, "W")
        add("b", paras(3, *range(1, 29)), kind, "W")
    elif stage in ("administration", "administrationLast"):
        add("a", sections(34), LIMIT)
        add("b", paras(5, 3, 5) if stage == "administration" else paras(5, 6), REST)
    else:
        raise ValueError(f"Unknown order stage {stage}")
    return rows


def feed_label(path):
    parts = path.split("/")
    if parts[0] == "section":
        return "s. " + parts[1] + "".join(f"({k})" for k in parts[2:])
    return f"Sch. {parts[1]} para. {parts[3]}"


def target_groups(item):
    result = {}
    for stage, (si, _, _) in LAYOUT.items():
        if item != si:
            continue
        for path, roots, _, _, targets in scope(stage):
            first, *rest = path.split("/")
            label = "art. " + first + "".join(f"({n})" for n in rest)
            if stage == "agreements":
                label = "art. 2"
            if stage == "october":
                label += " Sch."
            if stage == "welshReservoirs" and path == "2/c":
                label += " 3"
            for target in targets if targets is not None else map(feed_label, roots):
                require((target, label) not in result, "Duplicate appointment label")
                result[target, label] = stage
    return result


def entries(sources):
    rows = changes(sources, feed_for(sources, ACT), ACT)
    grouped = defaultdict(list)
    for event in rows:
        if event["type"] == "coming into force":
            grouped[event["affecting_act"]].append(event)
    require(grouped.keys() == set(ITEMS) and sum(map(len, grouped.values())) == 338, "Review parent appointments")
    return grouped, rows


def capture(sources):
    def ref(item, version):
        doc = sources.document(item, version)
        return {"url": doc.url, "sha256": doc.digest}

    records = {}
    for item in ITEMS:
        records[item] = {"original": ref(item, "made"), "changes": feed_for(sources, item)}
        require(records[item]["changes"]["complete"], f"Incomplete order controls for {item}")
        if item.startswith("wsi/"):
            records[item]["original_cy"] = ref(item, "made/welsh")
        if item == AMENDED:
            records[item]["amendment"] = ref(AMENDING, "made")
            records[item]["revised"] = ref(AMENDED, str(AS_OF))
    state = {"orders": records, "original": ref(ACT, "enacted"), "dated": ref(ACT, str(AS_OF)),
             "effects": feed_for(sources, ACT)}
    state["prints"] = print_evidence(state, sources)
    return state


def validate_capture(state):
    fingerprint = sha256(json.dumps(state, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode()).hexdigest()
    require(fingerprint == CAPTURE_SHA, f"Review Flood Act captures {fingerprint}")


def provision(doc, path):
    node, = doc.root.findall(f".//*[@id='{path.replace('/', '-')}']")
    return text(node)


def parent(doc, events):
    powers = {letter: provision(doc, f"section/49/3/{letter}") for letter in "abcdefghijk"}
    for code, excerpt in zip("abcdefghijk", (
        "paragraph 43 of Schedule 4", "English Committees", "Welsh Committees", "wholly or mainly in England",
        "wholly or mainly in Wales", "Minister of the Crown", "orders made by the Welsh Ministers",
        "in relation to England", "in relation to Wales", "section 47", "on Royal Assent"
    ), strict=True):
        require(excerpt in powers[code], "Review the original s.49 power")
    extent = provision(doc, "section/49/5")
    require("section 46(1) extends to Scotland only" in extent and "same extent as the provisions amended" in extent
            and "paragraph 43 of Schedule 4 extends to England and Wales and Scotland" in extent,
            "Review Scottish extent")
    changes_to_power = [e for e in events if e["affected_label"].startswith("s. 49")]
    change, = changes_to_power
    require(change["affected_label"] == "s. 49(3)(c)" and change["type"] == "omitted" and
            change["affecting_act"] == "anaw/2016/3" and change["stages"][-1]["day"] == "2017-07-14",
            "Review changes to the committee power")
    return {"powers": powers, "extent": extent, "staging": provision(doc, "section/49/4"),
            "subordinate_legislation": provision(doc, "section/48/2"), "omission": change["id"]}


def annotations(dated, events):
    """Compare targets, dates, order numbers and principal article limbs to the dated editorial notes."""
    expected, notes, special = Counter(), Counter(), None
    for event in events:
        if event["type"] == "coming into force":
            expected[event["affected_label"].lower(), event["stages"][0]["day"],
                     event["affecting_act"].split("/", 1)[1], event["affecting_label"].split()[1]] += 1
    for note in dated.root.iter(LEG + "Commentary"):
        if note.get("Type") != "I":
            continue
        match = re.match(r"(.+?) in force at ([\d.]+).*?by S\.I\. ([\d/]+), arts?\. ([\w()]+)", text(note))
        require(match, "Unknown commencement note")
        target, raw, si, article = match.groups()
        day = datetime.strptime(raw, "%d.%m.%Y").date()
        if target == "S. 32(1)(2)(3)(5)(6)(7)":
            require(any(t.get("Ref") == note.get("id") for t in
                        dated.root.find(".//*[@id='schedule-2-paragraph-32']").iter(LEG + "CommentaryRef")),
                    "Check editorial note location")
            special = {"annotation": text(note), "id": note.get("id"), "attached_to": "schedule/2/paragraph/32",
                       "clause": "uksi/2012/879/article/3/b"}
            target = "Sch. 2 para. 32(1)-(3)(5)-(7)"
        notes[target.lower(), str(day), si, article] += 1
    require(special and sum(notes.values()) == 334 and not notes - expected and expected - notes == Counter([
        ("s. 22(1)(c)", "2010-10-01", "2010/2169", "4"), ("s. 26", "2010-10-01", "2010/2169", "4"),
        ("sch. 2 para. 54", "2010-10-01", "2010/2169", "4"), ("sch. 2 para. 54", "2011-04-06", "2011/694", "4(1)(j)")
    ]), "Check commencement notes against historical entries")
    tags = {"Sch. 2 para. 54 and cross-heading": "repealed", "s. 26 26A": "omitted", "s. 22(1)": "words omitted",
            "Sch. 3 para. 19A and cross-heading": "inserted"}
    links = [{"id": e["id"], "target": e["affected_label"], "type": e["type"], "act": e["affecting_act"],
              "via": e["affecting_label"], "day": e["stages"][-1]["day"]} for e in events
             if e["type"] == tags.get(e["affected_label"])]
    require(len(links) == 5 and {e["target"] for e in links} == tags.keys(), "Review later amendments")
    return {"exact": 333, "different_label": special, "no_note": sorted(expected - notes), "related_effects": links}



def written_day(day):
    d = date.fromisoformat(day)
    return f"{d.day} {WELSH[d.month - 1]} {d.year}"


def order_text(order, receipt, sources):
    item, made = order["item"], order["made"]
    require(order["status"] == "read" and order["parent"] == ACT and
            order["original"] == order["order_xml"] == order["appointment_edition"] == receipt["original"],
            f"Review appointment edition for {item}")
    docs, readings = {}, {}
    for lang, version, ref in [("en", "made", "original"), ("cy", "made/welsh", "original_cy")]:
        if lang == "cy" and not item.startswith("wsi/"):
            continue
        doc = pinned(sources, receipt[ref])
        require(doc.url == xml_url(item, version) and identifier(doc.root.get("DocumentURI", "")) == item + "/" + version
                and doc.root.get("{http://www.w3.org/XML/1998/namespace}lang", "en") == lang,
                f"Check source identity of {item}")
        signed = list(doc.root.iter(LEG + "DateSigned"))
        signatures = [x.get("Date") for x in signed]
        made_line, = doc.root.iter(LEG + "MadeDate")
        require(max(signatures) == made and [m.get("Date") for m in doc.root.iter(META + "Made")] == [made]
                and date.fromisoformat(made) <= AS_OF, f"Check making day for {item}")
        for line, day in zip([*signed, made_line], [*signatures, made], strict=True):
            require((printed_date(text(line)) == (day,) if lang == "en" else written_day(day) in text(line)),
                    f"Check printed date at {item}")
        power, owners = enabling_sources(doc)
        if lang == "en":
            require(ACT in owners and "Flood and Water Management Act" in power, f"Check parent for {item}")
        else:
            require("Gweinidogion Cymru" in power and "Llifogydd" in power, f"Review Welsh authority for {item}")
        letters, = {p for si, _, p in LAYOUT.values() if si == item}
        for c in letters:
            compact = power.replace(" ", "")
            require(f"49(3)({c})" in compact or (c == "j" and "49(3)(a)and(j)" in compact), f"Review s.49({c})")
        if lang == "en":
            require(("Secretary of State" in power) == bool(set(letters) & set("abdfhj")) and
                    ("Welsh Minister" in power) == bool(set(letters) & set("cegi")), f"Review makers of {item}")
        if "c" in letters:
            require(made < "2017-07-14", "Welsh committee power subsequently omitted")
        words = source_words(doc, item)
        docs[lang] = words
        readings[lang] = {"signatures": signatures, "authority": power,
                          "articles": {k: list(v) for k, v in words.items()}}
    return docs, readings


def clock(stage, made, words):
    _, path, _ = LAYOUT[stage]
    key = "article/" + path
    line = words["en"][key][0]
    cy = words["cy"][path_cy(words, key)][0] if "cy" in words else ""
    basis = date.fromisoformat(made)
    require("into force" in line, f"Review commencement words for {stage}")
    if stage in ("administration", "sustainablePowers"):
        require("day after the day on which this Order is made" in line
                and ("cy" not in words or "drannoeth" in cy or "diwrnod ar ôl" in cy), "Review relative day")
        return str(basis + timedelta(days=1))
    # CLML sometimes joins day, month and year at markup boundaries.
    normalized = re.sub(r"(?<=\d)(st|nd|rd|th)(?=[A-Z])", r"\1 ", line)
    normalized = re.sub(r"(?<=[a-z])(?=20\d\d\b)", " ", normalized)
    day, = printed_date(normalized)
    require(day >= made and ("cy" not in words or written_day(day) in cy), "Review appointment dates")
    return day


def check_words(stage, words):
    en = words["en"]

    def check(path, *phrases):
        content = "".join(en["article/" + path]).replace(" ", "").lower()
        require(all(p.replace(" ", "").lower() in content for p in phrases), f"Review {stage} article {path}")

    if stage == "firstPowers":
        for path in ("3/1", "3/2", "3/3"):
            check(path, "1st September 2010", "so far as")
        check("3/2", "exercise of the power in section 4(2)(f)")
    elif stage == "october":
        check("4", "specified in the Schedule")
        table = [s.replace(" ", "") for s in en["schedule"][::2]]
        expected = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "13", "16(1)", "16(2)", "16(3)",
                    "20", "22(1)(b)", "22(1)(c)", "22(2)", "24", "26", "28", "29", "31", "34", "35",
                    "36", "40", "41", "42", "43", "45", "46", "47"]
        sections_in_table = {s.split(",")[0][7:]: s for s in table if s.startswith("Section")}
        require(list(sections_in_table) == expected and any(s.startswith("Subsections(2)and(3)ofsection17") for s in table)
                and any(s == "Paragraphs25and28" for s in table)
                and [s.split(",")[0] for s in table if s.startswith("Paragraph") and "," in s]
                == ["Paragraph54", "Paragraph3", "Paragraph5", "Paragraph6"], "Review the appointment table")
        for roots, phrase in ((("1", "2", "3", "4", "6", "36"), "notalreadycommenced"),
                              (("7", "9", "16(1)"), "inrelationtoEnglandonly"),
                              (("8", "10", "16(2)"), "inrelationtoWalesonly"),
                              (("35", "43"), "whollyormainlyinEngland"),
                              (("42", "45"), "providepowerfortheMinister"),
                              (("22(1)(b)", "22(1)(c)"), "onlysofarasitdefines")):
            require(all(phrase in sections_in_table[n] for n in roots), "Review table qualifications")
        check("5/1", "an existing prohibition or restriction continues in force")
    elif stage == "controls":
        for letter in "abc":
            check("2/" + letter, "so far as it provides power")
    elif stage == "committees":
        for letter in "ab":
            check("3/" + letter, "so far as not already commenced")
        check("5/3", "do not apply in relation to any scheme")
    elif stage == "investigations":
        check("4/1/g", "paragraphs 15 and 16", "provide power")
        check("4/1/j", "paragraph 54", "not already commenced")
    elif stage == "welshSanctions":
        check("4/2", "Section 15", "not already commenced", "Wales only")
    elif stage in ("englishCoast", "welshCoast"):
        main, area, saving = ("3", "England", "4") if stage == "englishCoast" else ("3/2", "Wales", "5")
        check(main, f"in relation to {area} only")
        check(saving + "/1", "work started")
        check(saving + "/2", "unless the lead local flood authority")
    elif stage == "reservoirPowers":
        check("3/1/e", "2, 4, 7, 10, 12, 25, 27, 30, 32, 33 and 37", "provide power")
        check("3/1/f", "22 and 31", "amend the power")
        check("3/1/k", "paragraph 43")
    elif stage == "strategies":
        check("4/a", "section 11", "Wales only")
        check("4/c", "section 18", "Wales only")
    elif stage == "incidental":
        for letter, n in zip("ab", (1, 2), strict=True):
            check("3/" + letter, "so far as not already commenced")
            check(f"4/{n}", "Despite the commencement", "does not apply unless")
            check(f"4/{n}/a", "published a summary")
            check(f"4/{n}/b", "approved a draft")
    elif stage == "drainage":
        check("3/b", "26, 27, 31, 32(1), (2), (3), (5), (6) and (7), 33 and 34 of Schedule 2")
        check("4/a", "not finally determined")
    elif stage == "features":
        check("2/b", "Schedule 1", "not already commenced")
    elif stage == "englishReservoirs":
        check("3", "Subject to article 4", "so far as not already commenced", "in relation to England only")
        check("3/b", "paragraphs 2 to 29, 33 to 36 and 41")
        check("4/1", "Until paragraphs 2, 10 and 25", "fully into force")
        check("4/2", "paragraphs 16, 17 and 18", "had not been brought into force")
        check("4/4", "First-tier Tribunal")
    elif stage == "agreements":
        check("2/1", "Section 42", "sewerage undertakers whose areas are wholly or mainly in Wales")
        check("2/2", "subject to article 3")
        check("3/2", "section 106B(4)", "relevant notice, certificate or plans")
        check("3/2/a", "before 1 October 2012", "full plans deposited with")
        check("3/2/b", "before 1 October 2013")
        check("3/3", "does not apply", "connected exclusively", "without the requirement")
        check("3/4", "after 1 October 2013", "work has started before that date")
    elif stage in ("administration", "administrationLast"):
        check("2", "so far as not already commenced")
        check("2/a", "section 34", "so far as it relates")
        check("2/b", "paragraphs 3 and 5" if stage == "administration" else "paragraph 6", "Schedule 5")

    elif stage == "charges":
        check("2", "section 45", "not already commenced", "undertaker whose area is wholly or mainly in Wales")
    elif stage == "welshReservoirs":
        check("1/2", "in relation to Wales")
        check("2", "so far as not already commenced")
        check("2/b", "2 to 11, 13 and 14")
        check("2/c", "12 and 15 to 19", "except in relation to any pre-commencement")
        check("2/d", "20 to 29, 33 to 36 and 41")
        check("3/1", "12 and 15 to 19", "applicable day")
        check("3/2", "if was registered", "immediately before 1 April 2016")
        check("3/3", "subject to paragraphs (4) and (5)", "sooner of")
        check("3/3/a", "28 days after", "designates", "section 2B(1)")
        check("3/4/b", "appeals", "regulation 4(1)")
        check("3/5", "sooner of")
        check("3/5/a", "Welsh Ministers decide the appeal", "regulation 4(2)")
        for n in (3, 5):
            check(f"3/{n}/b", "1 April 2017")
        for path, phrase in [("2/c", "ac eithrio"), ("3/1", "diwrnod cymwys"), ("3/2", "os oedd wedi ei chofrestru"),
                             ("3/3/a", "28 o ddiwrnodau"), ("3/3/b", "1 Ebrill 2017"), ("3/4/b", "apelio"),
                             ("3/5/a", "penderfynu’r apêl"), ("3/5/b", "1 Ebrill 2017")]:
            require(phrase in words["cy"]["article/" + path][0], "Review the parallel applicable day")
    elif stage in ("sustainablePowers", "sustainableRest"):
        check("1/2", "in relation to Wales")
        check("2", "for the purpose of making subordinate legislation")
        check("3", "for all remaining purposes")
        for n in (2, 3):
            check(f"{n}/a", "section 32")
            check(f"{n}/b", "Schedule 3")
    if "cy" in words:
        for path, roots, _, _, _ in scope(stage):
            left = en["article/" + path][0]
            key = path_cy(words, "article/" + path)
            right = words["cy"][key][0]
            require(re.findall(r"\d+", left) == re.findall(r"\d+", right), f"Check Welsh numbers at {stage}")
        if stage in ("agreements", "charges"):
            require("bennaf yng Nghymru" in right, "Review the undertaker test in Welsh")
    for path, roots, _, _, _ in scope(stage):
        if stage == "october":
            continue
        line = en["article/" + path][0].lower()
        for root in roots:
            noun, number = root.split("/")[:2]
            require(re.search(rf"{noun}\s*{number}\b", line), f"Review {root} in {stage} article {path}")


def path_cy(words, path):
    return path if path in words["cy"] else path.replace("article/", "section/")


def order_controls(order, receipt, sources):
    item = order["item"]
    controls = receipt["changes"]
    require(controls == order["order_change_feed"] == feed_for(sources, item) and controls["complete"],
            f"Missing or changed order controls at {item}")
    own, later = [], []
    for event in changes(sources, controls, item):
        if event["type"] == "coming into force" and event["affecting_act"] == item:
            own.append(event["id"])
        else:
            later.append(event)
    require(later == order["later_order_effects"], "Mismatch in later controls")
    if item != AMENDED:
        require(order["authority_status"] == "noLaterOrderEffectRecorded" and not later,
                f"Review order changes before accepting {item}")
        return own, None
    change, = later
    stage, = change["stages"]
    require(order["authority_status"] == "laterOrderEffectsNeedReview" and change["affecting_act"] == AMENDING
            and change["affected_label"] == "art. 5(2)" and change["affecting_label"] == "Sch. 4 para. 391"
            and change["type"] == "words inserted" and change["attributes"]["Applied"] == "true"
            and stage["day"] == "2013-04-01", "Review the transitional change in 2011/694")
    before, after = [source_words(pinned(sources, receipt[k]), item) for k in ("original", "revised")]
    amendment = pinned(sources, receipt["amendment"])
    instruction = provision(amendment, "schedule/4/paragraph/391")
    insertion = "in relation to English Committees or the Natural Resources Body for Wales in relation to Welsh Committees"
    require("This Order comes into force on 1 April 2013" in provision(amendment, "article/1/2")
            and "In article 5(2) of the Flood and Water Management Act 2010" in instruction
            and f'after “the Agency”, in each place where it occurs, insert “{insertion}”' in instruction
            and any(identifier(c.get("URI", "")) == item for c in amendment.root.iter(LEG + "Citation")),
            "Review WSI 2013/755")
    paths = ["article/5/2/a", "article/5/2/b"]
    require(sorted(k for k in before.keys() | after.keys() if before.get(k) != after.get(k)) == paths
            and all(after[k] == tuple(t.replace("the Agency", "the Agency " + insertion) for t in before[k])
                    for k in paths), "Review reconstructed transition")
    return own, {"id": change["id"], "clause": AMENDING + "/schedule/4/paragraph/391", "day": stage["day"],
                 "instruction": instruction, "changed": paths, "appointments_changed": False}


def read_order(order, receipt, events, index, sources):
    item = order["item"]
    own, review = order_controls(order, receipt, sources)
    words, readings = order_text(order, receipt, sources)
    groups = target_groups(item)
    clocks, bindings, stages = {}, [], []
    for stage, (si, clause, powers) in LAYOUT.items():
        if item != si:
            continue
        day = clock(stage, order["made"], words)
        check_words(stage, words)
        clocks[stage] = {"day": day, "clock": item + "/article/" + clause,
                         "powers": [ACT + "/section/49/3/" + c for c in powers]}
        for path, roots, quality, area, _ in scope(stage):
            require(all(root in index.paths for root in roots), "Appointment target outside parent")
            ref = item + "/article/" + path
            binding = {"owner": ACT, "order": item, "clause": ref, "url": f"{TNA}/{ref}/made", "stage": stage,
                       "roots": roots, "quality": quality, "territories": TERRITORIES[area], "day": day,
                       "basis": "appointmentWithOrderChangesChecked"}
            if "cy" in words:
                binding["clause_cy"] = item + "/" + path_cy(words, "article/" + path)
                binding["url_cy"] = f"{TNA}/{binding['clause_cy']}/made/welsh"
            bindings.append(binding)
    for e in events:
        key = e["affected_label"], e["affecting_label"]
        require(key in groups, f"Extra or mismatched entry {key}")
        name = groups.pop(key)
        st, = e["stages"]
        expected = "E+W+S" if key[0] in ("s. 46", "Sch. 4 para. 43") else "E+W"
        require(e["affected_act"] == ACT and e["affecting_act"] == item and st["day"] == clocks[name]["day"]
                and st["attributes"]["Applied"] == "true" and e["attributes"]["AffectedExtent"] == expected,
                f"Check order, target and day for {e['id']}")
        stages.append({"id": e["id"], "target": key[0], "authority": key[1], "stage": name, "day": st["day"],
                       "published_qualification": st["attributes"]["Qualification"], "extent": expected,
                       "savings": [t["text"] for t in e["savings"]]})
    require(not groups, f"Missing dated appointments at {item}")
    return {"made": order["made"], "text": readings, "orders_own_starts": own, "order_change_review": review,
            "clocks": clocks, "stages": stages, "bindings": bindings}


def authority(row, index):
    require(all(root in index.paths for root in row["roots"]), "Missing Flood Act root")
    return Authority(row["clause"], row["day"], tuple(ACT + "/" + p for p in row["roots"]), (),
                     tuple(row["territories"]), row["quality"])


def matched(owner, orders, index, sources, amended):
    if owner != ACT:
        return
    state = originals.read(OUTPUT / "sources.json")
    validate_capture(state)
    require(feed_for(sources, owner) == state["effects"], "Review the Flood Act ledger")
    by_order, events = entries(sources)
    parent(pinned(sources, state["original"]), events)
    for order in orders:
        item = order["item"]
        require(item in ITEMS, "Unreviewed Flood Act order")
        if order.get("status") != "read" or (item == AMENDED) != amended:
            continue
        if order.get("authority_status") != ("laterOrderEffectsNeedReview" if amended else "noLaterOrderEffectRecorded"):
            continue
        receipt = state["orders"][item]
        result = read_order(order, receipt, by_order[item], index, sources)
        for row in result["bindings"]:
            yield authority(row, index), receipt["original"]


def supplemental(owner, orders, index, sources):
    yield from matched(owner, orders, index, sources, False)


def reviewed_changes(owner, orders, index, sources):
    yield from matched(owner, orders, index, sources, True)



def print_evidence(state, sources):
    result = {}
    for item in ("wsi/2012/2048", "wsi/2016/79"):
        receipt = state["orders"][item]
        doc, welsh = (pinned(sources, receipt[k]) for k in ("original", "original_cy"))
        alt, = doc.root.iter(META + "Alternative")
        url = alt.get("URI").replace("http:", "https:")
        file = CACHE / "primary-cohorts/2010/flood-orders" / url.rsplit("/", 1)[1]
        listing = sources.read(f"{TNA}/{item}/resources")
        container, = listing.root.findall(".//*[@id='content']")
        require("There are no associated documents for this legislation" in text(container)
                and "Correction slips if issued will be listed separately" in text(container)
                and not list(doc.root.iter(META + "CorrectionSlip")) and not list(welsh.root.iter(META + "CorrectionSlip"))
                and [el.get("href") for el in container.iter() if el.get("href", "").endswith(".pdf")] ==
                [url.removeprefix(TNA)], "Review listed corrections")
        record = {"url": url, "sha256": digest(file), "resources": {"url": listing.url, "sha256": listing.digest},
                  "pdf_bytes": file.stat().st_size, "metadata_bytes": int(alt.get("Size")), "listed_corrections": 0}
        pages = [" ".join(p.split()) for p in subprocess.check_output(
            ["pdftotext", "-layout", str(file), "-"], text=True).split("\f")]
        if item == "wsi/2012/2048":
            en, cy = [source_words(x, item)["article/3/1"] for x in (doc, welsh)]
            phrase = "The Welsh Minister make the following Order"
            require(phrase in pages[6] and phrase in enabling_sources(doc)[0]
                    and "Mae Gweinidogion Cymru" in pages[6] and "Mae Gweinidogion Cymru" in enabling_sources(welsh)[0],
                    "Check the preamble")
            require('“public body’s notice” (“hybysiad corff cyhoeddus”)' in " ".join(en)
                    and '“hysbysiad corff cyhoeddus” (“public body’s notice”)' in " ".join(cy)
                    and '"hybysiad corff' in pages[7] and '"hysbysiad corff cyhoeddus"' in pages[7]
                    and '“the 1991 Act (“Deddf 1991”)' in " ".join(en)
                    and '“the 2010 Regulations (“Rheoliadau 2010”)' in " ".join(en)
                    and '"the 1991 Act ("Deddf 1991")' in pages[7]
                    and '"the 2010 Regulations ("Rheoliadau 2010")' in pages[7], "Check article 3(1)")
            record["observations"] = [{"clause": "preamble", "pdf_page": 7, "printed_page": 7, "phrase": phrase},
                                      {"clause": "article/3/1", "pdf_page": 8, "printed_page": 8,
                                       "english_gloss": "hybysiad corff cyhoeddus", "welsh": "hysbysiad corff cyhoeddus",
                                       "unbalanced_quotes": ["the 1991 Act", "the 2010 Regulations"]}]
        else:
            require("reservoir if was registered" in pages[8] and "os oedd wedi ei chofrestru" in pages[8]
                    and "if was registered" in provision(doc, "article/3/2")
                    and "os oedd wedi ei chofrestru" in provision(welsh, "article/3/2"), "Check the registration wording")
            record["observations"] = [{"clause": "article/3/2", "pdf_page": 9, "printed_page": 9,
                                       "english": "if was registered", "welsh": "os oedd wedi ei chofrestru"}]
        result[item] = record
    return result


def analyze(sources, state):
    validate_capture(state)
    by_order, events = entries(sources)
    original, dated = (pinned(sources, state[key]) for key in ("original", "dated"))
    require(state["effects"] == feed_for(sources, ACT), "Review parent effect pages")
    index = provisions(original)
    context = parent(original, events)
    notes = annotations(dated, events)
    prints = print_evidence(state, sources)
    require(prints == state["prints"], "Review the additional print checks")
    originals_by_order = {item: r["original"] for item, r in state["orders"].items()}
    controls = {item: r["changes"] for item, r in state["orders"].items()}
    records, bindings = {}, []
    for order in appointment_sources(ACT, original, ITEMS, originals_by_order, controls, sources, index, {}):
        item = order["item"]
        reading = read_order(order, state["orders"][item], by_order[item], index, sources)
        for row in reading.pop("bindings"):
            authority(row, index)
            bindings.append(row)
        records[item] = reading
    all_stages = [st for record in records.values() for st in record["stages"]]
    require(len({st["id"] for st in all_stages}) == len(all_stages) == 338, "Review stage coverage")
    counts = {"orders": len(records), "entries": len(all_stages), "clocks": sum(len(r["clocks"]) for r in records.values()),
              "days": len({st["day"] for st in all_stages}), "bindings": len(bindings),
              "roots": dict(sorted(Counter(row["quality"] for row in bindings for _ in row["roots"]).items()))}
    return {"as_of": str(AS_OF), "owner": ACT, "section_49": context, "counts": counts, "annotations": notes,
            "bindings": bindings, "orders": records, "dependencies": {str(p): digest(p) for p in sorted(DEPENDENCIES)},
            "capture_fingerprint": CAPTURE_SHA, "in_force_denominator": None}


def verify(sources):
    return analyze(sources, capture(sources))


def lean_root(path):
    parts = path.split("/")
    if parts[0] == "section":
        if len(parts) == 2:
            return f".sec {parts[1]}"
        if len(parts) == 3:
            return f".sub {parts[1]} {parts[2]}"
        require(parts[1:3] == ["22", "1"], "Check committee root")
        return f".committee '{parts[3]}'"
    if len(parts) == 4:
        return f".para {parts[1]} {parts[3]}"
    require(parts[:4] == ["schedule", "2", "paragraph", "32"], "Check drainage root")
    return f".consent {parts[4]}"


def proof(data):
    lines = ["import UKLaw.Legislation.FloodOrders2010", "", "open UKLaw UKLaw.Legislation.FloodOrders2010",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    for item, order in data["orders"].items():
        _, year, number = item.split("/")
        made = day_term(order["made"])
        lines.append("-- " + item)
        for name, info in order["clocks"].items():
            check(f"instrument .{name} = ({year}, {number}) ∧ day {made} .{name} = {day_term(info['day'])}")
            days = [e["day"] for e in order["stages"] if e["stage"] == name]
            check("([" + ", ".join(day_term(d) for d in days) + "] : List Std.Time.PlainDate).all "
                  f"(fun d => d == day {made} .{name} && compare d {made} != .lt) = true")
        queries = []
        for row in data["bindings"]:
            if row["order"] != item:
                continue
            area, = [name for name, territories in TERRITORIES.items() if row["territories"] == territories]
            stage = row["stage"]
            for path in row["roots"]:
                root = lean_root(path)
                queries.append(f"scope .{stage} ({root}) = .{row['quality']} ∧ area .{stage} ({root}) = .{area}")
                outcome = f"some ({day_term(row['day'])}, .{area})" if row["quality"] == WHOLE else "none"
                queries.append(f"originalStart {made} .{stage} ({root}) .established = {outcome}")
        for offset in range(0, len(queries), 20):
            check("\n  " + " ∧\n  ".join(queries[offset:offset+20]))
    check("scope .drainage (.consent 4) = .absent ∧ scope .drainage (.sec 32) = .absent")
    check("scope .october (.sec 46) = .absent ∧ area .october (.sub 46 1) = .S")
    check("scope .agreements (.sec 42) = .qualified ∧ scope .charges (.sec 45) = .qualified")
    check("scope .features (.para 1 17) = .absent ∧ scope .investigations (.para 1 17) = .whole")
    check("scope .sustainableRest (.para 3 29) = .absent ∧ area .sustainableRest (.para 3 28) = .W")
    check("scope .administration (.para 5 6) = .absent ∧ scope .administrationLast (.para 5 5) = .absent")
    notice = f"(some {day_term('2016-12-10')})"
    check(f"applicableDay .established {notice} .ruledOut none = some {day_term('2017-01-07')}")
    check(f"applicableDay .established {notice} .established (some {day_term('2017-02-01')}) = "
          f"some {day_term('2017-02-01')}")
    check(f"applicableDay .established {notice} .established (some {day_term('2017-05-01')}) = some cutoff")
    check(f"applicableDay .established (some {day_term('2017-03-31')}) .ruledOut none = some cutoff")
    check(f"applicableDay .established {notice} .established none = none")
    check(f"applicableDay .established {notice} .established (some {day_term('2016-10-01')}) = none")
    check("applicableDay .established none .ruledOut none = none")
    check("applicableDay .unverified none .unverified none = none")
    check("applicableDay .ruledOut none .unverified none = some ordinary")
    check("localStrategyRequirement .established .established .ruledOut .established = .ruledOut")
    check("localStrategyRequirement .established .ruledOut .ruledOut .established = .established")
    check("localStrategyRequirement .established .ruledOut .established .unverified = .unverified")
    submission = f"(some {day_term('2012-09-30')})"
    started = f"(some {day_term('2013-09-30')})"
    after = day_term("2013-10-02")
    check(f"substituteStandards .established {submission} {started} = .established")
    check(f"substituteStandards .established {submission} (some worksDay) = .ruledOut")
    check(f"substituteStandards .unverified {submission} {started} = .unverified")
    check("disapplyStandards .established worksDay none = .established")
    check(f"disapplyStandards .established {after} {started} = .established")
    check(f"disapplyStandards .established {after} (some worksDay) = .ruledOut")
    check(f"disapplyStandards .established {after} none = .unverified")
    check(" + ".join(str(len(v["stages"])) for v in data["orders"].values()) + " = 338")
    return "\n".join(lines) + "\n"



def report(data, state):
    counts = data["counts"]
    rows = []
    for item, order in sorted(data["orders"].items(), key=lambda p: p[1]["made"]):
        days = sorted({e["day"] for e in order["stages"]})
        link = f"[{item}]({TNA}/{item}/made)"
        if "cy" in order["text"]:
            link += f" · [Cymraeg]({TNA}/{item}/made/welsh)"
        rows.append(f"| {link} | {order['made']} | {', '.join(days)} | {len(order['stages'])} |")
    table = "\n".join(rows)
    print_2012, print_2016 = (state["prints"][item]["url"] for item in ("wsi/2012/2048", "wsi/2016/79"))
    return f"""# Flood and Water Management Act 2010

The [incoming changes]({TNA}/changes/affected/{ACT}) identify 338 commencement
entries made by 15 orders. The reader reconciles each target, article and date with
the operative orders. The 21 groups of provisions use 19 distinct published days.
Additional dates depend on individual events. Sections 48 and 49 commence separately
on Royal Assent under [section 49(3)(k)]({TNA}/{ACT}/section/49/enacted).

| Order | Made | Appointed days in the ledger | Entries |
|---|---|---|---:|
{table}

The [coverage receipt](coverage.json) gives the provision paths, article links, powers,
signatures and order text. The {counts['bindings']} bindings cover {counts['roots']['whole']}
whole original roots in the stated territory, {counts['roots']['remainder']} remainders
and {counts['roots']['qualified']} qualified roots. A root may occur at several stages.
A remainder supplies a latest day without dating every purpose. Qualified roots do
not supply a whole-day result. These are historical appointment findings. Later removal,
incorporation, continuing application and the complete current law are separate questions.

## Limits that matter

* [The first order]({TNA}/uksi/2010/2169/made) commences powers and supporting
  definitions in September before the October remainder. Its Schedule names section
  46, but section 49(5) gives Scotland alone for subsection (1) and the territory of
  the amended enactments for (2)–(5). Those four territories are left open. Schedule 4
  paragraph 43 separately extends to England, Wales and Scotland.
* [The January 2011 order]({TNA}/uksi/2011/95/article/2/made) deals only with powers.
  Its appointment date equals the last signature date. No intraday start is inferred.
  [Order 2011/694 article 4(2)]({TNA}/uksi/2011/694/article/4/2/made) reaches the rest
  of section 15 in Wales alone. [The 2013 change]({TNA}/wsi/2013/755/schedule/4/paragraph/391/made)
  affects article 5(2) on continuing obligations, leaving the appointment articles intact.
  The original Welsh committee power in section 49(3)(c) was used before its recorded
  omission in July 2017.
* [Order 2011/2856]({TNA}/uksi/2011/2856/made) starts the rest of sections 38 and 39
  on 1 December. Article 4 separately conditions the local strategy requirement on
  publication of a summary in England or approval of a draft in Wales. The Lean example
  tests this distinction for an area already identified as English or Welsh.
* Orders referring to undertakers whose service areas are wholly or mainly in England
  or Wales do not settle every case in a geographic territory. Sections 35, 42,
  43 and 45 remain qualified. [The 2012 Welsh order]({TNA}/wsi/2012/2048/article/3/made)
  has separate rules for notices and building work. For a qualifying sewer or lateral
  drain, article 3(2) substitutes the relevant documents for the published standards
  where the specified submission predates 1 October 2012 and the work started before
  1 October 2013. For work meeting the exemption in article 3(3), the additional
  start-date condition applies only after 1 October 2013. Lean checks both boundaries.
* [The English reservoir order]({TNA}/uksi/2013/1590/made) makes article 3 subject to
  article 4. Article 4(1) refers to a later full start for paragraphs 2, 10 and 25.
  This review withholds a complete date for those three in England. Article 4(2)–(5)
  preserves specified former rules during the relevant period for paragraphs 16–18.
  A date for the amendments does not decide the result for a particular reservoir.
* [Welsh Order 2016/79 articles 2–3]({TNA}/wsi/2016/79/made) separates Schedule 4
  paragraphs 12 and 15–19. The ordinary appointment is 1 April 2016 to the extent
  still uncommenced. For a reservoir registered as specified immediately beforehand,
  the rule uses the earlier of 1 April 2017 and 28 days after designation. On a
  qualifying appeal it substitutes the decision date for the 28-day calculation.
  Missing event evidence can leave the exact day unknown. Section 33 stays qualified
  pending analysis of its operation with those paragraphs.
* [Welsh Order 2018/557]({TNA}/wsi/2018/557/made) appoints section 32 and Schedule 3
  for subordinate legislation on the day after making, with the remaining purposes on
  7 January 2019. Both are Welsh appointments. The study covers the original paragraphs
  1–28. It reserves later inserted paragraph 19A and subsequent amendments.
* [Order 2024/35]({TNA}/uksi/2024/35/made) and [Order 2024/363]({TNA}/uksi/2024/363/made)
  reach distinct parts of Schedule 5. Section 34 is qualified by reference to those parts.

## Text and publication review

Of 334 commencement notes in the [dated Act]({TNA}/{ACT}/{AS_OF}), 333 match the
ledger after normalising case, date format and the principal article reference. The note
attached to [Schedule 2 paragraph 32]({TNA}/{ACT}/schedule/2/paragraph/32/{AS_OF})
calls it section 32. [Article 3(b)]({TNA}/uksi/2012/879/article/3/b/made) in fact
covers paragraph 32(1)–(3) and (5)–(7) of Schedule 2. Subparagraph (4) stays open.
This is an editorial label discrepancy. Four historical entries without matching
dated notes concern section 22(1)(c), section 26 and Schedule 2 paragraph 54, all
affected by later omissions or repeal.

Two bilingual orders show wording differences in the original print and XML. The
reviewed resources listings show no separate correction slips. These observations
are kept outside the current wording register because the parent appointments
do not establish the continuing force of each instrument's own wording.

* [2012/2048 pages 7–8]({print_2012}#page=7) has “The Welsh Minister make” alongside
  a Welsh plural. Article 3(1) has “hybysiad corff cyhoeddus” as the English text's
  gloss and “hysbysiad corff cyhoeddus” in the Welsh definition. The English definitions
  of the 1991 Act and 2010 Regulations each lack a closing quotation mark.
* [2016/79 page 9]({print_2016}#page=9) reads “if was registered” in article 3(2).
  The parallel Welsh text reads “os oedd wedi ei chofrestru”. The conditional model
  explicitly assumes the registration test described above.

The [source inventory](sources.json) fixes the captured editions, effect pages, print
and correction listings. The [Lean checks](Checked.lean) compare the clocks, the
territory and scope of each exported root, and counterexamples. The mapping from
text to rules remains a reviewed input. Run `python -m audit.flood_orders_2010 --expect`
with the captured cache, Poppler and Lean to compare all four files byte for byte.
"""


def run(output=OUTPUT, expected=None):
    sources = OfficialSources(CACHE / "official", offline=True)
    state = capture(sources)
    data = analyze(sources, state)
    with TemporaryDirectory() as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.FloodOrders2010"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(lean)], check=True)
        json_file(work / "sources.json", state)
        data["capture_sha256"] = digest(work / "sources.json")
        data["proof_sha256"] = digest(lean)
        json_file(work / "coverage.json", data)
        (work / "README.md").write_text(report(data, state), encoding="utf-8")
        if expected:
            for path in work.iterdir():
                require((expected / path.name).read_bytes() == path.read_bytes(), f"Changed evidence at {path.name}")
        if expected != output:
            output.mkdir(exist_ok=True, parents=True)
            for path in work.iterdir():
                (output / path.name).write_bytes(path.read_bytes())
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])

