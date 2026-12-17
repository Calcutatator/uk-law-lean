"""Historical starts for reviewed Financial Services and Markets Act 2023 provisions and CCP resolution."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .additional_followups import validate
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .commencement_followups import PRIOR
from .finance_originals import same_text
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, read_in
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources
from .tax_insertions_2017 import BASE, named, signature, unique
from .tax_parts import evidence, reviewed_edition
from .tax_publications import extract

DAY = str(AS_OF)
ACT = "ukpga/2023/29"
ANNUAL = BASE / "primary-2023" / "coverage.json"
LEDGER = ANNUAL.parent / "lifecycle.jsonl.gz"
PROFILES = BASE / "territory-extensions" / "profiles.json.gz"
OUTPUT = ANNUAL.parent / "financial-markets"
FILES = (
    ANNUAL,
    LEDGER,
    PROFILES,
    Path("UKLaw/Legislation/FinancialMarkets2023.lean"),
    *(
        Path(f"audit/{n}.py")
        for n in (
            "financial_markets_2023",
            "finance_originals",
            "primary_cohort_events",
            "additional_followups",
            "primary_cohort_sources",
            "commencement_catalogue",
            "primary_commencement",
            "provision_versions",
            "tax_parts",
            "tax_publications",
            "loss_relief_numbering_2010",
            "tax_insertions_2017",
            "remote_gambling_2014",
            "commencement_followups",
            "sources",
        )
    ),
)


def prior_rows():
    require(
        digest(ANNUAL) == "54e16206dc217ddf48860f26785321913f7a2ca092148232d62228143f10458e",
        "Annual receipt changed",
    )
    annual = json.loads(ANNUAL.read_bytes())
    require(
        annual["as_of"] == DAY and digest(LEDGER) == annual["ledger_hashes"][LEDGER.name],
        "Annual ledger changed",
    )
    require(
        digest(PROFILES) == "9080cd275f34b872d4e5570df57465e042108e1786b72922c650b45393cb1b2a",
        "Profile baseline changed",
    )
    with gzip.open(PROFILES) as fp:
        profiles = json.load(fp)
    states = {
        (path, t): profiles["results"][idx]
        for path, group in profiles["rows"]
        if path.startswith(ACT + "/")
        for t, idx in zip(TERRITORIES, profiles["profiles"][group], strict=True)
    }
    require(
        profiles["as_of"] == DAY and len(states) == 14624,
        "Unexpected Financial Services and Markets Act baseline",
    )
    unreviewed = []
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if ACT.encode() not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            state = states.pop((row["path"], row["territory"]))
            first, day, ordinary, reading, source = state
            require(
                source == "annual"
                and first == row["start"][0]
                and day == (row["start"][1] if len(row["start"]) > 1 else "")
                and ordinary == row["ordinary"][0]
                and reading == row["edition_reading"],
                "Prior assessment differs",
            )
            if first in PRIOR:
                require(
                    row["extent_reading"] == PRIOR[first]
                    and not row["whole_days"]
                    and not row["remainder_days"]
                    and row["reported_later_effects"] is True,
                    "Inconsistent baseline",
                )
                unreviewed.append(row)
    require(not states and len(unreviewed) == 13457, "Unexpected open population")
    return unreviewed, next(a for a in annual["acts"] if a["act"] == ACT)


(
    ASSENT,
    JUL,
    AUG,
    DEC,
    END,
    JAN,
    PROMO,
    PANELS,
    TRADING,
    FIRST_ADD,
    TRADING_REST,
    TARGETS,
    FEB,
    NOV,
    LATER_TRADING,
    LAST_ADD,
) = (
    "2023-06-29",
    "2023-07-11",
    "2023-08-29",
    "2023-12-14",
    "2023-12-31",
    "2024-01-01",
    "2024-02-07",
    "2024-08-01",
    "2024-10-29",
    "2024-12-17",
    "2024-12-31",
    "2025-01-01",
    "2025-02-01",
    "2025-11-26",
    "2026-07-06",
    "2026-11-19",
)
EXACT, BOUND = "wholeStarted", "fullyStartedBy"
A = ACT + "/section/86/"
I, II, IV, V, VIII, XI = (
    "uksi/2023/779",
    "uksi/2023/936",
    "uksi/2023/1382",
    "uksi/2024/250",
    "uksi/2024/1071",
    "uksi/2025/1078",
)
FIRST, LAST = "uksi/2024/1347", "uksi/2026/1215"
SI_TEXT = "uksi/2023/1424"
PRINT = CACHE / "financial-markets-2023" / "uksi_20231382_en.pdf"
# SI 2023/779 regulation 4, unrestricted section entries only.
UNRESTRICTED = {
    4: "b",
    5: "c",
    6: "d",
    8: "e",
    11: "g",
    13: "h",
    14: "i",
    15: "j",
    16: "k",
    17: "l",
    18: "m",
    19: "n",
    23: "o",
    25: "p",
    26: "q",
    28: "s",
    29: "t",
    30: "u",
    31: "v",
    32: "w",
    34: "x",
    35: "y",
    36: "z",
    37: "aa",
    38: "bb",
    39: "cc",
    40: "dd",
    44: "hh",
    45: "ii",
    47: "kk",
    53: "mm",
    59: "oo",
    63: "pp",
    65: "qq",
    66: "rr",
    67: "ss",
    68: "tt",
    69: "uu",
    73: "vv",
    75: "ww",
    76: "xx",
    79: "yy",
}
# SI 2023/779 regulation 4(ddd), clause, earlier sub-paragraphs, rest.
CCP = {
    3: ("i", {9, 10, 11}, set(range(1, 9)) | {12, 13}),
    13: ("ii", {5, 6, 7}, {1, 2, 3, 4, 8, 9, 10, 11}),
    22: ("v", {10, 11, 12}, set(range(1, 10))),
    25: ("vi", {2, 3, 5, 8}, {1, 4, 6, 7}),
    32: ("vii", {3, 4, 5}, {1, 2}),
}
EARLY = {16: "iii", 20: "iv", 75: "viii", 76: "ix", 78: "x", 85: "xi", 87: "xii", 154: "xiii", 165: "xiv"}
INSERTS = {
    FIRST: {"a": {"ba"}, "b": {"ea", "eb"}, "c": {"j"}},
    LAST: {"a": {"za", "zb", "zc", "zd", "ze"}, "b": {"bza", "bzb", "bzc"}, "c": {"bb"}, "d": {"ec"}},
}
CHANGES = {
    letter: (si, sub) for si, parts in INSERTS.items() for sub, letters in parts.items() for letter in letters
}
LINKS = {6: (22, "a", 48), 8: (54, "c", 9), 9: (55, "d", 16), 12: (58, "e", 12), 13: (58, "e", 2)}


def reg(si, clause):
    return si + "/regulation/" + clause


def ccp(p, sub):
    rest = reg(IV, "8/b")
    if p == 0:
        return BOUND, END, reg(I, "4/ddd") + " + " + rest
    if p in EARLY:
        return EXACT, AUG, reg(I, "4/ddd/" + EARLY[p])
    if p in CCP:
        limb, earlier, later = CCP[p]
        start = reg(I, "4/ddd/" + limb)
        if sub == 0:
            return BOUND, END, start + " + " + rest
        if sub in earlier:
            return EXACT, AUG, start
        require(sub in later, "Sub-paragraph outside reviewed split")
    require(1 <= p <= 165, "Unreviewed Schedule 11 paragraph")
    return EXACT, END, rest + (" (subject to regulation 14)" if p == 162 else "")


def transitional(p):
    for numbers, clause in (
        ([5, 6], "i/aa"),
        ([9], "i/bb"),
        (range(13, 17), "i/cc"),
        (range(28, 31), "ii"),
        (range(31, 44), "iii"),
        (range(52, 73), "iv"),
    ):
        if p in numbers:
            return EXACT, AUG, reg(I, "4/zz/" + clause)
    return {
        51: (EXACT, ASSENT, A + "1/b"),
        4: (EXACT, DEC, reg(IV, "6/b")),
        26: (EXACT, TRADING, reg(VIII, "2/e/ii")),
        17: (BOUND, TRADING_REST, reg(VIII, "3/b/vii") + " + " + reg(VIII, "5/d/ii")),
        3: (EXACT, NOV, reg(XI, "3/b")),
        47: (EXACT, LATER_TRADING, reg(XI, "8/b/i")),
        48: (EXACT, LATER_TRADING, reg(XI, "8/b/ii")),
    }.get(p)


def schedule(n, p, sub):
    if n == 11:
        return ccp(p, sub)
    if n == 2:
        return transitional(p)
    if n in LINKS:
        section, clause, _ = LINKS[n]
        return EXACT, AUG, A + "2/" + clause + f" + {ACT}/section/{section}"
    if n in (3, 4, 14):
        return EXACT, AUG, reg(I, "4/" + {3: "aaa", 4: "bbb", 14: "eee"}[n])
    if n == 5:
        return (
            (EXACT, PROMO, reg(II, "2/3"))
            if p == 5
            else (BOUND, PROMO, reg(II, "2/1") + " + " + reg(II, "2/3"))
        )
    if n == 7:
        if p in (0, 1):
            return (
                BOUND,
                TARGETS,
                reg(I, "4/ccc")
                + " + "
                + reg(IV, "9/1/d")
                + " + "
                + reg(IV, "11/c")
                + " + "
                + reg(IV, "12/d")
                + " + "
                + reg(V, "4/b"),
            )
        if p == 3:
            return BOUND, TARGETS, reg(I, "4/ccc/iii") + " + " + reg(IV, "12/d")
        if p == 7:
            return BOUND, PANELS, reg(I, "4/ccc/v") + " + " + reg(IV, "11/c")
        if p in (4, 5, 6):
            return EXACT, AUG, reg(I, "4/ccc/iv")
        if p in range(9, 14):
            return EXACT, AUG, reg(I, "4/ccc/vi")
    return None


def section(n, sub, mixed):
    if n in UNRESTRICTED:
        return EXACT, AUG, reg(I, "4/" + UNRESTRICTED[n])
    if n in (3, 7):
        return EXACT, JUL, reg(I, "2/d" if n == 3 else "2/e")
    if n == 1 and sub in (2, 4, 5, 6):
        return EXACT, JUL, reg(I, "2/b")
    if n == 2 and sub in (2, 3):
        return EXACT, JUL, reg(I, "2/c")
    if n == 9:
        return (
            (EXACT, AUG, reg(I, "4/f"))
            if sub == 6
            else (BOUND, JAN, reg(I, "4/f") + " + " + reg(IV, "10/a") + " (01:00)")
        )
    if n == 20:
        return (
            (EXACT, PROMO, reg(II, "2/3"))
            if sub == 5
            else (BOUND, PROMO, A + "1/c + " + reg(II, "2/1") + " + " + reg(II, "2/3"))
        )
    if n == 27:
        return BOUND, TARGETS, reg(I, "4/r") + " + " + reg(IV, "12/a")
    if n == 43:
        return (
            (EXACT, AUG, reg(I, "4/gg"))
            if sub == 1
            else (BOUND, PANELS, reg(I, "4/gg") + " + " + reg(IV, "11/a"))
        )
    if n == 48:
        return BOUND, FEB, reg(IV, "10/d") + " + " + reg(IV, "12/b") + " + " + reg(IV, "13")
    if n == 50:
        early = reg(IV, "10/f") + " (01:00)"
        if not sub or mixed:
            return BOUND, PANELS, early + " + " + reg(IV, "11/b")
        return EXACT, JAN, early
    if n == 57:
        return BOUND, END, reg(I, "4/nn") + " + " + reg(IV, "8/a")
    return None


def classify(path):
    require(path.startswith(ACT + "/"), "Wrong Act")
    tag, number, *rest = path[len(ACT) + 1 :].split("/")
    n = int(number)
    if tag == "section":
        if n == 17 and len(rest) == 2 and rest[0] == "3" and rest[1] in CHANGES:
            si, sub = CHANGES[rest[1]]
            return (EXACT, FIRST_ADD if si == FIRST else LAST_ADD, reg(si, "2/2/" + sub)), (
                ".insertion17 " + str(si == LAST).lower()
            )
        limb = int(rest[0]) if rest and rest[0].isdigit() else 0
        if n == 50 and rest and rest[0] in ("a", "b"):
            # Printed continuation of s.50(12), XML paths omit the subsection.
            limb = 12
        mixed = n == 50 and limb == 7 and (len(rest) == 1 or rest[1] == "g")
        return section(n, limb, mixed), f".sectionOf {n} {limb} {str(mixed).lower()}"
    require(tag == "schedule", "Expected section or schedule")
    if n in (1, 10):
        return None, None
    require(not rest or rest[0] == "paragraph", "Unexpected schedule hierarchy")
    p = int(rest[1]) if rest else 0
    sub = int(rest[2]) if n == 11 and p in CCP and len(rest) > 2 else 0
    return schedule(n, p, sub), f".scheduleOf {n} {p} {sub}"


def passage(doc, label):
    return text(named(doc.root, label))


def made_day(doc):
    (made,) = [e.get("Date") for e in doc.root.iter(META + "Made")]
    return date.fromisoformat(made)


def next_day(doc):
    return (made_day(doc) + timedelta(days=1)).isoformat()


def summary(r):
    return {k: r[k] for k in ("id", "affected_label", "type", "affecting_act", "affecting_label")} | {
        "days": [v["day"] for v in r["stages"] if v["day"]]
    }


# The eight changes to the orders affect a list of revocations and savings or
# transitional provisions. None deletes an appointment this study relies on.
AMENDERS = {
    I: {"Sch.": ("uksi/2023/937", "2", "in the Schedule")},
    II: {"reg. 4(2)(ea)": (IV, "18/a", "section 33"), "reg. 4(2)(h)": (IV, "18/b", "section 138JA(2)(a)")},
    "uksi/2025/873": {
        "reg. 5(2)(a)": ("uksi/2026/682", "3", "In regulation 5"),
        "reg. 6": ("uksi/2025/1293", "2/2", "For regulation 6 substitute"),
        "reg. 7": ("uksi/2025/1293", "2/3", "regulation 6"),
    },
    "uksi/2026/682": {
        "reg. 5(3)(b)(ii)": ("uksi/2026/1010", "3/a", "paragraph (3)(b)(ii)"),
        "reg. 5(4)(c)": ("uksi/2026/1010", "3/b", "paragraph (4)(c)"),
    },
}


def orders(s, annual):
    checks = {
        I: {
            "2": "day after the day on which these Regulations are made",
            "2/b": "section 1(2), (4), (5) and (6)",
            "2/c": "section 2(2) and (3)",
            "2/d": "section 3 ",
            "2/e": "section 7 ",
            "4": "29th August 2023",
            **{"4/" + v: f"section {n} (" for n, v in UNRESTRICTED.items()},
            "4/f": "section 9(6)",
            "4/r": "Climate Change Act 2008",
            "4/gg": "except so far as it inserts",
            "4/nn": "section 57",
            "4/zz/i/aa": "5 and 6",
            "4/zz/i/bb": "paragraph 9",
            "4/zz/i/cc": "13 to 16",
            "4/zz/ii": "Part 2",
            "4/zz/iii": "Part 3",
            "4/zz/iv": "Part 6",
            "4/aaa": "Schedule 3",
            "4/bbb": "Schedule 4",
            "4/ccc/iii": "Climate Change Act 2008",
            "4/ccc/iv": "paragraphs 4 to 6",
            "4/ccc/v": "paragraph 7",
            "4/ccc/vi": "paragraphs 9 to 13",
            "4/eee": "Schedule 14",
            **{"4/ddd/" + v: f"paragraph {n} (" for n, v in EARLY.items()},
            **{
                "4/ddd/" + CCP[n][0]: f"paragraph {n}" + limbs
                for n, limbs in {
                    3: "(9) to (11)",
                    13: "(5) to (7)",
                    22: "(10) to (12)",
                    25: "(2), (3), (5) and (8)",
                    32: "(3) to (5)",
                }.items()
            },
        },
        II: {
            "2/1/a": "6th September 2023",
            "2/1/b": "6th November 2023",
            "2/2/a": "section 20",
            "2/2/b/ii": "paragraphs 2, 3, 4, 6",
            "2/3": "7th February 2024, so far as not already commenced",
            "3/5": "validity of an approval",
            "4/1": "Basel 3.1 standards",
        },
        IV: {
            "6": "day after the day",
            "6/b": "paragraph 4",
            "8": "31st December 2023 so far as they are not already",
            "8/a": "section 57",
            "8/b": "Schedule 11",
            "9/1": "1st January 2024",
            "9/1/b": "section 33",
            "9/1/d/ii": "paragraph 2",
            "9/1/d/iii": "paragraph 8",
            "10": "1.00 a.m. on 1st January 2024",
            "10/a": "section 9(1) to (5)",
            "10/d": "section 48",
            "10/f": "except so far as it applies section 138JA",
            "11": "1st August 2024",
            "11/a": "section 43",
            "11/b": "section 50",
            "11/c": "paragraph 7 of Schedule 7",
            "12": "1st January 2025",
            "12/a": "section 27",
            "12/b": "section 48",
            "12/d": "paragraph 3 of Schedule 7",
            "13": "1st February 2025",
            "14/1": "before 31st December 2023",
            "14/1/a": "paragraph 162",
            "14/1/b": "further actions",
            "15/2": "section 409B of FSMA 2023",
            "16/1": "before 1st January 2025",
        },
        V: {
            "3/b": "paragraph 1 of Schedule 7",
            "4": "1st January 2025",
            "4/b": "paragraph 1 of Schedule 7, so far as it is not already in force",
        },
        VIII: {
            "2": "day after the day",
            "2/e/ii": "paragraph 26",
            "3": "day after the day",
            "3/b/vii": "paragraph 17",
            "5": "31st December 2024",
            "5/d/ii": "paragraph 17, so far as not already in force",
        },
        XI: {
            "3": "26th November 2025",
            "3/b": "paragraph 3",
            "8": "6th July 2026",
            "8/b/i": "paragraph 47",
            "8/b/ii": "paragraph 48",
        },
    }
    details = {}
    for r in annual["orders"]:
        si = r["item"]
        h = s.document(si, "made")
        require(
            si not in details
            and r["status"] == "read"
            and r["order_xml"] == reference(h)
            and enabling_sources(h)[1] == r["enabling_acts"] == [ACT]
            and made_day(h).isoformat() == r["made"]
            and [n.get("Date") for n in h.root.iter(LEG + "DateSigned")] == [r["made"]],
            "Order attribution or making date differs",
        )
        if si in (I, IV, VIII):
            require(next_day(h) == {I: JUL, IV: DEC, VIII: TRADING}[si], "Check next-day appointment")
        words = source_words(h, si)
        clauses = {}
        for path, needle in checks.get(si, {}).items():
            clauses[path] = " ".join(words["regulation/" + path])
            require(needle in clauses[path], f"Check {si} {path}")
        incoming = changes(s, feed_for(s, si), si)
        amendments = [v for v in incoming if v["type"] != "coming into force"]
        expected = AMENDERS.get(si, {})
        require(
            len(incoming) == (6 if expected else 0) + len(expected)
            and Counter(v["affected_label"] for v in amendments) == Counter(expected.keys()),
            f"Check amendments to {si}",
        )
        for v in amendments:
            source, clause, anchor = expected[v["affected_label"]]
            amender = s.document(source, "made")
            require(
                v["affecting_path"] == reg(source, clause)
                and anchor in passage(amender, "regulation-" + clause.replace("/", "-"))
                and (source != "uksi/2026/1010" or "In regulation 5" in passage(amender, "regulation-3")),
                f"Check later change to {si}",
            )
        details[si] = {
            "made": r["made"],
            "effects": len(incoming),
            "amendments": [summary(v) for v in amendments],
            "clauses": clauses,
        }
    require(len(details) == 15 and checks.keys() <= details.keys(), "Incomplete orders")
    return details


def act_checks(s, original, current, details):
    require(read_assent(original) == {"day": ASSENT, "printed_dates": (ASSENT,)}, "Unexpected assent")
    control = {}
    for label, needle in [
        ("section-85", "a section 73; b section 74."),
        ("section-86", "two months after Royal Assent"),
        ("section-33", "insert— Notification in relation to international trade obligations 409B"),
        ("section-50-7-g", "138JA(2)"),
        ("section-20-5", "approval of a communication"),
        *[
            (f"schedule-11-paragraph-{n}", word)
            for n, word in {
                15: "balanced as appropriate",
                16: "must have regard to the code",
                17: "must treat Conditions 1 and 2(a)",
                18: "minimise the effect",
                19: "in addition to the conditions",
                21: "residual CCP",
                22: "additional losses",
                23: "as soon as reasonably practicable",
                24: "independent from the Bank",
                154: "ordinary market assistance",
            }.items()
        ],
    ]:
        left, right = named(original.root, label), named(current.root, label)
        require(needle in text(left) and same_text(left, right), f"Recheck {label}")
        control[label] = text(left)
    for n, (_, early, late) in CCP.items():
        subs = {
            int(node.findtext(LEG + "Pnumber"))
            for node in named(original.root, f"schedule-11-paragraph-{n}").iter(LEG + "P2")
            if node.get("id")
        }
        require(early.isdisjoint(late) and early | late == subs, f"Wrong split for paragraph {n}")
    feed = changes(s, feed_for(s, ACT), ACT)
    starts = [r for r in feed if r["type"] == "coming into force"]
    later = [r for r in feed if r["type"] != "coming into force"]
    require(
        len(starts) == 1015 and len(later) == 33 and {r["affecting_act"] for r in starts} == {ACT, *details},
        "Unexpected incoming effects",
    )
    for n, (hook, limb, count) in LINKS.items():
        prefix = f"Sch. {n} para. "
        subset = [r for r in starts if r["affected_label"].startswith(prefix)]
        require(
            f"Section {hook}" in passage(original, f"schedule-{n}")[:150]
            and f"Schedule {n}" in passage(original, f"section-{hook}")
            and len(subset) == count
            and {r["affected_label"] for r in subset} == {prefix + str(i) for i in range(1, count + 1)}
            and all(
                r["affecting_path"] == A + "2/" + limb
                and [(z["day"], z["qualification"]) for z in r["stages"]] == [(AUG, "whole")]
                for r in subset
            ),
            f"Review Schedule {n}",
        )
    other = {
        "uksi/2023/1190": ("regulation-9", "Paragraph 151 of Schedule 11"),
        "uksi/2023/1398": ("regulation-11", "10th January 2028"),
        "uksi/2025/583": ("regulation-19", "5th June 2029"),
        "uksi/2024/105": ("schedule-3-paragraph-26", "paragraph 35(3)(d)"),
        "uksi/2024/1083": ("regulation-3", "Gibraltar group"),
        "uksi/2023/1410": ("regulation-5", "for “(fa)” substitute “(fb)”"),
        SI_TEXT: ("schedule-paragraph-107-3", "In section 1"),
        FIRST: ("regulation-2-2", "In section 17"),
        LAST: ("regulation-2-2", "In section 17"),
    }
    require({r["affecting_act"] for r in later} == other.keys(), "Unreviewed source")
    for si, (label, needle) in other.items():
        require(needle in passage(s.document(si, "made"), label), f"Check {si} amendment")
    return {
        "control_text": control,
        "linked_schedule_paragraphs": {str(n): v[2] for n, v in LINKS.items()},
        "commencement_entries": len(starts),
        "later_changes": [summary(r) for r in later],
    }


ACT_PRINT = PRINT.with_name("ukpga_20230029_en.pdf")
SLIP = CACHE / "primary-cohorts/2009/banking-numbering/ukpgacs_20230029_en_001.pdf"
FSMA = "ukpga/2000/8"


def publication(doc, owner, path, sha, page, needle, slip=False):
    uri = f"{TNA}/{owner}/pdfs/{path.name}"
    (meta,) = [
        n
        for n in doc.root.iter(META + ("CorrectionSlip" if slip else "Alternative"))
        if n.get("URI").replace("http:", "https:") == uri
    ]
    body = extract(path, sha, page)
    require(body.count(needle) == 1, f"Recheck printed text at {uri} page {page}")
    return {"url": uri, "sha256": sha, "pdf_page": page, "phrase": needle, "metadata_date": meta.get("Date")}


def wording(s, original, current, later):
    made = s.document(IV, "made")
    whole = s.read(f"{TNA}/{IV}/data.xml")
    fragment = s.read(f"{TNA}/{IV}/regulation/15/data.xml")
    target = reviewed_edition(s, FSMA, DAY, "section/409B")
    source = passage(made, "regulation-15-2")
    suspected = "section 409B of FSMA 2023"
    require(
        all(
            passage(doc, "regulation-15-2") == source
            and doc.root.get("DocumentURI") == f"http://www.legislation.gov.uk/{IV}/made"
            and not list(doc.root.iter(META + "CorrectionSlip"))
            for doc in (made, whole, fragment)
        )
        and suspected in source
        and "section 409B(4) of FSMA 2000" in passage(made, "regulation-15-1-a")
        and "section 409B(5) of FSMA 2000" in passage(made, "regulation-15-1-b")
        and "as soon as reasonably practicable" in source
        and not changes(s, feed_for(s, IV), IV),
        "Check inconsistent cross-reference",
    )
    (note,) = [
        text(n) for n in target.root.iter(LEG + "Commentary") if text(n).startswith("S. 409B inserted")
    ]
    _, insertion = named(original.root, "section-33").iter(LEG + "P1")
    require(
        same_text(insertion, named(target.root, "section-409B")) == "identical"
        and all(
            t in note
            for t in (
                "(1.1.2024)",
                "ss. 33, 86(3)",
                "2023/936), reg. 4",
                "reg. 18(a)",
                "reg. 9(1)(b) (with reg. 15)",
            )
        )
        and "section 33" in passage(made, "regulation-18-a")
        and original.root.find(".//*[@id='section-409B']") is None
        and current.root.find(".//*[@id='section-409B']") is None,
        "Check receiving statute",
    )
    print15 = publication(
        made,
        IV,
        PRINT,
        "948d4ff3e9b2b4787a8cb212120b825d7c115fa7ecb32921574750276d94b711",
        7,
        suspected + " has effect as if for subsection (7)",
    )
    act_hash = "152ecdb501e51e1f453d86723bd0cd74d52937ffee4582699942be85040f0bc4"
    act_prints = [
        publication(original, ACT, ACT_PRINT, act_hash, page, needle)
        for page, needle in (
            (39, "(d) section 138C (evidential provisions);"),
            (84, "12A(1) Section 166A applies"),
            (85, "In paragraph 33(a), for “(f)” substitute “(fa)”"),
            (140, "STS equivalent non-UK securitisations Designation of country"),
        )
    ]
    slip = publication(
        original,
        ACT,
        SLIP,
        "1973ae33d55206ea0f2f6f70029b86b06567898f11ca29874c883839523449c4",
        1,
        "the heading “Article 28A” should be inserted",
        True,
    )
    amendment = s.document(SI_TEXT, "made")
    instruction = passage(amendment, "schedule-paragraph-107-3")
    require(
        instruction.startswith("3 In section 1")
        and "in subsection (2)(a)" in instruction
        and instruction.endswith("omit subsection (3).")
        and "assimilated direct principal" in passage(current, "section-1-2-a")
        and same_text(named(original.root, "section-3"), named(current.root, "section-3")) == "identical"
        and all(
            "1st January 2024" in passage(s.document(si, "made"), "regulation-1-2")
            for si in (SI_TEXT, "uksi/2023/1410")
        ),
        "Check target and day of amendments",
    )
    mismatches = []
    notes = [text(n) for n in current.root.iter(LEG + "Commentary")]
    for key, label, description, clause in (
        ("key-ea154ad41eb84682dc6823deb0c2a569", "s. 3", "S. 1(3) omitted (1.1.2024)", "c"),
        (
            "key-84bef4363f5c4dcd4ad196868ebddc32",
            "s. 2(a)",
            "Words in s. 1(2)(a) substituted (1.1.2024)",
            "b",
        ),
    ):
        (entry,) = [r for r in later if r["id"] == key]
        citation = f"Sch. para. 107(3)({clause})"
        (annotation,) = [t for t in notes if t.startswith(description) and t.endswith(citation)]
        require(
            entry["affected_label"] == label
            and entry["affecting_label"] == citation
            and entry["days"] == [JAN]
            and entry["affecting_act"] == SI_TEXT,
            "Feed changed",
        )
        mismatches.append({"feed": entry, "annotation": annotation})
    return {
        "regulation_15_2": {
            "address": reg(IV, "15/2"),
            "phrase": suspected,
            "text": source,
            "made": reference(made),
            "default": reference(whole),
            "fragment": reference(fragment),
            "default_edition": "made",
            "print": print15,
            "target": reference(target),
            "target_note": note,
            "context": passage(made, "regulation-15-1"),
            "section_33": reference(original),
            "incoming_effects": 0,
            "correction_slips": 0,
        },
        "act_prints": act_prints,
        "correction": slip,
        "instruction": instruction,
        "effect_discrepancies": mismatches,
        "section_50_amendment": passage(s.document("uksi/2023/1410", "made"), "regulation-5"),
    }


def insertions(s, later):
    result = {}
    for si, parts in INSERTS.items():
        doc = s.document(si, "made")
        day = FIRST_ADD if si == FIRST else LAST_ADD
        require(
            next_day(doc) == day
            and "day after the day" in passage(doc, "regulation-1-2")
            and "England and Wales, Scotland and Northern Ireland" in passage(doc, "regulation-1-3")
            and enabling_sources(doc)[1] == [ACT],
            "Check addition timing",
        )
        for letter, labels in parts.items():
            (entry,) = [
                r
                for r in later
                if r["affecting_act"] == si and r["affecting_label"] == f"reg. 2(2)({letter})"
            ]
            clause = named(doc.root, "regulation-2-2-" + letter)
            candidates = list(clause.iter(LEG + "P3"))[1:]
            require(
                entry["type"] == "inserted"
                and entry["days"] == [day]
                and len(candidates) == len(labels)
                and {n.findtext(LEG + "Pnumber") for n in candidates} == labels,
                "Wrong insertion",
            )
            for n in candidates:
                result[ACT + "/section/17/3/" + n.findtext(LEG + "Pnumber")] = n
    return result


def same_address(original, initial, path, added):
    left, right = unique(original, path), unique(initial, path)
    require(right is not None, f"Missing source provision {path}")
    if path in added:
        require(left is None and same_text(added[path], right) == "identical", "Check inserted words")
        return "verifiedInsertion"
    require(left is not None, f"Missing original {path}")
    if identical := same_text(left, right):
        return identical
    a, sa = signature(left)
    b, sb = signature(right)
    ref = path.removeprefix(ACT + "/")
    if ref in ("section/19", "section/19/9"):
        i = 45 if ref == "section/19" else 20
        require(
            sb == sa[:i] + ((LEG + "P1", None), (LEG + "P1", "d")) + sa[i:]
            and b.count("d d section 138C") == 1
            and a == b.replace("d d section 138C", "d section 138C"),
            "Additional change at section 19",
        )
        return "duplicateLabel"
    require(sa == sb, f"Different numbering {path}")
    if ref == "schedule/2/paragraph/33":
        require(
            a.count("Article 28A Designation") == 1
            and b == a.replace("Article 28A Designation", "Designation"),
            "Additional difference beyond correction slip",
        )
        return "slipDifference"
    if ref in ("section/50", "section/50/8", "section/50/12"):
        if ref != "section/50/12":
            require(b.count("12A — 1 Section 166A") == 1, "Missing editorial dash")
            b = b.replace("12A — 1 Section 166A", "12A 1 Section 166A")
        if ref != "section/50/8":
            require(a.count('substitute "(fa)"') == 1, "Missing annual report amendment")
            a = a.replace('substitute "(fa)"', 'substitute "(fb)"')
        require(a == b, "Additional difference at section 50")
        return "section50Reconciled"
    raise ValueError(f"Different at initial date {path}")


def resolve(row, reading):
    mode, day, basis = reading
    result = {k: row[k] for k in ("path", "territory", "act")}
    result.update(basis=basis, prior=row["start"], start=[mode, day])
    validate(result, (ACT,))
    return result


def inventory():
    rows, annual = prior_rows()
    s = OfficialSources(CACHE / "official", offline=True)
    original = s.document(ACT, "enacted")
    current = reviewed_edition(s, ACT, DAY)
    details = orders(s, annual)
    data = {
        "as_of": DAY,
        "act": ACT,
        "in_force_denominator": None,
        "baseline_open": len(rows),
        "dependencies": {str(p): digest(p) for p in FILES},
        "orders": details,
        **act_checks(s, original, current, details),
    }
    data["wording"] = wording(s, original, current, data["later_changes"])
    added = insertions(s, data["later_changes"])
    before = evidence(original, ACT)
    revised = evidence(current, ACT)
    require(
        len(before) == 3642
        and len(revised) == 3654
        and revised.keys() - before.keys() == added.keys()
        and before.keys() - revised.keys() == {ACT + "/section/1/3/" + v for v in ("a", "b")},
        "Check address universe",
    )
    by_day = defaultdict(list)
    resolutions = []
    reserved = Counter()
    flag = Counter()
    for row in rows:
        path, t = row["path"], row["territory"]
        reading, _ = classify(path)
        root = "/".join(path.split("/")[3:5])
        if reading is None:
            reserved[root] += 1
            continue
        require(
            row["extent_reading"] == "insidePublishedExtent"
            and not (t == "northernIreland" and root in ("section/73", "section/74", "schedule/14")),
            "Missing territorial support",
        )
        by_day[reading[1]].append((path, t))
        flag[str(row["reported_later_effects"]).lower()] += 1
        resolutions.append(resolve(row, reading))
    checks = Counter()
    scope = Counter()
    for day, items in sorted(by_day.items()):
        h = reviewed_edition(s, ACT, day)
        idx = evidence(h, ACT)
        for path in sorted({p for p, t in items}):
            checks[same_address(before, idx, path, added)] += 1
        for path, t in items:
            variant = idx[path][0][1]
            require(read_in(variant, day, t) == "displayedWording", f"Unconfirmed scope {path} {t}")
            scope[t] += 1
    require(
        sha256(json.dumps(s.used, sort_keys=True).encode()).hexdigest()
        == "2bae2f43d402786bea8a7b15848064c12ca801ab47062351f195cff72b7e0359",
        "Official XML inputs changed",
    )
    counts = Counter(r["start"][0] for r in resolutions)
    require(sum(counts.values()) + sum(reserved.values()) == len(rows), "Reconcile all rows")
    data.update(
        sources=dict(sorted(s.used.items())),
        resolved=len(resolutions),
        counts=dict(counts),
        reserved=dict(reserved),
        historical_editions=dict(checks),
        annual_later_effect_flags=dict(flag),
        dates={day: len(items) for day, items in sorted(by_day.items())},
        territories=dict(scope),
    )
    return resolutions, data


def proof(data, rows):
    statements = {}
    for row in rows:
        reading, addr = classify(row["path"])
        require(list(reading[:2]) == row["start"], "Different proposed day")
        ni = str(row["territory"] == "northernIreland").lower()
        expected = "." + reading[0] + " " + day_term(reading[1])
        statement = f"example : result snapshot {ni} ({addr}) = {expected} := by decide +kernel"
        require(statements.setdefault((ni, addr), statement) == statement, "Contradictory projection")
    data["proved_classes"] = len(statements)
    return (
        f"""import UKLaw.Legislation.FinancialMarkets2023

open UKLaw.Legislation.FinancialMarkets2023 UKLaw.Legislation.FinancialMarkets2023.Resolution
private def snapshot : Std.Time.PlainDate := {day_term(DAY)}

example : {data["resolved"]} + {sum(data["reserved"].values())} = {data["baseline_open"]} := by decide +kernel
example : result snapshot false (.sectionOf 1 3 false) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot false (.scheduleOf 2 19 0) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot false (.scheduleOf 10 1 0) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot true (.sectionOf 73 0 false) = .outsidePublishedExtent := by decide +kernel
example : paragraph162Disapplied (some december) true = true := by decide +kernel
example : paragraph162Disapplied (some yearEnd) true = false := by decide +kernel
example : paragraph162Disapplied (some december) false = false := by decide +kernel
example : oldRoutePreserved (some december) true true = true := by decide +kernel

private def balanced : Assessment := {{assets := 100, liabilities := 100}}
private def support : Assessment := {{balanced with extraordinarySupportRequired := true, remedySeriousDisturbance := true, preserveStability := true, guarantee := .bankLiquidityFacilities}}
example : condition1 balanced = false := by decide +kernel
example : condition1 {{balanced with assets := 99}} = true := by decide +kernel
example : condition1 support = false := by decide +kernel
example : condition1 {{support with preserveStability := false}} = true := by decide +kernel
example : condition1 {{support with cannotPayAsDue := true}} = true := by decide +kernel
example : condition1 {{balanced with butForCriticalWithdrawalOrRisk := true}} = false := by decide +kernel
example : condition1 {{balanced with butForCriticalWithdrawalOrRisk := true, choosesToTreatAsFailing := true}} = true := by decide +kernel
example : general {{balanced with bothButForTreasuryAid := true}} = false := by decide +kernel
example : general {{balanced with bothButForTreasuryAid := true, necessaryInPublicInterestForObjective := true, windingUpWorseForAnObjective := true}} = true := by decide +kernel
example : additional .bridge29 ⟨true,true,false⟩ = false := by decide +kernel
example : additional .otherStabilisation ⟨true,false,false⟩ = true := by decide +kernel
example : repeatUse true false (some .bank) = false := by decide +kernel
example : repeatUse true true (some .other) = false := by decide +kernel
example : repeatUse true true (some .treasuryNominee) = true := by decide +kernel
private def urgent : Valuation := ⟨true,true,true,false,true,true,true,true,true,false,true⟩
example : valuation urgent = true := by decide +kernel
example : valuation {{urgent with makesAdditionalLossProvision := false}} = false := by decide +kernel
example : fullFollowUp {{urgent with independentAppointee := true}} = false := by decide +kernel
example : mustArrangeFullPromptly true true = true := by decide +kernel
example : mustArrangeFullPromptly true false = false := by decide +kernel

"""
        + "\n".join(sorted(statements.values()))
        + "\n"
    )


def report(d):
    dates = "\n".join(f"| {day} | {number:,} |" for day, number in d["dates"].items())
    return f"""# Financial Services and Markets Act 2023

The [Act as passed](https://www.legislation.gov.uk/ukpga/2023/29/enacted) and the [11 December 2026 edition](https://www.legislation.gov.uk/ukpga/2023/29/2026-12-11) contain 3,656 distinct ledger addresses between them. The 2023 ledger and consolidated territory profiles agree on {d["baseline_open"]:,} unresolved address and territory pairs. This review establishes {d["counts"][EXACT]:,} whole commencement dates and {d["counts"][BOUND]:,} upper bounds. It leaves {sum(d["reserved"].values())} pairs open. All {d["resolved"]:,} newly dated pairs retain the annual flag for reported later effects. Current enforceability, savings in individual cases and the number of provisions in force remain separate questions.

| Date or upper bound | Pairs |
| --- | ---: |
{dates}

## Scope and appointments

[Section 85](https://www.legislation.gov.uk/ukpga/2023/29/section/85/enacted) extends the Act across the UK except sections 73 and 74. The commencement-day editions display Schedule 14 with Great Britain extent. This review adds no Northern Ireland result for those provisions. [Section 86](https://www.legislation.gov.uk/ukpga/2023/29/section/86/enacted) brings Part 5 of Schedule 2 into force at assent. Sections 22, 54, 55 and 58 start two months after assent. Their express links to Schedules 6, 8, 9, 12 and 13 agree with all {sum(d["linked_schedule_paragraphs"].values())} corresponding paragraph entries.

* [SI 2023/779](https://www.legislation.gov.uk/uksi/2023/779/made), regulations 2 and 4, appoints 11 July and 29 August. Regulation 4(ddd) specifies five split paragraphs and nine whole paragraphs of Schedule 11. [SI 2023/1382](https://www.legislation.gov.uk/uksi/2023/1382/made), regulation 8, completes Schedule 11 and section 57 on 31 December, subject to regulation 14. The first order's Schedule was amended by [SI 2023/937](https://www.legislation.gov.uk/uksi/2023/937/made). No whole date is assigned to Schedule 1.
* [SI 2023/936](https://www.legislation.gov.uk/uksi/2023/936/made), regulation 2, allows earlier limited purposes for financial promotions before 7 February 2024. Section 20(3) also has a regulation-making limb at assent. Regulation 3 protects specified applications and approvals. Regulation 4 concerns the PRA's Basel implementation and was amended by SI 2023/1382 regulation 18.
* SI 2023/1382 regulation 10 appoints **1 a.m.** on 1 January 2024. The table gives calendar dates. Section 50(7)(g) includes provisions delayed to 1 August under regulation 11. The changes to climate and environmental principles divide between 29 August 2023 and 1 January 2025. Regulation 13 delays the remaining section 48 insertion until 1 February 2025. Regulations 15–17 contain further qualifications. [SI 2024/250](https://www.legislation.gov.uk/uksi/2024/250/made) completes Schedule 7 paragraph 1.
* [SI 2024/1071](https://www.legislation.gov.uk/uksi/2024/1071/made) and [SI 2025/1078](https://www.legislation.gov.uk/uksi/2025/1078/made) appoint further Schedule 2 provisions. Paragraph 17 has a rule-making and directions stage before the remainder. [SI 2024/1347](https://www.legislation.gov.uk/uksi/2024/1347/made) and [SI 2026/1215](https://www.legislation.gov.uk/uksi/2026/1215/made) add fourteen limbs to section 17(3). Each matches the published block on the day after making.

The reader checks {len(d["orders"])} orders, eight incoming amendments to them, {d["commencement_entries"]:,} commencement entries and {len(d["later_changes"])} other Act effects. The dates set for sandbox reports under section 14(3) concern later reporting duties. Subsequent application of Schedule 11 paragraph 151 and the omission in paragraph 35(3)(d) leave the historical commencement dates intact.

Section 1 and Schedule 1 have piecemeal revocations. Section 2 and Schedule 2 paragraphs 1, 2, 19, 23 and 44 lack verified whole coverage here. In particular the appointment of paragraph 19 relates only to omission of the reference to Article 5. Section 56 and Schedule 10 have an assent limb limited to regulation-making. All these unresolved pairs remain in the prior ledger.

## Discrepancies in official materials

* [SI 2023/1424 Schedule paragraph 107(3)](https://www.legislation.gov.uk/uksi/2023/1424/schedule/paragraph/107/made) directs changes **in section 1**. The effects feed labels the substitution and omission as section 2(a) and section 3. The [dated Act](https://www.legislation.gov.uk/ukpga/2023/29/section/1/2026-12-11) annotates section 1(2)(a) and section 1(3), and section 3 is still displayed. The historical start of section 3 comes from SI 2023/779 regulation 2(d). No whole commencement is inferred for section 1(3).
* [SI 2023/1382 regulation 15(2)](https://www.legislation.gov.uk/uksi/2023/1382/regulation/15/made) prints “section 409B of FSMA 2023” on [PDF page 7](https://www.legislation.gov.uk/uksi/2023/1382/pdfs/uksi_20231382_en.pdf#page=7). Its preceding paragraph refers to FSMA 2000. Section 33 of the 2023 Act inserts [section 409B into FSMA 2000](https://www.legislation.gov.uk/ukpga/2000/8/section/409B/2026-12-11). The target text matches the insertion and its annotation identifies 1 January 2024 under regulation 9(1)(b), expressly citing regulation 15 and the amended Basel saving. The default instrument and fragment XML both return the made edition. The captured changes feed is empty and its resources list no correction slip. The explicit 11 December 2026 SI routes returned HTTP 404 during collection. The printed reference is preserved. Its legal construction remains open.
* The [April 2024 correction slip](https://www.legislation.gov.uk/ukpga/2023/29/pdfs/ukpgacs_20230029_en_001.pdf) adds the Article 28A heading in Schedule 2 paragraph 33. The enacted XML incorporates it. The original print and August 2023 edition omit it. In section 19(9), the dated XML duplicates the label (d) before section 138C. The [original print](https://www.legislation.gov.uk/ukpga/2023/29/pdfs/ukpga_20230029_en.pdf#page=39) has a single label. Section 50(8) has an extra dash in the dated XML. [SI 2023/1410 regulation 5](https://www.legislation.gov.uk/uksi/2023/1410/regulation/5/made) changes (fa) to (fb) in section 50(12) on 1 January 2024. The print locates the XML continuations labelled (a) and (b) under subsection (12). The appointments identify the provisions independently of those differences.

## Central counterparty resolution

[Schedule 11](https://www.legislation.gov.uk/ukpga/2023/29/schedule/11/enacted) paragraphs 15–19 require statutory objectives, consideration of the code, four general conditions, consultation and relevant group considerations. The Lean model distinguishes the Bank's optional critical-services counterfactual from mandatory deeming of conditions 1 and 2(a) for qualifying financial assistance. Conditions 3 and 4 remain necessary. The Treasury notification test in paragraph 19 adds a recommendation and Bank assessment for the three specified powers.

Paragraph 21 restricts repeat uses. Paragraphs 22–24 require a valuation before exercise, allow a provisional valuation under urgency with additional loss provision and require an independent full follow-up as soon as reasonably practicable. Regulation 14 preserves specified prior resolutions and further steps only within existing Banking Act powers. Findings of fact, reasonableness, independence, discretionary decisions and the classification of extraordinary support are inputs. Passing these tests cannot establish the validity of any exercise of power.

Python checks each historical address and territorial display before binding the ledger to {d["proved_classes"]:,} Lean cases. Lean checks the commencement results for those cases and separate factual examples. The legal interpretation of the text remains subject to review. The cached source set comprises {len(d["sources"])} XML captures and the three PDF files identified in `coverage.json`. The two original prints are in `.audit-cache/financial-markets-2023/` and the slip is in `.audit-cache/primary-cohorts/2009/banking-numbering/`.

```sh
lake build UKLaw.Legislation.FinancialMarkets2023
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -m audit.financial_markets_2023 --expect {OUTPUT} --output .audit-cache/financial-markets-2023/replay
```
"""


def run(output=OUTPUT, expected=None):
    rows, data = inventory()
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        path = Path(temp)
        with json_lines(path / "resolutions.jsonl.gz") as emit:
            for row in rows:
                emit(row)
        checked = path / "Checked.lean"
        checked.write_text(proof(data, rows), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(checked)], check=True)
        (path / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["outputs"] = {file.name: digest(file) for file in sorted(path.iterdir())}
        json_file(path / "coverage.json", data)
        if expected is not None:
            for file in path.iterdir():
                require(digest(expected / file.name) == digest(file), f"Different {file.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for file in path.iterdir():
                file.replace(output / file.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
