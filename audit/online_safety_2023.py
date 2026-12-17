"""Historical starts and extent for open Online Safety Act 2023 addresses."""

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
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, read_in
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, META, OfficialSources
from .tax_insertions_2017 import BASE, named, unique
from .tax_parts import evidence, reviewed_edition

DAY = str(AS_OF)
ACT = "ukpga/2023/50"
ANNUAL = BASE / "primary-2023" / "coverage.json"
LEDGER = ANNUAL.parent / "lifecycle.jsonl.gz"
PROFILES = BASE / "territory-decisions" / "profiles.json.gz"
OUTPUT = ANNUAL.parent / "online-safety"
FILES = (
    ANNUAL,
    LEDGER,
    PROFILES,
    Path("UKLaw/Interpretation/ProvisionLifecycle.lean"),
    *(
        Path(f"audit/{n}.py")
        for n in (
            "online_safety_2023",
            "additional_followups",
            "commencement_followups",
            "commencement_catalogue",
            "finance_originals",
            "primary_cohort_sources",
            "primary_commencement",
            "provision_versions",
            "recovered_appointments",
            "remote_gambling_2014",
            "sources",
            "tax_insertions_2017",
            "tax_parts",
        )
    ),
)

EXACT, BOUND = "wholeStarted", "fullyStartedBy"
SOURCES_PIN = "d2acf2889b18ddb34cfbe86d20a04c07808741c95af64001476054268437c39e"
(ASSENT, NOV23, JAN, PART10, APR, MEDIA, JAN25, DUA1, DUA2, PRIO, APR26, CPA, CPA2, NOV6, NOV26) = (
    "2023-10-26",
    "2023-11-22",
    "2024-01-10",
    "2024-01-31",
    "2024-04-01",
    "2024-08-23",
    "2025-01-17",
    "2025-08-20",
    "2025-09-30",
    "2026-01-08",
    "2026-04-07",
    "2026-04-29",
    "2026-06-29",
    "2026-11-06",
    "2026-11-11",
)
NAMES = {
    ASSENT: "assent",
    NOV23: "firstOrder",
    JAN: "january",
    APR: "april",
    MEDIA: "mediaAct",
    JAN25: "pornography",
    DUA1: "dataResearch",
    DUA2: "dataChildDeath",
    PRIO: "priorityOffences",
    APR26: "csea",
    CPA: "crimeAssent",
    CPA2: "crimeLater",
    NOV6: "crimeNovember",
    NOV26: "november",
}
FIRST, SECOND, THIRD, FOURTH, FIFTH, REVOKE, SEVENTH, EIGHTH = (
    "uksi/2023/1242",
    "uksi/2023/1420",
    "uksi/2024/31",
    "uksi/2024/1333",
    "uksi/2025/371",
    "uksi/2025/1064",
    "uksi/2026/262",
    "uksi/2026/1201",
)
REPEAL = "uksi/2025/888"
CPA_ACT, SCHOOLS, DUAA, MEDIA_ACT = "ukpga/2026/20", "ukpga/2026/21", "ukpga/2025/18", "ukpga/2024/15"
CPA_ONE, CPA_FOUR, DUA_ONE, DUA_TWO, MEDIA_ONE = (
    "uksi/2026/689",
    "uksi/2026/1090",
    "uksi/2025/904",
    "uksi/2025/982",
    "uksi/2024/858",
)
PRIORITY, PRIORITY_OLD = "uksi/2025/1352", "uksi/2024/1188"


def reg(si, clause):
    return si + "/regulation/" + clause


def sec(act, clause):
    return act + "/section/" + clause


S240 = sec(ACT, "240/4/")
CPA100 = sec(CPA_ACT, "100/")
CPA_SI = reg(CPA_ONE, "2/1/j")
DUA_REST = sec(DUAA, "142/2/h")
# Later insertions. Each takes the inserting provision's own start. The
# address prefix covers every lower address inside the inserted words.
INSERTED = {
    "section/10/3A": (EXACT, CPA2, CPA100 + "2 + " + CPA_SI),
    "section/10/3B": (EXACT, CPA2, CPA100 + "2 + " + CPA_SI),
    "section/10/5/b": (EXACT, CPA2, sec(CPA_ACT, "101/2/b/ii") + " + " + CPA_SI),
    "section/20A": (EXACT, CPA2, CPA100 + "3 + " + CPA_SI),
    "section/21/2A": (EXACT, CPA2, CPA100 + "4 + " + CPA_SI),
    "section/27/3A": (EXACT, CPA2, CPA100 + "5 + " + CPA_SI),
    "section/27/3B": (EXACT, CPA2, CPA100 + "5 + " + CPA_SI),
    "section/31A": (EXACT, CPA2, CPA100 + "6 + " + CPA_SI),
    "section/32/2A": (EXACT, CPA2, CPA100 + "7 + " + CPA_SI),
    "section/59/10A": (EXACT, CPA2, CPA100 + "8 + " + CPA_SI),
    "section/133/4/ca": (EXACT, CPA2, CPA100 + "9/a + " + CPA_SI),
    "section/133/7A": (EXACT, CPA2, CPA100 + "9/b + " + CPA_SI),
    "section/133/7B": (EXACT, CPA2, CPA100 + "9/b + " + CPA_SI),
    "section/138/3A": (EXACT, CPA2, CPA100 + "10 + " + CPA_SI),
    "section/101/H1": (EXACT, CPA2, sec(CPA_ACT, "247/3/b") + " + " + reg(CPA_ONE, "2/1/z7")),
    "section/216A": (EXACT, CPA, sec(CPA_ACT, "248/2") + " + " + sec(CPA_ACT, "255/2/k")),
    "section/225/1/fa": (EXACT, CPA, sec(CPA_ACT, "248/3") + " + " + sec(CPA_ACT, "255/2/k")),
    "section/217A": (EXACT, CPA2, sec(CPA_ACT, "109/2") + " + " + sec(CPA_ACT, "255/3/c")),
    "section/225/1/ga": (EXACT, CPA2, sec(CPA_ACT, "109/3") + " + " + sec(CPA_ACT, "255/3/c")),
    "section/214A": (EXACT, CPA, sec(SCHOOLS, "70/2") + " + " + sec(SCHOOLS, "78/1/b")),
    "section/225/1/ea": (EXACT, CPA, sec(SCHOOLS, "70/3") + " + " + sec(SCHOOLS, "78/1/b")),
    **{
        "section/" + p: (BOUND, DUA2, sec(DUAA, clause) + " + " + DUA_REST + " + " + reg(DUA_TWO, "2"))
        for p, clause in {
            "100/8A": "124/2/b",
            "101/5A": "124/3/c",
            **{f"101/{x}1": "124/3/a" for x in "ABCDEFG"},
            "102/3/ca": "124/4/b/iii",
            "102/5A": "124/4/d",
            "102/5B": "124/4/d",
            "102/5C": "124/4/d",
            "102/9A": "124/4/e",
            "109/6A": "124/5/b",
            "109/6B": "124/5/b",
            "110/6A": "124/6/a",
            "225/10/ca": "124/9",
        }.items()
    },
    "section/154A": (BOUND, DUA1, sec(DUAA, "125/2") + " + " + DUA_REST + " + " + reg(DUA_ONE, "2/s")),
    "section/225/8/a": (BOUND, DUA1, sec(DUAA, "125/4") + " + " + DUA_REST + " + " + reg(DUA_ONE, "2/s")),
    "section/225/8/b": (BOUND, DUA1, sec(DUAA, "125/4") + " + " + DUA_REST + " + " + reg(DUA_ONE, "2/s")),
    "section/80/6A": (EXACT, MEDIA, MEDIA_ACT + "/schedule/7/paragraph/5/2/b + " + reg(MEDIA_ONE, "2/1/z1")),
    "schedule/7/paragraph/2A": (EXACT, PRIO, reg(PRIORITY, "2/2") + " + " + reg(PRIORITY, "1/2")),
    "schedule/7/paragraph/28A/a": (EXACT, PRIO, reg(PRIORITY, "2/3") + " + " + reg(PRIORITY, "1/2")),
    "schedule/7/paragraph/28A/b": (EXACT, PRIO, reg(PRIORITY, "2/3") + " + " + reg(PRIORITY, "1/2")),
    "schedule/7/paragraph/28A/c": (EXACT, CPA2, CPA_ACT + "/schedule/13/paragraph/24 + " + reg(CPA_ONE, "2/1/z9")),
    "schedule/7/paragraph/28A/d": (EXACT, CPA2, CPA_ACT + "/schedule/13/paragraph/24 + " + reg(CPA_ONE, "2/1/z9")),
    "schedule/7/paragraph/29/a": (EXACT, NOV6, sec(CPA_ACT, "104/5/b") + " + " + reg(CPA_FOUR, "2/b")),
    "schedule/7/paragraph/29/b": (EXACT, NOV6, sec(CPA_ACT, "104/5/b") + " + " + reg(CPA_FOUR, "2/b")),
    "schedule/7/paragraph/29/c": (EXACT, NOV6, sec(CPA_ACT, "106/7") + " + " + reg(CPA_FOUR, "2/c")),
    "schedule/7/paragraph/29/d": (EXACT, NOV6, sec(CPA_ACT, "107/5") + " + " + reg(CPA_FOUR, "2/d")),
    # SI 2024/1188 inserted a one-sentence paragraph 28A, then SI 2025/1352
    # substituted a new paragraph. Neither is the start of the current address.
    "schedule/7/paragraph/28A": None,
    # The words of old section 10(5) were renumbered as (5)(a) in 2026.
    "section/10/5/a": None,
}
# Exceptions in SI 2023/1420 regulation 2 with no complete later appointment.
EXCEPTED = {
    7: ("a", {(), ("5",), ("5", "f")}),
    20: ("f", {(), ("7",), ("7", "b")}),
    21: ("g", {(), ("6",), ("6", "c"), ("9",), ("9", "b")}),
    100: ("z5", {(), ("6",), ("6", "a"), ("6", "a", "ii"), ("6", "a", "iii"), ("6", "a", "iv")}),
    104: ("z8", {(), ("13",), ("13", "a"), ("13", "a", "xi"), ("13", "a", "xii"), ("13", "a", "xiii")}),
    120: ("z15", {(), ("2",), ("2", "a")}),
}
# Later complete appointments of limbs excepted above.
LATER_LIMBS = {
    (100, ("6", "a", "v")): (NOV26, reg(EIGHTH, "2/d")),
    (100, ("6", "a", "vii")): (JAN25, reg(FOURTH, "2/1/b")),
    (104, ("13", "a", "xiv")): (NOV26, reg(EIGHTH, "2/e")),
    (104, ("13", "a", "xvi")): (JAN25, reg(FOURTH, "2/1/c")),
}
# SI 2023/1420 regulation 2 whole-section entries for open sections.
WHOLE = {
    **{n: "j" for n in range(24, 34)},
    77: "x",
    78: "x",
    **{n: "z17" for n in range(130, 151)},
    **{n: "z18" for n in (152, 153, 155, 156, 157, 158, 159, 161, 163, 164)},
}
ASSENT_CHAPTERS = {6: "b", **{n: "h" for n in range(55, 64)}, 98: "q", 99: "q"}
# Section, subsections at assent, subsections appointed for 10 January 2024.
SPLIT = {41: ("c", "m", {"4"}), 52: ("f", "o", {"1", "2"}), 53: ("g", "p", {"2"})}
SCHEDULE_8_OPEN = {11, 13, 29}


def under(rest, prefix):
    return tuple(rest[: len(prefix)]) == prefix


def inserted(ref):
    for prefix in sorted(INSERTED, key=len, reverse=True):
        if ref == prefix or ref.startswith(prefix + "/"):
            return prefix
    return None


def section(n, rest):
    r = tuple(rest)
    first = r[0] if r else ""
    if n in ASSENT_CHAPTERS:
        return EXACT, ASSENT, S240 + ASSENT_CHAPTERS[n]
    if n in SPLIT:
        clause, si_clause, later = SPLIT[n]
        if not r:
            return BOUND, JAN, S240 + clause + " + " + reg(SECOND, "2/" + si_clause)
        if first in later:
            return EXACT, JAN, reg(SECOND, "2/" + si_clause)
        return EXACT, ASSENT, S240 + clause
    if n == 193:
        return None if r in {(), ("2",), ("2", "b")} else (EXACT, ASSENT, S240 + "w")
    if n == 154:
        return BOUND, JAN, S240 + "u + " + reg(SECOND, "2/z18")
    if n == 114:
        if not r:
            return BOUND, JAN, reg(FIRST, "2") + " + " + reg(SECOND, "2/z12")
        return (EXACT, NOV23, reg(FIRST, "2")) if first in ("2", "7") else (EXACT, JAN, reg(SECOND, "2/z12"))
    if n == 80:
        if not r:
            return BOUND, JAN, S240 + "l + " + reg(SECOND, "2/y")
        return (EXACT, ASSENT, S240 + "l") if first == "4" else (EXACT, JAN, reg(SECOND, "2/y"))
    if n in EXCEPTED:
        clause, excluded = EXCEPTED[n]
        for (m, limb), (day, basis) in LATER_LIMBS.items():
            if m == n and under(r, limb):
                return EXACT, day, basis
        return None if r in excluded else (EXACT, JAN, reg(SECOND, "2/" + clause))
    if n == 23:
        return None if not r or first == "11" else (EXACT, JAN, reg(SECOND, "2/i"))
    if n == 10:
        return EXACT, JAN, reg(SECOND, "2/c")
    if n == 66:
        return (EXACT, APR26, reg(SEVENTH, "2/1/a")) if first in ("1", "2") else None
    if n == 72:
        return (EXACT, JAN, reg(SECOND, "2/u")) if first in ("1", "10", "11") else None
    if n == 102:
        return BOUND, APR, reg(SECOND, "2/z6") + " + " + reg(SECOND, "3/b")
    if n == 136:
        if r in {(), ("2",)}:
            return BOUND, JAN25, reg(SECOND, "2/z17") + " + " + reg(FOURTH, "2/1/d")
        if r[:2] == ("2", "b"):
            return EXACT, JAN25, reg(FOURTH, "2/1/d")
    if n == 138:
        if r in {(), ("2",)}:
            return BOUND, JAN25, reg(SECOND, "2/z17") + " + " + reg(FOURTH, "2/1/e")
        if r[:2] in {("2", "c"), ("2", "d")}:
            return EXACT, JAN25, reg(FOURTH, "2/1/e")
    if n == 162:
        return None if not r or first in ("7", "8", "9", "10") else (EXACT, JAN, reg(SECOND, "2/z18"))
    if n in WHOLE:
        return EXACT, JAN, reg(SECOND, "2/" + WHOLE[n])
    return None


def schedule(n, para, rest):
    if n in (5, 6, 7):
        return EXACT, ASSENT, S240 + "h"
    if n == 8:
        if not para or int(para) in SCHEDULE_8_OPEN:
            return None
        if para == "12":
            return EXACT, APR26, reg(SEVENTH, "2/1/j")
        if para in ("14", "30"):
            return EXACT, NOV26, reg(EIGHTH, "2/f")
        return EXACT, JAN, reg(SECOND, "2/x")
    return None


def classify(path):
    """Return the reading and its Lean address term. None leaves the pair open."""
    require(path.startswith(ACT + "/"), "Wrong Act")
    ref = path[len(ACT) + 1 :]
    tag, number, *rest = ref.split("/")
    n = int("".join(c for c in number if c.isdigit()))
    letter = number[len(str(n)) :]
    require(number == f"{n}{letter}" and tag in ("section", "schedule"), f"Unexpected address {path}")
    if tag == "section":
        term = f'.sec {n} "{letter}" {lean_list(rest[:3])}'
    else:
        require(not rest or rest[0] == "paragraph", f"Unexpected schedule hierarchy {path}")
        rest = rest[1:]
        term = f'.sch {n} "{rest[0] if rest else ""}" {lean_list(rest[1:2])}'
    prefix = inserted(ref)
    if prefix is not None:
        return INSERTED[prefix], term
    if letter:
        return None, term
    if tag == "section":
        return section(n, rest), term
    return schedule(n, rest[0] if rest else "", rest[1:]), term


def lean_list(items):
    return "[" + ", ".join(f'"{x}"' for x in items) + "]"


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
        digest(PROFILES) == "7a6ec0e6bec89571c5b1d36c33755438c49a1c4f048293477dc86c324cdf497d",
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
    require(profiles["as_of"] == DAY and len(states) == 22736, "Unexpected Online Safety Act baseline")
    unreviewed = []
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if ACT.encode() not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            first, day, ordinary, reading, source = states.pop((row["path"], row["territory"]))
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
                    and row["ordinary"] == ["startNeedsReview"]
                    and not row["whole_days"]
                    and not row["remainder_days"]
                    and row["reported_later_effects"] is True,
                    "Inconsistent baseline",
                )
                unreviewed.append(row)
    require(not states and len(unreviewed) == 9468, "Unexpected open population")
    return unreviewed, next(a for a in annual["acts"] if a["act"] == ACT)


def passage(doc, label):
    return text(named(doc.root, label))


def made_day(doc):
    (made,) = [e.get("Date") for e in doc.root.iter(META + "Made")]
    return made


def words(s, si, version="made"):
    doc = s.document(si, version)
    return doc, {k: " ".join(v) for k, v in source_words(doc, si).items()}


def require_words(table, checks, label):
    for path, needle in checks.items():
        require(needle in table[path], f"Check {label} {path}")
    return {path: table[path] for path in checks}


ORDER_CHECKS = {
    FIRST: {
        "regulation/2": "Subsections (2) and (7) of section 114 of the Online Safety Act 2023 come into force on the day after",
        "regulation/1/2": "England and Wales, Scotland and Northern Ireland",
    },
    SECOND: {
        "regulation/2": "come into force on 10th January 2024",
        "regulation/2/a": "section 7 (providers of user-to-user services: duties of care), except subsection (5)(f);",
        "regulation/2/c": "sections 9 and 10",
        "regulation/2/f": "section 20 (duty about content reporting), except subsection (7)(b);",
        "regulation/2/g": "section 21 (duties about complaints procedures), except subsections (6)(c) and (9)(b);",
        "regulation/2/i": "section 23 (record-keeping and review duties), except in subsection (11)",
        "regulation/2/j": "sections 24 to 34 (providers of search services: duties of care), except in subsection 34(10)",
        "regulation/2/m": "section 41(4)",
        "regulation/2/o": "section 52(1) and (2)",
        "regulation/2/p": "section 53(2)",
        "regulation/2/u": "subsections 72(1), (10) and (11)",
        "regulation/2/x": "sections 77 and 78 (transparency reporting) and Schedule 8, except paragraphs 11, 12, 13 in respect of section 71 and section 72(2) to (9) and (12), 14, 29 and 30;",
        "regulation/2/y": "section 80(1) to (3) and (5) to (8)",
        "regulation/2/z5": "section 100 (power to require information), except subsection (6)(a)(ii), (iii), (iv) in respect of sections 71 and 72(2) to (9) and (12), (v) and (vii);",
        "regulation/2/z6": "section 102 (information notices) in respect of notices given under section 100;",
        "regulation/2/z8": "section 104 (reports by skilled persons), except subsection (13)(a)(xi), (xii), (xiii) in respect of sections 71 and 72(2) to (9) and (12), (xiv) and (xvi);",
        "regulation/2/z12": "section 114(1) and (3) to (6)",
        "regulation/2/z15": "section 120 (admissibility of statements), except subsection (2)(a);",
        "regulation/2/z17": "sections 130 to 143, Schedule 13, and sections 144 to 150 (enforcement powers), except sections 136(2)(b) and 138(2)(c) and (d);",
        "regulation/2/z18": "sections 152, 153, 154 (so far as it is not already in force), 155 to 159 and 161 to 164 (committees, research and reports), except section 162(7) to (10);",
        "regulation/2/z25": "except in respect of section 69",
        "regulation/3": "come into force on 1st April 2024",
        "regulation/3/b": "section 102 (information notices) in respect of notices given under section 101.",
    },
    FOURTH: {
        "regulation/2/1": "come into force on 17th January 2025",
        "regulation/2/1/b": "section 100(6)(a)(vii)",
        "regulation/2/1/c": "section 104(13)(a)(xvi)",
        "regulation/2/1/d": "section 136(2)(b)",
        "regulation/2/1/e": "section 138(2)(c) and (d)",
        "regulation/1/2": "England and Wales, Scotland and Northern Ireland",
    },
    FIFTH: {
        "regulation/2/1": "come into force on 3rd November 2025",
        "regulation/2/2": "sub-paragraphs (b) to (h) of paragraph 1",
    },
    SEVENTH: {
        "regulation/2/1": "Subject to paragraph (2), the following provisions of the Online Safety Act 2023 come into force on 7th April 2026",
        "regulation/2/1/a": "section 66(1) and (2)",
        "regulation/2/1/c": "section 69",
        "regulation/2/1/j": "paragraph 12 of Schedule 8",
        "regulation/2/2": "The provisions referred to in sub-paragraphs (b) to (i) of paragraph (1) come into force only so far as they relate to regulated user-to-user services.",
    },
    EIGHTH: {
        "regulation/2": "come into force on 11th November 2026",
        "regulation/2/c": "section 34 (record-keeping and review duties: search services), so far as not already commenced;",
        "regulation/2/d": "section 100(6)(a)(v)",
        "regulation/2/e": "section 104(13)(a)(xiv)",
        "regulation/2/f": "paragraphs 14 and 30 of Schedule 8",
        "regulation/1/2": "England and Wales, Scotland and Northern Ireland",
    },
}


def orders(s, annual):
    details = {}
    listed = {o["item"]: o for o in annual["orders"]}
    require(set(listed) == {FIRST, SECOND, THIRD, FOURTH, FIFTH, SEVENTH, EIGHTH, REPEAL}, "Unexpected orders")
    for si, checks in ORDER_CHECKS.items():
        doc, table = words(s, si)
        r = listed[si]
        require(
            r["status"] == "read" and r["original"]["sha256"] == doc.digest and r["made"] == made_day(doc)
            and ACT in enabling_sources(doc)[1],
            f"Order attribution differs for {si}",
        )
        incoming = changes(s, feed_for(s, si), si)
        later = sorted({(v["type"], v["affecting_act"]) for v in incoming if v["type"] != "coming into force"})
        require(later == ([("revoked", REVOKE)] if si == FIFTH else []), f"Check later changes to {si}")
        details[si] = {"made": r["made"], "effects": len(incoming), "later": later,
                       "clauses": require_words(table, checks, si)}
    require(made_day(s.document(FIRST, "made")) == "2023-11-21", "First order making day")
    revocation, table = words(s, REVOKE)
    require(
        "Commencement No. 5" in table["regulation/2"] and "are revoked" in table["regulation/2"]
        and made_day(revocation) == "2025-10-09" and made_day(revocation) < "2025-11-03"
        and not any("come into force" in v or "comes into force" in v for v in table.values()),
        "SI 2025/1064 revoked the fifth order before its appointed day",
    )
    details[REVOKE] = {"made": made_day(revocation), "clauses": {"regulation/2": table["regulation/2"]}}
    return details


ACT_CHECKS = {
    "section-240-1": "Except as provided by subsection (4), this Act comes into force on such day as the Secretary of State may by regulations appoint.",
    "section-240-2": "different days for different purposes",
    "section-240-4-b": "Chapter 1 of Part 3;",
    "section-240-4-c": "section 41, except subsection (4) of that section;",
    "section-240-4-f": "section 52(3), (4) and (5);",
    "section-240-4-g": "section 53, except subsection (2) of that section;",
    "section-240-4-h": "Chapter 7 of Part 3 and Schedules 5, 6 and 7;",
    "section-240-4-l": "section 80(4);",
    "section-240-4-q": "Chapter 3 of Part 7;",
    "section-240-4-u": "section 154 so far as relating to a duty imposed on OFCOM under Schedule 11;",
    "section-240-4-w": "section 193, except subsection (2)(b) of that section;",
    "section-239-1": "Subject to the following provisions of this section, this Act extends to England and Wales, Scotland and Northern Ireland.",
    "section-239-6": "An amendment or repeal made by Schedule 14 has the same extent within the United Kingdom as the provision amended or repealed.",
    "section-102-1": "A notice given under section 100(1) or 101(1) is referred to in this Act as an information notice.",
    "section-191-1": "Part 1 of Schedule 14",
}
CHAPTERS = {
    "part/3/chapter/1": ("section/6",),
    "part/3/chapter/7": tuple(f"section/{n}" for n in range(55, 64)),
    "part/7/chapter/3": ("section/98", "section/99"),
}
# Inserting provisions and the anchor words of each insertion.
INSERTING = {
    (CPA_ACT, "section-100-2"): "insert—",
    (CPA_ACT, "section-100-3"): "After section 20 (duty about content reporting) insert",
    (CPA_ACT, "section-100-6"): "31A",
    (CPA_ACT, "section-104-5-b"): "for the words in brackets substitute",
    (CPA_ACT, "section-109-2"): "After section 217 insert",
    (CPA_ACT, "section-109-3"): "after paragraph (g) insert",
    (CPA_ACT, "section-248-2"): "After section 216 insert",
    (CPA_ACT, "section-247-3-b"): "H1",
    (CPA_ACT, "section-255-2-k"): "this Part except sections 246, 247 and 250.",
    (CPA_ACT, "section-255-3-c"): "sections 108 to 112;",
    (SCHOOLS, "section-70-2"): "After section 214 insert",
    (SCHOOLS, "section-78-1-b"): "Part 3;",
    (DUAA, "section-124-1"): "Online Safety Act 2023",
    (DUAA, "section-125-2"): "154A",
    (DUAA, "section-142-2-h"): "so far as it confers power to make regulations",
    (MEDIA_ACT, "schedule-7-paragraph-5-2-b"): "6A",
}
PARTS = {(CPA_ACT, "part/17"): ("section/248", "section/255"), (CPA_ACT, "part/5"): ("section/109",),
         (SCHOOLS, "part/3"): ("section/70",)}
COMMENCING = {
    CPA_ONE: {
        "regulation/2/1": "Subject to paragraph (2), the following provisions of the 2026 Act come into force on 29th June 2026",
        "regulation/2/1/j": "section 100 and 101",
        "regulation/2/1/z7": "section 247(3)(b)",
        "regulation/2/1/z9": "paragraph 24 of Schedule 13",
        "regulation/2/2": "Paragraph 26(3) of Schedule 21",
    },
    CPA_FOUR: {
        "regulation/2": "come into force on 6th November 2026",
        "regulation/2/b": "section 104(4) and (5);",
        "regulation/2/c": "section 106",
        "regulation/2/d": "section 107",
    },
    DUA_ONE: {
        "regulation/2": "so far as not already in force (see section 142(2)(h) of the Act), come into force on 20th August 2025",
        "regulation/2/s": "section 125 (information for research about online safety matters);",
    },
    DUA_TWO: {
        "regulation/2": "Section 124 of the Data (Use and Access) Act 2025 (retention of information by providers of internet services in connection with death of child) comes into force, so far as not already in force, on 30th September 2025.",
    },
    MEDIA_ONE: {
        "regulation/2/1": "come into force on 23rd August 2024",
        "regulation/2/1/z1": "Schedule 7 (tier 1 services: amendments of other legislation);",
    },
    PRIORITY: {
        "regulation/1/2": "21st day after the day on which they are made",
        "regulation/1/3": "England and Wales, Scotland and Northern Ireland",
        "regulation/2/2": "After paragraph 2 insert",
        "regulation/2/3": "For paragraph 28A substitute",
    },
}
# Feed entries for each insertion: affected label, affecting provision, expected stages.
FEED_INSERTS = {
    ("s. 10(3A)(3B)", CPA_ACT, "s. 100(2)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 10(5)(b) and word", CPA_ACT, "s. 101(2)(b)(ii)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 20A", CPA_ACT, "s. 100(3)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 21(2A)", CPA_ACT, "s. 100(4)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 27(3A)(3B)", CPA_ACT, "s. 100(5)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 31A", CPA_ACT, "s. 100(6)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 32(2A)", CPA_ACT, "s. 100(7)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 59(10A)", CPA_ACT, "s. 100(8)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 133(4)(ca)", CPA_ACT, "s. 100(9)(a)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 133(7A)(7B)", CPA_ACT, "s. 100(9)(b)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 138(3A)", CPA_ACT, "s. 100(10)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 101(H1)", CPA_ACT, "s. 247(3)(b)"): [("", "unspecified"), (CPA2, "whole")],
    ("s. 216A and cross-heading", CPA_ACT, "s. 248(2)"): [(CPA, "whole")],
    ("s. 225(1)(fa)", CPA_ACT, "s. 248(3)"): [(CPA, "whole")],
    ("s. 217A and cross-heading", CPA_ACT, "s. 109(2)"): [(CPA2, "whole")],
    ("s. 225(1)(ga)", CPA_ACT, "s. 109(3)"): [(CPA2, "whole")],
    ("s. 214A and cross-heading", SCHOOLS, "s. 70(2)"): [(CPA, "whole")],
    ("s. 225(1)(ea)", SCHOOLS, "s. 70(3)"): [(CPA, "whole")],
    ("s. 100(8A)", DUAA, "s. 124(2)(b)"): [("", "unspecified"), (DUA2, "whole")],
    ("s. 101(5A)", DUAA, "s. 124(3)(c)"): [("", "unspecified"), (DUA2, "whole")],
    ("s. 101(A1)-(G1)", DUAA, "s. 124(3)(a)"): [("2025-06-19", "qualified"), (DUA2, "remainder")],
    ("s. 102(3)(ca)", DUAA, "s. 124(4)(b)(iii)"): [("", "unspecified"), (DUA2, "whole")],
    ("s. 102(5A)-(5C)", DUAA, "s. 124(4)(d)"): [("", "unspecified"), (DUA2, "whole")],
    ("s. 102(9A)", DUAA, "s. 124(4)(e)"): [("", "unspecified"), (DUA2, "whole")],
    ("s. 109(6A)(6B)", DUAA, "s. 124(5)(b)"): [("", "unspecified"), (DUA2, "whole")],
    ("s. 110(6A)", DUAA, "s. 124(6)(a)"): [("", "unspecified"), (DUA2, "whole")],
    ("s. 225(10)(ca)", DUAA, "s. 124(9)"): [("", "unspecified"), (DUA2, "whole")],
    ("s. 154A", DUAA, "s. 125(2)"): [("2025-06-19", "qualified"), (DUA1, "remainder")],
    ("s. 225(8)(9)", DUAA, "s. 125(4)"): [("2025-06-19", "qualified"), (DUA1, "remainder")],
    ("s. 80(6A)", MEDIA_ACT, "Sch. 7 para. 5(2)(b)"): [("", "unspecified"), (MEDIA, "whole")],
    ("Sch. 7 para. 2A", PRIORITY, "reg. 2(2)"): [(PRIO, "whole")],
    ("Sch. 7 para. 28A", PRIORITY, "reg. 2(3)"): [(PRIO, "whole")],
    ("Sch. 7 para. 28A", PRIORITY_OLD, "reg. 2(2)"): [("2024-12-10", "whole")],
    ("Sch. 7 para. 28A(c)(d)", CPA_ACT, "Sch. 13 para. 24"): [("", "unspecified"), (CPA2, "whole")],
    ("Sch. 7 para. 29(a)(b)", CPA_ACT, "s. 104(5)(b)"): [("", "unspecified"), (NOV6, "whole")],
    ("Sch. 7 para. 29(c)", CPA_ACT, "s. 106(7)"): [("", "unspecified"), (NOV6, "whole")],
    ("Sch. 7 para. 29(d)", CPA_ACT, "s. 107(5)"): [("", "unspecified"), (NOV6, "whole")],
    ("s. 10(5)(a)", CPA_ACT, "s. 101(2)(b)(i)"): [("", "unspecified"), (CPA2, "whole")],
}
# Commencement entries in the Act's feed that agree with the readings above.
FEED_STARTS = {
    ("s. 6", ACT, "s. 240(4)(b)"): [(ASSENT, "whole")],
    ("s. 41(1)-(3)(5)-(10)", ACT, "s. 240(4)(c)"): [(ASSENT, "whole")],
    ("s. 53(1)(3)(4)", ACT, "s. 240(4)(g)"): [(ASSENT, "whole")],
    ("s. 193(1)(2)(a)(3)(4)", ACT, "s. 240(4)(w)"): [(ASSENT, "whole")],
    ("s. 154", ACT, "s. 240(4)(u)"): [(ASSENT, "qualified")],
    ("s. 154", SECOND, "reg. 2(z18)"): [(JAN, "remainder")],
    ("s. 102", SECOND, "reg. 2(z6)"): [(JAN, "qualified")],
    ("s. 102", SECOND, "reg. 3(b)"): [(APR, "whole")],
    ("s. 7(1)-(4)(5)(a)-(e)(g)-(i)(6)-(8)", SECOND, "reg. 2(a)"): [(JAN, "whole")],
    ("s. 20(1)-(6)(7)(a)", SECOND, "reg. 2(f)"): [(JAN, "whole")],
    ("s. 21(1)-(5)(6)(a)(b)(d)(e)(7)(8)(9)(a)", SECOND, "reg. 2(g)"): [(JAN, "whole")],
    ("s. 23(1)-(10)", SECOND, "reg. 2(i)"): [(JAN, "whole")],
    ("s. 23(11)", SECOND, "reg. 2(i)"): [(JAN, "qualified")],
    ("s. 23(11)", EIGHTH, "reg. 2(b)"): [(NOV26, "qualified")],
    ("s. 72(1)(10)(11)", SECOND, "reg. 2(u)"): [(JAN, "whole")],
    ("s. 100(6)(a)(iv)", SECOND, "reg. 2(z5)"): [(JAN, "qualified")],
    ("s. 104(13)(a)(xiii)", SECOND, "reg. 2(z8)"): [(JAN, "qualified")],
    ("s. 120(1)(2)(b)-(i)", SECOND, "reg. 2(z15)"): [(JAN, "whole")],
    ("s. 136(1)(2)(a)(3)-(11)", SECOND, "reg. 2(z17)"): [(JAN, "whole")],
    ("s. 138(1)(2)(a)(b)(3)(4)", SECOND, "reg. 2(z17)"): [(JAN, "whole")],
    ("s. 162(1)-(6)", SECOND, "reg. 2(z18)"): [(JAN, "whole")],
    ("s. 66(1)(2)", SEVENTH, "reg. 2(1)(a)"): [(APR26, "whole")],
    ("s. 66(7)-(10)", SEVENTH, "reg. 2(1)(b)(2)"): [(APR26, "qualified")],
    ("s. 69", SEVENTH, "reg. 2(1)(c)(2)"): [(APR26, "qualified")],
    ("s. 100(6)(a)(iii)", SEVENTH, "reg. 2(1)(d)(2)"): [(APR26, "qualified")],
    ("s. 104(13)(a)(xii)", SEVENTH, "reg. 2(1)(e)(2)"): [(APR26, "qualified")],
    ("s. 120(2)(a)", SEVENTH, "reg. 2(1)(f)(2)"): [(APR26, "qualified")],
    ("Sch. 8 para. 12", SEVENTH, "reg. 2(1)(j)"): [(APR26, "whole")],
    ("Sch. 8 para. 13", SECOND, "reg. 2(x)"): [(JAN, "qualified")],
    ("s. 34(10)", EIGHTH, "reg. 2(c)"): [(NOV26, "remainder")],
    **{(f"s. {n}", ACT, "s. 240(4)(h)"): [(ASSENT, "whole")] for n in range(55, 64)},
    **{(f"s. {n}", ACT, "s. 240(4)(q)"): [(ASSENT, "whole")] for n in (98, 99)},
    **{(f"Sch. {n} para. 1", ACT, "s. 240(4)(h)"): [(ASSENT, "whole")] for n in (5, 6, 7)},
    **{(f"s. {n}", SECOND, "reg. 2(j)"): [(JAN, "whole")] for n in range(24, 34)},
    **{(f"s. {n}", SECOND, "reg. 2(x)"): [(JAN, "whole")] for n in (77, 78)},
    **{(f"s. {n}", SECOND, "reg. 2(z17)"): [(JAN, "whole")] for n in range(130, 151) if n not in (136, 138)},
    **{(f"s. {n}", SECOND, "reg. 2(z18)"): [(JAN, "whole")] for n in (152, 153, 155, 156, 157, 158, 159, 161, 163, 164)},
}
# Entries for the revoked fifth order that remain in the Act's feed.
REVOKED_ENTRIES = {
    ("s. 66(1)(2)", FIFTH, "reg. 2(1)(a)"): [("2025-11-03", "whole")],
    ("Sch. 8 para. 12", FIFTH, "reg. 2(1)(h)(2)"): [("2025-11-03", "qualified")],
    **{(f"s. {n}", FIFTH, "reg. 2(1)(g)(2)"): [("2025-11-03", "qualified")] for n in range(199, 204)},
}
# Feed entries that the statute does not support. Reported, not relied on.
FEED_DEFECTS = {
    ("s. 64", ACT, "s. 240"): [(ASSENT, "whole")],
    ("s. 65", ACT, "s. 240"): [(ASSENT, "whole")],
    ("s. 81", ACT, "s. 240"): [(ASSENT, "whole")],
    ("s. 52(2)-(4)", ACT, "s. 240(4)(f)"): [(ASSENT, "whole")],
}


def stages(r):
    return [(z["day"], z["qualification"]) for z in r["stages"]]


def feed_index(feed):
    table = defaultdict(list)
    for r in feed:
        table[r["affected_label"], r["affecting_act"], r["affecting_label"]].append(stages(r))
    return table


def act_checks(s, original, current):
    require(read_assent(original) == {"day": ASSENT, "printed_dates": (ASSENT,)}, "Unexpected assent")
    control = {}
    for label, needle in ACT_CHECKS.items():
        # Section 102(1) was reworded in 2025; compare it on the day it was completed.
        other = reviewed_edition(s, ACT, APR) if label == "section-102-1" else current
        left, right = named(original.root, label), named(other.root, label)
        require(needle in text(left) and same_text(left, right), f"Recheck {label}")
        control[label] = text(left)
    index = provisions(original)
    for chapter, members in CHAPTERS.items():
        require(index.chapters[chapter] == members, f"Chapter membership {chapter}")
    for (owner, label), needle in INSERTING.items():
        doc = s.document(owner, "enacted")
        require(needle in passage(doc, label), f"Check inserting provision {owner} {label}")
    assents = {}
    for owner in (CPA_ACT, SCHOOLS, DUAA, MEDIA_ACT):
        assents[owner] = read_assent(s.document(owner, "enacted"))["day"]
    require(assents == {CPA_ACT: CPA, SCHOOLS: CPA, DUAA: "2025-06-19", MEDIA_ACT: "2024-05-24"}, "Assent dates")
    require((date.fromisoformat(CPA) + timedelta(days=61)).isoformat() == CPA2, "Two months after assent")
    for (owner, part), members in PARTS.items():
        require(set(members) <= set(provisions(s.document(owner, "enacted")).parts[part]), f"Part {owner} {part}")
    commencing = {}
    for si, checks in COMMENCING.items():
        doc, table = words(s, si)
        commencing[si] = {"made": made_day(doc), "clauses": require_words(table, checks, si)}
    require(made_day(s.document(PRIORITY, "made")) == "2025-12-18"
            and (date(2025, 12, 18) + timedelta(days=21)).isoformat() == PRIO, "Priority offences day")
    feed = changes(s, feed_for(s, ACT), ACT)
    starts = [r for r in feed if r["type"] == "coming into force"]
    later = [r for r in feed if r["type"] != "coming into force"]
    require(len(feed) == 1076 and len(starts) == 965, "Unexpected incoming effects")
    table = feed_index(feed)
    for checks in (FEED_INSERTS, FEED_STARTS, FEED_DEFECTS, REVOKED_ENTRIES):
        for key, expected in checks.items():
            require(expected in table[key], f"Feed entry {key}")
    return {
        "control_text": control,
        "chapters": {k: list(v) for k, v in CHAPTERS.items()},
        "assents": assents,
        "commencing": commencing,
        "commencement_entries": len(starts),
        "later_effects": len(later),
        "feed_inserts": len(FEED_INSERTS),
        "feed_starts": len(FEED_STARTS),
        "feed_defects": [list(k) + [v] for k, v in FEED_DEFECTS.items()],
        "revoked_order_entries": sum(r["affecting_act"] == FIFTH for r in starts),
    }


def resolve(row, reading):
    mode, day, basis = reading
    result = {k: row[k] for k in ("path", "territory", "act")}
    result.update(basis=basis, prior=row["start"], start=[mode, day])
    validate(result, (ACT,))
    return result


def same_address(before, idx, path):
    left, right = unique(before, path), unique(idx, path)
    require(right is not None, f"Missing historical provision {path}")
    if inserted(path.removeprefix(ACT + "/")):
        require(left is None, f"Inserted address in enacted text {path}")
        return "laterInsertion"
    require(left is not None, f"Missing original {path}")
    found = same_text(left, right)
    require(found, f"Different at start date {path}")
    return found


def inventory():
    rows, annual = prior_rows()
    s = OfficialSources(CACHE / "official", offline=True)
    original = s.document(ACT, "enacted")
    current = reviewed_edition(s, ACT, DAY)
    data = {
        "as_of": DAY,
        "act": ACT,
        "in_force_denominator": None,
        "baseline_open": len(rows),
        "baseline_kinds": dict(Counter(r["start"][0] for r in rows)),
        "dependencies": {str(p): digest(p) for p in FILES},
        "orders": orders(s, annual),
        **act_checks(s, original, current),
    }
    before = evidence(original, ACT)
    revised = evidence(current, ACT)
    require(len(before) == 5427 and len(revised) == 5680, "Check address universe")
    by_day = defaultdict(list)
    resolutions = []
    reserved = Counter()
    kinds = Counter()
    for row in rows:
        path, t = row["path"], row["territory"]
        reading, _ = classify(path)
        root = "/".join(path.split("/")[3:5])
        if reading is None or row["start"][0] != "noWholeAuthorityLocated":
            reserved[root] += 1
            kinds[row["start"][0]] += 1
            continue
        require(row["extent_reading"] == "insidePublishedExtent", "Missing territorial support")
        by_day[reading[1]].append((path, t))
        resolutions.append(resolve(row, reading))
    checks = Counter()
    scope = Counter()
    for day, items in sorted(by_day.items()):
        idx = evidence(reviewed_edition(s, ACT, day), ACT)
        for path in sorted({p for p, _ in items}):
            checks[same_address(before, idx, path)] += 1
        for path, t in items:
            variant = idx[path][0][1]
            require(read_in(variant, day, t) == "displayedWording", f"Unconfirmed scope {path} {t}")
            scope[t] += 1
    used = sha256(json.dumps(s.used, sort_keys=True).encode()).hexdigest()
    require(used == SOURCES_PIN, f"Official XML inputs changed {used}")
    counts = Counter(r["start"][0] for r in resolutions)
    require(sum(counts.values()) + sum(reserved.values()) == len(rows), "Reconcile all rows")
    data.update(
        sources=dict(sorted(s.used.items())),
        resolved=len(resolutions),
        counts=dict(counts),
        reserved=dict(sorted(reserved.items())),
        reserved_kinds=dict(kinds),
        historical_editions=dict(checks),
        dates={day: len(items) for day, items in sorted(by_day.items())},
        territories=dict(scope),
    )
    return resolutions, data


LEAN = """import UKLaw.Interpretation.ProvisionLifecycle

/-!
Online Safety Act 2023. Historical starts for the addresses that the
11 December 2026 territory profiles left open. A section or paragraph
address carries at most its first three lower components. Results are
historical and say nothing about present force.
-/
namespace UKLaw.Legislation.OnlineSafety2023

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

DATES
inductive Address
  | sec (n : Nat) (letter : String) (path : List String)
  | sch (n : Nat) (para : String) (path : List String)
deriving Repr, DecidableEq

inductive Clock
  | exact (day : PlainDate)
  | upper (day : PlainDate)
  | reserved
deriving Repr, DecidableEq

def under (p q : List String) : Bool := q.isPrefixOf p

/-- Words inserted by later enactments: CPA 2026 s.100, 109, 247(3)(b), 248,
    Sch. 13 para. 24, s.104(5)(b), 106(7), 107(5); CWSA 2026 s.70; DUAA 2025 s.124, 125;
    Media Act 2024 Sch. 7 para. 5; SI 2025/1352. -/
def insertion : Address → Option Clock
  | .sec n l p =>
    if l == "A" then
      some (if n == 20 || n == 31 || n == 217 then .exact crimeLater
        else if n == 214 || n == 216 then .exact crimeAssent
        else if n == 154 then .upper dataResearch else .reserved)
    else if (n == 10 && (under p ["3A"] || under p ["3B"] || under p ["5", "b"])) ||
        (n == 21 && under p ["2A"]) || (n == 27 && (under p ["3A"] || under p ["3B"])) ||
        (n == 32 && under p ["2A"]) || (n == 59 && under p ["10A"]) ||
        (n == 133 && (under p ["4", "ca"] || under p ["7A"] || under p ["7B"])) ||
        (n == 138 && under p ["3A"]) || (n == 101 && under p ["H1"]) ||
        (n == 225 && under p ["1", "ga"]) then some (.exact crimeLater)
    else if n == 225 && (under p ["1", "ea"] || under p ["1", "fa"]) then some (.exact crimeAssent)
    else if n == 10 && under p ["5", "a"] then some .reserved
    else if (n == 100 && under p ["8A"]) || (n == 109 && (under p ["6A"] || under p ["6B"])) ||
        (n == 110 && under p ["6A"]) || (n == 225 && under p ["10", "ca"]) ||
        (n == 101 && ["5A", "A1", "B1", "C1", "D1", "E1", "F1", "G1"].any (under p [·])) ||
        (n == 102 && ["5A", "5B", "5C", "9A"].any (under p [·])) || (n == 102 && under p ["3", "ca"])
      then some (.upper dataChildDeath)
    else if n == 225 && (under p ["8", "a"] || under p ["8", "b"]) then some (.upper dataResearch)
    else if n == 80 && under p ["6A"] then some (.exact mediaAct)
    else none
  | .sch n q p =>
    if n != 7 then none
    else if q == "2A" || (q == "28A" && (under p ["a"] || under p ["b"])) then some (.exact priorityOffences)
    else if q == "28A" && (under p ["c"] || under p ["d"]) then some (.exact crimeLater)
    else if q == "28A" then some .reserved
    else if q == "29" && ["a", "b", "c", "d"].any (under p [·]) then some (.exact crimeNovember)
    else none

/-- SI 2023/1420 reg.2 whole-section entries for the reviewed sections. -/
def januaryWhole (n : Nat) : Bool :=
  (24 ≤ n && n ≤ 33) || n == 77 || n == 78 || (130 ≤ n && n ≤ 150) ||
    [152, 153, 155, 156, 157, 158, 159, 161, 163, 164].contains n

def excepted (n : Nat) (p : List String) : Bool :=
  match n with
  | 7 => p == [] || p == ["5"] || p == ["5", "f"]
  | 20 => p == [] || p == ["7"] || p == ["7", "b"]
  | 21 => p == [] || p == ["6"] || p == ["6", "c"] || p == ["9"] || p == ["9", "b"]
  | 100 => p == [] || p == ["6"] || p == ["6", "a"] || ["ii", "iii", "iv"].any (p == ["6", "a", ·])
  | 104 => p == [] || p == ["13"] || p == ["13", "a"] || ["xi", "xii", "xiii"].any (p == ["13", "a", ·])
  | 120 => p == [] || p == ["2"] || p == ["2", "a"]
  | _ => false

def sectionClock (n : Nat) (p : List String) : Clock :=
  let first := p.head?.getD ""
  if n == 6 || (55 ≤ n && n ≤ 63) || n == 98 || n == 99 then .exact assent
  else if n == 41 || n == 52 || n == 53 then
    if p == [] then .upper january
    else if (n == 41 && first == "4") || (n == 52 && (first == "1" || first == "2")) ||
        (n == 53 && first == "2") then .exact january
    else .exact assent
  else if n == 193 then if p == [] || p == ["2"] || p == ["2", "b"] then .reserved else .exact assent
  else if n == 154 then .upper january
  else if n == 114 then
    if p == [] then .upper january else if first == "2" || first == "7" then .exact firstOrder else .exact january
  else if n == 80 then if p == [] then .upper january else if first == "4" then .exact assent else .exact january
  else if n == 100 && (under p ["6", "a", "v"]) then .exact november
  else if n == 100 && (under p ["6", "a", "vii"]) then .exact pornography
  else if n == 104 && (under p ["13", "a", "xiv"]) then .exact november
  else if n == 104 && (under p ["13", "a", "xvi"]) then .exact pornography
  else if [7, 20, 21, 100, 104, 120].contains n then if excepted n p then .reserved else .exact january
  else if n == 23 then if p == [] || first == "11" then .reserved else .exact january
  else if n == 10 then .exact january
  else if n == 66 then if first == "1" || first == "2" then .exact csea else .reserved
  else if n == 72 then if ["1", "10", "11"].contains first then .exact january else .reserved
  else if n == 102 then .upper april
  else if n == 136 && (p == [] || p == ["2"]) then .upper pornography
  else if n == 136 && under p ["2", "b"] then .exact pornography
  else if n == 138 && (p == [] || p == ["2"]) then .upper pornography
  else if n == 138 && (under p ["2", "c"] || under p ["2", "d"]) then .exact pornography
  else if n == 162 then if p == [] || ["7", "8", "9", "10"].contains first then .reserved else .exact january
  else if januaryWhole n then .exact january
  else .reserved

def scheduleClock (n : Nat) (q : String) : Clock :=
  if [5, 6, 7].contains n then .exact assent
  else if n == 8 then
    if ["", "11", "13", "29"].contains q then .reserved
    else if q == "12" then .exact csea
    else if q == "14" || q == "30" then .exact november
    else .exact january
  else .reserved

def timing (a : Address) : Clock :=
  match insertion a with
  | some c => c
  | none =>
    match a with
    | .sec n l p => if l == "" then sectionClock n p else .reserved
    | .sch n q _ => scheduleClock n q

/-- Section 239(1). No reviewed address falls within section 239(2) to (6). -/
def result (day : PlainDate) (a : Address) : StartReading :=
  match timing a with
  | .exact d => readStart day .insidePublishedExtent [d] []
  | .upper d => readStart day .insidePublishedExtent [] [d]
  | .reserved => .noWholeAuthorityLocated

end UKLaw.Legislation.OnlineSafety2023

open UKLaw.Legislation.OnlineSafety2023
private def snapshot : Std.Time.PlainDate := SNAPSHOT

"""


def proof(data, rows, open_terms):
    dates = "".join(f"def {name} : PlainDate := {day_term(day)}\n" for day, name in NAMES.items())
    statements = {}
    for row in rows:
        reading, addr = classify(row["path"])
        require(list(reading[:2]) == row["start"], "Different proposed day")
        expected = f".{reading[0]} {NAMES[reading[1]]}"
        statement = f"example : result snapshot ({addr}) = {expected} := by decide +kernel"
        require(statements.setdefault(addr, statement) == statement, "Contradictory projection")
    data["proved_classes"] = len(statements)
    require(not open_terms & statements.keys(), "An address class mixes open and dated pairs")
    reserved = sorted(f"example : result snapshot ({a}) = .noWholeAuthorityLocated := by decide +kernel"
                      for a in open_terms - statements.keys())
    data["open_classes"] = len(reserved)
    header = LEAN.replace("DATES", dates).replace("SNAPSHOT", day_term(DAY))
    total = f"example : {data['resolved']} + {sum(data['reserved'].values())} = {data['baseline_open']} := by decide +kernel\n"
    return header + total + "\n".join(sorted(statements.values()) + reserved) + "\n"


def report(d):
    dates = "\n".join(f"| {day} | {number:,} |" for day, number in d["dates"].items())
    held = ", ".join(f"{k.replace('section/', 's. ').replace('schedule/', 'Sch. ')} ({v})"
                     for k, v in sorted(d["reserved"].items(), key=lambda x: -x[1]))
    return f"""# Online Safety Act 2023

The [Act as passed](https://www.legislation.gov.uk/ukpga/2023/50/enacted) and the [11 December 2026 edition](https://www.legislation.gov.uk/ukpga/2023/50/2026-12-11) give the address universe. The 2023 ledger and the [territory decisions](../../territory-decisions/REPORT.md) agree on {d["baseline_open"]:,} unresolved address and territory pairs ({d["baseline_kinds"].get("noWholeAuthorityLocated", 0):,} without a whole authority and {d["baseline_kinds"].get("extentUnresolved", 0)} with unresolved extent). This review establishes {d["counts"].get(EXACT, 0):,} whole commencement dates and {d["counts"].get(BOUND, 0):,} upper bounds. It adds no exclusions and leaves {sum(d["reserved"].values()):,} pairs open. All {d["resolved"]:,} newly dated pairs keep the annual flag for reported later effects. These are historical starts only. Present force, savings and the number of provisions in force remain separate questions.

| Date or upper bound | Pairs |
| --- | ---: |
{dates}

## Appointments relied on

* [Section 240(4)](https://www.legislation.gov.uk/ukpga/2023/50/section/240/enacted) brought Chapter 1 of Part 3 (section 6), Chapter 7 of Part 3 (sections 55 to 63) with Schedules 5 to 7, and Chapter 3 of Part 7 (sections 98 and 99) into force at assent on 26 October 2023. The annual reader had not expanded these chapter references. Sections 41 and 53 started at assent except subsections 41(4) and 53(2). Section 52(3) to (5) and 80(4) also started at assent. Section 193 started except subsection (2)(b), which has no appointment. Section 154 started at assent only for Schedule 11 duties and in full on 10 January 2024.
* [SI 2023/1242](https://www.legislation.gov.uk/uksi/2023/1242/regulation/2/made) appointed section 114(2) and (7) on 22 November 2023.
* [SI 2023/1420](https://www.legislation.gov.uk/uksi/2023/1420/regulation/2/made) appointed most of Parts 3, 4 and 7 on 10 January 2024 and section 101 with the rest of section 102 on [1 April 2024](https://www.legislation.gov.uk/uksi/2023/1420/regulation/3/made). Its exceptions were section 7(5)(f), 20(7)(b), 21(6)(c) and (9)(b), parts of 23(11) and 34(10), 100(6)(a)(ii) to (v) and (vii), 104(13)(a)(xi) to (xiv) and (xvi), 120(2)(a), 136(2)(b), 138(2)(c) and (d), 162(7) to (10), and Schedule 8 paragraphs 11 to 14, 29 and 30. Section 160 is absent from its list. Section 102 applied at first only to notices under section 100. Section 102(1) defines an information notice as one under section 100(1) or 101(1), so the April appointment completes it.
* [SI 2024/1333](https://www.legislation.gov.uk/uksi/2024/1333/regulation/2/made) appointed section 136(2)(b) and 138(2)(c) and (d) on 17 January 2025. This review bounds sections 136 and 138 by that date. Section 81 began then, as the [2017 review](../../primary-2017/REPORT.md) records.
* [SI 2025/371](https://www.legislation.gov.uk/uksi/2025/371/made) would have appointed 3 November 2025. [SI 2025/1064](https://www.legislation.gov.uk/uksi/2025/1064/made) revoked it on 9 October 2025, before that date, so it contributes nothing. [SI 2026/262](https://www.legislation.gov.uk/uksi/2026/262/regulation/2/made) appointed section 66(1) and (2) and Schedule 8 paragraph 12 for all purposes on 7 April 2026. Its other entries apply only so far as they relate to user-to-user services. Section 66(3) to (10), section 69, the parts of sections 199 to 205 relating to section 69, section 100(6)(a)(iii), 104(13)(a)(xii) and 120(2)(a) therefore stay open.
* [SI 2026/1201](https://www.legislation.gov.uk/uksi/2026/1201/regulation/2/made) appointed section 75, 100(6)(a)(v), 104(13)(a)(xiv) and Schedule 8 paragraphs 14 and 30 on 11 November 2026. Part 10 commenced on 31 January 2024 under [SI 2024/31](https://www.legislation.gov.uk/uksi/2024/31/regulation/2/made), as the Part 10 model records.

## Later insertions

Each insertion takes the start of the inserting provision, never the start of its parent.

* The [Crime and Policing Act 2026](https://www.legislation.gov.uk/ukpga/2026/20/enacted) section 100 inserted sections 20A and 31A and subsections in sections 10, 21, 27, 32, 59, 133 and 138. [SI 2026/689](https://www.legislation.gov.uk/uksi/2026/689/regulation/2/made) appointed it, with section 247(3)(b) (section 101(H1)) and Schedule 13 paragraph 24 (Schedule 7 paragraph 28A(c) and (d)), on 29 June 2026. Section 248 inserted section 216A at assent on 29 April 2026 under section 255(2)(k). Section 109 inserted section 217A two months after assent under section 255(3)(c). Section 104(5)(b) replaced the bracketed words of Schedule 7 paragraph 29 with limbs (a) and (b), and sections 106(7) and 107(5) added limbs (c) and (d), on 6 November 2026 under [SI 2026/1090](https://www.legislation.gov.uk/uksi/2026/1090/regulation/2/made).
* The [Children's Wellbeing and Schools Act 2026](https://www.legislation.gov.uk/ukpga/2026/21/section/78/enacted) section 70, in Part 3, inserted section 214A at assent on 29 April 2026.
* The [Data (Use and Access) Act 2025](https://www.legislation.gov.uk/ukpga/2025/18/section/142/enacted) section 142(2)(h) brought regulation-making limbs into force at assent. [SI 2025/904](https://www.legislation.gov.uk/uksi/2025/904/regulation/2/made) completed section 125 (section 154A and the substituted section 225(8) and (9)) on 20 August 2025, and [SI 2025/982](https://www.legislation.gov.uk/uksi/2025/982/regulation/2/made) completed section 124 on 30 September 2025. Both say "so far as not already in force", so these are upper bounds.
* The [Media Act 2024](https://www.legislation.gov.uk/ukpga/2024/15/schedule/7/paragraph/5/enacted) inserted section 80(6A) on 23 August 2024 under [SI 2024/858](https://www.legislation.gov.uk/uksi/2024/858/regulation/2/made).
* [SI 2025/1352](https://www.legislation.gov.uk/uksi/2025/1352/made) inserted Schedule 7 paragraph 2A and substituted paragraph 28A with limbs (a) and (b) on 8 January 2026, the 21st day after making. Paragraph 28A itself was first inserted by SI 2024/1188 and is left open. The renumbered section 10(5)(a) is also left open.

## Open pairs

{held}.

Schedules 1 and 2 are not named in section 240(4) or in any order. The effects feed lists them as prospective. Section 18, 64, 71 and 160 and the excepted limbs listed above have no appointment. Schedule 14 commenced with Part 10, but section 239(6) gives each amendment the extent of the provision amended. The published extent does not show that rule, so the review leaves Schedule 14 open. The 16 pairs with unresolved extent (Schedule 1 paragraph 36(a) and (b) and Schedule 16 paragraph 2(a) and (b)) are unchanged.

## Discrepancies in official materials

* The Act's effects feed records sections 64, 65 and 81 as coming into force at assent under "s. 240". [Section 240(4)](https://www.legislation.gov.uk/ukpga/2023/50/section/240/enacted) does not list them. SI 2023/1420 appointed section 65 for 10 January 2024 and SI 2024/1333 appointed section 81 for 17 January 2025. No instrument appoints section 64. The review does not rely on these entries.
* The feed labels the assent entry under section 240(4)(f) as "s. 52(2)-(4)". The enacted paragraph reads "section 52(3), (4) and (5)".

The reader checks {len(d["orders"])} orders, {d["commencement_entries"]:,} commencement entries in the Act's feed, {d["feed_starts"]} commencement entries that agree with the readings, and {d["feed_inserts"]} insertion entries. Python compares each address in the edition for its start or bound date with the enacted text, or confirms that an inserted address is absent from the enacted text. It also checks the displayed territorial extent. Lean checks {d["proved_classes"]:,} address classes against an independent statement of the appointments and {d["open_classes"]:,} classes that stay open. The cached source set comprises {len(d["sources"])} XML captures listed in `coverage.json`.

```sh
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -m audit.online_safety_2023 --expect {OUTPUT} --output .audit-cache/online-safety-2023/replay
```
"""


def run(output=OUTPUT, expected=None):
    rows, data = inventory()
    open_terms = set()
    resolved = {(r["path"], r["territory"]) for r in rows}
    baseline, _ = prior_rows()
    for row in baseline:
        if (row["path"], row["territory"]) not in resolved:
            open_terms.add(classify(row["path"])[1])
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        path = Path(temp)
        with json_lines(path / "resolutions.jsonl.gz") as emit:
            for row in rows:
                emit(row)
        checked = path / "Checked.lean"
        checked.write_text(proof(data, rows, open_terms), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", str(checked)], check=True)
        (path / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["outputs"] = {file.name: digest(file) for file in sorted(path.iterdir())}
        json_file(path / "coverage.json", data)
        if expected is not None:
            for file in path.iterdir():
                require(digest(expected / file.name) == digest(file), f"Different {file.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(parents=True, exist_ok=True)
            for file in path.iterdir():
                file.replace(output / file.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
