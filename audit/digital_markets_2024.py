"""Reconcile historical DMCC starts and selected consumer protections with the pinned 2024 ledger."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_events import reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .provision_versions import TERRITORIES
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

ROOT = Path("results") / str(AS_OF) / "primary-2024"
OUTPUT = ROOT / "digital-markets"
MODEL = Path("UKLaw/Legislation/DigitalMarkets2024.lean")
MODULE = "UKLaw.Legislation.DigitalMarkets2024"
ACT = "ukpga/2024/13"
TITLE = "Digital Markets, Competition and Consumers Act 2024"
SINGULAR = TITLE.replace("Consumers", "Consumer")
PDF_ROOT = WORK / "2024/digital-markets"
PDFS = {
    "ukpga_20240013_en.pdf": "6bba28f6cf3542012edff238fc951e8c6c53a35eb14dc9c7338d3e651d3aebfe",
    "ukpgacs_20240013_en_001.pdf": "92ac244c4e66c954600859bbca27ff1341cb03f419308b3b0a6cf871aa9fcf30",
    "ukpgacs_20240013_en_002.pdf": "8cd64c17b6b19068ecee7964546b9da0d6630289d97781457e121d3ebc211457",
}
ORDERS = ("uksi/2024/1226", "uksi/2025/272", "uksi/2026/284", "uksi/2026/1040")
OTHER = ("uksi/2026/259", "uksi/2026/263", "uksi/2026/386", "uksi/2026/1275")
ASSENT = "2024-05-24"
JAN, APR, SAVINGS, ADR = "2025-01-01", "2025-04-06", "2026-01-01", "2026-04-06"
CAPTURE, CONTROLS, LEDGER = (ROOT / p for p in ("source-capture.json", "order-changes.json", "lifecycle.jsonl.gz"))
PINS = {
    CAPTURE: "32c1a43d07542c30eaf79f26ba1d3cf876e6b5a818f8f3c097a1ec66376bbcfc",
    CONTROLS: "b20c37e73cffc8037883328af59cdd5fa825e3ee5d07a6dcb417cf0d73513c07",
    LEDGER: "7813d37113b8b80cf2eec076049ca74962743584ede9540e793c0d07fdf911c0",
}
INSERT = ACT + "/section/151/1/ha"
EARLY_A = (16, 27, 33)
EARLY_B = (5, 7, 9, 20, 24, 25, 26, 28, 29, 35, 43, 45)
REGIONS = {
    "uk": TERRITORIES,
    "gb": TERRITORIES[:3],
    "ew": TERRITORIES[:2],
    "ewNI": ("england", "wales", "northernIreland"),
    "ni": ("northernIreland",),
    "scotland": ("scotland",),
}
# (reviewed extent, source, extent anchor, words, target identities)
RULES = {
    "prescribed": ("gb", "uksi/2014/2418", "schedule", "Competition and Markets Authority", "schedule"),
    "cputr": (
        "uk",
        "uksi/2008/1277",
        "regulation-1",
        "Consumer Protection from Unfair Trading Regulations 2008",
        "regulation-1",
    ),
    "companies": (
        "uk",
        "ukpga/2006/46",
        "section-1299",
        "extend to the whole of the United Kingdom",
        "schedule-2",
    ),
    "competition": (
        "uk",
        "ukpga/1998/41",
        "section-76-4",
        "extends to Northern Ireland",
        "2 26A 28 28A 46 47C schedule-8 schedule-8A",
    ),
    "enterprise": (
        "uk",
        "ukpga/2002/40",
        "section-280",
        "Otherwise, this Act extends to England and Wales, Scotland and Northern Ireland",
        "22 33 39 51 96 103 109 124 131B 168 174 194 238 243 schedule-2 schedule-4 schedule-14 schedule-15",
    ),
    "criminal": ("uk", "ukpga/2001/16", "section-138-6", "Part 2", "50 57 63 64 65 66 schedule-1"),
    "directors": ("gb", "ukpga/1986/46", "section-24-1", "England and Wales and to Scotland", "9A"),
    "directorsNI": ("ni", "nisi/2002/3150", "article-13A", "competition", "article-13A"),
    "serious": ("ewNI", "ukpga/2005/15", "section-179-5", "sections 60 to 75", "71"),
    "rail": (
        "gb",
        "ukpga/1993/43",
        "section-154-4",
        "does not extend to Northern Ireland",
        "67 13B 15C 145 schedule-4A",
    ),
    "gas": ("gb", "ukpga/1986/44", "section-68", "does not extend to Northern Ireland", "36A 41EB"),
    "electricity": ("gb", "ukpga/1989/29", "section-113", "does not extend to Northern Ireland", "43 56CB"),
    "sanctions": (
        "uk",
        "ukpga/2008/13",
        "section-75",
        "England and Wales, Scotland and Northern Ireland",
        "schedule-3",
    ),
    "water": (
        "ew",
        "ukpga/1991/56",
        "section-223-3",
        "Except for the purpose of giving effect to any scheme under Schedule 2",
        "31 14B 16B schedule-15",
    ),
    "waterNI": (
        "ni",
        "nisi/2006/3336",
        "article-29",
        "concurrent functions",
        "article-29 article-23 article-27 article-265",
    ),
    "gasNI": ("ni", "nisi/1996/275", "article-23", "concurrent functions", "article-23"),
    "electricityNI": ("ni", "nisi/1992/231", "article-46", "concurrent functions", "article-46"),
    "energyNI": ("ni", "nisi/2003/419", "article-63", "information", "article-63 schedule-2"),
    "transport": ("uk", "ukpga/2000/38", "section-279", "Parts II and III", "86 schedule-9"),
    "markets": ("uk", "ukpga/2000/8", "section-430-1", "extends to Northern Ireland", "234I 234J schedule-17"),
    "prescription": ("scotland", "ukpga/1973/52", "section-25-4", "extends to Scotland only", "14 schedule-1"),
    "foreign": ("ew", "ukpga/1984/16", "section-7-4", "extends to England and Wales only", "1B"),
    "limitationNI": ("ni", "nisi/1989/1339", "article-51B", "time", "article-51B"),
    "oldCompetition": ("uk", "ukpga/1980/21", "section-33-8", "extends to Northern Ireland", "11B 11C 11D"),
    "aviation": (
        "uk",
        "ukpga/2012/19",
        "section-111",
        "England and Wales, Scotland and Northern Ireland",
        "60 61 62 63 schedule-6",
    ),
    "consumer": (
        "uk",
        "ukpga/2015/15",
        "section-99-4",
        "England and Wales, Scotland and Northern Ireland",
        "93 schedule-5 schedule-10",
    ),
    "reform": (
        "uk",
        "ukpga/2013/24",
        "section-102-3",
        "Part 3 extends to England and Wales, Scotland and Northern Ireland",
        "25 schedule-4",
    ),
    "banking": (
        "uk",
        "ukpga/2013/33",
        "section-147-1",
        "England and Wales, Scotland and Northern Ireland",
        "59 61",
    ),
    "energy": ("uk", "ukpga/2023/52", "section-333-5", "same extent as the provision", "204 schedule-16"),
    "equality": ("gb", "ukpga/2010/15", "section-217-2", "forms part of the law of Scotland", "140AA"),
    "communications": ("uk", "ukpga/2003/21", "section-411-5", "extends to Northern Ireland", "370 371 392 393"),
    "limitation": (
        "ew",
        "ukpga/1980/58",
        "section-41-4",
        "does not extend to Scotland or to Northern Ireland",
        "33B",
    ),
    "online": (
        "uk",
        "ukpga/2023/50",
        "section-239-1",
        "England and Wales, Scotland and Northern Ireland",
        "59 74",
    ),
    "ticket": ("gb", "uksi/2018/735", "regulation-1-2", "England and Wales and Scotland", "regulation-5"),
}
DATED = {
    "aviation",
    "consumer",
    "reform",
    "banking",
    "energy",
    "equality",
    "communications",
    "limitation",
    "online",
}
SPLITS = {
    12: {
        **dict.fromkeys(range(1, 6), "aviation"),
        6: "transport",
        7: "markets",
        8: "markets",
        9: "markets",
        10: "waterNI",
        11: "gasNI",
        12: "electricityNI",
        13: "communications",
        14: "communications",
        15: "communications",
        16: "communications",
        17: "electricity",
        18: "gas",
        19: "rail",
        20: "banking",
        21: "banking",
        22: "banking",
        23: "water",
    },
    13: {
        1: "enterprise",
        2: "competition",
        3: "banking",
        4: "aviation",
        5: "communications",
        6: "transport",
        7: "markets",
        8: "rail",
        9: "water",
        10: "electricity",
        11: "gas",
        12: "waterNI",
        13: "gasNI",
        14: "electricityNI",
        15: "competition",
        16: "enterprise",
        17: "enterprise",
    },
    18: {9: "companies", **dict.fromkeys(range(3, 9), "enterprise"), 10: "sanctions", 11: "consumer"},
    21: {10: "companies", 4: "prescription", 8: "enterprise", 11: "sanctions", 12: "consumer", 13: "online"},
    27: {
        1: "prescription",
        2: "limitation",
        3: "foreign",
        4: "limitationNI",
        5: "markets",
        6: "enterprise",
        7: "sanctions",
        8: "equality",
        9: "consumer",
    },
    29: {4: "waterNI", 5: "gasNI", 6: "electricityNI", 8: "gas", 9: "electricity", 10: "rail", 12: "water"},
    30: {
        **dict.fromkeys(range(1, 5), "oldCompetition"),
        8: "gas",
        10: "electricity",
        **dict.fromkeys((11, 12, 13, 16), "water"),
        **dict.fromkeys(range(17, 24), "rail"),
        27: "transport",
        28: "communications",
        30: "companies",
        33: "aviation",
        **dict.fromkeys(range(34, 37), "energyNI"),
        **dict.fromkeys(range(40, 44), "waterNI"),
    },
}


def text(node):
    return " ".join(" ".join(node.itertext()).split())


def index(d):
    return {n.get("id"): n for n in d.root.iter() if n.get("id")}


def clause(idx, key, *terms):
    require(key in idx, f"Source provision absent: {key}")
    value = text(idx[key])
    for term in terms:
        require(term in value, f"Missing {term} at {key}")
    return value


def target_sources(s):
    out = {}
    for name, (area, act, anchor, words, targets) in RULES.items():
        version = str(AS_OF) if name in DATED else ("made" if name == "ticket" else ASSENT)
        d = s.document(act, version)
        idx = index(d)
        clause(idx, anchor, words)
        if name in ("prescribed", "cputr"):
            expected = "E+W+S" if name == "prescribed" else "E+W+S+N.I."
            require({n.get("RestrictExtent") for n in d.root.iter() if n.get("RestrictExtent")} == {expected}, act)
        if name in DATED:
            clause(index(s.document(act, "enacted")), anchor, words)
        if name == "serious":
            clause(idx, "section-179-3", "sections 60 to 68")
        if name == "energy":
            clause(idx, "schedule-16", "Part 3 of the Enterprise Act")
        if name == "reform":
            clause(idx, "section-102-3", "Schedule 6")
        parent = {c: p for p in d.root.iter() for c in p}
        extent = {}
        for key in targets.split():
            key = "section-" + key if key[0].isdigit() else key
            node = idx[key]
            if name == "ticket":
                continue
            while node is not None and not node.get("RestrictExtent"):
                node = parent.get(node)
            extent[key] = node.get("RestrictExtent") if node is not None else None
            expected = "+".join(
                {"england": "E", "wales": "W", "scotland": "S", "northernIreland": "N.I."}[k]
                for k in REGIONS[area]
            )
            require(expected == extent[key], f"Check {name} {key} {expected} vs {extent[key]}")
        out[name] = {"source": reference(d), "basis": anchor, "reviewed": area, "xml": extent}
    return out


def target(kind, n, p, letter):
    if kind == "schedule":
        if n in SPLITS:
            return SPLITS[n].get(p)
        if n == 6:
            return "energy" if p == 13 else "enterprise"
        if n == 8 and p == 17:
            return "reform"
        if n == 3:
            return "enterprise" if p == 9 else "competition"
        if n == 10:
            return "enterprise" if p >= 14 else "competition"
        if n == 11:
            return "enterprise" if p >= 7 else "competition"
        if n == 14:
            return "enterprise" if p >= 2 else "competition"
        if n == 28:
            return "competition" if p >= 8 else "enterprise"
        if n in (4, 5, 7, 8, 9):
            return "enterprise"
        if n == 17:
            return "consumer"
        return "direct"
    if n in (77, 123):
        return "criminal"
    if n == 99:
        return {1: "directors", 2: "directorsNI"}.get(p)
    if n == 115:
        return "prescribed"
    if n == 146 and p in (0, 7):
        return None
    if n in (125, 127, 128, 137, 138, 143, 144, 145):
        return "direct"
    if n in (78, 101, 106, 116) and 0 < p < {78: 2, 101: 7, 106: 6, 116: 6}[n]:
        return "direct"
    if n == 142 and p in (5, 6):
        return "enterprise"
    if n == 106:
        return "reform"
    if n in (116, 119, 120, 121, 122, 124, 126, 142):
        return "competition"
    if n in (78, 101, 109, 317, 326, 329) or 127 <= n <= 146:
        return "enterprise"
    if n == 216:
        return "consumer" if 1 <= p <= 4 else ("ticket" if p == 5 else None)
    if n == 251:
        return "direct" if p == 2 else "cputr"
    if n == 289:
        return "sanctions" if p == 1 else "enterprise"
    if n == 327:
        if p == 3:
            return "enterprise" if letter == "a" else None
        return "reform" if p else None
    if n == 328:
        return "serious"
    return "direct"


def pdf_text(file, page):
    raw = subprocess.check_output(
        ["pdftotext", "-q", "-layout", "-f", str(page), "-l", str(page), str(file), "-"], text=True, timeout=30
    )
    return " ".join(raw.split())


def wording(s, enacted, dated):
    url = f"{TNA}/{ACT}/pdfs/"
    main, july, march = PDFS
    for doc in (enacted, dated):
        require(
            {
                n.get("URI").replace("http:", "https:")
                for n in doc.root.iter()
                if n.get("Title") == "Correction Slip" or n.get("Print") == "true"
            }
            == {url + f for f in PDFS},
            "Print and correction slip inventory",
        )
        clause(index(doc), "section-340", "This Act may be cited as the " + TITLE)
    for file, h in PDFS.items():
        require(digest(PDF_ROOT / file) == h, file)
    for slip, expected in ((july, ["17", "24"]), (march, ["288", "327", "10", "14"])):
        page = pdf_text(PDF_ROOT / slip, 1)
        require(re.findall(r"(?:Section|Schedule) (\d+) (?:Section|Schedule)", page) == expected, slip)
    rows = {}
    for k, page, printed, target, dest, context, ref, amendment in (
        (
            "section/116/6/a",
            90,
            72,
            "ukpga/1998/41",
            "schedule-8A-paragraph-7-2A",
            "proceedings under section 101 of the ",
            "116(6)(a)",
            "Sch. 8A para. 7(2A) inserted",
        ),
        (
            "section/317",
            237,
            219,
            "ukpga/2002/40",
            "schedule-14",
            "Chapter 1 of Part 5 of the ",
            "317",
            "Words in Sch. 14 inserted",
        ),
    ):
        p = pdf_text(PDF_ROOT / main, page)
        # The print font for part of 'Markets' on p.72 has a broken character map.
        # Check the clean suffix on both pages. Both full titles were visually checked.
        require(
            TITLE in p
            and str(printed) in p[:95]
            and p.count("Competition and Consumer Act 2024") == 1
            and context in p,
            k,
        )
        key = k.replace("/", "-")
        for doc in (enacted, dated):
            require(clause(index(doc), key, context + SINGULAR).count(SINGULAR) == 1, k)
        require(
            any(
                f"S. {ref.split('(')[0]} in force at 1.1.2025 by S.I. 2024/1226" in text(n)
                for n in dated.root.iter(LEG + "Commentary")
            ),
            k,
        )
        versions = {}
        for day in (JAN, str(AS_OF)):
            doc = s.document(target, day)
            require(
                clause(index(doc), dest, context + SINGULAR).count(SINGULAR) == 1
                and any(
                    amendment + " (1.1.2025)" in text(n)
                    and f"ss. {ref} , 339(1)" in text(n)
                    and "S.I. 2024/1226" in text(n)
                    for n in doc.root.iter(LEG + "Commentary")
                ),
                dest,
            )
            versions[day] = reference(doc)
        rows[ACT + "/" + k] = {
            "phrase": SINGULAR,
            "correct_title": TITLE,
            "commenced": JAN,
            "printed_page": printed,
            "pdf_page": page,
            "pdf": url + main,
            "enacted": reference(enacted),
            "dated": reference(dated),
            "receiving_path": target + "/" + dest.replace("-", "/"),
            "receiving": versions,
        }
    return rows


def controls(s):
    registered = json.loads(CAPTURE.read_bytes())
    feeds = json.loads(CONTROLS.read_bytes())["orders"]
    record = registered["acts"][ACT]
    enacted, first, cons, dated = (s.document(ACT, t) for t in ("enacted", ASSENT, APR, str(AS_OF)))
    require(
        record["title"] == TITLE
        and record["original"] == reference(enacted)
        and record["dated"] == reference(dated)
        and next(enacted.root.iter(META + "EnactmentDate")).get("Date") == ASSENT,
        ACT,
    )
    old = index(enacted)
    clause(old, "section-115", "2014/2418", "Competition and Markets Authority")
    clause(old, "section-146-7", "2003/1369")
    clause(old, "section-251-1", "2008/1277", "revoked")
    for d in (first, cons, dated):
        idx = index(d)
        for key in (
            "section-338",
            "section-339",
            "section-225",
            "section-237",
            "section-252",
            "schedule-20-paragraph-13",
        ):
            require(re.sub(r"\s", "", clause(idx, key)) == re.sub(r"\s", "", clause(old, key)), key)
    clause(old, "section-338", "England and Wales, Scotland and Northern Ireland", "same extent as the provision")
    clause(
        old,
        "section-339",
        "Secretary of State may by regulations appoint",
        "section 130",
        "Schedule 7",
        "other than section 335",
        "confers power to make regulations",
        "two months beginning",
        "Schedule 6",
        "different purposes",
    )
    for key, lo, hi in [
        ("part-1", 1, 118),
        ("part-2", 119, 146),
        ("part-3", 147, 223),
        ("part-4-chapter-1", 224, 252),
        ("part-4-chapter-2", 253, 281),
        ("part-4-chapter-3", 282, 290),
        ("part-4-chapter-4", 291, 310),
        ("part-5-chapter-1", 311, 318),
        ("part-5-chapter-2", 319, 325),
        ("part-5-chapter-3", 326, 329),
        ("part-6", 330, 340),
    ]:
        ids = [
            int(p.get("id").split("-")[-1])
            for p in old[key].iter(LEG + "P1")
            if p.get("id", "").startswith("section-")
        ]
        require(ids == list(range(lo, hi + 1)), key)
    clause(
        old,
        "section-225",
        "Unfair commercial practices are prohibited",
        "likely to cause the average consumer",
        "material information",
        "listed in Schedule 20",
    )
    clause(old, "section-237-7", "other than an excluded description")
    clause(old, "section-237-8", "paragraph 12", "paragraph 13", "paragraph 30")
    clause(old, "section-252", "on or after the commencement date", "Part 4A", "section 233", "section 225")
    clause(
        old,
        "schedule-20-paragraph-13",
        "genuine experience",
        "reasonable and proportionate",
        "removing any such reviews",
        "Offering services to traders",
        "with a view to publication",
        "incentivising",
        "greater prominence",
    )
    require(
        [n.get("id") for n in old["schedule-20"].iter(LEG + "P1")]
        == [f"schedule-20-paragraph-{n}" for n in range(1, 33)],
        "Schedule 20 range",
    )
    clause(old, "section-327-2", "Schedule 4A", "Part 3 Consumer functions", "Part 4 Digital market functions")
    effects = changes(s, record["effects"], ACT)
    starts = [r for r in effects if r["type"] == "coming into force"]
    require(
        len(effects) == 1453
        and Counter(r["affecting_act"] for r in starts)
        == {ACT: 751, ORDERS[0]: 407, ORDERS[1]: 219, ORDERS[2]: 44},
        "Commencement feed changed",
    )
    for label in ["s. 116", "s. 317", "s. 225", "s. 237", "s. 252", *(f"Sch. 20 para. {n}" for n in range(1, 33))]:
        require(
            [
                (a["day"], a["qualification"])
                for r in starts
                if r["affected_label"] == label
                for a in r["stages"]
                if a["day"]
            ]
            == [(JAN if label in ("s. 116", "s. 317") else APR, "whole")],
            label,
        )
    docs = []
    for n, made in zip(ORDERS, ("2024-11-25", "2025-03-04", "2026-03-11", "2026-09-16"), strict=True):
        d = s.document(n, "made")
        require(
            (
                d.digest == "0783870cafbfc597b15a46e4f8c38b9bf1d3ee40fe0d73789206b43fe524b78a"
                if n == ORDERS[3]
                else reference(d) == registered["orders"][n]
            )
            and next(d.root.iter(META + "Made")).get("Date") == made,
            n,
        )
        pre = text(d.root.find(".//" + LEG + "SecondaryPrelims"))
        require(TITLE in pre and ("section 339(5)" if n == ORDERS[3] else "section 339(1)") in pre, n)
        rows = changes(s, feeds[n], n)
        if n == ORDERS[2]:
            changeset = [r for r in rows if r["type"] != "coming into force"]
            require(
                len(rows) == 8
                and len(changeset) == 4
                and {r["affected_label"] for r in changeset}
                == {f"reg. {k}(3)(b)({l})" for k in (3, 4) for l in ("i", "ii")}
                and all(
                    r["affecting_act"] == ORDERS[3]
                    and r["affecting_label"] == "reg. 2"
                    and r["type"] == "words substituted"
                    and [q["day"] for q in r["stages"]] == ["2026-09-17"]
                    for r in changeset
                ),
                n,
            )
        else:
            require(not rows, n)
        docs.append(index(d))
    one, two, three, change = docs
    clause(one, "regulation-1", "1st January 2025")
    clause(
        one,
        "regulation-2",
        "subject to any saving",
        "Parts 1",
        "and 2",
        "Chapter 1",
        "Chapter 2 of Part 5",
        "section 326",
        "section 327",
        "Parts 1, 2, and 4",
        "section 328",
        "section 329",
        "section 319(2)",
    )
    require(
        sum(1 for x in one["schedule"].iter(LEG + "P1") if x.get("id", "").startswith("schedule-paragraph-"))
        == 20,
        "Savings",
    )
    for k in (1, 2, 3, 4, 5, 6, 11, 12, 14, 15, 16, 18):
        clause(one, "schedule-paragraph-" + str(k), "have no effect")
    clause(one, "schedule-paragraph-19", "before the coming into force of section 151")
    clause(one, "schedule-paragraph-20", "Schedule 4ZA")
    clause(
        two,
        "regulation-2",
        "6th April 2025",
        "not in force immediately before",
        "Part 3",
        "except sections 232, 234 and 235",
        "inserts Part 3 of Schedule 4A",
    )
    clause(two, "regulation-3", "Chapter 3", "Schedule 24", "1st January 2026")
    for doc, paragraph, schedule in [(one, 7, 1), (one, 12, 8), (two, 6, 15), (three, 3, 25)]:
        stop = {1: 5, 8: 15, 15: 21, 25: 27}[schedule]
        for num in range(schedule, stop + 1):
            clause(doc, "regulation-2-" + str(paragraph + num - schedule), f"Schedule {num}")
    clause(one, "regulation-2-20", "Schedule 28")
    for doc, p, q in ((one, 6, 22), (two, 5, 14)):
        clause(doc, f"regulation-2-{q}", "Schedule 30", "to the extent")
        for number in EARLY_A + EARLY_B:
            letter = "a" if (number in EARLY_A) == (p == 6) else "b"
            clause(doc, f"regulation-2-{p}", f"{number}({letter})")
    clause(three, "regulation-1", "6th April 2026")
    clause(three, "regulation-2", "Chapter 4", "not in force immediately before", "regulations 3 and 4")
    clause(change, "regulation-1", "day after the day on which they are made")
    clause(
        change,
        "regulation-2",
        "3(3)(b)(i) and (ii)",
        "4(3)(b)(i) and (ii)",
        "5th October 2026",
        "7th January 2027",
    )
    revised = index(s.document(ORDERS[2], str(AS_OF)))
    for k in range(1, 5):
        original = clause(three, "regulation-" + str(k))
        updated = clause(revised, "regulation-" + str(k))
        require(
            original.count("5th October 2026") == (2 if k > 2 else 0)
            and "".join(original.replace("5th October 2026", "7th January 2027").split())
            == "".join(updated.split()),
            "ADR transition",
        )
    later = [r for r in effects if r["type"] != "coming into force"]
    tobacco = "ukpga/2026/18"
    require(
        Counter(row["affecting_act"] for row in later)
        == {ACT: 1, tobacco: 11, OTHER[0]: 8, OTHER[1]: 1, OTHER[2]: 3, OTHER[3]: 8},
        "Check other changes",
    )
    functions, conseq, names, subscriptions = [index(s.document(n, "made")) for n in OTHER]
    clause(functions, "regulation-3", "exercise of the functions")
    clause(conseq, "regulation-4", "Part 1 of Schedule 15")
    clause(names, "schedule-2-paragraph-27", TITLE, "Information Commissioner")
    clause(subscriptions, "regulation-1", "1st January 2027")
    clause(subscriptions, "regulation-38", "Schedule 22")
    amendment = s.document(tobacco, "enacted")
    am = index(amendment)
    require(next(amendment.root.iter(META + "EnactmentDate")).get("Date") == "2026-04-29", "Tobacco assent")
    clause(am, "section-90-1", "Schedule 14", "6 months")
    clause(am, "section-174-1", "same extent")
    clause(am, "section-175-1", "Parts 1 to 4", "6 months")
    clause(am, "schedule-14-paragraph-32-2", "section 151", "every district council in Northern Ireland")
    clause(index(dated), "section-151-1-ha", "every district council in Northern Ireland")
    link = [r for r in later if r["affected_path"] == INSERT]
    require(
        len(link) == 1
        and link[0]["affecting_act"] == tobacco
        and link[0]["affecting_label"] == "Sch. 14 para. 32(2)"
        and [t["day"] for t in link[0]["stages"]] == ["2026-10-29"],
        INSERT,
    )
    return enacted, first, dated


PROFILE = ROOT.parent / "territory-profiles" / "profiles.json.gz"
PINS[PROFILE] = "642eab92333125e925bb560db26ce5dcd913824034226fa102bf9b4456a3b523"
XML_PIN = "35dc1253e8fddeb87547f42ebcd11d219f3eb0f524d0aeed5db7a8673523333e"


def appointment(kind, n, p, letter, inserted):
    if inserted:
        return "2026-10-29", "Tobacco and Vapes Act 2026 ss.90(1),174(1),175(1), Sch.14 para.32(2)"
    if kind == "section":
        if n == 130 or (330 <= n <= 340 and n != 335):
            return ASSENT, "s.339(2)"
        if n == 129:
            return "2024-07-24", "s.339(3)"
        if n <= 146:
            return JAN, "SI 2024/1226 reg.2(1)-(2) and Schedule"
        if n <= 223:
            return APR, "SI 2025/272 reg.2(1)-(2)"
        if n in (232, 234, 235) or 253 <= n <= 281:
            return None, "excepted or unappointed"
        if n <= 252:
            return APR, "SI 2025/272 reg.2(1),(3)"
        if n <= 290:
            return SAVINGS, "SI 2025/272 reg.3"
        if n <= 310:
            return ADR, "SI 2026/284 reg.2, transitions amended by SI 2026/1040 reg.2"
        if n <= 318:
            return JAN, "SI 2024/1226 reg.2(1),(3)"
        if n <= 325:
            return JAN, "SI 2024/1226 reg.2(1),(4)"
        if n == 327 and p in (0, 2):
            return APR, "SI 2024/1226 reg.2(5)(b)(ii) and SI 2025/272 reg.2(4)"
        if n <= 329:
            return JAN, "SI 2024/1226 reg.2(1),(5)"
        if n == 335:
            return APR, "SI 2024/1226 reg.2(6) and SI 2025/272 reg.2(5)"
    if n == 6:
        return "2024-07-24", "s.339(3)"
    if n == 7:
        return ASSENT, "s.339(2)(a)"
    if n <= 14 or n == 28:
        return JAN, f"SI 2024/1226 reg.2({n + 6 if n <= 5 else n + 4 if n <= 14 else 20}) and Schedule"
    if n <= 21:
        return APR, f"SI 2025/272 reg.2(1),({n - 9})"
    if n == 24:
        return SAVINGS, "SI 2025/272 reg.3"
    if 25 <= n <= 27:
        return ADR, "SI 2026/284 reg.2(1),(3)-(5)"
    if n == 30 and p:
        split = p in EARLY_A + EARLY_B
        if split and not letter:
            return APR, "SI 2024/1226 reg.2(6),(22) and SI 2025/272 reg.2(5),(14)"
        if split and letter != ("a" if p in EARLY_A else "b"):
            return APR, "SI 2025/272 reg.2(5),(14)"
        return JAN, "SI 2024/1226 reg.2(6),(22)"
    return None, "unappointed or purpose-limited schedule"


def route(path, territory):
    require(path.startswith(ACT + "/") and territory in TERRITORIES, path)
    kind, num, *children = path.removeprefix(ACT + "/").split("/")
    n = int(num)
    inserted = path == INSERT
    if kind == "section":
        require(1 <= n <= 340, path)
        p = (
            int(children[0])
            if inserted or (children and n in (78, 99, 101, 106, 116, 142, 146, 216, 251, 289, 327))
            else 0
        )
        letter = children[1] if n == 327 and len(children) > 1 else ""
        subject = f"sectionStart {n} {p} {str(inserted).lower()}"
    else:
        require(kind == "schedule" and 1 <= n <= 30 and (not children or children[0] == "paragraph"), path)
        p = int(children[1]) if children else 0
        letter = children[2] if n == 30 and p in EARLY_A + EARLY_B and len(children) > 2 else ""
        require(letter in ("", "a", "b"), path)
        subject = f'scheduleStart {n} {p} "{letter}"'
    key = target(kind, n, p, letter)
    day, authority = appointment(kind, n, p, letter, inserted)
    if not key:
        return subject, "unreviewed", (), "target scope reserved"
    if key == "direct":
        area, scope = "uk", "s.338(1)"
    else:
        area, act, anchor, _, _ = RULES[key]
        scope = f"s.338(2) via {act}/{anchor.replace('-', '/')}"
        if kind == "section" and not p and n in (78, 101, 106, 116, 251):
            scope = "s.338(1) and " + scope
        if kind == "section" and not p and n == 142:
            scope += " and ukpga/2002/40/section/280"
    if territory not in REGIONS[area]:
        return subject, area, ("outsidePublishedExtent",), scope
    if not day:
        return subject, area, (), authority
    exact = (
        day == ASSENT or (kind == "section" and n in (116, 225, 237, 252, 317)) or (kind == "schedule" and n == 20)
    )
    return subject, area, ("wholeStarted" if exact else "fullyStartedBy", day), scope + " and " + authority


def prior_profiles():
    with gzip.open(PROFILE) as stream:
        matrix = json.load(stream)
    require(matrix["as_of"] == str(AS_OF) and matrix["acts"][ACT] == TITLE, "Territory snapshot")
    old = {}
    for path, index_ in matrix["rows"]:
        if path.startswith(ACT + "/"):
            for t, i in zip(TERRITORIES, matrix["profiles"][index_], strict=True):
                code, day, _, _, source = matrix["results"][i]
                require(source == "annual" and (path, t) not in old, "Existing later decision")
                old[path, t] = [code, day] if day else [code]
    return old


def verify(s, emit):
    from .additional_followups import validate

    for p, h in PINS.items():
        require(digest(p) == h, str(p))
    enacted, first, dated = controls(s)
    extents = target_sources(s)
    examples = wording(s, enacted, dated)
    require(sha256(json.dumps(s.used, sort_keys=True).encode()).hexdigest() == XML_PIN, "Source XML changed")
    original, early, later = (publication(d, ACT, d != enacted) for d in (enacted, first, dated))
    require(
        original.keys() == early.keys() and later.keys() - original.keys() == {INSERT},
        "Original IDs or insertions",
    )
    old = prior_profiles()
    seen = set()
    counts = Counter()
    by_basis = Counter()
    held = Counter()
    groups = Counter()
    details = Counter()
    with gzip.open(LEDGER) as lines:
        for line in lines:
            if ACT.encode() not in line:
                continue
            r = json.loads(line)
            if r["act"] != ACT:
                continue
            path, t = r["path"], r["territory"]
            require((path, t) not in seen and r["start"] == old[path, t], path)
            seen.add((path, t))
            if r["start"] != ["noWholeAuthorityLocated"]:
                continue
            require(
                r["extent_reading"] == "insidePublishedExtent" and not r["whole_days"] and not r["remainder_days"],
                path,
            )
            doc = early if path in original else later
            require(
                len(doc[path]) == 1 and doc[path][0]["uri"].endswith("/" + path) and t in doc[path][0]["extent"],
                path,
            )
            if path in original:
                require(len(original[path]) == 1 and original[path][0]["uri"].endswith("/" + path), path)
            else:
                require(path == INSERT, path)
            subject, area, start, basis = route(path, t)
            groups[subject, area, t, start] += 1
            if not start:
                held[basis] += 1
                continue
            row = {k: r[k] for k in ("act", "path", "territory")}
            row.update(prior=r["start"], basis=basis, start=list(start))
            validate(row, (ACT,))
            emit(row)
            counts[start[0]] += 1
            by_basis[basis] += 1
            details[" ".join(start)] += 1
    require(
        seen == old.keys()
        and len(seen) == 4 * (len(original) + 1)
        and sum(counts.values()) + sum(held.values()) == 23076,
        "Coverage mismatch",
    )
    return {
        "as_of": str(AS_OF),
        "in_force_denominator": None,
        "registered": ACT,
        "previous_open": 23076,
        "resolved": sum(counts.values()),
        "remaining_open": sum(held.values()),
        "held": dict(held),
        "counts": dict(counts),
        "by_day": dict(details),
        "by_basis": dict(by_basis),
        "sources": s.used,
        "wording": examples,
        "pdf_sources": {f"{TNA}/{ACT}/pdfs/{file}": sha for file, sha in PDFS.items()},
        "targets": extents,
    }, groups


def proof(record, groups):
    buf = [
        f"import {MODULE}",
        f"open Std.Time {MODULE} UKLaw.Interpretation.AppointedCommencement",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        f'example : shortTitle = "{TITLE}" := by decide +kernel',
        *(f'example : printedCitation = "{v["phrase"]}" := by decide +kernel' for v in record["wording"].values()),
        """private def valid (rows : List (Start × Extent × Territory × Nat)) (result : Start) (n : Nat) : Bool :=
  rows.all (fun (s,e,t,w) => w > 0 && decide (assess e t s = result)) &&
    decide ((rows.map (fun x => x.2.2.2)).sum = n)""",
    ]
    weights = {}
    for start in sorted({k[-1] for k in groups}):
        decision = ".openQuestion"
        if start:
            if len(start) == 1:
                decision = ".outside"
            else:
                code = "whole" if start[0] == "wholeStarted" else "byDay"
                decision = f"(.{code} {day_term(start[1])})"
        rows = [(*k[:3], w) for k, w in sorted(groups.items()) if k[-1] == start]
        for i in range(0, len(rows), 48):
            batch = rows[i : i + 48]
            total = sum(x[-1] for x in batch)
            weights.setdefault(start[0] if start else "open", []).append(total)
            buf.extend(
                [
                    "example : valid [",
                    ",\n".join(f"  ({arg}, .{e}, .{t}, {w})" for arg, e, t, w in batch),
                    f"] {decision} {total} = true := by decide +kernel",
                    "",
                ]
            )
    for k, n in {**record["counts"], "open": record["remaining_open"]}.items():
        buf.append(f"example : ({weights[k]} : List Nat).sum = {n} := by decide +kernel")
    buf.append(
        f"example : ({list(record['counts'].values())} : List Nat).sum = {record['resolved']} := by decide +kernel"
    )
    buf.append(
        f"example : {record['resolved']} + {record['remaining_open']} = {record['previous_open']} := by decide +kernel"
    )
    return "\n".join(buf) + "\n"


def report(r):
    counts = r["counts"]
    return (
        f"""# Digital Markets, Competition and Consumers Act 2024

The 11 December 2026 review resolves **{r["resolved"]:,} of {r["previous_open"]:,}** previously
open address and territory pairs. It supplies **{counts["wholeStarted"]:,} exact starts**,
**{counts["fullyStartedBy"]:,} upper bounds** and **{counts["outsidePublishedExtent"]:,} territorial
exclusions**. The 28 earlier answers stay intact. All additions retain the annual
later-effect warning. No finding establishes continuing legal effect.

## Historical timing

| Finding | Pairs |
| --- | ---: |
"""
        + "\n".join(f"| {k} | {n:,} |" for k, n in sorted(r["by_day"].items()))
        + f"""

[Section 339](https://www.legislation.gov.uk/ukpga/2024/13/section/339/enacted)
starts Schedule 7 and the general Part apart from section 335 and Schedule 30 at assent.
The two-month period for Schedule 6 ends before 24 July 2024. The earlier power to
make regulations, including enabling provisions, is purpose-specific. Most appointments
therefore supply a day by which the whole provision had started. The Act’s feed records
1,421 commencement effects among 1,453 entries. The reader checks the express directions
and their exceptions independently of those entries.

* [SI 2024/1226 reg.2](https://www.legislation.gov.uk/uksi/2024/1226/regulation/2/made)
  covers Parts 1 and 2, specified Part 5 provisions and specified schedules from 1 January
  2025. The [20 saving and transition paragraphs](https://www.legislation.gov.uk/uksi/2024/1226/schedule/made)
  preserve treatment for specified proceedings, orders, reference dates and other cases.
  The historical start does not decide which rules govern an existing case.
* [SI 2025/272 regs.2–3](https://www.legislation.gov.uk/uksi/2025/272/made) completes
  Part 3 and most of Part 4 Chapter 1 from 6 April 2025. Schedule 15’s January start
  was limited to the operation of s.319(2). Chapter 3 and Schedule 24 follow on
  1 January 2026. For 15 divided Schedule 30 paragraphs the reader tests the branches
  separately and uses April for the whole paragraph wherever target extent is supported.
* [SI 2026/284](https://www.legislation.gov.uk/uksi/2026/284/made) appoints 6 April
  2026 for Part 4 Chapter 4 and Schedules 25–27. The only external amendments recorded
  against these three orders are four substitutions by
  [SI 2026/1040 reg.2](https://www.legislation.gov.uk/uksi/2026/1040/regulation/2/made)
  from 17 September 2026. The reader compares the original and revised regulations.
  The outside date of the two transitional periods moved to 7 January 2027.
  A timely application can replace that date with the day of grant, refusal or withdrawal.
  The model tests the referral date, earlier referral for special arrangements, pending
  applications and the strict filing cutoff. It assumes the application covers the
  relevant arrangements and models no general permission to operate.
* The only later address is s.151(1)(ha). The [Tobacco and Vapes Act 2026](https://www.legislation.gov.uk/ukpga/2026/18/schedule/14/paragraph/32/enacted)
  inserts Northern Irish district councils. Sections 90, 174 and 175 give a six-month
  route by 29 October 2026. Naming those councils concerns the enforcer, while
  s.174(1) follows the extent of the amended DMCC provision.
* The other 2026 instruments in the Act’s feed concern alternative dispute resolution
  functions (259), consequential amendments (263), institutional names (386) and
  subscription changes (1275). Their effects do not supply a whole commencement
  of the subscription chapter. SI 2026/1275 itself specifies 1 January 2027.

## Territorial limits and open questions

[Section 338](https://www.legislation.gov.uk/ukpga/2024/13/section/338/enacted)
extends the Act UK-wide but follows the target for amendments, repeals and revocations.
The [receipt](coverage.json) gives the checked statutory anchors and target XML extent.
For example, the director provisions divide between the 1986 Act and the corresponding
Northern Ireland Order. The amendment to the Serious Organised Crime and Police Act
2005 s.71 excludes Scotland. Schedule 27 uses different limitation statutes in different
jurisdictions. The reviewed Water Industry Act functions do not implement a Schedule 2
transfer scheme. The Northern Ireland Orders use the published extent of the named
articles. An exclusion is specific to the subject of the amendment.

**{r["remaining_open"]:,} remain open.** These include sections 232, 234 and 235, the
subscription chapter and Schedules 22–23. The two Schedule 29 directions are tied
to particular functions in the inserted Schedule 4A. The review does not combine them
into a blanket appointment. Other reservations include mixed or insufficiently verified
amendment targets, including the 2003 merger instrument in s.146(7) and Schedule 30
paragraphs 14–15. Section 115 follows the GB extent of the 2014 prescribed persons
order. Section 251(1) follows the UK extent of the 2008 regulations. Parent and child addresses
are counted separately. Bounds for original addresses do not date every later word.

## Two short title discrepancies

[Section 340](https://www.legislation.gov.uk/ukpga/2024/13/section/340/enacted)
gives the short title with “Consumers”. The original print, enacted XML and dated
XML use “Consumer” in two insertions. The [July 2024](https://www.legislation.gov.uk/ukpga/2024/13/pdfs/ukpgacs_20240013_en_001.pdf)
and [March 2025](https://www.legislation.gov.uk/ukpga/2024/13/pdfs/ukpgacs_20240013_en_002.pdf)
correction slips cover other passages.

| Amending passage | Original print | Receiving passage |
|---|---|---|
| [Section 116(6)(a)](https://www.legislation.gov.uk/ukpga/2024/13/section/116/2026-12-11) | [Page 72, PDF 90](https://www.legislation.gov.uk/ukpga/2024/13/pdfs/ukpga_20240013_en.pdf#page=90) | [Competition Act 1998 Sch.8A para.7(2A)](https://www.legislation.gov.uk/ukpga/1998/41/schedule/8A/paragraph/7/2026-12-11) |
| [Section 317](https://www.legislation.gov.uk/ukpga/2024/13/section/317/2026-12-11) | [Page 219, PDF 237](https://www.legislation.gov.uk/ukpga/2024/13/pdfs/ukpga_20240013_en.pdf#page=237) | [Enterprise Act 2002 Sch.14](https://www.legislation.gov.uk/ukpga/2002/40/schedule/14/2026-12-11) |

Both sections started on 1 January 2025 under SI 2024/1226 reg.2.
Each receiving passage carries the singular form on that day and on 11 December 2026.
These are two discrepancies in the amending text. The receiving versions corroborate
them and add no further cases. Their consequences for interpretation are unresolved.
The print pages were inspected visually. Because the PDF text layer garbles part of
“Markets” on page 72, replay checks the legible suffix and context, full XML wording,
the printed running title, and the hashes of all three PDFs.

## A consumer review example

Under [s.225](https://www.legislation.gov.uk/ukpga/2024/13/section/225/enacted) and
[Schedule 20 paragraph 13](https://www.legislation.gov.uk/ukpga/2024/13/schedule/20/paragraph/13/enacted),
a genuine review can still fall within a prohibited practice if it conceals commissioning.
The model separately tests misleading publication, failure to take necessary reasonable
and proportionate prevention or removal steps, and offers of services covered by
paragraph 13(4). The Schedule route requires no additional finding that the practice
would change an average consumer’s decision. Section 237(8)(b) excludes paragraph 13
from the particular offence route in [s.237(7)](https://www.legislation.gov.uk/ukpga/2024/13/section/237).
Other offence routes, defences and private redress are outside these tests.

The [Lean model](../../../../UKLaw/Legislation/DigitalMarkets2024.lean) treats trader
status, commercial nexus, evidence of genuine experience and adequacy of the steps
taken as inputs. It uses the 6 April 2025 cutover for acts and omissions under s.252,
with the distinct old Part 4A redress saving left open. The reader checks the express
6 April direction, whole-start entries for ss.225, 237 and 252 and all 32 Schedule 20
paragraphs, and compares the modelled statutory text in the source editions.

## Replay

The [reader](../../../../audit/digital_markets_2024.py) checks {len(r["sources"])} pinned XML
captures and three PDFs via pdftotext, maps every original and later address to the annual rows and checks the
prior snapshot. [Lean](Checked.lean) evaluates the grouped dates, input extents,
territorial exclusions, reservations and multiplicities. XML extraction, target
classification and its legal justification remain outside the kernel.
[Resolution data](resolutions.jsonl.gz) contain only changes to previously open pairs.

~~~sh
lake build UKLaw.Legislation.DigitalMarkets2024
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -B -m audit.digital_markets_2024 --expect results/2026-12-11/primary-2024/digital-markets
~~~
"""
    )


def run(output=OUTPUT, expected=None):
    dependencies = [*PINS, MODEL, Path("audit/digital_markets_2024.py")]
    dependencies.extend(
        Path("audit") / (name + ".py")
        for name in (
            "sources",
            "provision_assessment",
            "remote_gambling_2014",
            "additional_followups",
            "commencement_followups",
            "primary_cohort_events",
            "primary_cohort_sources",
            "primary_commencement",
            "provision_versions",
            "bulk_inputs",
            "bulk",
            "recovered_appointments",
            "provision_commencement",
        )
    )
    with TemporaryDirectory() as work:
        temp = Path(work)
        with json_lines(temp / "resolutions.jsonl.gz") as emit:
            record, groups = verify(OfficialSources(CACHE / "official", offline=True), emit)
        (temp / "REPORT.md").write_text(report(record))
        checked = temp / "Checked.lean"
        checked.write_text(proof(record, groups))
        subprocess.run(["lake", "env", "lean", "-j1", "-DwarningAsError=true", str(checked)], check=True)
        record["dependencies"] = {str(p): digest(p) for p in dependencies}
        record["outputs"] = {p.name: digest(p) for p in sorted(temp.iterdir())}
        json_file(temp / "coverage.json", record)
        if expected is not None:
            for file in temp.iterdir():
                require((expected / file.name).read_bytes() == file.read_bytes(), f"Changed {file.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True, parents=True)
            for file in temp.iterdir():
                (output / file.name).write_bytes(file.read_bytes())
        return record


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
