"""Finance Act 2014 historical commencements, selected insertions and remote gaming duty."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .finance_scope_2012 import CUE
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, edition
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources
from .tax_appointments_2009 import node, text
from .tax_insertions_2017 import evidence, signature

ACT = "ukpga/2014/26"
IA = "ukpga/1978/30"
DEFAULT = IA + "/section/4/b"
ASSENT = "2014-07-17"
DAY = str(AS_OF)
ROOT = Path("results") / DAY / "primary-2014"
PARENT = ROOT / "provision-assessment"
OUTPUT = ROOT / "finance-followup"
MODULE = "UKLaw.Legislation.FinanceFollowup2014"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ANNUAL = PARENT / "coverage.json"
CAPTURE = PARENT / "source-capture.json"
ORDERS = PARENT / "order-changes.json"
LEDGER = PARENT / "lifecycle.jsonl.gz"
PRIOR = "7b3a2929bbe3204fa33867b72e2f0cf1970f7312c675da071294af5bc0284208"
BASE = "2012-07-17"
PINS = {
    (IA, BASE): "384b32409d8f00f977859f0b1c90acd572604a04a9fffa7f9a0a0f6d198bca0b",
    (IA, DAY): "3fb5570ea5b09cad7996d72337d9a71928acbcaffe9045b77998443cb965c4a4",
    (ACT, "enacted"): "0e444e1bbb41d79e06adfd991b6e0e16df6c88cfc6bb137c46de474993b77523",
    (ACT, DAY): "939ea9d8b5a7ce9e75e5886747fc6dd6bdfa10cb09e3f44d23924bb87a06e421",
    (ACT, "2016-09-15"): "932d5bbbd587e326640049831b2ed0d3c06da13e4f52a762233da045e8330124",
    (ACT, "2021-06-10"): "46dce5af0adf98a32038acd5e2c58ee4760961a7345ca641102489d6f3f14a82",
    ("ukpga/2016/24", "enacted"): "4178ea28d4c629f3333344b5090ddd1f59d817afa1c5de173584ce0f065dd23f",
    ("ukpga/2021/26", "enacted"): "bd0c5a9a45a9a357d84df6b68b597109b3ee4e19368bdd237170a23afd1d0160",
    ("ukpga/2019/1", "enacted"): "23e1dfafa53165df3bcdabf26bbccc896af8bd43c8be5cfd336ce3f67029336e",
    ("ukpga/2026/11", "enacted"): "5b9d22185feaaa62d7059acd178dd329e87b4d97ce90a0365062ae339c8e9b9b",
}
JAN = "2015-01-01"
APR = "2015-04-06"
OCT = "2014-10-01"
DEC = "2014-12-01"
AUG = "2014-08-22"
EARLY = "2014-04-06"
SEP = "2014-09-01"
NEXT = "2014-07-18"
HOLD = "noWholeAuthorityLocated"
EXACT = "wholeStarted"
BOUND = "fullyStartedBy"
EXTENT = "extentUnresolved"


# The integer coordinates are only the distinguishing levels. The original XML
# inventory gates this classifier, so it cannot default a later insertion.
def subject(path):
    kind, num, *tail = path.removeprefix(ACT + "/").split("/")
    n = int(num)
    if kind == "section":
        return "section", n, int(tail[0]) if tail and n == 164 else 0, 0, False
    require(kind == "schedule" and (not tail or tail[0] == "paragraph"), "Noncanonical original")
    p = int(tail[1]) if tail and n in (4, 7, 9, 17, 18, 21, 24, 28, 37, 38) else 0
    sub = int(tail[2]) if len(tail) > 2 and (n, p) in ((7, 6), (38, 16)) else 0
    return kind, n, p, sub, sub == 10 and (len(tail) == 3 or tail[3] == "a")


def route(key):
    kind, n, j, k, includes_a = key

    def answer(day=ASSENT, path=DEFAULT, status=EXACT):
        basis = path if path.startswith(("ukpga/", "uksi/")) else ACT + "/" + path
        if status == BOUND:
            basis = f"{basis} + {DEFAULT}"
        return status, day, basis

    def bound(day, ref):
        return answer(day, ref, BOUND)

    def held(reason):
        return HOLD, "", reason

    if kind == "section":
        require(1 <= n <= 303, "Unexpected section")
        if n in (36, 86, 101, 196, 296):
            return held("mixedSchedule")
        if n == 164 and not j:
            return BOUND, DEC, ACT + "/section/198/1 + " + ACT + "/section/198/2/a"
        if n == 173 or n == 164 and j == 2:
            return answer(DEC, "section/198/2")
        if 125 <= n <= 198:
            return answer(ASSENT, "section/198/1")
        if n == 300:
            return answer("2017-12-01", "uksi/2017/1183/article/2")
        if n == 47:
            return answer(EARLY, "section/47/6")
        provisions = {
            12: (JAN, "uksi/2014/3226/article/2"),
            18: (APR, "uksi/2015/931/article/2"),
            32: (ASSENT, "uksi/2014/2880/article/2"),
            85: ("2015-04-01", "section/85/2"),
            89: (OCT, "section/89/10"),
            43: (ASSENT, "schedule/5/paragraph/15"),
            44: (ASSENT, "schedule/6/paragraph/10/2"),
            46: (SEP, "schedule/7/paragraph/8"),
            51: (ASSENT, "schedule/8"),
            52: (APR, "schedule/9/paragraph/47"),
            73: (ASSENT, "schedule/16/paragraph/6"),
            74: (NEXT, "schedule/17/paragraph/6"),
            91: (OCT, "schedule/19/paragraph/22"),
            99: (ASSENT, "schedule/20/paragraph/10"),
            115: (ASSENT, "schedule/24"),
            290: (OCT, "schedule/37"),
            298: ("2014-08-01", "schedule/39/paragraph/15"),
        }
        if n in provisions:
            return bound(*provisions[n])
        for number, clause in [
            (16, 11),
            (20, 4),
            (21, 9),
            (49, 4),
            (76, 6),
            (77, 2),
            (82, 4),
            (84, 2),
            (92, 4),
            (94, 12),
            (119, 5),
            (289, 6),
        ]:
            if n == number:
                return bound(ASSENT, f"section/{n}/{clause}")
        return answer()
    require(kind == "schedule" and 1 <= n <= 39, "Unexpected schedule")

    def para(p):
        return f"schedule/{n}/paragraph/{p}"

    if n == 4:
        return bound(AUG, "uksi/2014/2228/article/2") if 1 <= j <= 14 else held("theatreProspective")
    if n in (5, 6, 20):
        return bound(ASSENT, para({5: "15", 6: "10/2", 20: "10/1"}[n]))
    if n == 7:
        if j in (0, 7) or j == 6 and k in (0, 3):
            return bound(SEP, para("8/3"))
        if j in (2, 3, 4, 6):
            return bound(ASSENT, para("8/2" if j == 6 else "5/1"))
    if n == 8:
        return answer(EARLY, "schedule/8 paras 89,146,204,222,232")
    if n == 9:
        if not j:
            return bound(APR, para(47))
        if j <= 33 or 40 <= j <= 46 and j != 44:
            return answer(APR, para(47))
    if n == 16:
        return answer("2014-04-01", para(6))
    if n == 17:
        if j <= 1:
            return bound(NEXT, para("6/2"))
        if j <= 5 or j in (7, 10):
            return bound(ASSENT, para(6 if j <= 5 else 11))
    if n == 18:
        if not j or 4 <= j <= 10:
            return held("vehicleClasses")
        if j <= 3:
            return bound("2017-01-01", para(19))
    if n == 19:
        return bound(OCT, para(22))
    if n == 21:
        if j in (1, 2, 4, 5, 6, 7, 8, 9):
            return answer("2015-04-01", "uksi/2015/812/article/2")
        return held("storesPower")
    if n == 24:
        if j == 8:
            return answer("2014-04-28", para("12/3"))
        if j in (0, 3):
            return bound(ASSENT, para(4))
    if n in (27, 29):
        return answer(ASSENT, "section/198/1")
    if n == 28:
        return held("treasuryAppointment") if not j or 28 <= j <= 30 else answer(DEC, "section/198/2/c")
    if n == 37:
        if not j:
            return bound(OCT, "schedule/37 paras 13-16,19-22 + uksi/2014/2461/article/2")
        if 13 <= j <= 16 or 19 <= j <= 21:
            return bound(ASSENT if j <= 16 else OCT, para(j))
        if j == 22:
            return bound(OCT, "uksi/2014/2461/article/2")
    if n == 38 and (not j or j == 16 and (k in (0, 8, 11) or includes_a)):
        return held("scotlandAppointment")
    if n == 39:
        return bound("2014-08-01", para(15))
    return answer()


def document(s, owner, version):
    z = s.document(owner, version)
    require(z.digest == PINS[owner, version], "Recheck " + z.url)
    if version != "enacted":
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


def source_control(s, owner, patterns):
    z = document(s, owner, "enacted")
    hist = feed_for(s, owner)
    incoming = changes(s, hist, owner)
    require(
        hist["complete"] and not any(re.match(patterns + "|Act$", r["affected_label"]) for r in incoming),
        f"Review later changes to {owner}",
    )
    return z, len(incoming)


def gaming(s, a, d, records):
    controls = {}
    for owner, n, prior, rate, yr in [("ukpga/2019/1", 62, 15, 21, 2019), ("ukpga/2026/11", 86, 21, 40, 2026)]:
        z, count = source_control(s, owner, rf"s\. {n}\b")
        key = f"section/{n}"
        text(z, key + "/1", "155(3)", f"{prior}%", f"{rate}%")
        text(z, key + "/2", f"accounting periods beginning on or after 1 April {yr}")
        if yr == 2019:
            text(z, key + "/3", "is the sum of", "consisted only of those days", "on or after that date")
        else:
            text(z, key + "/3", "separate accounting periods")
            text(z, key + "/4", "apportioned", "on a time basis", "respective lengths")
        controls[owner] = count
    require(
        {(r["affecting_act"], r["type"]) for r in records if r["affected_label"] == "s. 155(3)"}
        == {(o, "word substituted") for o in controls},
        "Recheck rate amendments",
    )
    text(d, "section/155/3", "40%")
    for p, terms in {
        "154": ("electronic or other technology", "pooled prize gaming", "ordinary gaming"),
        "155": (
            "whether or not enforceable",
            "reasonable cause to believe",
            "15%",
            "treated as nil",
            "may be carried forward",
        ),
        "156": ("assigned", "otherwise than to provide prizes", "top-up payment", "appropriate proportion"),
        "157": ("subtract", "won (at any time) by chargeable persons"),
        "158": ("cease to be qualifying amounts", "withdraw"),
        "161": (
            "in or from the United Kingdom",
            "not capable",
            "not licensed bingo",
            "machine games duty",
            "no account",
        ),
        "165": ("3 consecutive months", "Commissioners may agree"),
        "186": ("usually lives", "legally constituted", "sufficient evidence"),
        "188": ("game of chance for a prize",),
        "191": ("equivalent amount in sterling",),
        "198/5": (
            "accounting periods beginning on or after 1 December 2014",
            "bets made",
            "bets determined",
            "begin to be played",
        ),
    }.items():
        text(a, "section/" + p, *terms)
    for p, terms in {
        1: ("30 November 2014",),
        5: ("30 November 2018", "is to be included", "Section 26F"),
        6: ("section 26G", "may be carried forward"),
        8: ("30 November 2018", "may be included", "Section 160"),
        9: ("games of chance that began to be played before", "section 16(1)"),
    }.items():
        text(a, "schedule/29/paragraph/" + str(p), *terms)
    return controls


PINS.update(
    {
        (ACT, "2017-11-16"): "d94ecc23057dd70924fe1eb0e6cc80a33361f8ec5ce45423e9b9f6310e52c49c",
        ("ukpga/2017/32", "enacted"): "24118b8f41650bc33abb14a9138fece8aafaf981502493c837f59f98603599e4",
        (ACT, ASSENT): "0765fae9afedf7e2dafa7da4b4d7caba32dcbe2fc437b41368d684325fbfd434",
        (ACT, "2015-03-26"): "64963d2fb6fd902620f1343c0b007cf47f0e26e0d1928c3e1783df8cbc348193",
        ("ukpga/2015/11", "enacted"): "3f33e79522f831ad190b21b8971f9b714e6624dc62a6eebb76f578be7c46dd74",
    }
)
LINKS = {
    "uksi/2014/2228": ("paragraph 16(2) of Schedule 4", "So far as not already", "22nd August 2014", AUG, 13),
    "uksi/2014/2461": ("paragraph 22(2) of Schedule 37", "paragraph 22(1)", "1st October 2014", OCT, 1),
    "uksi/2014/2880": ("section 32(4)", "purposes of section 32(4)", "1st April 2014", "2014-04-01", 1),
    "uksi/2014/3226": ("section 12(4)", "section 12", "1st January 2015", JAN, 1),
    "uksi/2015/812": (
        "paragraph 10(2) of Schedule 21",
        "Paragraphs 1, 2 and 4 to 9",
        "1st April 2015",
        "2015-04-01",
        8,
    ),
    "uksi/2015/931": ("section 18(5)", "section 18(2) to (4)", "6th April 2015", APR, 1),
    "uksi/2017/1183": ("section 300(3)", "section 300", "1st December 2017", "2017-12-01", 1),
}
# Each positive addition is an enacted numbered block, independently checked
# against an official dated consolidation. Blank schedule indicates a section.
INSERT = {
    "ukpga/2017/32": ("2017-11-16", r"s\. 46\b", {"section/46/3": ("", "159A"), "section/46/5": ("", "160A")}),
    "ukpga/2015/11": (
        "2015-03-26",
        r"s\. 11[89]\b|Sch\. 1[89]\b",
        {
            "schedule/18/paragraph/7": ("", "225A"),
            "schedule/18/paragraph/10/5": ("32", "6A"),
            "schedule/19/paragraph/4/3": ("34", "13A 13B 13C 13D"),
        },
    ),
    "ukpga/2016/24": (
        "2016-09-15",
        r"s\. 160\b",
        {
            "section/160/2": ("", "237A 237B 237C 237D"),
            "section/160/3": ("", "241A 241B"),
            "section/160/5": ("34A", " ".join(str(i) for i in range(1, 32))),
            "section/160/7": ("", "281A"),
            "section/160/11": ("36", "4A"),
            "section/160/14": ("36", "7A"),
            "section/160/16": ("36", "11A"),
        },
    ),
    "ukpga/2021/26": (
        "2021-06-10",
        r"s\. 1(19|21)\b|Sch\. (28|30)\b",
        {
            "schedule/28/paragraph/2": ("", "208A"),
            "schedule/28/paragraph/4": ("", "211A"),
            "schedule/28/paragraph/8": ("", "214A"),
            "schedule/28/paragraph/11": ("31", "4A"),
            "schedule/30/paragraph/1": ("", " ".join("236" + c for c in "ABCDEFGHIJK")),
            "schedule/30/paragraph/4": ("", "272A"),
            "schedule/30/paragraph/10": ("33A", "1 2 3 4 5"),
            "schedule/30/paragraph/20/1": ("", "239A"),
            "schedule/30/paragraph/21/1": ("", "244A"),
        },
    ),
}


def amendments(s, records):
    from .recovered_appointments import text as words

    controls = json.loads(ORDERS.read_bytes())["orders"]
    dates = [r for r in records if r["type"] in ("coming into force", "having effect as specified")]
    require(len(dates) == 26, "Recheck appointments")
    details = {}
    for owner, (power, clause, date, day, count) in LINKS.items():
        doc = s.document(owner, "made")
        preamble = words(next(doc.root.iter(LEG + "SecondaryPreamble")))
        require(
            power in preamble
            and "Finance Act 2014" in preamble
            and ("Commissioners" if owner == "uksi/2015/812" else "Treasury") in preamble,
            "Recheck enabling power",
        )
        article = text(doc, "article/2", clause, date)
        entries = [r for r in dates if r["affecting_act"] == owner]
        require(
            len(entries) == count
            and all(
                r["affecting_label"] == "art. 2" and [e["day"] for e in r["stages"]] == [day] for r in entries
            ),
            "Recheck editorial stages",
        )
        hist = feed_for(s, owner)
        require(hist["complete"] and not changes(s, hist, owner), "Review order history")
        if owner == "uksi/2014/3226":
            require(
                doc.digest == "c77dbd09f9e53fa49946d1a5a335d21baa5f4995ec64e4bcafdf8bd8cfb0779b",
                "Changed medical treatment order",
            )
        else:
            require(
                hist == controls[owner]
                and doc.digest == json.loads(ANNUAL.read_bytes())["official_source_hashes"][doc.url],
                "Changed order source",
            )
        details[owner] = {
            "power": power,
            "article": article,
            "day": day,
            "labels": [r["affected_label"] for r in entries],
        }
    return details


def original_clocks(s, a):
    for date in (BASE, DAY):
        ia = document(s, IA, date)
        text(ia, "section/4/a", "particular day", "beginning of that day")
        text(ia, "section/4/b", "where no provision is made", "day on which the Act receives the Royal Assent")
        text(ia, "section/22/1", "any Act passed after")
        text(ia, "section/26", "1st January 1979")
    require(read_assent(a) == {"day": ASSENT, "printed_dates": (ASSENT,)}, "Recheck Royal Assent")
    for p, terms in {
        "section/12/4": ("have effect", "order made by the Treasury"),
        "section/18/5": ("subsections (2) to (4)", "have effect from such day"),
        "section/21/9": ("26 March 2014", "making regulations", "6 April 2014 for remaining purposes"),
        "section/32/4": ("principal photography", "not completed before"),
        "section/34/8": ("accounting periods beginning", "Schedule 17 to FA 2013"),
        "section/47/6": ("This section is treated as having come into force on 6 April 2014",),
        "section/77/2": ("6 pm on 19 March 2014",),
        "section/85/2": ("1 April 2015",),
        "section/89/10": ("1 October 2014",),
        "section/198/1": (
            "except sections 164(2), 173 and 196 and Schedule 28",
            "day on which this Act is passed",
        ),
        "section/198/2": ("1 December 2014", "paragraphs 1 to 27 and 31"),
        "section/198/3": ("Paragraphs 28 to 30", "Treasury may by order"),
        "section/198/4": ("only for specified purposes",),
        "section/300/3": ("Treasury may by order",),
        "schedule/4/paragraph/16": ("power to make regulations", "not already brought into force"),
        "schedule/4/paragraph/17": ("accounting periods beginning on or after 1 September 2014",),
        "schedule/7/paragraph/8/3": (
            "6(3) and 7",
            "1 September 2014 or, if later",
        ),
        "schedule/9/paragraph/47": ("Part 1 and paragraphs 40 to 43", "45 and 46", "6 April 2015"),
        "schedule/16/paragraph/6": ("This Schedule", "1 April 2014"),
        "schedule/17/paragraph/6/2": ("day after the day",),
        "schedule/18/paragraph/11": ("coming into force",),
        "schedule/18/paragraph/19": ("paragraphs 2 and 3", "1 January 2017"),
        "schedule/19/paragraph/22": ("1 October 2014",),
        "schedule/21/paragraph/10": ("power to make regulations", "not already brought into force"),
        "schedule/21/paragraph/11": ("Schedule 55 to FA 2009", "Schedule 56 to FA 2009"),
        "schedule/22/paragraph/23": ("supplies made on or after 1 January 2015",),
        "schedule/24/paragraph/12/3": ("Paragraph 8", "28 April 2014"),
        "schedule/37/paragraph/22/2": ("order made by the Treasury",),
        "schedule/38/paragraph/16/12": ("Secretary of State",),
        "schedule/38/paragraph/16/13": ("(10)(a) and (11)", "Treasury"),
        "schedule/39/paragraph/15": ("1 August 2014",),
    }.items():
        text(a, p, *terms)
    part = next(x for x in a.root.iter(LEG + "Part") if x.get("id") == "part-3")
    require(
        [e.get("id") for e in part.iter(LEG + "P1") if e.get("id", "").startswith("section-")]
        == [f"section-{n}" for n in range(125, 199)],
        "Check Part 3 numbers",
    )
    for part_no, p in enumerate((89, 146, 204, 222, 232), 1):
        clause = f"schedule/8/paragraph/{p}"
        part = next(x for x in a.root.iter(LEG + "Part") if x.get("id") == f"schedule-8-part-{part_no}")
        require(node(a, clause) in part.iter(), "Check deemed part")
        text(a, clause, "This Part is treated as having come into force on 6 April 2014")
    cues = {k: " ".join(v) for k, v in source_words(a, ACT).items() if CUE.search(" ".join(v))}
    require(len(cues) == 99, "Review commencement references")
    return sorted(cues)


def fingerprint(e):
    body, shape = signature(e)
    return re.findall(r"\w+|[^\w\s]", body), shape


def insertion_controls(z, owner):
    if owner == "ukpga/2017/32":
        text(z, "section/46/1", "Part 3 of FA 2014")
        text(z, "section/46/9", "accounting periods beginning on or after 1 August 2017")
    if owner == "ukpga/2015/11":
        text(z, "schedule/18/paragraph/12", "Section 225A(3)", "before or on or after")
        text(z, "schedule/19/paragraph/9", "period of three years ending")
    if owner == "ukpga/2016/24":
        text(z, "section/160/1", "Part 5 of FA 2014")
        text(z, "section/160/10", "Schedule 36", "(11) to (16)")
        for n in (20, 21, 22):
            text(z, f"section/160/{n}", "person" if n == 21 else "defeat")
    if owner == "ukpga/2021/26":
        text(z, "section/121/6", "other than", "20", "21", "27", "from the day on which this Act is passed")
        text(z, "schedule/28/paragraph/15", "penalty", "assessed")
        text(z, "schedule/30/paragraph/27/3", "conduct notices", "relevant transfers")
        text(z, "schedule/30/paragraph/20/2", "relevant transfers made on or after")
        text(z, "schedule/30/paragraph/21/3", "relevant transfers made on or after")


def inserted_paths(effect):
    """Select exact targets and expand only simple ordered numeric/letter siblings."""
    refs = effect["affected_refs"]
    paths = {q["path"] for q in refs if q["path"] and not re.fullmatch(ACT + r"/schedule/[^/]+", q["path"])}
    for q in refs:
        if not (last := q["up_to"]):
            continue
        parent, first = q["path"].rsplit("/", 1)
        end = last.rsplit("/", 1)[1]
        require(last.rsplit("/", 1)[0] == parent, "Not a sibling range")
        if first.isdecimal() and end.isdecimal():
            paths.update(f"{parent}/{k}" for k in range(int(first), int(end) + 1))
        elif (first, end) == ("ii", "v"):
            paths.update(parent + "/" + k for k in ("ii", "iii", "iv", "v"))
        else:
            require(first[:-1] == end[:-1] and first[-1].isupper() and end[-1].isupper(), "Review range")
            paths.update(parent + "/" + first[:-1] + chr(k) for k in range(ord(first[-1]), ord(end[-1]) + 1))
    return sorted(paths)


def lower_blocks(z, owner, records, first, current, original, decisions, day):
    scopes = {
        "ukpga/2015/11": ("schedule/18/", "schedule/19/"),
        "ukpga/2016/24": ("section/160/",),
        "ukpga/2017/32": ("section/46/",),
        "ukpga/2021/26": ("schedule/28/", "schedule/30/"),
    }
    accepted = []
    for effect in records:
        if effect["type"] != "inserted" or effect["affecting_act"] != owner or "(" not in effect["affected_label"]:
            continue
        ref = effect["affecting_refs"][-1]["path"]
        if not ref or not ref.removeprefix(owner + "/").startswith(scopes[owner]):
            continue
        for base in inserted_paths(effect):
            if base not in current or base not in first or base in original or base in decisions:
                continue
            ((target, v),) = first[base]
            if target is None or not re.fullmatch("P[2-7]", target.tag.removeprefix(LEG)):
                continue
            loc = node(z, ref.removeprefix(owner + "/"))
            matches = [
                part
                for block in loc.iter(LEG + "BlockAmendment")
                for part in block.iter(target.tag)
                if fingerprint(part) == fingerprint(target)
            ]
            if len(matches) != 1:
                continue
            addresses = []
            for full, variants in first.items():
                if full not in current or not (full == base or full.startswith(base + "/")):
                    continue
                require(full not in original and full not in decisions, "Overlapping lower insertion")
                ((raw, v),) = variants
                require(
                    raw is not None
                    and v.scope.extent == TERRITORIES
                    and v.scope.start == day
                    and v.scope.marker == "ordinary"
                    and not v.dotted_text,
                    "Check inserted edition",
                )
                decisions[full] = EXACT, day, ref + " + " + DEFAULT
                addresses.append(full)
            accepted.append({"path": base, "effect": effect["id"], "source": ref, "addresses": len(addresses)})
    return accepted


def additions(s, records, original, current):
    decisions = {}
    review = {}
    for owner, (day, pattern, blocks) in INSERT.items():
        z, count = source_control(s, owner, pattern)
        require(read_assent(z) == {"day": day, "printed_dates": (day,)}, "Different inserting Act day")
        insertion_controls(z, owner)
        declaration = pattern.replace(r"s\. ", "section/").replace(r"Sch\. ", "schedule/")
        cues = {
            path
            for path, v in source_words(z, owner).items()
            if re.match(declaration, path) and CUE.search(" ".join(v))
        }
        require(
            cues
            == ({"schedule/28/paragraph/15", "schedule/28/paragraph/16"} if owner == "ukpga/2021/26" else set()),
            "Check inserting commencement exceptions",
        )
        first = evidence(document(s, ACT, day), ACT)
        rec = {"day": day, "controls": count, "blocks": {}}
        review[owner] = rec
        for path, (schedule, numbers) in blocks.items():
            ref = owner + "/" + path
            (effect,) = [
                r
                for r in records
                if r["affecting_act"] == owner
                and r["affecting_refs"]
                and r["affecting_refs"][-1]["path"] == ref
                and r["type"] in ("inserted", "substituted for Sch. 34 para. 13")
            ]
            block = node(z, path)
            items = [e for e in block.iter(LEG + "P1") if e is not block]
            require([e.find(LEG + "Pnumber").text for e in items] == numbers.split(), "Recheck inserted numbering")
            info = {
                "effect": effect["id"],
                "target": effect["affected_label"],
                "verified": [],
                "withheld": [],
                "addresses": 0,
            }
            rec["blocks"][path] = info
            if schedule == "33A":
                base = ACT + "/schedule/33A"
                ((target, v),) = first[base]
                require(
                    base in current
                    and base not in original
                    and target is not None
                    and v.scope.extent == TERRITORIES
                    and v.scope.start == day
                    and v.scope.marker == "ordinary"
                    and fingerprint(next(block.iter(LEG + "Schedule"))) == fingerprint(target),
                    "Check inserted schedule",
                )
                decisions[base] = EXACT, day, ref + " + " + DEFAULT
                info["verified"].append(base)
                info["addresses"] += 1
            for number, item in zip(numbers.split(), items, strict=True):
                base = ACT + ("/schedule/" + schedule + "/paragraph/" if schedule else "/section/") + number
                require(
                    base not in original and base in first and len(first[base]) == 1, "Unexpected insertion scope"
                )
                target = first[base][0][0]
                if target is None or fingerprint(target) != fingerprint(item):
                    info["withheld"].append(base)
                    continue
                info["verified"].append(base)
                for full, variants in first.items():
                    if full not in current or not (full == base or full.startswith(base + "/")):
                        continue
                    require(full not in original and full not in decisions, "Overlapping insertion")
                    ((raw, v),) = variants
                    require(
                        raw is not None
                        and v.scope.extent == TERRITORIES
                        and v.scope.start == day
                        and v.scope.marker == "ordinary"
                        and not v.dotted_text,
                        "Check inserted edition",
                    )
                    decisions[full] = EXACT, day, ref + " + " + DEFAULT
                    info["addresses"] += 1
        rec["lower"] = lower_blocks(z, owner, records, first, current, original, decisions, day)
    require(
        [p for case in review.values() for block in case["blocks"].values() for p in block["withheld"]]
        == [ACT + "/schedule/34A/paragraph/25"],
        "Review failed numbering comparisons",
    )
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
    if old[0] == EXACT:
        require(old == list(decision[:2]), "Existing appointment conflicts with source")
        return None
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
    require(status in (EXACT, BOUND) and "2014-01-01" <= day <= DAY and basis, "Invalid conclusion")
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
        and digest(CAPTURE) == annual["capture_sha256"]
        and digest(ORDERS) == annual["order_effect_capture_sha256"]
        and digest(LEDGER) == annual["ledger_hashes"][LEDGER.name],
        "Annual sources changed",
    )
    a, h, d = [document(s, ACT, v) for v in ("enacted", ASSENT, DAY)]
    original, history, current = [evidence(y, ACT) for y in (a, h, d)]
    require(
        len(original) == 5513
        and original.keys() == history.keys()
        and len(current) == 6529
        and len(original.keys() | current.keys()) == 6717,
        "Check original inventory",
    )
    for edition_index in [history, current]:
        require(
            all(len(rows) == 1 and rows[0][1].scope.extent == TERRITORIES for rows in edition_index.values()),
            "Check original or later extent",
        )
    feed = json.loads(CAPTURE.read_bytes())["acts"][ACT]["effects"]
    records = changes(s, feed, ACT)
    require(feed["complete"] and len(records) == 446, "Check incoming effects")
    data = {
        "as_of": DAY,
        "act": ACT,
        "assent": ASSENT,
        "effects": len(records),
        "in_force_denominator": None,
        "commencement_references": original_clocks(s, a),
        "orders": amendments(s, records),
        "rate_act_effects_checked": gaming(s, a, d, records),
    }
    inserts, data["insertions"] = additions(s, records, original, current)
    selections = {p: route(subject(p)) for p in original}
    require(
        all(history[p][0][1].scope.marker == "ordinary" for p, r in selections.items() if r[0] != HOLD),
        "Check prospective text",
    )
    require(len(inserts) == 960, "Unexpected inserted coverage")
    tally = Counter()
    groups = Counter()
    pending = Counter()
    existing = Counter()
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
            if row["start"][0] == EXACT:
                existing[decision[1]] += 1
                continue
            if amendment is None:
                pending[decision[2]] += 1
                continue
            tally[decision[0]] += 1
            tally["original" if p in original else "inserted"] += 1
            tally[row["start"][0]] += 1
            groups[row["start"][0], *decision[:2]] += 1
            emit(amendment)
    require(
        len(seen) == 26868 and existing.total() == 128 and groups.total() + pending.total() == 26740,
        "Incomplete annual partition",
    )
    scopes = Counter(subject(p) for p in original)
    data.update(
        {
            "resolutions": dict(tally),
            "previous": dict(existing),
            "pending": dict(pending),
            "initial": 26740,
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
                    Path("audit/finance_followup_2014.py"),
                    Path("audit/tax_insertions_2017.py"),
                    Path("audit/provision_versions.py"),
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
        "",
    ]

    def check(expr):
        lines.append("example : " + expr + " := by decide +kernel")

    for item in data["original_scopes"]:
        kind, n, j, k, contains = item["subject"]
        status, day, basis = item["route"]
        expr = (
            f"sectionStart {n} {j}" if kind == "section" else f"scheduleStart {n} {j} {k} {str(contains).lower()}"
        )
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
    add([sum(chunk) for chunk in chunks], 5513)
    for k in (EXACT, BOUND):
        add([v["pairs"] for v in data["groups"] if v["status"] == k], data["resolutions"][k])
    add([data["resolutions"][k] for k in (EXACT, BOUND)], data["resolved"])
    add([data["resolved"], data["remaining"]], 26740)
    add(
        [data["resolutions"]["original"], 128, sum(n for k, n in data["pending"].items() if k != "laterAddress")],
        5513 * 4,
    )
    described = []
    for item in data["insertions"].values():
        counts = [x["addresses"] for x in [*item["blocks"].values(), *item["lower"]]]
        add(counts, sum(counts))
        described.append(sum(counts) * 4)
        check(
            "readStart review .insidePublishedExtent ["
            + day_term(item["day"])
            + "] [] = .wholeStarted "
            + day_term(item["day"])
        )
    add(described, data["resolutions"]["inserted"])
    add([data["resolutions"]["inserted"], data["pending"]["laterAddress"]], 1204 * 4)
    lines.append("""
private def old : PlainDate := ⟨2014,11,30,by decide⟩
private def cutoff : PlainDate := ⟨2018,11,30,by decide⟩
private def g : Game := ⟨.company false true, true, true, false, true, .none, false, false⟩

example : application .betMade december old december old = false ∧
    application .betDetermined december old december old = true ∧
    application .gameBegan december old december old = false ∧
    application .gameBegan december old december december = true := by decide +kernel

example : included g ∧ !included { g with player := .company false false } ∧
    !included { g with facilitiesUsableInOrFromUK := false } ∧
    !included { g with overlap := .expresslyExcepted } ∧
    included { g with overlap := .expresslyExcepted, unlicensedBingo := true } ∧
    included { g with overlap := .exceptedMachineGamesDuty } := by decide +kernel

example : earlierPrize ⟨2018,9,1,by decide⟩ cutoff old true false false false = .requiredOldValue ∧
    earlierPrize ⟨2018,9,1,by decide⟩ cutoff old false false true true = .permittedNewValue ∧
    earlierPrize ⟨2018,9,1,by decide⟩ ⟨2018,12,1,by decide⟩ old true false false false = .outside ∧
    earlierPrize december december december true false false false = .outside := by decide +kernel

example : calculate ⟨100,80,5,10,40,65,1⟩ 3 0 = some ⟨0,12⟩ ∧
    calculate ⟨100,80,5,10,40,35,1⟩ 3 2 = some ⟨19,1⟩ ∧
    calculate ⟨100,80,5,10,40,35,1⟩ 3 4 = none := by decide +kernel

private def mar19 : PlainDate := ⟨2019,3,31,by decide⟩
private def mar26 : PlainDate := ⟨2026,3,31,by decide⟩
example : duty old old (.total 100) = none ∧
    duty mar19 mar19 (.total 100) = some ⟨1500,100⟩ ∧
    duty mar19 rate19 (.total 100) = none ∧
    duty mar19 rate19 (.reconstructed 80 20) = some ⟨1620,100⟩ ∧
    duty rate19 rate19 (.total 100) = some ⟨2100,100⟩ := by decide +kernel

example : duty mar26 rate26 (.reconstructed 80 20) = none ∧
    duty mar26 rate26 (.total 100) = some ⟨6100,200⟩ ∧
    duty ⟨2026,3,1,by decide⟩ ⟨2026,5,31,by decide⟩ (.total 9200) = some ⟨28437200,9200⟩ ∧
    duty rate26 rate26 (.total 100) = some ⟨4000,100⟩ ∧
    duty rate26 mar26 (.total 100) = none := by decide +kernel
""")
    return "\n".join(lines)


def report(data):
    n = data["resolutions"]
    return f"""# Finance Act 2014

The follow-up resolves **{data["resolved"]:,} of {data["initial"]:,} open address and territory pairs** as historical commencement questions. The earlier assessment's 128 positive readings remain unchanged. The [resolution ledger](resolutions.jsonl.gz) contains only additions. The [receipt](coverage.json) records source hashes and exceptions.

| Measure | Pairs |
| --- | ---: |
| Exact start, including express deemed starts | {n[EXACT]:,} |
| Fully started by a known day | {n[BOUND]:,} |
| Still open | {data["remaining"]:,} |

All new readings preserve the annual flag for later changes. A start under an original address gives no assurance that today's wording is unchanged or in force. An address can be reused. No present-day in-force fraction follows.

## Source and application dates

The [enacted Act](https://www.legislation.gov.uk/ukpga/2014/26/enacted) and its [17 July 2014 edition](https://www.legislation.gov.uk/ukpga/2014/26/2014-07-17) have the same 5,513 indexed addresses. The latter supplies UK-wide extent for the original addresses, including the 188 absent from the [11 December 2026 edition](https://www.legislation.gov.uk/ukpga/2014/26/2026-12-11). This resolves all {n[EXTENT]} extent gaps. Extent of the source Act does not determine where a particular tax applies.

[Interpretation Act 1978 s.4](https://www.legislation.gov.uk/ukpga/1978/30/section/4) starts a provision at the beginning of the appointed day, or at the beginning of the assent day in the absence of commencement provision. The default assumes the reviewed exceptions exhaust the relevant clocks in this pinned Act. The reader indexes 99 timing references and examines all 446 published effects. These include 25 commencement entries and one effect-date entry connected to seven orders. All seven searches for changes to those orders returned no entries.

* [Section 47(6)](https://www.legislation.gov.uk/ukpga/2014/26/section/47/enacted), each of the five Parts of [Schedule 8](https://www.legislation.gov.uk/ukpga/2014/26/schedule/8/enacted) and Schedule 16 paragraph 6 expressly deem the section, Part or Schedule to have started earlier. Schedule 24 paragraph 12(3) does so for paragraph 8. Those dates govern despite the XML document date. Schedule 9 paragraph 47 singles out Part 1 and paragraphs 40–43, 45 and 46 for 6 April 2015.
* Where the statute dates the amendments, a bound uses the later of assent and the last established relevant day. Some child provisions inherit a conservative parent bound. For example, section 21(9) distinguishes regulations on 26 March 2014 from remaining purposes on 6 April. [Section 77(2)](https://www.legislation.gov.uk/ukpga/2014/26/section/77/enacted) specifies **6 pm** on 19 March for the table amendment. The ledger does not backdate the source section to midnight. Schedule 17 paragraph 6(2) singles out an insertion on the day after assent.
* [SI 2014/2880](https://www.legislation.gov.uk/uksi/2014/2880/article/2/made) specifies 1 April 2014 for the film photography test in section 32(4). The ledger keeps a bound at assent. [SI 2014/3226](https://www.legislation.gov.uk/uksi/2014/3226/article/2/made) and [SI 2015/931](https://www.legislation.gov.uk/uksi/2015/931/article/2/made) date the effect of the amendments in sections 12 and 18(2)–(4). The source sections receive bounds only. Section 18(5) omits “by” after “made” in the original XML. The order expressly identifies the amendments. Accounting periods in section 34 and supplies in Schedule 22 paragraph 23 are separate application tests.
* [SI 2014/2228](https://www.legislation.gov.uk/uksi/2014/2228/article/2/made) starts the remaining Schedule 4 amendments on 22 August 2014 after the early regulation powers. The ordinary application window is keyed to 1 September accounting periods. [SI 2014/2461](https://www.legislation.gov.uk/uksi/2014/2461/article/2/made) starts the Schedule 37 paragraph 22(1) amendment on 1 October 2014. [SI 2015/812](https://www.legislation.gov.uk/uksi/2015/812/article/2/made) and [SI 2017/1183](https://www.legislation.gov.uk/uksi/2017/1183/article/2/made) confirm earlier positive readings for parts of Schedule 21 and section 300.
* [Section 198](https://www.legislation.gov.uk/ukpga/2014/26/section/198/enacted) starts Part 3 on assent except sections 164(2), 173 and 196 and Schedule 28. Subsection (2) starts the first two exceptions, Schedule 28 paragraphs 1–27 and 31 and the corresponding section 196 purpose on 1 December 2014. The parent section 164 is fully started by that day. Section 196 retains a reserved purpose.

The 74 original addresses still open include sections 36, 86, 101, 196 and 296, their mixed Schedules, prospective text in Schedules 4 and 21, the vehicle-class commencement provisions in Schedule 18, the Treasury route for Schedule 28 paragraphs 28–30 and the separate appointment routes in Schedule 38 paragraph 16. The last includes the mixed parent of (10)(a) and (b). A later omission or power-only stage cannot establish a full start.

## Later additions

Of 1,204 addresses found only in the dated set, 960 are individually traced to later amendments. For each accepted block, the reader checks the published change, the amending text and assent day, and the same numbered material in a whole official edition at that day. It compares tokens, punctuation and nested labels, normalising quotation styles and spaces. It excludes later descendants absent from the insertion-day edition. The four source Acts also have complete changes searches. The remaining 244 later addresses include changes within existing paragraphs and reused numbers. For example, the example in Schedule 34A paragraph 25 has different label markup between the two XML texts. Its block and the mixed Schedule parent are withheld.

| Inserting Act | Addresses | Application considerations |
| --- | ---: | --- |
| [Finance Act 2015, Schedules 18 and 19](https://www.legislation.gov.uk/ukpga/2015/11/schedule/18/enacted) | 108 | Prior consents and claims, threshold conditions and three-year windows remain separate. |
| [Finance Act 2016, s.160](https://www.legislation.gov.uk/ukpga/2016/24/section/160/enacted) | 361 | Defeat notices and Schedule 34A are subject to the timing and attribution rules in subsections (20)–(25). |
| [Finance (No. 2) Act 2017, s.46](https://www.legislation.gov.uk/ukpga/2017/32/section/46/enacted) | 25 | The amendments apply to periods beginning from 1 August 2017 despite assent on 16 November. |
| [Finance Act 2021, Schedules 28 and 30](https://www.legislation.gov.uk/ukpga/2021/26/section/121/enacted) | 466 | The assessment trigger, relevant transfer tests and conduct notice dates remain separate. |

## Remote gaming duty

The [Lean model](../../../../UKLaw/Legislation/FinanceFollowup2014.lean) separates commencement from the section 198(5) application test. Both the accounting period and the game must begin on or after 1 December 2014 for that route. Chargeable persons, UK connection, overlap with other duties, pooled and ordinary profit, retained prizes, negative aggregates and elected loss deductions are conditional rules based on [sections 154–162](https://www.legislation.gov.uk/ukpga/2014/26/section/155/enacted) as enacted. [Schedule 29](https://www.legislation.gov.uk/ukpga/2014/26/schedule/29/enacted) paragraphs 5 and 8 distinguish required and permitted inclusion of certain earlier prizes in transitional periods ending by 30 November 2018. Paragraph 6(7) permits a qualifying unused legacy loss. Paragraph 9 preserves earlier charging provisions, subject to the preceding transitions.

The rate changes use two different calculations. [Finance Act 2019 s.62](https://www.legislation.gov.uk/ukpga/2019/1/section/62/enacted) reconstructs each side of 1 April 2019. For independent taxable amounts of £80 before and £20 after, 15% plus 21% on the respective amounts gives **£16.20**. [Finance Act 2026 s.86](https://www.legislation.gov.uk/ukpga/2026/11/section/86/enacted) apportions one base by time across 1 April 2026. A £9,200 base from 1 March to 31 May splits into 31 days at 21% and 61 days at [40%](https://www.legislation.gov.uk/ukpga/2014/26/section/155/2026-12-11), giving **£3,091**. The kernel tests reject a single combined base for the first split and independent bases for the second.

These calculations assume valid periods, resolved legal classifications and proportion adjustments, no unmodelled regulatory overrides, and exact amounts in a common sterling unit. Later changes to the tax base, including free plays, notices, valuation, allocation of earlier losses and rounding remain inputs. A rate result does not determine an operator's liability.

## Verification

Python binds source text and address identities, checks both editions and keeps each annual row immutable. [Checked.lean](Checked.lean) evaluates the {len(data["original_scopes"])} distinct original timing inputs and all distinct lifecycle transitions, reconciles multiplicities, and checks tax boundaries. Neither the XML reader nor the legal interpretation is proved by the kernel.

Replay with the pinned cache and compiled Lean dependencies

    python -m audit.finance_followup_2014 --output .audit-cache/finance-followup-2014/replay --expect {OUTPUT}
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
