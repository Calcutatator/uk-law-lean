"""Finance Act 2013 source commencement, historical additions and Schedule 45."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .finance_followup_2014 import BOUND, DEFAULT, EXACT, EXTENT, HOLD, IA, fingerprint
from .finance_scope_2012 import CUE
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, edition
from .recovered_appointments import require
from .recovered_appointments import text as words
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources
from .tax_appointments_2009 import node, text
from .tax_insertions_2017 import evidence

ACT = "ukpga/2013/29"
ASSENT = "2013-07-17"
DAY = str(AS_OF)
ROOT = Path("results") / DAY / "primary-2013"
PARENT = ROOT / "provision-assessment"
OUTPUT = ROOT / "finance-followup"
MODULE = "UKLaw.Legislation.FinanceFollowup2013"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ANNUAL = PARENT / "coverage.json"
CAPTURE = PARENT / "sources.json"
ORDERS = PARENT / "order-changes.json"
LEDGER = PARENT / "lifecycle.jsonl.gz"
PRIOR = "22f5caa131873bdb30127da1fef6bfb17848d8e794e560babf49dfddceadb5b9"
RETRO = "1993-03-20"
RETRO_BASIS = ACT + "/section/86/4"
OLD = "ukpga/1995/4/section/55"
DATE_ORDER = "uksi/2013/759"
APRIL = "2013-04-06"
TV = "2013-07-19"
VIDEO = "2014-04-01"
SEPT = "2013-09-01"
OCT = "2013-10-31"
JAN = "2014-01-01"
FEB = "2014-02-01"
PINS = {
    (ACT, "2014-07-17"): "fd9b47bf88edaf3b18167fdbc8bcb97b9643b8618f52fb714a17eb0933669360",
    ("ukpga/2014/26", "enacted"): "0e444e1bbb41d79e06adfd991b6e0e16df6c88cfc6bb137c46de474993b77523",
    (IA, ASSENT): "4a9668d9807469ad4829c73cd9846d00f907d700bc38a90405c7836c3d16d13a",
    (ACT, "enacted"): "037d6067cd4609ffc24f5754ed48e02d9dae2b7afd4238b8ec15736c18c64b29",
    (ACT, ASSENT): "8cb9f8ef4423a36c2be698b68f474aeb8a5603b01ef62a46d5aaa8c740a2e104",
    (ACT, DAY): "27ef00f2a50d0d3fea2039ba150475e6b72bb17b06f93882a0147dd943e6de34",
    (ACT, "2015-03-26"): "76ce7c6aafd530f531a034970d261778cde7e8765ac813800438369c3b4a7136",
    (ACT, "2016-09-15"): "c1ee4df06f44ecb0ecb954d30ce7d1a380970f2ca26c5e21e86038aac13efb7e",
    (ACT, "2020-07-22"): "ecb9e295f488457cba47bc497f4d3a2d59423cf4acc3ed4d4c18f67cba2c3fc6",
    (ACT, "2021-06-10"): "8f4c69cd2b998a769c5ff96567179393bae0185d1ec22681069ad1678492a2bc",
    (ACT, "2025-03-20"): "49070b6fd77ec9489d91e02464ef14c370820af7e1f0e5f1267e6187c73bb1fa",
    ("ukpga/2015/11", "enacted"): "3f33e79522f831ad190b21b8971f9b714e6624dc62a6eebb76f578be7c46dd74",
    ("ukpga/2016/24", "enacted"): "4178ea28d4c629f3333344b5090ddd1f59d817afa1c5de173584ce0f065dd23f",
    ("ukpga/2020/14", "enacted"): "9c2fa19c871e3bd2d8960a3a0e3c7503fea52917992f61d9fdb0176d3c0e0a39",
    ("ukpga/2021/26", "enacted"): "bd0c5a9a45a9a357d84df6b68b597109b3ee4e19368bdd237170a23afd1d0160",
    ("ukpga/2025/8", "enacted"): "dd3d383fb4e8f184970bbf5367285546fd1a8ad2f5ab8346a9a5d3f2a640d3a4",
    (OLD, ASSENT): "9947941a8f1cf9f6f54c1937892d6334827e1242044f140ada8cb89ca4cb961f",
    (DATE_ORDER, "made"): "a3fb2d28d415ffb2e55f6b6698602a11b4fdcd2c61d0c1aa4921b203a89d8b02",
}


def document(s, owner, version):
    z = s.document(owner, version)
    require(z.digest == PINS[owner, version], "Recheck " + z.url)
    if owner == ACT and version != "enacted":
        m = edition(z.root)
        require(
            m
            and m["act"] == owner
            and m["scope"] == "whole"
            and m["edition_selector"] == version
            and not m["extent_selector"]
            and m["language"] == "en",
            "Different edition",
        )
    return z


def subject(path):
    kind, num, *tail = path.removeprefix(ACT + "/").split("/")
    n = int(num)
    if kind == "section":
        return kind, n, int(tail[0]) if tail and n in (36, 52, 219) else 0
    require(kind == "schedule" and (not tail or tail[0] == "paragraph"), "Noncanonical original")
    return kind, n, int(tail[1]) if tail and n in (2, 9, 29, 38, 46) else 0


TVORDER = "uksi/2013/1817/article/2"
GAMEORDER = "uksi/2014/1962/article/2"
BOTH = TVORDER + "/2 + " + GAMEORDER + "/3"
ASSENT_BOUNDS = {
    "section": {
        25: "schedule/9/paragraph/6",
        38: "section/38/2",
        43: "section/43/6",
        46: "uksi/2015/674/article/2",
        47: "section/47/4",
        50: "section/50/5",
        79: "schedule/30",
        175: "section/175/2",
        179: "section/179/8",
        180: "section/180/7",
        181: "section/181/2",
        190: "schedule/37/paragraph/7",
        191: "section/191/2",
        200: "schedule/42",
        201: "section/201/5",
        202: "section/202/5",
        220: "schedule/47/paragraph/21",
        221: "section/221/2",
        229: "schedule/49/paragraph/8",
    },
    "schedule": {
        21: "uksi/2015/674/article/2",
        30: "schedule/30 paras 2,4,12,13",
        37: "schedule/37/paragraph/7",
        42: "schedule/42 paras 1,21",
        47: "schedule/47/paragraph/21",
        49: "schedule/49/paragraph/8",
    },
}


def route(subject_key):
    kind, n, j = subject_key
    require((kind == "section" and 1 <= n <= 236) or (kind == "schedule" and 1 <= n <= 51), "Unknown source")

    def answer(day, ref, status=EXACT):
        basis = ref if ref.startswith(("ukpga/", "uksi/")) else ACT + "/" + ref
        if status == BOUND:
            basis += " + " + DEFAULT
        return status, day, basis

    if n in ASSENT_BOUNDS[kind]:
        return answer(ASSENT, ASSENT_BOUNDS[kind][n], BOUND)
    if kind == "section":
        if n == 86:
            return answer(RETRO, RETRO_BASIS)
        if n == 8:
            return answer(APRIL, "section/8/6")
        if n == 52:
            if j in (0, 6):
                return HOLD, "", "pensionRepeal"
            if j == 2:
                return answer("2015-04-06", "section/52/11")
            if j <= 9:
                return answer(APRIL, "section/52/10")
        if n == 219 and j <= 1:
            return HOLD, "", "fundRegulations"
        if n == 36:
            if j == 1:
                return answer(TV, TVORDER + "/1", BOUND)
            if j == 2:
                return answer(VIDEO, GAMEORDER + "/1", BOUND)
            return answer(VIDEO, BOTH if j == 3 else TVORDER + " + " + GAMEORDER, BOUND)
        if n == 14:
            return answer(OCT, "uksi/2013/2796/article/2", BOUND)
        if n == 55:
            return answer(SEPT, "uksi/2013/1755/article/2", BOUND)
        if n == 66:
            return answer(SEPT, "uksi/2013/1815/article/2", BOUND)
        if n == 77:
            return answer(JAN, "schedule/29/paragraph/52", BOUND)
        if n in (182, 203):
            return answer(JAN, f"section/{n}/" + ("6" if n == 182 else "8"), BOUND)
        if n == 192:
            return HOLD, "", "prescribedPeriods"
    else:
        if n == 2 and j in (0, 31):
            return answer(OCT, "uksi/2013/2796/article/2", BOUND)
        if n == 9 and j in (0, 6):
            return answer(ASSENT, "schedule/9/paragraph/6/2 + " + DATE_ORDER + "/article/2", BOUND)
        if n == 16:
            return answer(TV, TVORDER + "/1", BOUND)
        if n == 17:
            return answer(VIDEO, GAMEORDER + "/1", BOUND)
        if n == 18:
            return answer(VIDEO, BOTH, BOUND)
        if n == 23:
            return answer(SEPT, "uksi/2013/1755/article/2", BOUND)
        if n == 29 and (j == 0 or 3 <= j <= 50):
            return answer(JAN, "schedule/29/paragraph/52", BOUND)
        if n == 38:
            if j in (0, 2, 3, 4):
                return HOLD, "", "prescribedPeriods"
            if j == 6:
                return answer(ASSENT, "schedule/38/paragraph/8/1", BOUND)
        if n == 46 and j in (0, 116):
            return HOLD, "", "fundRegulations"
    return answer(ASSENT, DEFAULT)


APPOINTMENTS = {
    "uksi/2013/1755": (
        "paragraph 38 of Schedule 23",
        ("amendments made by Schedule 23", "1st September 2013"),
        SEPT,
        34,
    ),
    "uksi/2013/1815": ("section 66(4)", ("section 66", "1st September 2013", "disposals on or after"), SEPT, 1),
    "uksi/2013/1817": (
        "paragraph 2(2) of Schedule 16 and paragraph 22(1) of Schedule 18",
        ("not already brought into force", "so far as relating to television tax relief", "19th July 2013"),
        TV,
        19,
    ),
    "uksi/2013/2796": ("paragraph 31(2) of Schedule 2", ("paragraph 31(1)", "31st October 2013"), OCT, 1),
    "uksi/2014/1962": (
        "paragraphs 2 and 3 of Schedule 17 and paragraph 22 of Schedule 18",
        (
            "not already brought into force",
            "specified day",
            "so far as relating to video games development tax relief",
            "1st April 2014",
        ),
        VIDEO,
        20,
    ),
    "uksi/2015/674": (
        "paragraph 9(2) and 9(3)(a) of Schedule 21",
        ("so far as not already brought into force", "treated as having come into force on 1st April 2010"),
        "2010-04-01",
        7,
    ),
}


def orders(s, a, d, records, annual):
    controls = json.loads(ORDERS.read_bytes())["orders"]
    dates = [r for r in records if r["type"] in ("coming into force", "Appointed Day(s)")]
    require(len(dates) == 82, "Check appointment stages")
    details = {}
    for owner, (power, terms, day, count) in APPOINTMENTS.items():
        doc = s.document(owner, "made")
        preamble = words(next(doc.root.iter(LEG + "SecondaryPreamble")))
        hist = feed_for(s, owner)
        require(
            power in preamble and "Finance Act 2013" in preamble and "Treasury" in preamble,
            "Enabling power changed",
        )
        require(
            hist == controls[owner]
            and hist["complete"]
            and not changes(s, hist, owner)
            and doc.digest == annual["official_source_hashes"][doc.url],
            "Review later order change",
        )
        article = text(doc, "article/2", *terms)
        entries = [r for r in dates if r["affecting_act"] == owner]
        require(
            len(entries) == count
            and all(
                r["affecting_label"].startswith("art. 2") and [e["day"] for e in r["stages"]] == [day]
                for r in entries
            ),
            "Recheck recorded dates",
        )
        details[owner] = {
            "power": power,
            "article": article,
            "day": day,
            "labels": [r["affected_label"] for r in entries],
        }
    require(
        {k for k in details["uksi/2013/1817"]["labels"] if k.startswith("Sch. 18")}
        == {k for k in details["uksi/2014/1962"]["labels"] if k.startswith("Sch. 18")}
        == {"Sch. 18 para. " + str(i) for i in range(1, 22) if i not in (2, 11, 17)},
        "Check split purposes",
    )
    text(a, "schedule/9/paragraph/6/2", "appointed date", "section 55(9)")
    text(document(s, OLD, ASSENT), "section/55/9", "order made by the Board")
    detail = text(document(s, DATE_ORDER, "made"), "article/2", "section 55 Finance Act 1995", "6th April 2013")
    hist = feed_for(s, DATE_ORDER)
    require(hist["complete"] and not changes(s, hist, DATE_ORDER), "Check earlier order")
    details[DATE_ORDER] = {"article": detail, "day": APRIL, "power": OLD + "/9"}
    (note,) = [words(q) for q in d.root.iter(LEG + "Commentary") if words(q).startswith("S. 66 in force")]
    require("disposals after that date" in note, "Revisit editorial wording")
    details["uksi/2013/1815"]["editorial_note"] = note
    return details


def controls(s, a):
    ia = document(s, IA, ASSENT)
    text(ia, "section/4/a", "particular day", "beginning of that day")
    text(ia, "section/4/b", "where no provision is made", "day on which the Act receives the Royal Assent")
    text(ia, "section/22/1", "any Act passed after")
    text(ia, "section/26", "1st January 1979")
    require(read_assent(a) == {"day": ASSENT, "printed_dates": (ASSENT,)}, "Different assent")
    for path, terms in {
        "section/8/6": ("This section is treated as having come into force on 6 April 2013",),
        "section/36": ("Schedule 16", "Schedule 17", "Schedule 18"),
        "section/38/2": ("16 January 2012", "22 November 2012"),
        "section/52/6": ("Omit section 202",),
        "section/52/10": ("Subsections (1)", "(3) to (5)", "(7) to (9)", "6 April 2013"),
        "section/52/11": ("Subsection (2)", "6 April 2015"),
        "section/52/12": ("6 April 2016", "except", "section 202(5)", "Treasury may appoint"),
        "section/66/4": ("Treasury by order",),
        "section/86/4": ("This section is treated as having come into force on 20 March 1993.",),
        "section/86/5": (
            "Part 4 of the Petroleum Act 1998",
            "Part 1 of the Petroleum Act 1987",
            "same time as this section",
        ),
        "section/86/6": ("only reason", "section 65 of IHTA 1984"),
        "section/181/2": ("6 pm on 20 March 2013",),
        "section/182/6": ("1 January 2014",),
        "section/203/8": ("1 January 2014",),
        "section/218": ("Schedule 45", "split years"),
        "section/219/1": ("Schedule 46",),
        "schedule/2/paragraph/31/2": ("Treasury may by order appoint",),
        "schedule/16/paragraph/2": (
            "power conferred",
            "day on which this Act is passed",
            "not already brought into force",
        ),
        "schedule/16/paragraph/3": ("accounting periods beginning on or after 1 April 2013",),
        "schedule/17/paragraph/2": ("power conferred", "not already brought into force"),
        "schedule/17/paragraph/3": ("day specified", "order made by the Treasury"),
        "schedule/18/paragraph/22": ("order made by the Treasury",),
        "schedule/18/paragraph/23": ("Part 15A", "1 April 2013", "Part 15B", "Schedule 17"),
        "schedule/21/paragraph/9": ("day on which this Act is passed", "not earlier than 1 April 2010"),
        "schedule/23/paragraph/38": ("Treasury by order",),
        "schedule/29/paragraph/51": ("Parts 1 and 2", "1 January 2014"),
        "schedule/29/paragraph/52": ("Part 3", "come into force on that date"),
        "schedule/34/paragraph/12": ("Schedule 56", "annual tax on enveloped dwellings"),
        "schedule/38/paragraph/7/1": (
            "paragraphs 2 to 4",
            "accounting periods beginning on or after 1 February 2014",
        ),
        "schedule/38/paragraph/8": ("11 December 2012", "day on which this Act is passed"),
        "schedule/46/paragraph/116/2": ("coming into force of regulations", "paragraph 136"),
        "schedule/49/paragraph/8": ("11 December 2012", "relevant day"),
    }.items():
        text(a, path, *terms)
    part = next(x for x in a.root.iter(LEG + "Part") if x.get("id") == "schedule-29-part-3")
    require(
        [e.get("id") for e in part.iter(LEG + "P1") if e.get("id", "").startswith("schedule-")]
        == [f"schedule-29-paragraph-{n}" for n in range(3, 51)],
        "Check Part 3 numbers",
    )
    cues = sorted(k for k, v in source_words(a, ACT).items() if CUE.search(" ".join(v)))
    require(len(cues) == 96, "Check timing references")
    return cues


def residence(a, d, emergency, records):
    scope = {
        1: ("UK as a whole", "income tax", "capital gains tax"),
        3: ("automatic residence test", "sufficient ties test"),
        4: ("neither",),
        5: ("at least one", "none of the automatic overseas tests"),
        7: ("at least 183 days",),
        8: ("91 (consecutive) days", "at least 30 days", "fewer than 30 days", "each of those homes"),
        9: ("365 days", "more than 75%", "35 or more", "at least 6"),
        10: ("dies in year X",),
        12: ("less than 16", "does not die"),
        13: ("less than 46",),
        14: ("less than 31", "less than 91", "not a day that is treated", "35 or more", "at least 6"),
        15: ("dies in year X", "less than 46"),
        16: ("dies in year X", "relevant modifications"),
        17: ("none of the automatic UK tests", "none of the automatic overseas tests"),
        18: (
            "More than 15 but not more than 45 At least 4",
            "More than 45 but not more than 90 At least 3",
            "More than 90 but not more than 120 At least 2",
            "More than 120 At least 1",
        ),
        19: (
            "More than 45 but not more than 90 All 4",
            "More than 90 but not more than 120 At least 3",
            "More than 120 At least 2",
        ),
        20: ("More than 15 but", "before 1 March", "whole months", "5 or more"),
        22: (
            "end of a day",
            "passenger",
            "leaves the UK the next day",
            "exceptional circumstances",
            "limited to 60",
        ),
        23: ("at least 3 UK ties", "more than 30", "deeming rule does not apply", "90-day tie"),
        31: ("country tie", "different type"),
        33: ("family tie", "disregarded"),
        34: ("at least 91 days", "fewer than 16 days", "at least 16 nights"),
        35: ("at least 40 days", "more than 3 hours"),
        37: ("more than 90 days",),
        38: ("greatest number", "one of those countries"),
        153: ("2013-14 or any subsequent tax year",),
        154: ("elect",),
    }
    for n, terms in scope.items():
        path = f"schedule/45/paragraph/{n}"
        text(a, path, *terms)
        text(d, path, *terms)
    entries = [r for r in records if r["affected_label"].startswith("Sch. 45 ")]
    temporary = [r for r in entries if r["affecting_act"] == "ukpga/2020/14"]
    require(
        len(entries) == 19 and len(temporary) == 11 and all(r["type"] == "modified" for r in temporary),
        "Check Schedule 45 changes",
    )
    text(emergency, "section/109/1", "2019-20", "not so resident", "2020-21")
    text(
        emergency,
        "section/109/4",
        "1 March 2020",
        "1 June 2020",
        "resident in a territory outside the UK",
        "medical or healthcare professional",
        "medicinal products",
        "Treasury may by regulations",
    )
    text(emergency, "section/109/5", "does not count as a qualifying day")
    text(emergency, "section/109/12", "not being present")
    return {
        "clauses": list(scope),
        "changes": [x["id"] for x in entries],
        "temporary": [x["id"] for x in temporary],
    }


# Each block identifies both the location of the insertion in the amending Act
# and the destination. Whole schedules include nested illustrative provisions.
INSERT = {
    "ukpga/2014/26": ("2014-07-17", r"section/(224|225)\b|schedule/2\b", {}),
    "ukpga/2015/11": ("2015-03-26", r"section/7[1-3]\b", {"section/73/3": "section/159A"}),
    "ukpga/2016/24": (
        "2016-09-15",
        r"section/(13[4-6]|15[6-8])\b",
        {
            "section/134/2": "section/144A",
            "section/135/7": "section/147A",
            "section/136/7": "section/157A",
            "section/157/2": "schedule/43A",
            "section/157/3": "schedule/43B",
            "section/158/3": "schedule/43C",
            "section/158/2": "section/212A",
            "section/158/6": "schedule/43/paragraph/1A",
            "section/158/8": "schedule/43/paragraph/4A",
            "section/158/9": "schedule/43/paragraph/4B",
        },
    ),
    "ukpga/2020/14": (
        "2020-07-22",
        r"section/(101|109)\b|schedule/14\b",
        {
            "schedule/14/paragraph/3": "section/209AA",
            "schedule/14/paragraph/4": "section/209AB",
            "schedule/14/paragraph/5": "section/209AC",
        },
    ),
    "ukpga/2021/26": (
        "2021-06-10",
        r"section/(90|124)\b|schedule/32\b",
        {
            "section/90/2": "section/150A",
            "schedule/32/paragraph/1": "schedule/43D",
            "schedule/32/paragraph/4": "section/209ABA",
            "schedule/32/paragraph/8": "section/212B",
            "schedule/32/paragraph/10/6": "schedule/43/paragraph/14",
        },
    ),
    "ukpga/2025/8": ("2025-03-20", r"section/55\b", {"section/55/2": "section/157B"}),
}


def insertion_controls(s, z, owner, pattern):
    hist = feed_for(s, owner)
    changes_to_source = changes(s, hist, owner)
    labels = pattern.replace("section/", r"s\. ").replace("schedule/", r"Sch\. ")
    require(
        hist["complete"] and not any(re.match(labels + "|Act$", r["affected_label"]) for r in changes_to_source),
        "Check changes affecting insertion",
    )
    cues = {k for k, v in source_words(z, owner).items() if re.match(pattern, k) and CUE.search(" ".join(v))}
    if owner == "ukpga/2014/26":
        text(z, "section/10", "31 December 2015", "Schedule 2")
        text(z, "schedule/2/paragraph/7/2/b", "The specified date” means")
        text(z, "section/224/5", "Schedule 33 to FA 2013")
        text(z, "section/225/3", "Schedule 33 to FA 2013")
    elif owner == "ukpga/2015/11":
        text(z, "section/72/5", "chargeable periods beginning on or after 1 April 2015")
        text(z, "section/73/6", "chargeable periods beginning on or after 1 April 2015")
    elif owner == "ukpga/2016/24":
        for sec, sub in [(134, 7), (135, 12), (136, 8)]:
            text(z, f"section/{sec}/{sub}", "chargeable periods beginning on or after 1 April 2016")
        text(z, "section/136/6", "heading")
        text(z, "section/136/7", "After section 157 insert", "157A")
        text(z, "section/156/3", "entered into at any time")
        text(z, "section/157/30", "entered into at any time")
        text(z, "section/158/15", "entered into on or after the day")
    elif owner == "ukpga/2020/14":
        text(z, "section/101", "section 209 of FA 2013")
        text(z, "schedule/14/paragraph/11", "notices given", "provisional counteraction notice")
        text(z, "schedule/14/paragraph/15", "date on which this Act is passed")
        require(cues == {f"schedule/14/paragraph/{n}" for n in range(10, 16)}, "Review notice timing")
        cues.clear()
    elif owner == "ukpga/2021/26":
        text(z, "section/90/3", "1 April 2021", "1 April 2020", "case A or case B")
        text(z, "section/124/2", "tax arrangements", "at any time")
    else:
        text(z, "section/55/3", "amendments made by this section", "30 October 2024")
        require(cues == {"section/55/3"}, "Review lease rule")
        cues.clear()
    require(not cues, "New commencement references in insertion")
    return len(changes_to_source)


def compared(e):
    # Some earlier documents format cells on separate lines, while revised
    # XML can put two cell contents directly next to each other.
    element = deepcopy(e)
    for x in element.iter():
        if x.tag in ("{http://www.w3.org/1999/xhtml}th", "{http://www.w3.org/1999/xhtml}td"):
            x.tail = " " + (x.tail or "")
    return fingerprint(element)


LOWER = {
    "ukpga/2014/26": {
        "schedule/2/paragraph/6/3": "section/7/1A",
        "schedule/2/paragraph/7/2/b": "schedule/1/paragraph/1/1A",
        "section/224/5": " ".join(f"schedule/33/paragraph/48/8{c}" for c in "ABC"),
        "section/224/6": "schedule/33/paragraph/49/4",
        "section/225/3": " ".join(f"schedule/33/paragraph/53/{i}" for i in [3, 4, 5]),
    },
    "ukpga/2015/11": {
        "section/71": "section/102/2A",
        "section/72/4": "section/110/2A section/110/2B",
        "section/73/2": "section/159/3A",
    },
    "ukpga/2016/24": {
        "section/135/4": "section/145/5",
        "section/156/1": " ".join(f"section/209{c}" for c in "ABCDEF"),
        "section/157/10": "section/214/2 section/214/3",
        "section/157/11": "schedule/43/paragraph/6/3",
        "section/158/4": "section/209/8 section/209/9 section/209/10",
    },
    "ukpga/2021/26": {
        "section/90/1/a": "section/150/3A",
        "schedule/32/paragraph/3/3": "section/209/6A",
        "schedule/32/paragraph/13/9/b": "schedule/43C/paragraph/9/1A",
    },
}


def additional_blocks(z, owner, first, day, records, original, current, decisions, review):
    for path, targets in LOWER.get(owner, {}).items():
        ref = owner + "/" + path
        block = node(z, path)
        (effect,) = [
            r
            for r in records
            if r["affecting_act"] == owner and r["type"] == "inserted" and r["affecting_refs"][-1]["path"] == ref
        ]
        roots = [q["path"] for q in effect["affected_refs"]]
        scoped = [ACT + "/" + x for x in targets.split()]
        require(scoped[0] in roots and scoped[-1] in roots, "Check insertion endpoints")
        for root in scoped:
            if root not in current or root not in first or root in original:
                continue
            ((actual, _),) = first[root]
            if actual is None:
                continue
            candidates = [
                e
                for b in block.iter(LEG + "BlockAmendment")
                for e in b.iter(actual.tag)
                if compared(e) == compared(actual)
            ]
            if len(candidates) != 1:
                continue
            n = 0
            for full, variants in first.items():
                if full not in current or not (full == root or full.startswith(root + "/")):
                    continue
                require(full not in original and full not in decisions, "Overlapping lower insertion")
                ((raw, v),) = variants
                require(
                    raw is not None
                    and v.scope.extent == TERRITORIES
                    and v.scope.start == day
                    and v.scope.marker == "ordinary"
                    and not v.dotted_text,
                    "Check dated text " + full,
                )
                decisions[full] = EXACT, day, ref + " + " + DEFAULT
                n += 1
            review["blocks"][path + " → " + root] = {"effect": effect["id"], "target": root, "addresses": n}


def additions(s, records, original, current, d):
    decisions = {}
    review = {}
    for owner, (day, pattern, blocks) in INSERT.items():
        z = document(s, owner, "enacted")
        require(read_assent(z) == {"day": day, "printed_dates": (day,)}, "Unexpected assent")
        n = insertion_controls(s, z, owner, pattern)
        first = evidence(document(s, ACT, day), ACT)
        rec = {"day": day, "controls": n, "blocks": {}}
        review[owner] = rec
        for path, relative in blocks.items():
            ref = owner + "/" + path
            base = ACT + "/" + relative
            matches = [
                r
                for r in records
                if r["affecting_act"] == owner
                and r["type"] == "inserted"
                and (
                    r["affected_refs"][-1]["path"] == base
                    or (
                        relative.startswith("schedule/43/paragraph/")
                        and r["affected_label"]
                        == "Sch. 43 para. " + relative.split("/")[-1] + " and cross-heading"
                    )
                )
            ]
            (effect,) = matches
            refs = [x["path"] for x in effect["affecting_refs"]]
            if relative == "section/157A":
                require(
                    refs == [owner + "/section/136/6"]
                    and any(
                        "S. 157A inserted" in words(q) and "s. 136(7)" in words(q)
                        for q in d.root.iter(LEG + "Commentary")
                    ),
                    "Check mismatched editorial reference",
                )
            else:
                require(ref in refs, "Insertion source differs")
            block = node(z, path)
            kind = "Schedule" if relative.startswith("schedule/") and relative.count("/") == 1 else "P1"
            items = [e for e in block.iter(LEG + kind) if e is not block]
            require(
                len(items) == 1 and base not in original and base in first and base in current,
                "Check block location",
            )
            ((target, _),) = first[base]
            require(
                target is not None and compared(target) == compared(items[0]),
                "Inserted wording differs " + relative,
            )
            info = {"effect": effect["id"], "target": base, "feed_references": refs, "addresses": 0}
            rec["blocks"][path] = info
            marker = day
            if relative == "section/157B":
                require(
                    any(
                        "S. 157B inserted (30.10.2024)" in words(q) and "55(2)(3)" in words(q)
                        for q in d.root.iter(LEG + "Commentary")
                    ),
                    "Check historical marker",
                )
                marker = "2025-01-17"
                info["inherited_version_marker"] = marker
            for full, variants in first.items():
                if full not in current or not (full == base or full.startswith(base + "/")):
                    continue
                require(full not in original and full not in decisions, "Overlapping insertion")
                ((raw, v),) = variants
                require(
                    raw is not None
                    and v.scope.extent == TERRITORIES
                    and v.scope.start == marker
                    and v.scope.marker == "ordinary"
                    and not v.dotted_text,
                    "Check inserted edition " + full,
                )
                decisions[full] = (
                    (BOUND, day, ref + " + " + owner + "/section/55/3")
                    if relative == "section/157B"
                    else (EXACT, day, ref + " + " + DEFAULT)
                )
                info["addresses"] += 1
        additional_blocks(z, owner, first, day, records, original, current, decisions, rec)
    return decisions, review


def revised(row, decision):
    old = row["start"]
    require(
        row["reported_later_effects"] is True
        and row["act"] == ACT
        and row["path"].startswith(ACT + "/")
        and row["territory"] in TERRITORIES,
        "Review target or later effects",
    )
    require(
        old in ([HOLD], [EXTENT])
        and not row["whole_days"]
        and not row["remainder_days"]
        and row["extent_reading"] == ("unresolvedExtent" if old == [EXTENT] else "insidePublishedExtent"),
        "Unexpected unresolved reading",
    )
    status, day, basis = decision
    if status == HOLD:
        return None
    deemed = row["path"] in {
        ACT + "/section/86" + k for k in ("", "/1", "/2", "/3", "/4", "/5", "/5/a", "/5/b", "/6")
    }
    if deemed:
        require(decision == (EXACT, RETRO, RETRO_BASIS), "Review whole-section deeming")
    else:
        require(
            status in (EXACT, BOUND) and "2013-01-01" <= day <= DAY and basis and basis != RETRO_BASIS,
            "Invalid conclusion",
        )
    return {
        "act": ACT,
        "path": row["path"],
        "territory": row["territory"],
        "prior": old,
        "start": [status, day],
        "basis": basis,
    }


def inventory(s, emit):
    require(digest(ANNUAL) == PRIOR, "Annual assessment changed")
    annual = json.loads(ANNUAL.read_bytes())
    require(
        annual["as_of"] == DAY
        and all(digest(p) == annual["capture_hashes"][p.name] for p in (CAPTURE, ORDERS))
        and digest(LEDGER) == annual["ledger_hashes"][LEDGER.name],
        "Annual sources changed",
    )
    a, h, d = [document(s, ACT, v) for v in ("enacted", ASSENT, DAY)]
    original, history, current = [evidence(y, ACT) for y in (a, h, d)]
    require(
        len(original) == 5777
        and original.keys() == history.keys()
        and len(current) == 6422
        and len(original.keys() | current.keys()) == 6495,
        "Check original inventory",
    )
    for edition_index in [history, current]:
        require(
            all(len(rows) == 1 and rows[0][1].scope.extent == TERRITORIES for rows in edition_index.values()),
            "Check original or later extent",
        )
    feed = json.loads(CAPTURE.read_bytes())["acts"][ACT]["effects"]
    records = changes(s, feed, ACT)
    require(feed["complete"] and len(records) == 358, "Check incoming effects")
    text(h, "section/86/4", "20 March 1993")
    text(d, "section/86/4", "20 March 1993")
    text(d, "schedule/1/paragraph/1/1A", "The specified date” means")
    data = {
        "as_of": DAY,
        "act": ACT,
        "assent": ASSENT,
        "effects": len(records),
        "in_force_denominator": None,
        "commencement_references": controls(s, a),
        "orders": orders(s, a, d, records, annual),
        "residence": residence(a, d, document(s, "ukpga/2020/14", "enacted"), records),
    }
    inserts, data["insertions"] = additions(s, records, original, current, d)
    require(len(inserts) == 667, "Unexpected inserted coverage")
    selections = {p: route(subject(p)) for p in original}
    require(
        all(history[p][0][1].scope.marker == "ordinary" for p, r in selections.items() if r[0] != HOLD),
        "Check prospective text",
    )
    tally = Counter()
    groups = Counter()
    pending = Counter()
    seen = set()
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if ACT.encode() not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            p = row["path"]
            key = p, row["territory"]
            require(key not in seen and (p in original or p in current), "Unknown or duplicate address")
            seen.add(key)
            require((row["start"] == [EXTENT]) == (p not in current), "Unexpected extent gap")
            decision = selections[p] if p in original else inserts.get(p, (HOLD, "", "laterAddress"))
            amendment = revised(row, decision)
            if amendment is None:
                pending[decision[2]] += 1
                continue
            tally[decision[0]] += 1
            tally["original" if p in original else "inserted"] += 1
            tally[row["start"][0]] += 1
            groups[row["start"][0], *decision[:2]] += 1
            emit(amendment)
    require(
        len(seen) == groups.total() + pending.total() == 25980 and groups[HOLD, EXACT, RETRO] == 36,
        "Incomplete annual partition",
    )
    scopes = Counter(subject(p) for p in original)
    data.update(
        {
            "resolutions": dict(tally),
            "pending": dict(pending),
            "initial": 25980,
            "resolved": groups.total(),
            "remaining": pending.total(),
            "groups": [
                {"before": k[0], "status": k[1], "day": k[2], "pairs": v} for k, v in sorted(groups.items())
            ],
            "original_scopes": [
                {"subject": list(k), "addresses": v, "route": list(route(k))} for k, v in sorted(scopes.items())
            ],
            "sources": dict(sorted(s.used.items())),
            "inputs": {
                str(p): digest(p)
                for p in [
                    ANNUAL,
                    CAPTURE,
                    ORDERS,
                    LEDGER,
                    MODEL,
                    Path("audit/finance_followup_2013.py"),
                    Path("audit/finance_followup_2014.py"),
                    Path("audit/tax_insertions_2017.py"),
                    Path("audit/provision_versions.py"),
                    Path("UKLaw/Legislation/FinanceTiming2013.lean"),
                    Path("UKLaw/Interpretation/ProvisionLifecycle.lean"),
                ]
            },
        }
    )
    return data


def proof(data):
    lines = [
        "import " + MODULE,
        "open Std.Time UKLaw.Interpretation.ProvisionLifecycle " + MODULE,
        "set_option maxHeartbeats 800000",
        "private def review : PlainDate := " + day_term(DAY),
        "",
    ]

    def check(expr):
        lines.append("example : " + expr + " := by decide +kernel")

    for item in data["original_scopes"]:
        kind, n, j = item["subject"]
        status, day, basis = item["route"]
        expr = f"{kind}Start {n} {j}"
        lines.append(f"-- {item['addresses']} original addresses, {basis}")
        check(expr + f" = .{status}" + (" " + day_term(day) if day else ""))
    for group in data["groups"]:
        day = day_term(group["day"])
        geo = "unresolvedExtent" if group["before"] == EXTENT else "insidePublishedExtent"
        args = f"[{day}] []" if group["status"] == EXACT else f"[] [{day}]"
        result = f".{group['status']} {day}"
        check(
            f"readStart review .{geo} [] [] = .{group['before']} ∧ "
            + f"readStart review .insidePublishedExtent {args} = {result} ∧ "
            + f"readOrdinary review ({result}) none true = .laterEffectNeedsReview"
        )

    def add(values, total):
        check(" + ".join(str(n) for n in values) + " = " + str(total))

    address_counts = [x["addresses"] for x in data["original_scopes"]]
    chunks = [address_counts[i : i + 40] for i in range(0, len(address_counts), 40)]
    for chunk in chunks:
        add(chunk, sum(chunk))
    add([sum(chunk) for chunk in chunks], 5777)
    for k in (EXACT, BOUND):
        add([v["pairs"] for v in data["groups"] if v["status"] == k], data["resolutions"][k])
    add([data["resolutions"][k] for k in (EXACT, BOUND)], data["resolved"])
    add([data["resolved"], data["remaining"]], 25980)
    add(
        [data["resolutions"]["original"], sum(n for k, n in data["pending"].items() if k != "laterAddress")],
        5777 * 4,
    )
    described = []
    for item in data["insertions"].values():
        counts = [x["addresses"] for x in item["blocks"].values()]
        add(counts, sum(counts))
        described.append(sum(counts) * 4)
    add(described, data["resolutions"]["inserted"])
    add([data["resolutions"]["inserted"], data["pending"]["laterAddress"]], 718 * 4)
    lines.append("""
open UKLaw.Legislation.FinanceFollowup2013.Residence
example : programme ⟨1993,3,19,by decide⟩ assent = .outside ∧
    programme ⟨1993,3,20,by decide⟩ assent = .act1987 ∧
    programme assent assent = .act1998 ∧
    section65Exclusion true false ∧ !section65Exclusion true true := by decide +kernel

example : !fuelAmendments true ⟨2014,1,31,by decide⟩ ∧ fuelAmendments true february ∧
    !fuelAmendments false february := by decide +kernel

private def recent : Ties := ⟨true, true, 0, false, true, 200⟩
private def slow : Work := ⟨365, 0, false, false⟩
private def abroad : Work := ⟨350, 105000, false, false⟩
private def f : Facts := ⟨true, ⟨45,0,0,31⟩, recent, [], false, slow, 0, none⟩
example : transit true true false ∧ !transit true true true ∧
    exceptional true true ∧ !exceptional true false ∧
    ordinaryDays ⟨80,3,61,0⟩ = 17 ∧ ordinaryDays ⟨80,3,60,0⟩ = 17 := by decide +kernel

example : emergencyDay ⟨2020,3,1,by decide⟩ true true true ∧
    !emergencyDay ⟨2020,4,6,by decide⟩ true true true ∧
    emergencyDay ⟨2020,6,1,by decide⟩ false true true ∧
    !emergencyDay ⟨2020,6,2,by decide⟩ false true true ∧
    !emergencyDay ⟨2020,5,1,by decide⟩ false true false := by decide +kernel

example : !accommodation 90 2 false ∧ accommodation 91 1 false ∧
    !accommodation 91 15 true ∧ accommodation 91 16 true ∧
    !ninety 90 90 ∧ ninety 91 0 ∧
    tieCount ⟨100,0,0,0⟩ { recent with greatestOtherMidnights := 100 } true false = 4 ∧
    tieCount ⟨100,0,0,0⟩ { recent with greatestOtherMidnights := 100 } false false = 3 := by decide +kernel

example : homeTest ⟨91,30,30,[29]⟩ ∧ !homeTest ⟨91,30,30,[29,30]⟩ ∧
    !homeTest ⟨91,29,30,[]⟩ ∧ !homeTest ⟨90,30,30,[]⟩ ∧
    hours abroad ∧ !hours {abroad with netMinutes := 104999} ∧
    !ukWork abroad 150 200 1 ∧ ukWork abroad 151 200 1 := by decide +kernel

example : countedDays f.days f.ties true = 45 ∧
    countedDays f.days {recent with priorNinetyWithoutDeeming := true} true = 46 ∧
    decideYear f = .insufficientTies ∧
    decideYear {f with ties := {recent with priorNinetyWithoutDeeming := true}} = .enoughTies ∧
    decideYear {f with recent := false, anyUKWorkWindow := true} = .automaticOverseas := by decide +kernel

example : !sufficient true false 45 3 0 ∧ sufficient true false 46 3 0 ∧
    !sufficient false false 90 3 0 ∧ sufficient false false 91 3 0 ∧
    !sufficient false false 120 2 0 ∧ sufficient false false 121 2 0 ∧
    band 45 6 = 22 ∧ sufficient true true 14 4 0 := by decide +kernel

example : overseasWork abroad 30 ⟨90,0,0,100⟩ ∧
    !overseasWork abroad 31 ⟨90,0,0,100⟩ ∧ !overseasWork abroad 30 ⟨91,0,0,0⟩ ∧
    !overseasWork {abroad with transportExclusion := true} 30 ⟨90,0,0,0⟩ ∧
    decideYear {f with days := ⟨183,0,0,0⟩} = .automaticUK := by decide +kernel
""")
    return "\n".join(lines)


def report(data):
    n = data["resolutions"]
    return f"""# Finance Act 2013

This follow-up resolves **{data["resolved"]:,} of {data["initial"]:,} previously open provision and territory pairs**. Each address is checked for England, Wales, Scotland and Northern Ireland. The [ledger](resolutions.jsonl.gz) records only new historical starts or bounds. All retain the annual flag for later changes. A historical start cannot establish that the provision remains operative in the wording shown on 11 December 2026.

| Source | Pairs |
| --- | ---: |
| Originally enacted addresses resolved | {n["original"]:,} |
| Later additions independently traced | {n["inserted"]:,} |
| Still open | {data["remaining"]:,} |

The results include {n[EXACT]:,} exact dates and {n[BOUND]:,} upper bounds. The [enacted Act](https://www.legislation.gov.uk/ukpga/2013/29/enacted) and its [Royal Assent edition](https://www.legislation.gov.uk/ukpga/2013/29/2013-07-17) have 5,777 original addresses. The latter establishes UK-wide published extent for all of them. That includes 73 addresses missing from the [later version](https://www.legislation.gov.uk/ukpga/2013/29/2026-12-11), resolving all 292 earlier gaps in extent.

## Commencement and application

[Interpretation Act 1978 s.4](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2013-07-17) gives the beginning of a specified day and, absent a commencement provision, the beginning of **17 July 2013**. The default depends on the legal reading of the exceptions in this pinned Act. The [receipt](coverage.json) indexes 96 timing references and records 358 changes, including 81 commencement entries and one additional appointed day. The six linked orders and the separate insurance order have complete searches with no recorded changes.

* [Section 86(4)](https://www.legislation.gov.uk/ukpga/2013/29/section/86/enacted) expressly deems the **whole section** in force on **20 March 1993**. All nine indexed addresses, or 36 pairs, carry that date. Section 86(5) redirects the earlier petroleum references for the purposes of section 58 IHTA 1984. Subsection (6) prevents a section 65 charge arising solely because the property ceases to be relevant property under this change. The 1993 date is a statutory fiction, not a publication date.
* [Section 8(6)](https://www.legislation.gov.uk/ukpga/2013/29/section/8/enacted) and [section 52(10)](https://www.legislation.gov.uk/ukpga/2013/29/section/52/enacted) expressly start their respective scopes on 6 April 2013. Section 52(11) sets 6 April 2015 for subsection (2). The rule for subsection (6) has an exception.
* Where the statute dates amendments to other enactments, the ledger generally uses a conservative bound for their source provision. It covers both the source's default date and the last established relevant day. See the [earlier timing proofs](../finance-timing/REPORT.md) for section 38's transitional language, section 181's precise 6 pm tobacco change, section 215 and Schedule 49. In particular, a retrospective tax condition does not on its own supply an earlier start for the whole source section.
* [SI 2013/1817](https://www.legislation.gov.uk/uksi/2013/1817/article/2/made) appoints 19 July 2013 for the remaining Schedule 16 amendments and the television aspect of Schedule 18. [SI 2014/1962](https://www.legislation.gov.uk/uksi/2014/1962/article/2/made) appoints 1 April 2014 for the remaining Schedule 17 amendments and the video games aspect of Schedule 18. The two orders cover the same 18 listed Schedule 18 paragraphs for complementary purposes. Only their combined evidence supports the later bound. The accounting period tests and straddling rules under Schedules 16–18 remain separate.
* [SI 2013/1755](https://www.legislation.gov.uk/uksi/2013/1755/article/2/made) and [SI 2013/1815](https://www.legislation.gov.uk/uksi/2013/1815/article/2/made) start the Schedule 23 and section 66 amendments on 1 September 2013. Section 66's editorial note describes disposals after that date. Article 2 expressly includes the day itself. [SI 2013/2796](https://www.legislation.gov.uk/uksi/2013/2796/article/2/made) appoints 31 October 2013 for Schedule 2 paragraph 31(1)'s amendment.
* [SI 2015/674](https://www.legislation.gov.uk/uksi/2015/674/article/2/made) deems the remaining Schedule 21 amendments effective from 1 April 2010. The order excludes powers already commenced on assent. [SI 2013/759](https://www.legislation.gov.uk/uksi/2013/759/article/2/made) sets 6 April 2013 under Finance Act 1995 section 55(9), supplying the reference in Schedule 9 paragraph 6. Neither dates the entire source Schedule to the earlier day.
* [Schedule 29 paragraphs 51–52](https://www.legislation.gov.uk/ukpga/2013/29/schedule/29/enacted) distinguish payments made from 1 January 2014 under Parts 1–2 from the commencement of amendments under Part 3. Sections 182 and 203 date amendments to 1 January 2014. Schedule 34 also activates other legislation for particular annual tax purposes, covered in the [2009 review](../../primary-2009/tax-appointments/REPORT.md).

**Thirteen original addresses remain open.** Section 52(6) leaves the repeal of FA 2004 section 202(5) to a Treasury appointment. The 6 April 2016 general rule cannot cover this exception. Schedule 46 paragraph 116(2) depends on the commencement of regulations under another Act. Schedule 38 paragraph 7(1) attaches the fuel amendments to prescribed accounting periods beginning on or after 1 February 2014. These reservations include mixed parents and the relevant introducing provisions.

## Later additions

Of 718 later-only addresses, the reader verifies 667 by comparing the enacted amender with a whole official edition at the amender's assent. Token, punctuation and numbered nesting checks run before projection, with spacing and typographic quotations normalised. The reader also checks affected entries and the amenders' own changes feeds. The remaining 51 addresses stay open. It never gives later material a date simply because it falls under an older parent.

| Inserting Act | Verified addresses | Scope |
| --- | ---: | --- |
| [Finance Act 2014](https://www.legislation.gov.uk/ukpga/2014/26/enacted) | 23 | Investment allowance and Schedule 33 appeals |
| [Finance Act 2015](https://www.legislation.gov.uk/ukpga/2015/11/enacted) | 30 | Valuation and relief declaration returns |
| [Finance Act 2016](https://www.legislation.gov.uk/ukpga/2016/24/enacted) | 417 | Dwellings reliefs and anti-abuse procedures, including Schedules 43A–43C |
| [Finance Act 2020](https://www.legislation.gov.uk/ukpga/2020/14/schedule/14/enacted) | 40 | Protective notices and related provisions |
| [Finance Act 2021](https://www.legislation.gov.uk/ukpga/2021/26/enacted) | 137 | Housing and partnerships, including Schedule 43D |
| [Finance Act 2025](https://www.legislation.gov.uk/ukpga/2025/8/section/55/enacted) | 20 | The insertion of section 157B is deemed effective on 30 October 2024. The ledger conservatively records a bound of 20 March 2025. |

An inserted provision can apply to earlier arrangements, specified chargeable periods, particular notices or limited cases. The original source address can persist after removal. In particular, [Finance Act 2020 Schedule 14](https://www.legislation.gov.uk/ukpga/2020/14/schedule/14/enacted) removes sections 209A–209F subject to the provisions there.

The change feed attributes section 157A to [Finance Act 2016 s.136(6)](https://www.legislation.gov.uk/ukpga/2016/24/section/136/enacted). Subsection (6) amends the heading. The inserting clause and later commentary agree on subsection (7). The reader records both references and follows the enacted clause. The closing quotation mark after “specified date” in [Schedule 1 paragraph 1(1A)](https://www.legislation.gov.uk/ukpga/2013/29/schedule/1/2026-12-11) also appears in the 2014 inserting XML. This comparison alone establishes no print error or continuing tax consequence.

## Statutory residence test

[Section 218 and Schedule 45](https://www.legislation.gov.uk/ukpga/2013/29/schedule/45/enacted) concern UK residence as a whole. Paragraph 153 applies Parts 1–2 for 2013–14 onward. Paragraph 154 also permits limited elections about previous tax years. [Lean](../../../../UKLaw/Legislation/FinanceFollowup2013.lean) checks automatic overseas priority, the 183-day test, UK homes, work thresholds, distinct ties, death-adjusted bands, day counting, transit and the 60-day exceptional-circumstances cap.

One [worked regression](Checked.lean) has a previous resident with 45 ordinary UK days and 31 qualifying day visits. The person has family and accommodation ties, no work or country tie, and a previous 90-day tie only after adding deemed days. Paragraph 23(5) excludes those previous deemed days when testing the three-tie gate. The 31st visit stays out and three ordinary ties fall short at 45 days. If a prior year instead exceeded 90 days without deeming, the gate is met. The 31st visit counts, three ties suffice at 46 days and, assuming no automatic test applies, the result changes.

[Finance Act 2020 s.109](https://www.legislation.gov.uk/ukpga/2020/14/section/109/enacted) introduced temporary modifications. The model tests eligibility for the additional exclusion from 1 March through 1 June 2020, including the additional prior-year condition from 6 April. The other modifications, such as those affecting homes and working days, must be reflected in the supplied facts.

The model assumes consistent preclassified days, disjoint exclusions, a complete set of qualifying home and work windows, established work and family findings, treatment of relevant travelling jobs, prior-year facts and the death-specific conditions. It does not infer exceptional circumstances, apply treaty overrides, resolve split years or compute liability. Python checks the XML and address matches. Lean checks the encoded consequences and counts. Text interpretation remains a legal judgment.

Replay from the official cache

    python -m audit.finance_followup_2013 --output .audit-cache/finance-followup-2013/replay --expect {OUTPUT}
"""


def run(output=OUTPUT, expected=None):
    subprocess.run(["lake", "build", MODULE], check=True)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as tmp:
        work = Path(tmp)
        with json_lines(work / "resolutions.jsonl.gz") as emit:
            data = inventory(OfficialSources(CACHE / "official", offline=True), emit)
        checked = work / "Checked.lean"
        checked.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(checked)], check=True)
        (work / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected:
            for p in work.iterdir():
                require(digest(p) == digest(expected / p.name), "Different " + p.name)
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["resolutions"])
