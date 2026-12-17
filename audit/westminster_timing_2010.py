"""Verify direct commencement scopes and reservations for 33 Westminster Acts of 2010."""

import argparse
import json
import re
import subprocess
from collections import Counter
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import (
    AS_OF,
    Rule,
    expected_day,
    lean_outcome,
    lean_timing,
    read_assent,
)
from .provision_assessment import pinned, publication
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, xml_url

ROOT = Path("results/2026-12-11/primary-2010")
OUTPUT = ROOT / "westminster-timing"
ORIGINALS = ROOT / "originals/sources.json"
TIMING = ROOT / "primary-timing/coverage.json"
CAPTURE = "2283a9b820c253a86af36578414482ac4ab7941fc5853711ee82e32497b2d4a2"
MODEL = Path("UKLaw/Legislation/WestminsterTiming2010.lean")
INTERPRETATION = "ukpga/1978/30/section/4"
DEFAULT, ON, INSTANT, NEXT, ONE, TWO, YEAR, ORDER, MIX = (
    "statutoryDefault", "assent", "instant", "nextDay", "oneMonth", "twoMonths", "twelveMonths", "byOrder", "mixed")
DIRECT = (DEFAULT, ON, NEXT, ONE, TWO, YEAR)
EXCLUDED = {4, 5, 8, 12, 13, 30, 31, 33}
CHAPTERS = [i for i in range(1, 42) if i not in EXCLUDED]
ACTS = [f"ukpga/2010/{n}" for n in CHAPTERS]
FILES = (ORIGINALS, MODEL, *map(Path, (
    "audit/westminster_timing_2010.py", "audit/local_act_prints.py", "audit/primary_cohort.py", "audit/primary_commencement.py",
    "audit/provision_commencement.py", "audit/provision_assessment.py", "audit/commencement_catalogue.py",
    "audit/primary_cohort_sources.py", "audit/remote_gambling_2014.py",
    "audit/recovered_appointments.py", "audit/sources.py", "audit/bulk_inputs.py", "audit/bulk.py",
    "audit/provision_versions.py", "UKLaw/Interpretation/PrimaryCommencement.lean",
    "UKLaw/Interpretation/Periods.lean", "UKLaw/Interpretation/Commencement.lean", "UKLaw/Core.lean",
)))


def stamp(row):
    # Proof positions can move when unrelated Acts are rechecked.
    readings = [{k: v for k, v in r.items() if k not in ("proof_file", "check_number")} for r in row["readings"]]
    record = dict(row, readings=readings)
    return sha256(json.dumps(record, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode()).hexdigest()


# Enacted section count, schedule count and the timing record hash per chapter.
PINS = {
    1: (2, 1, "f41bbc503b5068a573c57e4669168a57ff10663958408aab8821c1489fd9489d"),
    2: (3, 0, "19fcb167494b6ca3628dd93ca9561ec74b71492a98ba61b407a50922a9adc831"),
    3: (6, 0, "2321407d0a0c6223d5c9f8b7656f715dfa7dc4ba1dc45c0dd10d7efcc58b0207"),
    6: (6, 0, "2b49b82688c9151e0abc1cb9988d084b364fa17df1b5d08b8c3ae44f3ab613d9"),
    7: (8, 0, "00485667531c81e80861ca6bf6b530967177d2d7078029e2268c48ae0cfbdd2a"),
    9: (32, 2, "60181098b98dc15d0e09b3aca7620d626dfb8315198bd82a8e8ac7dc1b878d7b"),
    10: (21, 4, "09f28e5b210b2b884e5694ff77add2335c098b2c7d05365b7641fc52817d180d"),
    11: (34, 3, "9202a7a590a8c96b8579ad2ba17489d47b1ccae371a0410d9339da9316c94e79"),
    14: (2, 0, "77eb34a0be8b6baffacd0ca90a5642964bc012b95fc51dcbfd941d5f6e12dfb2"),
    15: (218, 28, "b84f2c19737f6dc26f9dccaa6c9f8800676ecfa2ac199252a75a1f8587b57697"),
    16: (3, 0, "fecbdb72cd7b74b497b17f0971a834cc7b89c75b18a03187335a98c5c3c91533"),
    17: (60, 2, "809a32c9b6cd92610704758981fc78cd62b266775924f672420b376d6c48a114"),
    18: (2, 0, "72968d60ad227cb5ad4dbf77089db28a4e1cb3a11a3aeade87d76e6bde9ac1d8"),
    19: (4, 0, "2fbbeb868fc1f6b633db75d04f63a062aa8180abf2d895d4147d49f1c8e0dc86"),
    20: (14, 1, "576049aad592ad74bba1d63c33bf5fa68b189f1c9067f7131ef53783e63a2f36"),
    21: (3, 0, "7c04b2f174b6b33ee3d490bb47a116fdb3bdb4f479378b9c89e5173690339d94"),
    22: (10, 0, "8ddb793d619600dcb67f3d9c63191f4fe18c235b54aaec605eac43c34de20597"),
    23: (20, 2, "7611be9cd8333aad14e4da3adca42bc275b14e9fdb3885ef7f32cb5a187dc186"),
    24: (48, 2, "57450837dfd57d424bd44cfa0d57226aa19576e575dac7f3f05d15d920d001a6"),
    25: (52, 7, "5f30eb05e4cbd8a1d4cdcc3b601d1740c5d361568e6c5caa9951c6313c9828ea"),
    26: (30, 4, "10025e26748834304ce98ba484a1729f58647c9661c64c9427b7fa9a1f885491"),
    27: (39, 1, "cae3a4e3ab1c2e56f768deda7fec083dd0bd9cd1e10c69d9b4e39af11bd7d635"),
    28: (27, 2, "026f3dabdda5573e8b634c59432dcafbbdbd56a2e2c45067ba0647738c48666f"),
    29: (49, 5, "7ebe05b737ef355e28bd90b50d2c563924ecd2513343159519070fda41a58d58"),
    32: (20, 2, "7f48c7b4817f65e7c8c4dddb993c354371948c56c27813ab9b3c007dd950d2d7"),
    34: (2, 0, "0d6835fb661074db3f8d27685b0811ef8f000d6214026613e536364f4bff350d"),
    35: (2, 0, "8e165a8024661a4c96f2b454a3e168e921bbc0b7e33b579481bb96806b22b823"),
    36: (4, 0, "6d34bf4362061e6fc2e2e85d0911573325c1f4510aa9eb782dd5cdf7c17783a3"),
    37: (4, 0, "5e4b2228092be2fbf0cc0ceac1d03f6bb8a5bc975b07e772a8685f868b30f5c4"),
    38: (56, 2, "e4aeb6c78e6ef764408076314b51818b53e326db5de0d29609c1f272d102c886"),
    39: (4, 0, "09896929d01d9af2dddd079b28d5a09637abdec42a24c550176d485232504e52"),
    40: (14, 1, "5bdbfbba99534f85d483de322927870ae05a5953d904ccdf8b4de9632e3adbb4"),
    41: (3, 0, "1db2444359697266e1f10c5e0c87253ad0acc13d5b57b5bdc3e6ceeb661182f2"),
}

# These parents have different rules among their numbered children.
SUBSECTIONS = {15: {186: 2}, 23: {17: 10, 19: 7}, 24: {16: 3, 28: 11, 40: 7, 41: 2},
               28: {2: 8, 3: 5, 24: 5}}
PARAGRAPHS = {24: {1: 12}, 26: {3: 14}, 27: {1: 16}, 28: {1: 2, 2: 48}, 38: {1: 11}}
SUBPARAS = {(24, 1, 10): 4, (28, 2, 16): 3, (28, 2, 24): 3, (28, 2, 33): 4}
PARTS = {9: {2: (19, 25)}, 15: {15: (198, 201), 16: (202, 218)}, 25: {7: (47, 52)},
         26: {2: (11, 21)}, 27: {4: (30, 39)}, 29: {1: (1, 31), 2: (32, 46)},
         38: {1: (1, 47), 2: (48, 52), 3: (53, 56)}}
LIMITS = {
    1: "Section 1 re-enacts earlier provisions. Only addresses of the 2010 Act are counted.",
    2: "Section 3(2) specifies the passing instant. The day is known. A midnight start is withheld. "
       "Section 1(1) specifies a separate period of effect.",
    7: "Section 8 is excepted. Section 8(2) allows different days for different purposes.",
    10: "Section 21(2) names the whole Act. No independent default for the commencement section.",
    14: "The annual observance under s 1 requires an order. This does not postpone the Act itself.",
    15: "Section 186(2) has a conditional repeal. Schedule 20 requires commencement evidence. "
        "Schedules 24 and 28 have links to ss 203 and 214 but no express date in s 216(1). "
        "The Part 16 reading is confined here to its body sections.",
    17: "Section 33 allows pilots for ss 24–32 independent of s 59. In Scotland ss 42–43 require "
        "Scottish Ministers to consult the Secretary of State. Section 59(4) allows area and purpose limits.",
    18: "Section 2(3) names the whole Act. Section 2(4) requires a laid and approved draft in both Houses.",
    19: "Section 4 alone is excepted. Orders can distinguish purposes and make transitions or savings.",
    22: "The separate duration and order provisions of s 9 do not set a different commencement.",
    23: "Subsections 19(5)–(7) are excluded from the assent start. Preserve consultation under s 19(4).",
    24: "Section 28(8) reserves the teletext amendments. Subsections (8)–(11) govern orders. "
        "Section 41(2) follows parts of Schedule 1. Section 45 and the Schedule 2 repeal table are split.",
    25: "The time limit for the notice under s 42 is separate from the commencement of ss 41–42.",
    26: "The Lord Chancellor and Secretary of State have different remits for s 25 and Schedule 4. "
        "Section 19(2)–(6) and s 20 condition commencement of Schedule 1. Related repeals also engage s 19.",
    27: "Section 35 and Schedule paragraphs 1 and 5 are reserved so far as relating to paragraphs 7 and 8. "
        "Section 24(3) separately protects earlier contraventions and failures.",
    28: "Section 2(6) and Schedule 1 paragraph 1 split by inserted Schedule 1A paragraphs. "
        "Section 24(1)–(2) follows the relevant entries in Schedule 2.",
    29: "Section 49(3) divides appointments by subject, relation and jurisdiction. Sections 48–49 "
        "have a limited Scottish application. Schedule 4 paragraph 43 and Schedule 5 are express. "
        "The unspecific links of Schedules 1–4 to Parts 1 and 2 are reserved. Section 49(4) permits staging.",
    32: "Schedules and sections 1–14 require appointment. Land transfer scheme dates are separate.",
    36: "Section 4(4)–(6) limits extent independently of the two start dates.",
    37: "Section 4(4) gives a conditional expiry only. Preserve ss 4(5)–(7) on repeal, extensions, revival and savings.",
    38: "Section 51 and related portions of s 52 and both schedules depend on the Treasury. "
        "The Schedule 2 repeal table and s 52 are mixed.",
}


def sections(*numbers):
    return [f"section/{n}" for n in numbers]


def paragraphs(schedule, *numbers):
    root = f"schedule/{schedule}" if schedule else "schedule"
    return [f"{root}/paragraph/{n}" for n in numbers]


def split_units(n, roots):
    units = set(roots)
    for s, length in SUBSECTIONS.get(n, {}).items():
        units.remove(f"section/{s}")
        units.update(sections(*(f"{s}/{i}" for i in range(1, length + 1))))
    for s, length in PARAGRAPHS.get(n, {}).items():
        key = None if n == 27 else s
        units.remove(f"schedule/{key}" if key else "schedule")
        for p in range(1, length + 1):
            count = SUBPARAS.get((n, s, p))
            units.update(paragraphs(key, *(f"{p}/{i}" for i in range(1, count+1))) if count else paragraphs(key, p))
    if n == 29:
        units.remove("schedule/4")
        units.update(paragraphs(4, 43))
    return units


def allocated(n, roots):
    """Expand selected and residual scopes. Multiple clauses can jointly describe an order route."""
    units = split_units(n, roots)
    selected, rest = {}, None
    if n in (1, 2, 6, 10, 11, 18, 20, 21, 22, 35, 41):
        rest = {1: "2/2", 2: "3/2", 6: "6/2", 10: "21/2", 11: "34/1", 18: "2/3", 20: "14/2", 21: "3/2",
                22: "10/1", 35: "2/2", 41: "3/2"}[n]
    elif n in (3, 14, 34, 39):
        rest = DEFAULT
    elif n in (7, 19):
        selected[DEFAULT], rest = (sections(8), "8/2") if n == 7 else (sections(4), "4/1")
    elif n == 9:
        selected["31/2"], rest = sections(*range(19, 27)), "31/1"
    elif n == 15:
        selected["216/1"] = sections("186/2", 203, 204, 205, *range(207, 211), *range(212, 219))
        selected["216/2"], rest = sections(*range(198, 202)), "216/3"
        selected[MIX] = ["schedule/24", "schedule/28"]
    elif n == 16:
        selected["3/2"], rest = sections(3), "3/3"
    elif n == 17:
        selected["59/2"] = sections(33, *range(47, 55), *range(57, 61))
        selected["59/1+59/3"], rest = sections(42, 43), "59/1"
    elif n == 23:
        selected["19/2"], rest = sections(16, *(f"17/{i}" for i in range(4, 11)), 18,
                                           *(f"19/{i}" for i in range(1, 5)), 20), "19/1"
    elif n == 24:
        selected["28/8"] = sections(*(f"28/{i}" for i in range(1, 8)))
        selected["47/2"] = sections(5, 6, 7, 15, "16/1", 30, 31, 32, 46, 47, 48)
        selected["47/3"] = sections(19, 20, 21, 29, "40/2", "40/3", "40/5", "40/6", "41/1", 43) + paragraphs(
            1, 2, 3, 4, 6, 7, 8, 9, "10/2")
        selected[MIX], rest = sections("41/2", 45) + ["schedule/2"], "47/1"
    elif n == 25:
        selected["52/3"], rest = sections(41, 42, *range(47, 53)), "52/2"
    elif n == 26:
        selected["29/1"], selected["29/2"], selected["29/3"] = sections(24, *range(26, 31)), sections(23), sections(9)
        selected["29/4"] = sections(*range(11, 22)) + ["schedule/1", "schedule/2"] + paragraphs(3, *range(3, 15))
        selected["29/4+29/5"], rest = ["section/25", "schedule/4"], "29/5"
    elif n == 27:
        selected["38/1"] = sections(*range(30, 35), *range(36, 40))
        selected["38/2"] = sections(*range(18, 24)) + paragraphs(None, 7, 8)
        selected[MIX], rest = sections(35) + paragraphs(None, 1, 5), "38/3"
    elif n == 28:
        selected["26/1"] = (sections(1, "2/1", "2/5", "2/7", "2/8", "3/1", "3/4", 4, 5, 16, *range(19, 24),
                                      "24/3", "24/4", "24/5", 25, 26, 27) + paragraphs(1, 2)
                            + paragraphs(2, *range(1, 7), 11, 13, "16/1", "16/2", 22, "24/1", "24/2", 25, 27, 28,
                                         30, 31, 32, "33/1", "33/3", 34, 35, *range(37, 46), 48))
        selected["26/2"] = sections("3/2", "3/3", "3/5", *range(6, 13), 18) + paragraphs(
            2, 7, 8, 9, 10, 12, 14, 15, "16/3", 17, 18, 19, 20, 26, 29, "33/4", 46, 47)
        selected[MIX], rest = sections("2/6", "24/1", "24/2") + paragraphs(1, 1), "26/3"
    elif n == 29:
        selected["49/3/a"] = sections(28, 29, 34, 41, 46) + ["schedule/5"] + paragraphs(4, 43)
        selected["49/3/a+49/3/b+49/3/c"] = sections(22)
        selected["49/3/b+49/3/c"] = sections(*range(23, 27))
        selected["49/3/d+49/3/e"] = sections(35, 36, *range(42, 46))
        selected["49/3/f+49/3/g"], rest = sections(37), "49/3/h+49/3/i"
        selected["49/3/j"], selected["49/3/k"] = sections(47), sections(48, 49)
        selected[MIX] = ["schedule/1", "schedule/2", "schedule/3"]
    elif n == 32:
        selected["19/1"], rest = sections(*range(15, 21)), "19/2"
    elif n in (36, 37):
        clause, rest = ("4/2", "4/3") if n == 36 else ("4/3", "4/2")
        selected[clause] = sections(2)
    elif n == 38:
        selected["55/2"], rest = sections(51) + paragraphs(1, 11), "55/1"
        selected["55/4"] = sections(*range(53, 57))
        selected[MIX] = sections(52) + ["schedule/2"]
    elif n == 40:
        selected["14/1"], rest = sections(2, 3, 14), "14/2"
    require(rest is not None, f"Missing rule for c {n}")
    assigned = {}
    for clause, subset in selected.items():
        for path in subset:
            require(path in units and path not in assigned, f"Conflicting or missing scope {n} {path}")
            assigned[path] = clause
    return {path: assigned.get(path, rest) for path in sorted(units)}


def subject(n, path):
    branch, number, *tail = path.split("/") if "/" in path else [path, "0"]
    if branch == "section":
        i = int(number)
        return ("body", i, int(tail[0]) if i in SUBSECTIONS.get(n, {}) and tail else 0)
    require(branch == "schedule", f"Non-provision address {path}")
    if number in ("paragraph", "0"):
        number, tail = "1", [number, *tail] if tail else []
    i = int(number)
    p = int(tail[1]) if tail and (i in PARAGRAPHS.get(n, {}) or (n, i) == (29, 4)) else 0
    return ("schedule", i, p, int(tail[2]) if (n, i, p) in SUBPARAS and len(tail) > 2 else 0)


def classify(path, assignments):
    pieces = path.split("/")
    hits = [assignments[k] for i in range(1, len(pieces)+1) if (k := "/".join(pieces[:i])) in assignments]
    require(len(hits) <= 1, f"Competing authorities at {path}")
    return hits[0] if hits else MIX


def source_checks(n, doc, words, row):
    require(all(words.get(k) == v for k, v in row["authority_text"].items()), f"Unmatched enacted text at c {n}")
    terms = dict(row["authority_text"])
    if n in PARTS:
        parts = provisions(doc).parts
        for part, (first, last) in PARTS[n].items():
            require(parts[f"part/{part}"] == tuple(sections(*range(first, last+1))), f"Wrong Part in c {n}")
    if n in (3, 14, 34, 39):
        require(row["default_scope"] == ["whole"] and row["default_source"][0] == INTERPRETATION + "/b"
                and not terms and not any(re.search(r"commencement|into force|Royal Assent", w, re.IGNORECASE)
                                          for w in words.values()), "Review whole Act default")
    if n in (1, 2, 6, 10, 11, 18, 20, 21, 22, 35, 41):
        require(len(row["readings"]) == 1 and terms[row["readings"][0]["clause"]].startswith("This Act "),
                f"Wrong whole Act reading at c {n}")
    cues = {
        2: {"3/2": "immediately it is passed", "1/1": "ending with 31 December 2010"},
        7: {"8/2": "apart from this section"},
        9: {"31/1": "except Part 2 and section 26", "31/2": "Part 2 and section 26"},
        15: {"216/1/a": "section 186(2)", "216/1/b": "this Part (except sections 202",
             "216/2": "Part 15", "216/3": "other provisions", "186/2": "repealed at the end of 2010 if",
             "203/10": "Schedule 24", "214": "Schedule 28"},
        16: {"3/2": "This section", "3/3": "Sections 1 and 2"},
        17: {"59/2/a": "section 33", "59/2/b": "sections 47 to 54", "59/2/c": "sections 57 to 60",
             "59/3": "Scottish Ministers may by order appoint after consulting the Secretary of State",
             "33/1": "sections 24 to 32 to come into force for a period of time", "33/2": "different areas",
             "33/3": "More than one order", "33/4": "does not affect the provision"},
        18: {"2/4": "approved by a resolution of, each House of Parliament"},
        19: {"4/1": "except this section"},
        23: {"19/2": "17(4) to (10) and 18, this section (other than subsections (5) to (7))"},
        24: {"47/1/a": "section 28(8)", "47/2/a": "sections 5, 6, 7, 15 and 16(1)", "47/2/b": "sections 30 to 32",
             "47/2/c": "this section and sections 46 and 48", "47/3/c": "paragraphs 2 to 4, 6 to 9 and 10(2)",
             "28/1": "is amended as follows", "28/8": "amendments made by this section", "28/9": "may not be made",
             "28/9/a": "condition A or B", "28/9/b": "in the public interest", "28/9/c": "each House of Parliament",
             "28/10": "laid before Parliament", "28/11": "invited applications", "28/11/a": "closing date",
             "28/11/b": "could not award the licence"},
        25: {"52/3/a": "section 41", "52/3/b": "section 42", "52/3/c": "this Part"},
        26: {"29/1": "Sections 24 and 26 to 30", "29/2": "Section 23", "29/3": "Section 9",
             "29/4/a": "Part 2", "29/4/b": "Part 2 of Schedule 3 and Part 2 of Schedule 4",
             "19/1": "Schedule 1", "19/2": "any related repeal in Schedule 4", "19/3": "order under section 29(4)",
             "19/3/a": "independent person", "19/3/b": "consulted the public", "19/3/c": "laid before Parliament",
             "19/4": "18 months", "19/5": "earliest time", "19/6": "each House of Parliament",
             "20/1": "Schedule 1", "20/1/a": "full independent review", "20/1/a/i": "Part 2",
             "20/1/a/ii": "27 April 2009", "20/1/b": "laid before Parliament", "20/2": "18 months"},
        27: {"38/1": "apart from section 35 (and the Schedule)", "38/2/a": "sections 18 to 23",
             "38/2/b": "paragraphs 1 and 5 of the Schedule and section 35"},
        28: {"2/6": "Schedule 1A", "26/1/k": "paragraph 13, 15 or 16", "26/1/l": "33(1) and (3)",
             "26/2/e": "33(4)", "26/3": "Treasury or the Secretary of State"},
        29: {"49/3/a": "paragraph 43 of Schedule 4", "49/3/k": "section 48 and this section",
             "49/4": "experimental staged commencement", "49/5/d": "extend to Scotland in their application"},
        32: {"19/1": "Sections 15 to 20"},
        36: {"4/2": "Section 2", "4/3": "rest of this Act"},
        37: {"4/3": "Section 2", "4/4": "section 3 expires", "4/7": "before its expiry or repeal"},
        38: {"55/1": "Parts 1 and 2 (including Schedules 1 and 2)", "55/2": "so far as relating to section 51",
             "55/4": "This Part"},
        40: {"14/1": "Sections 2 and 3 and this section", "14/2": "other provisions"},
    }
    for k, phrase in cues.get(n, {}).items():
        path = "section/" + k
        require(phrase in words[path], f"Review c {n} {path}")
        terms[path] = words[path]
    if n == 26:
        require("full review has been completed" in words["section/20/2"] and
                provisions(doc).parts["schedule/3/part/2"] == tuple(paragraphs(3, *range(3, 15))),
                "Review Part 2 schedule and review conditions")
    if n == 28:
        link = "schedule/1/paragraph/2/1"
        require("rules under paragraph 12" in words[link], "Verify Schedule 1 paragraph 2")
        terms[link] = words[link]
        schedule, = doc.root.findall(".//*[@id='schedule-1-paragraph-1']")
        embedded, = schedule.iter(LEG + "Schedule")
        require([text(e.find(LEG + "Pnumber")) for e in embedded.iter(LEG + "P1")] ==
                list(map(str, range(1, 17))), "Verify inserted Schedule 1A boundaries")
    if n == 38:
        part, = doc.root.findall(".//*[@id='schedule-1-part-2']")
        groups = [(text(e.find(LEG+"P1").find(LEG+"Pnumber")), text(e.find(LEG+"Title")))
                  for e in part.findall(LEG+"P1group")]
        require(len(groups) == 3 and all(num == str(p) and f"relating to section {s}:" in title
                for (num, title), (p, s) in zip(groups, ((9, 48), (10, 50), (11, 51)), strict=True)),
                "Recheck the linked amendments")
        terms.update({f"schedule/1/paragraph/{p}/heading": heading for p, heading in groups})
    return terms


def interpretation(sources, day):
    doc = sources.document(INTERPRETATION, day)
    clauses = {k: " ".join(v) for k, v in source_words(doc, "ukpga/1978/30").items()}
    require("Act or provision of an Act" in clauses["section/4"] and
            "at the beginning of that day" in clauses["section/4/a"] and
            "where no provision is made for its coming into force, at the beginning of the day" in clauses["section/4/b"]
            and "receives the Royal Assent" in clauses["section/4/b"], "Wrong default provision")
    return {"url": doc.url, "sha256": doc.digest, "terms": clauses}


def route(n, rule, terms):
    if rule.timing == "statutoryDefault":
        return DEFAULT
    if rule.timing == "byAppointment":
        require(bool(rule.value) and rule.value in terms and "order" in terms, f"Check order maker at c {n}")
        return ORDER
    if rule.timing == "daysFromAssent":
        if rule.value == 1:
            require("day following" in terms, f"Wrong following-day phrase at c {n}")
            return NEXT
        require(rule.value == 0, "Wrong assent offset")
        if n == 2:
            return INSTANT
        require("passed" in terms or "Royal Assent" in terms, "Check assent formula")
        return ON
    offset, months, days = rule.value
    require(rule.timing == "monthsAndDaysBeginningFromAssent" and offset == days == 0
            and "beginning with" in terms, "Unexpected calendar formula")
    return {1: ONE, 2: TWO, 12: YEAR}[months]


def inspect(sources, n, owner, registration, row):
    number, schedules, pin = PINS[n]
    require(row["act"] == owner and row["maker"] == "parliamentAct" and stamp(row) == pin
            and row["original"] == registration["original"] and row["original"]["url"] == xml_url(owner, "enacted")
            and not row["unparsed"], f"Check timing edition at {owner}")
    doc = pinned(sources, row["original"])
    day = read_assent(doc)["day"]
    require(day == row["day"] and row["event"] == "royalAssent", "Wrong assent")
    words, _, _ = authority_passages(doc, owner)
    terms = source_checks(n, doc, words, row)
    roots = sections(*range(1, number+1)) + (["schedule"] if schedules == 1 else [
        f"schedule/{i}" for i in range(1, schedules+1)])
    raw = publication(doc, owner, False)
    paths = sorted(p.removeprefix(owner + "/") for p in raw)
    require(all(p.startswith(owner + "/") for p in raw) and
            {p for p in paths if re.fullmatch(r"section/\d+|schedule(?:/\d+)?", p)} == set(roots),
            f"Review original census at {owner}")
    aliases = {p.removeprefix(owner + "/"): [v["uri"] for v in group] for p, group in raw.items() if len(group) > 1}
    allocation = allocated(n, roots)
    require(allocation.keys() <= set(paths), "Unaddressable scope")
    clauses, bindings, combined, default = {}, [], [], {"scope": []}
    readings = list(row["readings"])
    if n in (7, 19):
        readings.append({"clause": None, "rule": {"role": "commencement", "timing": DEFAULT},
                         "outcome": ["dated", "commencement", day]})
    for reading in readings:
        k = reading["clause"]
        key = k.removeprefix("section/") if k else DEFAULT
        rule = Rule(**reading["rule"])
        outcome = expected_day("parliamentAct", day, rule)
        require(tuple(reading["outcome"]) == outcome, f"Wrong calendar outcome at {owner}")
        if rule.role != "commencement":
            require(n == 37 and k == "section/4/4" and rule.role == "conditionalExpiry",
                    "Unexpected non-start role")
            continue
        r = route(n, rule, terms[k] if k else "")
        date = outcome[2] if outcome[0] == "dated" else None
        scope = [p for p, c in allocation.items() if c == key]
        require(any(key in paths.split("+") for paths in allocation.values()), f"Unused clause {owner} {k}")
        if k:
            authority = owner + "/" + k
            clauses[k] = {"role": rule.role, "kind": rule.timing, "value": rule.value, "route": r,
                          "day": date, "scope": scope, "text": terms[k]}
        else:
            authority = INTERPRETATION + "/b"
            default = {"scope": scope, "authority": authority, "url": xml_url(INTERPRETATION, day), "day": date}
        if r in DIRECT:
            require(scope and date, "No direct unit")
            bindings.append({"clause": authority, "day": date, "roots": scope,
                             "basis": DEFAULT if r == DEFAULT else "enactedClause"})
    assigned = {}
    for key in sorted(set(allocation.values())):
        targets = [p for p, k in allocation.items() if k == key]
        if key in (MIX, DEFAULT):
            r = key
        else:
            keys = sections(*key.split("+"))
            routes = {clauses[k]["route"] for k in keys}
            require(len(routes) == 1, "Conflicting routes")
            r, = routes
            if len(keys) > 1:
                require(r == ORDER, "Combined clocks must never date an address")
                combined.append({"clauses": keys, "roots": targets})
        assigned.update({p: r for p in targets})
    groups, counts = Counter(), Counter()
    held = []
    for path in paths:
        r = classify(path, assigned)
        groups[subject(n, path), r] += 1
        counts[r] += 1
        if r == MIX:
            held.append(path)
        if path in aliases:
            require(r == ORDER, "Multiple fragments in a direct scope")
    return {"title": registration["title"], "original": row["original"], "timing_record_sha256": pin,
            "day": day, "clauses": clauses, "default": default, "authority_text": terms,
            "bindings": bindings, "joint_or_split_order_routes": combined, "mixed_or_qualified": held,
            "limits": [LIMITS[n]] if n in LIMITS else [], "shared_addresses": aliases, "counts": dict(counts),
            "sections": number, "schedules": schedules, "addresses": len(paths), "fragments": sum(map(len, raw.values())),
            "groups": [{"subject": list(s), "route": r, "addresses": c} for (s, r), c in sorted(groups.items())]}


def ref(capture):
    return {"url": capture.url, "sha256": capture.digest}


def node(capture, location):
    element, = capture.root.findall(f".//*[@id='{location}']")
    return element


def printed(sources, original, owner, page, printed_page, pin):
    file = "ukpga_201000" + owner.split("/")[-1] + "_en.pdf"
    url = f"{TNA}/{owner}/pdfs/{file}"
    link, = [e for e in original.root.iter(META + "Alternative") if e.get("Title") == "Print Version"]
    require(link.get("URI", "").replace("http:", "https:") == url and link.get("Date") == "2010-04-09",
            "Review the official print link")
    path = CACHE / "westminster-timing-2010" / file
    if not sources.offline:
        download_pdf(url, path, sources)
    require(digest(path) == pin, "Changed print")
    page_text = " ".join(subprocess.check_output(
        ["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(path), "-"], text=True).split())
    return {"url": url, "sha256": pin, "pdf_page": page, "printed_page": printed_page}, page_text


def commentary(dated, section):
    refs = {e.get("Ref") for e in node(dated, section).iter(LEG + "CommentaryRef")}
    return [text(c) for c in dated.root.iter(LEG + "Commentary") if c.get("id") in refs]


def flood_controls(sources, dated):
    owner = "ukpga/2010/29"
    feed = feed_for(sources, owner)
    rows = changes(sources, feed, owner)
    stamp = sha256(json.dumps(feed, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode()).hexdigest()
    require(stamp == "badb820f955993ee7c44348ab234cfafa36057695f12b821e3914f53e6a8996b"
            and len(rows) == 435 and all(r["affected_label"].startswith(("Sch. ", "s. ")) for r in rows),
            "Recheck the Flood Act changes")
    target = owner + "/section/1"
    relevant = [r for r in rows if re.match(r"^s\. 1(?!\d)", r["affected_label"])
                or any((e["path"] or "").split("/section/1/")[0] == owner or e["path"] == target
                       for e in r["affected_refs"])]
    require(len(relevant) == 3 and all(r["attributes"]["Applied"] == "true" for r in relevant),
            "Changed set of effects for section 1")
    appointments = [(r["affecting_act"], r["affecting_label"], s["day"], s["qualification"])
                    for r in relevant if r["type"] == "coming into force" for s in r["stages"]]
    require(appointments == [("uksi/2010/2169", "art. 3(2)(a)", "2010-09-01", "qualified"),
                             ("uksi/2010/2169", "art. 4 Sch.", "2010-10-01", "remainder")]
            and any(r["type"].startswith("applied by 2005 c. 5") and r["affecting_act"] == "ukpga/2015/11"
                    and r["affected_label"] == "s. 1-3" for r in relevant), "Review s 1 effects")
    outstanding = [e.get("AffectedProvisions") for e in dated.root.iter(META+"UnappliedEffect")]
    require(len(outstanding) == 7 and all(k.startswith(("s. 35(", "s. 42(", "Sch. 3 ")) for k in outstanding),
            "Review remaining effects")
    return {"effects_feed": feed, "checked_effects": len(rows), "unapplied_effect_targets": outstanding,
            "section_effects": [{k: r[k] for k in ("id", "type", "affected_label", "affecting_act", "affecting_label")}
                                for r in relevant]}


def controls(sources, owner, original, dated):
    is_flood = owner == "ukpga/2010/29"
    index = sources.read(f"{TNA}/{owner}/resources")
    expected = ("710e0fbb1238db6be9a0b592c1c847e8b8749911ea89e0bb7edec88e65aece1d" if is_flood else
                "7a2d49c046eacc692fd13290e0f9b8de200152433d5ca88a5345a5d7ad4de50c")
    content = node(index, "content")
    links = [e.get("href") for e in content.iter() if e.get("href", "").endswith(".pdf")]
    require(index.digest == expected and "Correction slips if issued will be listed separately" in text(content)
            and len(links) == 3 and not any("ukpgacs_" in url for url in links)
            and not any(list(doc.root.iter(META+"CorrectionSlip")) for doc in (original, dated)),
            "Check the correction-slip index")
    order = "uksi/2010/2169" if is_flood else "uksi/2013/2104"
    feed = feed_for(sources, order)
    require(not changes(sources, feed, order) and feed["unique_entries"] == 0,
            f"Review later changes affecting {order}")
    return {"resources": ref(index), "correction_slips": [], "order_effects": feed,
            **(flood_controls(sources, dated) if is_flood else {})}


def flood_list(doc):
    items = node(doc, "section-1-2").findall(f"./{LEG}P2para/{LEG}P3")
    return {**ref(doc), "labels": [text(e.find(LEG + "Pnumber")) for e in items],
            "wording": [text(e.find(LEG + "P3para")) for e in items]}


def flood(sources):
    """Standalone print, enactment, dated text and commencement check for the duplicated (e)."""
    owner = "ukpga/2010/29"
    original, dated = sources.document(owner, "enacted"), sources.document(owner, str(AS_OF))
    require(original.digest == "4d6b7cde5121f86879028484d6dcf4adc79bbb0422b5c99a5becbd3a00d07a5c"
            and dated.digest == "cc0b49776be1176b8e8a2bb4b5d6e53939fa4f50abb555ab57026a3d3047fab6",
            "Review the Flood editions")
    paper, page = printed(sources, original, owner, 4, 1,
                          "79eaf0581584daf06b4bba551c35931e6e31b0655050ac854a975b68421105a1")
    require("2010 CHAPTER 29" in page and "whether a flood is caused by—" in page, "Wrong print page")
    passage = page.split("whether a flood is caused by—")[1].split("(3) But")[0].strip()
    parts = re.split(r"\(([a-z])\s*\)\s+", passage)
    paper.update(labels=parts[1::2], wording=[p.strip() for p in parts[2::2]])
    enacted, revised = flood_list(original), flood_list(dated)
    require(enacted["labels"] == list("abcdee") and enacted["wording"][-2:] ==
            ["groundwater, or", "anything else (including any combination of factors)."]
            and all(enacted[k] == revised[k] == paper[k] for k in ("labels", "wording")),
            "Different paragraph numbers or wording")
    parents = {child: parent for parent in dated.root.iter() for child in parent}
    section = node(dated, "section-1-2")
    path = [section]
    while path[-1] in parents:
        path.append(parents[path[-1]])
    extent = next(e.get("RestrictExtent") for e in path if "RestrictExtent" in e.attrib)
    require(extent == "E+W" and not any(e.get("Status") in ("Dead", "Prospective") or e.get("RestrictEndDate")
            for e in path) and node(dated, "part-1") in path, "Check the dated extent and status")
    terms = authority_passages(original, owner)[0]
    require("other provisions of Parts 1 and 2" in terms["section/49/3/h"]
            and "England in accordance with provision made by order of the Secretary of State" in terms["section/49/3/h"]
            and "Wales in accordance with provision made by order of the Welsh Ministers" in terms["section/49/3/i"]
            and "extends only to England and Wales" in terms["section/49/5"]
            and "section/1" in provisions(original).parts["part/1"], "Check appointment powers and extent")
    si = sources.document("uksi/2010/2169", "made")
    preamble = text(next(si.root.iter(LEG+"SecondaryPreamble")))
    made = next(si.root.iter(META+"Made")).get("Date")
    a3, a4, table = [text(node(si, p)) for p in ("article-3-2", "article-4", "schedule")]
    line = "Section 1, so far as not already commenced"
    require(si.digest == "bf9490bdaa6a9683222cbdfcc7cbee9e7b209c172ee53e75a06dd1ea4700bf2a"
            and made == "2010-08-31" and "in relation to England, by section 49(3)(h)" in preamble
            and "in relation to Wales, by section 49(3)(i)" in preamble
            and "Secretary of State and the Welsh Ministers make" in preamble
            and "Flood and Water Management Act 2010" in text(node(si, "article-2"))
            and "1stSeptember2010, so far as required for the exercise of the power in section 4(2)(f)" in a3
            and "section 1 (definitions" in text(node(si, "article-3-2-a"))
            and "specified in the Schedule come into force on 1stOctober2010" in a4
            and line + "Definitions of “flood” and “coastal erosion”" in table
            and "section 36" in text(node(si, "article-5")), "Review the staged start for s 1")
    notes = commentary(dated, "section-1")
    require(any("S. 1 in force at 1.9.2010 for specified purposes" in s for s in notes)
            and any("S. 1 in force at 1.10.2010 in so far as not already in force" in s for s in notes),
            "Review dated commencement notes")
    order = {**ref(si), "made": made, "limited_day": "2010-09-01", "limit": "exercise of s 4(2)(f)",
             "remainder_day": "2010-10-01", "clauses": ["article/3/2/a", "article/4", "schedule"],
             "terms": {"preamble": preamble, "article/3/2": a3, "article/4": a4, "schedule": line}}
    return {"owner": owner, "path": "section/1/2", "as_of": str(AS_OF), "finding": "printedAndDated",
            "printed": paper, "enacted": enacted, "dated": revised, "commentary": notes,
            "territories": ["E", "W"], "order": order, "published_extent": extent,
            "authority": {p: terms[p] for p in ("section/49/3/h", "section/49/3/i", "section/49/5")},
            **controls(sources, owner, original, dated)}


def crime(sources):
    owner = "ukpga/2010/17"
    original, dated = sources.document(owner, "enacted"), sources.document(owner, str(AS_OF))
    require(original.digest == "5c8776f11c7f2e16321e672c4848bdd76e99248f02063efe4695fdb3dd332f68"
            and dated.digest == "51c49a94b66a6cd35445935255a1bfaa48f37e8c1761b8a9b801e95a2d66924b",
            "Check the Crime and Security Act editions")
    paper, page = printed(sources, original, owner, 71, 68,
                          "4360e365c618cd49e10008565c0e58589a70a2edf4c44dee20def5d2783dbf17")
    target = "In subsection (3)(c) for “subsection (2)” there is substituted “subsection (3J)”."
    fragments = ["For subsection (2) there is substituted—", target, "After subsection (3) there is inserted—"]
    require(page.startswith("68 Crime and Security Act 2010 (c. 17)"), "Wrong Crime Act print page")
    labels = [re.search(r"\((\d)\) " + re.escape(f), page)[1] for f in fragments]
    children = node(original, "section-21").findall(f"./{LEG}P1para/{LEG}P2")[1:4]
    numbers = [text(e.find(LEG+"Pnumber")) for e in children]
    require(numbers == ["2", "2", "4"] and labels == ["2", "3", "4"] and all(
            text(e.find(LEG+"P2para")).startswith(f) for e, f in zip(children, fragments, strict=True))
            and not list(node(dated, "section-21").iter(LEG+"P2")), "Check the subsection sequence")
    notes = commentary(dated, "section-21")
    repeal = sources.document("ukpga/2012/9", "enacted")
    si = sources.document("uksi/2013/2104", "made")
    paragraph = text(node(repeal, "schedule-9-paragraph-4"))
    article = text(node(si, "article-3"))
    require(repeal.digest == "2faceba1c80a61d773f32dbbe2eb06e28b65578df5452847e3087c8dd0f753a6"
            and si.digest == "9964d9bb752c75c8d3459905269ac0e2eea02bc1acf096371bb06bb7baa41c33"
            and any("S. 21 repealed (31.10.2013)" in n for n in notes)
            and "Crime and Security Act 2010" in paragraph and "Omit sections 14, 16 to 19 and 21 to 23" in paragraph
            and "Sections 21 to 23" in text(node(repeal, "schedule-10-part-1"))
            and "Secretary of State may by order" in text(node(repeal, "section-120-1"))
            and "section 120(1) of the Protection of Freedoms Act 2012" in text(next(si.root.iter(LEG+"SecondaryPreamble")))
            and "31st October 2013" in article and "Part 1 of Schedule 9" in article
            and "Part 1 of Schedule 10" in article, "Review the omission of s 21")
    return {"owner": owner, "path": "section/21", "finding": "xmlOnly", "as_of": str(AS_OF),
            "printed": {**paper, "labels": labels, "wording": fragments},
            "enacted": {**ref(original), "labels": numbers, "wording": fragments},
            "dated": {**ref(dated), "labels": []}, "commentary": notes,
            "repeal": {**ref(repeal), "day": "2013-10-31", "paragraph": paragraph},
            "order": {**ref(si), "article": article}, **controls(sources, owner, original, dated)}


def verify(sources):
    require(digest(ORIGINALS) == CAPTURE and set(PINS) == set(CHAPTERS), "Wrong original roster")
    registrations = json.loads(ORIGINALS.read_bytes())["acts"]
    annual = json.loads(TIMING.read_bytes())
    require(annual["year"] == 2010 and annual["as_of"] == str(AS_OF)
            and {o for o in registrations if o.startswith("ukpga/")} ==
            set(ACTS) | {f"ukpga/2010/{n}" for n in EXCLUDED}, "Review annual edition or scope")
    acts = {o: inspect(sources, n, o, registrations[o], annual["acts"][o])
            for n, o in zip(CHAPTERS, ACTS, strict=True)}
    days = sorted({r["day"] for r in acts.values() if r["default"]["scope"]})
    law = {day: interpretation(sources, day) for day in days}
    require(len(law) == 5 and all(v["terms"] == law[days[0]]["terms"] for v in law.values()),
            "Different statutory defaults")
    routes = Counter()
    for r in acts.values():
        routes.update(r["counts"])
    counts = {k: sum(row[k] for row in acts.values()) for k in ("sections", "schedules", "addresses", "fragments")}
    counts.update(acts=len(acts), routes=dict(routes), dated=sum(routes[r] for r in DIRECT),
                  bindings=sum(len(r["bindings"]) for r in acts.values()),
                  units=sum(len(b["roots"]) for r in acts.values() for b in r["bindings"]))
    require(counts["addresses"] == sum(routes.values()) == 12896 and counts["fragments"] == 12908
            and counts["dated"] == 3691, "Changed original partition")
    numbering = {r["owner"]: r for r in (flood(sources), crime(sources))}
    hashes = dict(sources.used)
    for r in numbering.values():
        hashes[r["printed"]["url"]] = r["printed"]["sha256"]
    return {"year": 2010, "as_of": str(AS_OF), "inventory_sha256": CAPTURE, "acts": acts, "counts": counts,
            "law": law, "numbering": numbering, "official_source_hashes": dict(sorted(hashes.items())),
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(data):
    lines = ["import UKLaw.Legislation.WestminsterTiming2010",
             "open UKLaw.Legislation.WestminsterTiming2010 UKLaw.Interpretation.PrimaryCommencement",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    summed = []
    for n, owner in zip(CHAPTERS, ACTS, strict=True):
        row = data["acts"][owner]
        day = day_term(row["day"])
        lines.append("-- " + owner)
        cases = list(row["clauses"].values())
        if row["default"]["scope"]:
            cases.append({"kind": DEFAULT, "route": DEFAULT, "day": row["default"]["day"], "value": ""})
        for case in cases:
            rule = Rule("commencement", case["kind"], case["value"])
            term = lean_outcome(("dated", "commencement", case["day"]) if case["day"] else ("delegatedAppointment",))
            reading = f"some ({term})" if case["route"] != INSTANT else "none"
            check(f"clock {day} .{case['route']} = {reading} ∧ "
                  f"readTiming .parliamentAct {day} .commencement {lean_timing(rule)} = {term}")
        groups = []
        for g in row["groups"]:
            tag, *nums = g["subject"]
            groups.append(f"⟨.{tag} {' '.join(map(str, nums))}, .{g['route']}, {g['addresses']}⟩")
        lines.append(f"private def groups{n} : List Group := [\n  " + ",\n  ".join(groups) + "]")
        check(f"partition {n} {row['sections']} {row['schedules']} {row['addresses']} groups{n} = true")
        summed.append(f"(groups{n}.map Group.count).sum")
    check(" + ".join(summed) + f" = {data['counts']['addresses']}")
    for r, total in data["counts"]["routes"].items():
        parts = [f"((groups{n}.filter (·.stated == .{r})).map Group.count).sum" for n in CHAPTERS]
        check(" + ".join(parts) + f" = {total}")
    check(" + ".join(str(data["counts"]["routes"][r]) for r in DIRECT) + f" = {data['counts']['dated']}")
    check("pilot 24 true true true true ∧ pilot 32 true true true true")
    check("¬ pilot 23 true true true true ∧ ¬ pilot 33 true true true true")
    check("¬ pilot 25 true true false true ∧ ¬ pilot 25 true false true true")
    check("teletextGate true false false false true true true")
    check("teletextGate false true true false true true true ∧ teletextGate false true false true true true true")
    check("¬ teletextGate false false true true true true true ∧ ¬ teletextGate true true true true true true false")
    check("¬ teletextGate true true true true false true true")
    check("review19 18 true true true true true ∧ ¬ review19 17 true true true true true")
    check("¬ review19 18 true false true true true ∧ ¬ review19 18 true true true true false")
    check("scheduleOneGate true 18 true true true ∧ ¬ scheduleOneGate true 18 false true true")
    check("¬ scheduleOneGate false 18 true true true ∧ ¬ scheduleOneGate true 17 true true true")
    for p in range(1, 17):
        check(f"insertedSchedule1A {p} = .{ORDER if p in (13, 15, 16) else ON}")
    for owner in ("ukpga/2010/17", "ukpga/2010/29"):
        record = data["numbering"][owner]
        lists = " ".join(json.dumps(record[k]["labels"]) for k in ("printed", "enacted", "dated"))
        check(f"numbering {lists} = .{record['finding']}")
    start = data["numbering"]["ukpga/2010/29"]["order"]
    check(f"floodStart true = {day_term(start['limited_day'])} ∧ floodStart false = {day_term(start['remainder_day'])}")
    repeal = data["numbering"]["ukpga/2010/17"]["repeal"]
    check(f"omittedByParagraph4 21 = some {day_term(repeal['day'])} ∧ omittedByParagraph4 20 = none")
    return "\n".join(lines) + "\n"


def report(data):
    counts = data["counts"]
    rows = []
    for owner in ACTS:
        act = data["acts"][owner]
        c = act["counts"]
        dated = sum(c.get(k, 0) for k in DIRECT)
        dates = ", ".join(sorted({b["day"] for b in act["bindings"]}))
        rows.append(f"| [{owner}]({TNA}/{owner}/body/enacted) | {act['sections']} | {act['schedules']} | "
                    f"{dates or '—'} | {dated} | {c.get(ORDER, 0)} | {c.get(MIX, 0)} | {c.get(INSTANT, 0)} |")
    table = "\n".join(rows)
    return f"""# Commencement in 33 Westminster Acts of 2010

**{counts['dated']:,} of {counts['addresses']:,} original addresses have a direct start date under the
enacted rules.** Of the remainder, {counts['routes'][ORDER]:,} follow an appointment route,
{counts['routes'][MIX]} are mixed or reserved and 30 start at the instant of passing. These
figures describe the route supplied by the original Act. They do not measure current force.
Chapters 4, 5, 8, 12, 13, 30, 31 and 33 fall outside this review.

## Two numbering checks

* [Flood and Water Management Act 2010 s 1(2)]({TNA}/ukpga/2010/29/section/1/{AS_OF})
  uses **(e) twice**, first for groundwater and then for the catch-all provision.
  The [print, first substantive page, PDF page 4]({TNA}/ukpga/2010/29/pdfs/ukpga_20100029_en.pdf#page=4),
  [enacted XML]({TNA}/ukpga/2010/29/section/1/enacted/data.xml) and dated edition agree.
  The [resources list]({TNA}/ukpga/2010/29/resources) and both XML editions list no correction slip.
  Under [s 49(3)(h)–(i)]({TNA}/ukpga/2010/29/section/49/enacted)
  the Secretary of State and Welsh Ministers made [SI 2010/2169]({TNA}/uksi/2010/2169/made).
  Article 3(2)(a) began s 1 on 1 September 2010 only as needed for the s 4(2)(f) power.
  Article 4 and the Schedule started the remainder on 1 October 2010. The dated text covers
  England and Wales. The captured 435 effects include both stages and a separate application
  of ss 1–3 under [Finance Act 2015 Schedule 5]({TNA}/ukpga/2015/11/schedule/5/enacted).
  The seven unapplied entries identify other provisions. This confirms one numbering
  defect in the dated text. It establishes no loss of meaning or invalidity.
* [Crime and Security Act 2010 s 21]({TNA}/ukpga/2010/17/section/21/enacted/data.xml)
  contains two successive subsection (2) labels in the original XML. The [print, page 68,
  PDF page 71]({TNA}/ukpga/2010/17/pdfs/ukpga_20100017_en.pdf#page=71)
  shows the second as (3). The [resources list]({TNA}/ukpga/2010/17/resources)
  and both XML editions list no correction slip. The [dated text]({TNA}/ukpga/2010/17/section/21/{AS_OF})
  records repeal. [Protection of Freedoms Act 2012 Schedule 9 paragraph 4(2)]({TNA}/ukpga/2012/9/schedule/9/paragraph/4/enacted)
  omits s 21. [SI 2013/2104 article 3]({TNA}/uksi/2013/2104/article/3/made)
  began that amendment and the matching repeal on 31 October 2013. This discrepancy is
  confined to the enacted XML among the editions compared.

The two changes feeds for the orders above each returned zero records. These targeted
comparisons stand separately from the original commencement partition below. Neither
later appointment nor repeal is folded into the direct binding counts.

## Enacted sections and schedules

| Chapter | Sections | Schedules | Direct dates | Dated | Order | Reserved | Instant |
| --- | ---: | ---: | --- | ---: | ---: | ---: | ---: |
{table}

The partition counts {counts['sections']} sections, {counts['schedules']} schedules and their
nested addresses. The {counts['fragments']:,} original CLML fragments yield {counts['addresses']:,} canonical
addresses. Nine addresses each represent multiple fragments. All nine require an appointment.
The table counts each canonical address once. A split parent can be reserved while its
children have complete dates. Separately numbered repeal table lines and text inserted
into other Acts add no addresses.

## Scope decisions

* [Interpretation Act 1978 s 4(b)]({TNA}/ukpga/1978/30/section/4/2010-03-18)
  supplies 107 starts across four silent Acts and the excepted commencement sections
  in [c 7 s 8]({TNA}/ukpga/2010/7/section/8/enacted) and
  [c 19 s 4]({TNA}/ukpga/2010/19/section/4/enacted). The law is checked at all five
  relevant assent dates. Chapters 10 and 18 refer the whole Act to an order.
  Chapter 2 s 3(2) fixes the passing instant on 10 February 2010. It is withheld
  from beginning-of-day projections.
* [Equality Act s 216]({TNA}/ukpga/2010/15/section/216/enacted)
  starts s 186(2) and the body of Part 16 except ss 202, 206 and 211. The conditional
  repeal in s 186(2) needs independent evidence. Schedules 24 and 28 remain reserved
  because s 216(1) does not expressly identify them.
* [Crime and Security Act s 33]({TNA}/ukpga/2010/17/section/33/enacted)
  permits temporary, area-sensitive pilots for ss 24–32 independent of s 59. Section 59(3)
  names Scottish Ministers for ss 42–43 in Scotland, after consultation.
* [Bribery Act s 19]({TNA}/ukpga/2010/23/section/19/enacted)
  starts ss 17(4)–(10) and 19(1)–(4) at assent, reserving their siblings for orders.
  [Digital Economy Act ss 28 and 47]({TNA}/ukpga/2010/24/body/enacted)
  split s 16, teletext amendments, s 40, s 41 and the schedules. The reader reserves
  s 41(2), s 45 and the repeal table. The order controls in s 28(8)–(11) follow
  the two-month residual rule. A separate test checks the report or licence conditions,
  public interest and parliamentary approval.
* [Children, Schools and Families Act ss 19, 20 and 29]({TNA}/ukpga/2010/26/body/enacted)
  impose conditions on bringing Schedule 1 into effect. The tests distinguish the s 19
  earliest commencement of s 11 for any purpose from the s 20 review requirement.
  Schedule 3 is split at paragraph 3. Section 25 and Schedule 4 have multiple order routes.
* [Energy Act s 38]({TNA}/ukpga/2010/27/section/38/enacted) splits s 35 and Schedule
  paragraphs 1 and 5 by subject. [Financial Services Act s 26]({TNA}/ukpga/2010/28/section/26/enacted)
  splits s 2(6), s 24(1)–(2) and the schedules. The inserted Schedule 1A paragraphs
  13, 15 and 16 require orders. The proof checks the inserted paragraphs separately.
* [Flood and Water Management Act s 49]({TNA}/ukpga/2010/29/section/49/enacted)
  expressly starts ss 48 and 49 on assent, with limited Scottish application under
  subsection (5). It expressly reserves Schedule 4 paragraph 43 and Schedule 5 to
  the Secretary of State. The other schedule addresses account for 673 reserved
  entries because their links to Parts 1 and 2 require interpretation.
* [Superannuation Act s 4]({TNA}/ukpga/2010/37/section/4/enacted)
  has a conditional expiry with extension, revival and saving provisions.
  [Terrorist Asset-Freezing etc. Act s 55]({TNA}/ukpga/2010/38/section/55/enacted)
  separates s 51 and its consequences. Schedule 1 paragraph 11 follows s 51.
  Section 52 and Schedule 2 remain split.

## Verification and reuse

The [reader](../../../../audit/westminster_timing_2010.py) pins each [annual reading](../primary-timing/coverage.json)
without proof batch coordinates, checks the original XML, expands Parts and allocates complete roots.
In [coverage.json](coverage.json), each Act's `bindings` supplies the full authority path, ISO day,
relative roots and basis. The {counts['bindings']} direct bindings cover {counts['units']} disjoint roots.
Apply each root to its own address and slash-delimited descendants only. Retain the original
territorial and subject limits. Appointments, application conditions, anticipatory powers,
later changes and savings require further work before drawing general lifecycle conclusions.

The [Lean model](../../../../UKLaw/Legislation/WestminsterTiming2010.lean) independently classifies
the section and schedule groups. The [kernel checks](Checked.lean) cover original routes, clocks,
ordered roots, group totals, selected conditions and the two numbering sequences. XML parsing,
PDF extraction, legal interpretation and membership of compressed groups remain outside Lean.

Offline replay uses the pinned official cache, Poppler and the project toolchain.

~~~sh
python -m audit.westminster_timing_2010 --output .audit-cache/westminster-timing-2010/replay --expect {OUTPUT}/coverage.json
~~~
"""


def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    subprocess.run(["lake", "build", "UKLaw.Legislation.WestminsterTiming2010"], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        data.update(proof_sha256=digest(lean), report_sha256=digest(work / "REPORT.md"))
        json_file(work / "coverage.json", data)
        names = ("Checked.lean", "REPORT.md", "coverage.json")
        if expect:
            for name in names:
                ref = expect if name == "coverage.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different Westminster review in {name}")
        for name in names:
            (work / name).replace(output / name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["counts"])
