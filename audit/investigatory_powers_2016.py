"""Historical starts and extent for open Investigatory Powers Act 2016 addresses."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from datetime import date
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from .additional_followups import validate
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .commencement_followups import PRIOR
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, read_in
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources
from .tax_insertions_2017 import named
from .tax_parts import evidence, reviewed_edition, signature

DAY = str(AS_OF)
ACT = "ukpga/2016/25"
ROOT = Path("results") / DAY
ANNUAL = ROOT / "primary-2016" / "provision-assessment" / "coverage.json"
LEDGER = ANNUAL.parent / "lifecycle.jsonl.gz"
DECISIONS = ROOT / "territory-decisions"
PROFILES = DECISIONS / "profiles.json.gz"
BASELINE = DECISIONS / "coverage.json"
OUTPUT = ROOT / "primary-2016" / "investigatory-powers"
PINS = {
    ANNUAL: "27385b810647a3bd77d1e9da0e5edfa179826b5d1418296af28c7129bb8d0906",
    LEDGER: "78ebac0125513432565c77522074ab78bc8acf18ce8baec135c1d8f12aea62f8",
    PROFILES: "7a6ec0e6bec89571c5b1d36c33755438c49a1c4f048293477dc86c324cdf497d",
    BASELINE: "3598f282560ed8f81b182ca80193139ac0006f6fd73f1a5adabaeb59ea388ff2",
}
FILES = (
    *PINS,
    *(
        Path(f"audit/{n}.py")
        for n in (
            "investigatory_powers_2016",
            "additional_followups",
            "commencement_followups",
            "commencement_catalogue",
            "primary_cohort_sources",
            "primary_commencement",
            "provision_versions",
            "remote_gambling_2014",
            "tax_parts",
            "sources",
        )
    ),
    Path("UKLaw/Interpretation/ProvisionLifecycle.lean"),
)
EXACT, BOUND = "wholeStarted", "fullyStartedBy"
ALL, REST, PART = "all", "rest", "part"
ASSENT, TWO_MONTHS = "2016-11-29", "2017-01-29"
ORDERS = {
    "uksi/2016/1233": (1, "2016-12-15"),
    "uksi/2017/137": (2, "2017-02-09"),
    "uksi/2017/859": (3, "2017-08-29"),
    "uksi/2018/341": (4, "2018-03-08"),
    "uksi/2018/652": (5, "2018-05-29"),
    "uksi/2018/817": (6, "2018-07-05"),
    "uksi/2018/873": (7, "2018-07-18"),
    "uksi/2018/940": (8, "2018-08-20"),
    "uksi/2018/1246": (9, "2018-11-27"),
    "uksi/2018/1379": (10, "2018-12-10"),
    "uksi/2019/174": (11, "2019-02-04"),
    "uksi/2020/766": (12, "2020-07-20"),
}
# Each appointing regulation, the words that name its day and the day.
DAYS = {
    ("uksi/2016/1233", "regulation/2"): "30th December 2016",
    ("uksi/2017/137", "regulation/2"): "13th February 2017",
    ("uksi/2017/859", "regulation/2"): "1st September 2017",
    ("uksi/2018/341", "regulation/2"): "12th March 2018",
    **{("uksi/2018/652", f"regulation/{n}"): "31st May 2018" for n in (2, 3, 4, 5, 6)},
    **{("uksi/2018/652", f"regulation/{n}"): "27th June 2018" for n in (7, 8, 9, 10, 11, 12, 13)},
    ("uksi/2018/652", "regulation/14"): "8th August 2018",
    ("uksi/2018/817", "regulation/2"): "6th July 2018",
    ("uksi/2018/873", "regulation/2"): "25th July 2018",
    ("uksi/2018/873", "regulation/3"): "22nd August 2018",
    ("uksi/2018/873", "regulation/4"): "1st November 2018",
    ("uksi/2018/940", "regulation/2/1"): "30th August 2018",
    ("uksi/2018/940", "regulation/3"): "26th September 2018",
    ("uksi/2018/940", "regulation/4"): "7th November 2018",
    ("uksi/2018/940", "regulation/5"): "27th December 2018",
    ("uksi/2018/1246", "regulation/2"): "28th November 2018",
    ("uksi/2018/1246", "regulation/3"): "5th December 2018",
    ("uksi/2018/1246", "regulation/4"): "16th January 2019",
    ("uksi/2018/1379", "regulation/2"): "31st December 2018",
    ("uksi/2019/174", "regulation/2"): "5th February 2019",
    ("uksi/2020/766", "regulation/2"): "22nd July 2020",
}
MONTHS = ("January February March April May June July August September October November December").split()


def iso(words):
    m = re.fullmatch(r"(\d+)(?:st|nd|rd|th) (\w+) (\d{4})", words)
    return date(int(m[3]), MONTHS.index(m[2]) + 1, int(m[1])).isoformat()


def ranged(prefix, first, last, *rest):
    return tuple(f"{prefix}{n}{''.join(rest)}" for n in range(first, last + 1))


def sub(section, *subs):
    return tuple(f"s{section}/{x}" for x in subs)


def para(schedule, *paras):
    return tuple(f"sch{schedule}/{x}" for x in paras)


def letters(first, last):
    return [chr(c) for c in range(ord(first), ord(last) + 1)]


# Appointments transcribed from the made instruments. Each entry gives the
# instrument, clause and one or more (kind, scopes) readings. "all" brings the
# scope into force for every purpose, "rest" completes it ("so far as not
# already in force" or "for all remaining purposes") and "part" is any purpose,
# extent or application limitation. A single-reading clause is checked
# against its own wording for limiting expressions. Mixed clauses are listed
# in MIXED and checked by needles instead.
A1, A2, A3, A4, A5 = (f"uksi/{k}" for k in ("2016/1233", "2017/137", "2017/859", "2018/341", "2018/652"))
A6, A7, A8, A9, A10 = (f"uksi/{k}" for k in ("2018/817", "2018/873", "2018/940", "2018/1246", "2018/1379"))
A11, A12 = "uksi/2019/174", "uksi/2020/766"
SCHEDULE10_PART8 = "sch10/part8"
EVENTS = [
    # Section 272(2) and (3) of the Act.
    (ACT, "section/272/2", [(ALL, (*ranged("s", 260, 269), "s270/2", "s271/2", "s271/3", "s271/4", "s272"))]),
    (ACT, "section/272/3", [(ALL, ("s227", "s228"))]),
    # Commencement No. 1, 30 December 2016.
    (A1, "regulation/2/a", [(PART, ("s2",))]),
    (A1, "regulation/2/b", [(PART, sub(61, *(f"7/{x}" for x in letters("a", "j"))))]),
    (A1, "regulation/2/c", [(ALL, ("s87/1/a", *sub(87, *range(2, 12))))]),
    (A1, "regulation/2/d", [(ALL, ("s88",))]),
    (A1, "regulation/2/e", [(ALL, ("s90/13",))]),
    (A1, "regulation/2/f", [(ALL, ("s92",))]),
    (A1, "regulation/2/g", [(ALL, ("s93",))]),
    (A1, "regulation/2/h", [(ALL, sub(94, 1, 2, 3, "4/a", 5, 7))]),
    (A1, "regulation/2/i", [(PART, ("s94/8",))]),
    (A1, "regulation/2/j", [(ALL, sub(94, 9, 13, 14, 15, 16)), (PART, ("s94/11",))]),
    (A1, "regulation/2/k", [(ALL, ("s95",))]),
    (A1, "regulation/2/l", [(ALL, ("s97",))]),
    (A1, "regulation/2/m", [(ALL, ("s98",))]),
    (A1, "regulation/2/n", [(ALL, ("s244",))]),
    (A1, "regulation/2/o", [(PART, ("s249",))]),
    (A1, "regulation/2/p", [(ALL, para(9, 3, 4, 5, 8, 9)), (PART, ("s270/1",))]),
    (A1, "regulation/2/q", [(ALL, para(10, 63)), (PART, ("s271/1",))]),
    (A1, "regulation/2/r", [(PART, (SCHEDULE10_PART8, "s271/1"))]),
    # Commencement No. 2, 13 February 2017.
    (A2, "regulation/2/a", [(ALL, ("s1",))]),
    # Regulation 2(b) and (c), for sections 227 and 228, were omitted by SI 2017/143.
    (A2, "regulation/2/d", [(ALL, sub(229, 6, 7))]),
    (A2, "regulation/2/e", [(PART, ("s229/9", "s60/1"))]),
    (A2, "regulation/2/f", [(ALL, ("s230",))]),
    (A2, "regulation/2/g", [(ALL, ("s232",))]),
    (A2, "regulation/2/h", [(PART, ("s233/1",))]),
    (A2, "regulation/2/i", [(ALL, sub(234, 1, "2/g", "2/h", "2/i", *range(3, 10)))]),
    (A2, "regulation/2/j", [(ALL, sub(235, 1, 2, 3, 4, 7))]),
    (A2, "regulation/2/k", [(ALL, ("s237",))]),
    (A2, "regulation/2/l", [(ALL, sub(238, 1, 2, 3, 4, 5, "6/a", 7))]),
    (A2, "regulation/2/m", [(ALL, ("s239",))]),
    (A2, "regulation/2/n", [(ALL, ("s241",))]),
    (A2, "regulation/2/o", [(ALL, ("s246",))]),
    (A2, "regulation/2/p", [(ALL, ("s247",))]),
    (A2, "regulation/2/q", [(ALL, ("s250",))]),
    (A2, "regulation/2/r", [(ALL, ("s251",))]),
    (A2, "regulation/2/s", [(ALL, sub(253, 3, 4, 5, 6))]),
    (A2, "regulation/2/t", [(ALL, ("sch7",))]),
    # Commencement No. 3, 1 September 2017.
    (A3, "regulation/2/a", [(PART, ("s15/6",))]),
    (A3, "regulation/2/b", [(PART, sub(16, 4, 5, 6))]),
    (A3, "regulation/2/c", [(PART, ("s199",))]),
    (A3, "regulation/2/d/i", [(ALL, sub(229, "1/a", "1/b", "1/c"))]),
    (A3, "regulation/2/d/ii", [(ALL, sub(229, "2/a", "2/b", "2/c"))]),
    (A3, "regulation/2/d/iii", [(ALL, sub(229, "3/a", *(f"3/{x}" for x in letters("c", "j"))))]),
    (A3, "regulation/2/d/iv", [(ALL, ("s229/4",))]),
    (A3, "regulation/2/d/v", [(ALL, ("s229/5",))]),
    (A3, "regulation/2/d/vi", [(ALL, sub(229, "8/a", "8/d/ii", "8/j", "8/k", "8/l", "8/m")), (PART, ("s229/8/d/i",))]),
    (A3, "regulation/2/d/vii", [(PART, ("s229/9",))]),
    (A3, "regulation/2/e", [(REST, ("s233",))]),
    (A3, "regulation/2/f", [(ALL, sub(234, "2/a", "2/b", "2/c", "2/f", 10, 11))]),
    (A3, "regulation/2/g", [(ALL, ("s235/5",))]),
    (A3, "regulation/2/h", [(ALL, ("s236",))]),
    (A3, "regulation/2/i", [(ALL, ("s240",))]),
    (A3, "regulation/2/j", [(ALL, para(10, 67, 69, *range(71, 99)))]),
    # Commencement No. 4, 12 March 2018.
    (A4, "regulation/2/a", [(PART, ("s2",))]),
    (A4, "regulation/2/b/i", [(PART, ("s229/1",))]),
    # Subsection (3) "so far as it relates to paragraph (b)" starts (b) fully.
    (A4, "regulation/2/b/ii", [(ALL, ("s229/3/b",)), (PART, ("s229/3",))]),
    (A4, "regulation/2/b/iii", [(PART, ("s229/8/e/i", "s229/8/e/ii", "s229/8/f"))]),
    (A4, "regulation/2/c/i", [(PART, ("s243/1/c",))]),
    (A4, "regulation/2/c/ii", [(PART, ("s243/1/h",))]),
    (A4, "regulation/2/c/iii", [(PART, ("s243/1/i",))]),
    (A4, "regulation/2/c/iv", [(PART, ("s243/2/a",))]),
    (A4, "regulation/2/c/v", [(ALL, ("s243/3",))]),
    (A4, "regulation/2/c/vi", [(ALL, ("s243/4",))]),
    (A4, "regulation/2/c/vii", [(ALL, ("s243/5/b", "s243/5/c"))]),
    (A4, "regulation/2/c/viii", [(ALL, ("s243/6",))]),
    (A4, "regulation/2/d", [(ALL, ("s245",))]),
    (A4, "regulation/2/e", [(PART, ("s249",))]),
    (A4, "regulation/2/f", [(ALL, ("s252",))]),
    (A4, "regulation/2/g", [(REST, ("s253",))]),
    (A4, "regulation/2/h", [(ALL, ("s254",))]),
    (A4, "regulation/2/i", [(ALL, ("s255",))]),
    (A4, "regulation/2/j", [(ALL, ("s256",))]),
    (A4, "regulation/2/k", [(ALL, ("s257",))]),
    (A4, "regulation/2/l", [(ALL, ("s258",))]),
    (A4, "regulation/2/m", [(PART, ("s271/1",))]),
    (A4, "regulation/2/n", [(PART, ("sch10/45",))]),
    (A4, "regulation/2/o", [(ALL, ("sch10/48",))]),
    (A4, "regulation/2/p", [(PART, ("sch10/99",))]),
    (A4, "regulation/2/q", [(ALL, ("sch10/100",))]),
    # Commencement No. 5, 31 May, 27 June and 8 August 2018.
    (A5, "regulation/2/a", [(PART, ("s2",))]),
    (A5, "regulation/2/b", [(ALL, ("s4",))]),
    (A5, "regulation/2/c", [(ALL, ("s5",))]),
    (A5, "regulation/2/d", [(ALL, ("s6",))]),
    (A5, "regulation/2/e", [(PART, ("s10/3",))]),
    (A5, "regulation/3/a", [(REST, ("s15",))]),
    (A5, "regulation/3/b", [(REST, ("s16",))]),
    (A5, "regulation/3/c", [(ALL, ("s17",))]),
    (A5, "regulation/3/d", [(ALL, sub(18, "1/a", "1/g", 2, 3))]),
    (A5, "regulation/3/e/i", [(PART, sub(19, 1, 2, 3))]),
    (A5, "regulation/3/e/ii", [(ALL, sub(19, 4, 5))]),
    (A5, "regulation/3/f", [(ALL, ("s20",))]),
    (A5, "regulation/3/g/i", [(PART, sub(21, 1, 2, 3))]),
    (A5, "regulation/3/g/ii", [(ALL, sub(21, 4, 5, 6))]),
    *((A5, f"regulation/3/{x}", [(ALL, (f"s{n}",))]) for x, n in zip("hijklmno", (22, 23, 26, 27, 28, 29, 30, 31))),
    (A5, "regulation/3/p", [(ALL, sub(40, 1, 2, 3, 8))]),
    (A5, "regulation/3/q", [(ALL, ("s53",))]),
    (A5, "regulation/3/r", [(ALL, ("s54",))]),
    (A5, "regulation/3/s", [(REST, ("s60",))]),
    (A5, "regulation/4/a", [(ALL, ("s99",))]),
    (A5, "regulation/4/b", [(ALL, ("s100",))]),
    (A5, "regulation/4/c", [(ALL, ("s101",))]),
    (A5, "regulation/4/d/i", [(PART, sub(102, 1, 2, 3))]),
    (A5, "regulation/4/d/ii", [(PART, ("s102/4",))]),
    (A5, "regulation/4/d/iii", [(ALL, sub(102, 5, 6, 7, 8, 9))]),
    (A5, "regulation/4/e/i", [(PART, sub(103, 1, 2))]),
    (A5, "regulation/4/e/ii", [(ALL, sub(103, 3, 4))]),
    (A5, "regulation/4/f/i", [(PART, ("s104/1",))]),
    (A5, "regulation/4/f/ii", [(ALL, sub(104, 2, 3))]),
    (A5, "regulation/4/g", [(ALL, ("s105",))]),
    (A5, "regulation/4/h", [(PART, ("s108",))]),
    (A5, "regulation/4/i", [(ALL, sub(111, 1, 2, 3, 8))]),
    (A5, "regulation/4/j", [(ALL, ("s112",))]),
    (A5, "regulation/4/k", [(ALL, ("s113",))]),
    (A5, "regulation/4/l", [(ALL, ("s114",))]),
    (A5, "regulation/4/m", [(PART, ("s115",))]),
    (A5, "regulation/4/n", [(PART, ("s129",))]),
    (A5, "regulation/4/o", [(ALL, ("s130",))]),
    (A5, "regulation/4/p", [(ALL, ("s135",))]),
    *((A5, f"regulation/5/{x}", [(ALL, (f"s{n}",))])
      for x, n in zip("abdefghijklnopqrs", (136, 137, 139, 140, 141, 142, 150, 151, 157, 176, 177, 179, 182, 183, 191,
                                           192, 198))),
    (A5, "regulation/5/c", [(PART, ("s138",))]),
    (A5, "regulation/5/m", [(PART, ("s178",))]),
    (A5, "regulation/6/a", [(PART, ("s248",))]),
    (A5, "regulation/6/b/i", [(PART, para(8, 1, 2, 4, 8, 9, 10, 13, 14))]),
    (A5, "regulation/6/b/ii", [(ALL, ("sch8/15",))]),
    (A5, "regulation/6/b/iii/aa", [(PART, ("sch8/16/1",))]),
    (A5, "regulation/6/b/iii/bb", [(ALL, ("sch8/16/2",))]),
    (A5, "regulation/6/b/iv", [(ALL, para(8, 17, 18, 19))]),
    (A5, "regulation/6/b/v/aa", [(PART, ("sch8/20/1",))]),
    (A5, "regulation/6/b/v/bb", [(PART, ("sch8/20/2",))]),
    (A5, "regulation/6/b/v/cc", [(ALL, ("sch8/20/3",))]),
    (A5, "regulation/6/b/vi/aa", [(PART, ("sch8/21/1",))]),
    (A5, "regulation/6/b/vi/bb", [(PART, ("sch8/21/2",))]),
    (A5, "regulation/6/b/vi/cc", [(ALL, ("sch8/21/3",))]),
    (A5, "regulation/6/b/vii/aa", [(PART, ("sch8/22/1",))]),
    (A5, "regulation/6/b/vii/bb", [(ALL, ("sch8/22/2", "sch8/22/3"))]),
    (A5, "regulation/6/b/viii/aa", [(PART, ("sch8/23/1",))]),
    (A5, "regulation/6/b/viii/bb", [(ALL, ("sch8/23/2",))]),
    (A5, "regulation/6/b/ix", [(ALL, ("sch8/33",))]),
    (A5, "regulation/7/a", [(PART, ("s2",))]),
    (A5, "regulation/7/b", [(ALL, ("s3",))]),
    (A5, "regulation/7/c", [(ALL, ("s7",))]),
    (A5, "regulation/7/d", [(ALL, ("s8",))]),
    (A5, "regulation/7/e", [(PART, ("s9",))]),
    (A5, "regulation/7/f/i", [(PART, sub(10, 1, 2))]),
    (A5, "regulation/7/f/ii", [(REST, ("s10/3",))]),
    (A5, "regulation/7/g", [(ALL, ("sch1",))]),
    (A5, "regulation/8/a", [(REST, ("s19",))]),
    *((A5, f"regulation/8/{x}", [(ALL, (f"s{n}",))])
      for x, n in zip("bcdefhijkmnoqrstv", (24, 25, 32, 33, 34, 36, 37, 38, 39, 41, 42, 43, 52, 55, 56, 57, 59))),
    (A5, "regulation/8/g", [(ALL, sub(35, 1, 2, 3, 4, 5, "6/a", "6/e", 7))]),
    (A5, "regulation/8/l", [(REST, ("s40",))]),
    (A5, "regulation/8/p", [(ALL, ranged("s", 44, 51))]),
    (A5, "regulation/8/u", [(ALL, sub(58, 1, 2, 4, 5, 6, 7, 8, 9))]),
    (A5, "regulation/8/w", [(ALL, ("sch3",))]),
    (A5, "regulation/9/a/i", [(REST, sub(102, 1, 2, 3))]),
    (A5, "regulation/9/a/ii", [(PART, ("s102/4",))]),
    (A5, "regulation/9/b", [(REST, ("s103",))]),
    (A5, "regulation/9/c", [(REST, ("s104",))]),
    *((A5, f"regulation/9/{x}", [(ALL, (f"s{n}",))])
      for x, n in zip("defhijklnoqrst", (109, 110, 116, 118, 119, 120, 121, 122, 126, 127, 131, 132, 133, 134))),
    (A5, "regulation/9/g", [(PART, ("s117",))]),
    (A5, "regulation/9/m", [(PART, ("s125",))]),
    (A5, "regulation/9/p", [(ALL, sub(128, 1, 5, 6, 7))]),
    (A5, "regulation/10/a", [(REST, ranged("s", 136, 157))]),
    (A5, "regulation/10/b", [(REST, ranged("s", 176, 198))]),
    (A5, "regulation/11/a/i", [(REST, sub(229, 1, 2, 9))]),
    # Subsection (8) "so far as it relates to paragraphs (b) and (c)".
    (A5, "regulation/11/a/ii", [(ALL, ("s229/8/b", "s229/8/c")), (PART, ("s229/8",))]),
    (A5, "regulation/11/b/i", [(ALL, sub(231, *range(1, 9)))]),
    (A5, "regulation/11/b/ii", [(PART, ("s231/9/a", "s231/9/b"))]),
    (A5, "regulation/11/c", [(PART, ("s234/2/d", "s234/2/e"))]),
    (A5, "regulation/11/d", [(REST, ("s235",))]),
    (A5, "regulation/11/e/i", [(ALL, ("s243/1/b",))]),
    (A5, "regulation/11/e/ii", [(PART, ("s243/1/c",))]),
    (A5, "regulation/11/e/iii", [(ALL, ("s243/1/f",))]),
    (A5, "regulation/11/e/iv", [(PART, ("s243/1/h",))]),
    (A5, "regulation/11/e/v", [(PART, ("s243/1/i",))]),
    (A5, "regulation/11/e/vi", [(ALL, ("s243/1/j",))]),
    (A5, "regulation/11/e/vii", [(ALL, ("s243/5/a", "s243/5/f"))]),
    (A5, "regulation/12/a", [(REST, ("s249",))]),
    (A5, "regulation/12/b", [(ALL, ("s259",))]),
    (A5, "regulation/12/c", [(PART, ("s271/1",))]),
    (A5, "regulation/12/d", [(PART, ("s248",))]),
    (A5, "regulation/12/e/i", [(REST, ("sch8/16",))]),
    (A5, "regulation/12/e/ii", [(REST, para(8, 20, 21, 22, 23))]),
    (A5, "regulation/12/e/iii", [(ALL, ("sch8/25",))]),
    (A5, "regulation/12/e/iv", [(ALL, para(8, *range(27, 33)))]),
    (A5, "regulation/12/f/i", [(ALL, ("sch9/1",))]),
    (A5, "regulation/12/f/ii", [(ALL, ("sch9/10",))]),
    (A5, "regulation/12/g/i", [(ALL, para(10, 1, 2, 3, 4))]),
    (A5, "regulation/12/g/ii/aa", [(PART, ("sch10/6/4",))]),
    (A5, "regulation/12/g/ii/bb", [(PART, ("sch10/6/5",))]),
    (A5, "regulation/12/g/iii", [(ALL, para(10, 7, 8, *range(9, 36), 37, 39, 41, 42, 43, 44, 50, 51, 52, 64, 65,
                                         "101/1", "101/2"))]),
    (A5, "regulation/13", [(PART, ("sch10/45",))]),
    (A5, "regulation/14/a", [(ALL, ("s13",))]),
    (A5, "regulation/14/b", [(PART, ("s271/1",))]),
    (A5, "regulation/14/c", [(PART, ("sch10/45",))]),
    # Commencement No. 6, 6 July 2018.
    (A6, "regulation/2", [(REST, para(8, 1, 2, 4, 8, 9, 10, 13, 14))]),
    # Commencement No. 7, 25 July, 22 August and 1 November 2018.
    (A7, "regulation/2/a", [(PART, ("s2",))]),
    (A7, "regulation/2/b", [(PART, ("s158",))]),
    *((A7, f"regulation/2/{x}", [(ALL, (f"s{n}",))])
      for x, n in zip("cdefghklopqrstv", (159, 160, 161, 171, 172, 175, 202, 203, 206, 207, 208, 211, 212, 221, 226))),
    (A7, "regulation/2/i", [(REST, ("s199",))]),
    (A7, "regulation/2/j", [(ALL, ("s200/3",))]),
    (A7, "regulation/2/m", [(PART, ("s204",))]),
    (A7, "regulation/2/n", [(PART, ("s205",))]),
    (A7, "regulation/2/u", [(PART, ("s225",))]),
    (A7, "regulation/2/w", [(REST, ("s238",))]),
    (A7, "regulation/2/x", [(ALL, ("sch9/6",)), (PART, ("s270/1",))]),
    (A7, "regulation/3/a", [(PART, ("s2",))]),
    (A7, "regulation/3/b", [(REST, ranged("s", 158, 174))]),
    (A7, "regulation/3/c", [(REST, ranged("s", 200, 225))]),
    (A7, "regulation/3/d", [(ALL, sub(229, "8/g", "8/h", "8/i"))]),
    (A7, "regulation/3/e", [(PART, ("s231/9/a",))]),
    (A7, "regulation/3/f", [(REST, ("s234",))]),
    (A7, "regulation/3/g", [(PART, ("s243/1/c", "s243/1/h", "s243/1/i"))]),
    (A7, "regulation/3/h", [(PART, ("s243/2/a",))]),
    (A7, "regulation/3/i", [(ALL, ("s243/5/d", "s243/5/e"))]),
    (A7, "regulation/3/j", [(PART, ("s271/1",))]),
    (A7, "regulation/3/k", [(REST, ("sch10/99",))]),
    (A7, "regulation/3/l", [(PART, (SCHEDULE10_PART8,))]),
    (A7, "regulation/4/a", [(REST, ranged("s", 87, 96))]),
    (A7, "regulation/4/b", [(REST, ("s229/8/e", "s229/8/f"))]),
    (A7, "regulation/4/c", [(PART, ("s231/9/a",))]),
    (A7, "regulation/4/d", [(PART, ("s243/1/i",))]),
    (A7, "regulation/4/e", [(ALL, ("sch10/62",)), (PART, ("s271/1",))]),
    # Commencement No. 8, 30 August, 26 September, 7 November and 27 December 2018.
    (A8, "regulation/2/1/a", [(REST, ("s18",))]),
    (A8, "regulation/2/1/b", [(REST, ("s21",))]),
    (A8, "regulation/2/1/c", [(ALL, ("s243/1/g",))]),
    (A8, "regulation/2/1/d", [(PART, ("s248",))]),
    (A8, "regulation/2/1/e", [(PART, ("s271/1",))]),
    (A8, "regulation/2/1/f", [(PART, para(8, 3, 5, 6, 7))]),
    (A8, "regulation/2/1/g", [(ALL, ("sch9/7",)), (PART, ("s270/1",))]),
    (A8, "regulation/2/1/h/i", [(ALL, ("sch10/46",))]),
    (A8, "regulation/2/1/h/ii", [(PART, (SCHEDULE10_PART8,))]),
    (A8, "regulation/3/a", [(REST, ("s9",))]),
    (A8, "regulation/3/b", [(REST, ("s10",))]),
    (A8, "regulation/3/c", [(REST, ("s35",))]),
    (A8, "regulation/3/d", [(REST, ("s58",))]),
    (A8, "regulation/3/e", [(PART, ("s231/9/a",))]),
    (A8, "regulation/3/f", [(PART, ("s248",))]),
    (A8, "regulation/3/g/i", [(REST, para(8, 3, 5, 6, 7))]),
    (A8, "regulation/3/g/ii", [(ALL, para(8, 24, 26))]),
    (A8, "regulation/3/h", [(PART, ("sch10/45", "s271/1"))]),
    (A8, "regulation/4/a", [(PART, ("sch10/45",))]),
    (A8, "regulation/4/b", [(PART, (SCHEDULE10_PART8, "s271/1"))]),
    (A8, "regulation/5/a", [(ALL, ("sch10/5",))]),
    (A8, "regulation/5/b", [(ALL, ("sch10/6/3", "sch10/6/6", "sch10/6/7"))]),
    (A8, "regulation/5/c", [(ALL, ("sch10/36",))]),
    (A8, "regulation/5/d", [(ALL, ("sch10/38",))]),
    (A8, "regulation/5/e", [(ALL, ("sch10/40",))]),
    (A8, "regulation/5/f", [(REST, ("sch10/45",))]),
    (A8, "regulation/5/g", [(ALL, ("sch10/47",))]),
    (A8, "regulation/5/h", [(ALL, ("sch10/49",))]),
    (A8, "regulation/5/i", [(PART, (SCHEDULE10_PART8,))]),
    # Commencement No. 9, 28 November and 5 December 2018 and 16 January 2019.
    (A9, "regulation/2/a/i", [(PART, ("s106/1",))]),
    (A9, "regulation/2/a/ii", [(ALL, ("s106/2",))]),
    (A9, "regulation/2/a/iii", [(PART, sub(106, 3, 4))]),
    (A9, "regulation/2/a/iv", [(ALL, sub(106, *range(5, 15)))]),
    (A9, "regulation/2/b", [(ALL, ("s107",))]),
    (A9, "regulation/2/c", [(REST, ("s108",))]),
    (A9, "regulation/2/d", [(REST, ("s111",))]),
    (A9, "regulation/2/e", [(REST, ("s115",))]),
    (A9, "regulation/2/f", [(REST, ("s129",))]),
    (A9, "regulation/2/g", [(PART, ("s248",))]),
    (A9, "regulation/2/h", [(ALL, ("sch6",))]),
    (A9, "regulation/2/i", [(PART, para(8, 11, 12))]),
    (A9, "regulation/3/a", [(REST, ("s106",))]),
    (A9, "regulation/3/b", [(REST, ("s117",))]),
    (A9, "regulation/3/c", [(ALL, ("s123",))]),
    (A9, "regulation/3/d", [(ALL, ("s124",))]),
    (A9, "regulation/3/e", [(REST, ("s125",))]),
    (A9, "regulation/3/f", [(REST, ("s128",))]),
    (A9, "regulation/3/g", [(PART, ("s231/9/a",))]),
    (A9, "regulation/3/h", [(ALL, ("s243/1/d", "s243/1/e"))]),
    (A9, "regulation/3/i", [(REST, ("s248",))]),
    (A9, "regulation/3/j", [(PART, ("s271/1",))]),
    (A9, "regulation/3/k", [(REST, ("sch8",))]),
    (A9, "regulation/3/l/i", [(ALL, ("sch10/66",))]),
    (A9, "regulation/3/l/ii", [(ALL, ("sch10/68",))]),
    (A9, "regulation/3/l/iii", [(ALL, ("sch10/70",))]),
    (A9, "regulation/4", [(ALL, ("s14",))]),
    # Commencement No. 10, 31 December 2018.
    (A10, "regulation/2", [(ALL, ("s242",))]),
    # Commencement No. 11, 5 February 2019.
    (A11, "regulation/2/a", [(REST, ("s2",))]),
    (A11, "regulation/2/b", [(ALL, ("s11",))]),
    (A11, "regulation/2/c", [(REST, ("s61",))]),
    (A11, "regulation/2/d", [(ALL, ranged("s", 62, 86))]),
    (A11, "regulation/2/e", [(REST, ("s229",))]),
    (A11, "regulation/2/f", [(PART, ("s231",))]),
    (A11, "regulation/2/g", [(PART, ("s243/1/c",))]),
    (A11, "regulation/2/h", [(PART, ("s243/1/h",))]),
    (A11, "regulation/2/i", [(REST, ("s243/1/i",))]),
    (A11, "regulation/2/j/i", [(REST, ("s243/2/a",))]),
    (A11, "regulation/2/j/ii", [(PART, ("s243/2/b",))]),
    (A11, "regulation/2/j/iii", [(ALL, ("s243/2/c",))]),
    (A11, "regulation/2/k", [(REST, ("s270/1",))]),
    (A11, "regulation/2/l", [(PART, ("s271/1",))]),
    (A11, "regulation/2/m", [(ALL, ("sch4",))]),
    (A11, "regulation/2/n", [(ALL, ("sch5",))]),
    (A11, "regulation/2/o", [(ALL, ("sch9/2",))]),
    (A11, "regulation/2/p/i", [(ALL, ("sch10/6/1", "sch10/6/2"))]),
    (A11, "regulation/2/p/ii", [(ALL, ("sch10/53",))]),
    (A11, "regulation/2/p/iii", [(PART, ("sch10/55",))]),
    (A11, "regulation/2/p/iv", [(ALL, ("sch10/61",))]),
    (A11, "regulation/2/p/v", [(ALL, ("sch10/101/3",))]),
    # Commencement No. 12, 22 July 2020.
    (A12, "regulation/2/a", [(ALL, ("s12",))]),
    (A12, "regulation/2/b", [(REST, ("s243/1",))]),
    (A12, "regulation/2/c", [(PART, ("s271/1",))]),
    (A12, "regulation/2/d", [(ALL, ("sch2",))]),
    (A12, "regulation/2/e/i", [(PART, ("sch10/6/4", "sch10/6/5"))]),
    (A12, "regulation/2/e/ii", [(ALL, ("sch10/54",))]),
    (A12, "regulation/2/e/iii", [(ALL, para(10, 56, 57, 58, 59, 60))]),
    (A12, "regulation/2/e/iv", [(PART, (SCHEDULE10_PART8,))]),
]
OMISSION = "uksi/2017/143"
# Later changes recorded against the orders. Only SI 2017/143 touches an
# appointment, by omitting the redundant paragraphs for sections 227 and 228.
LATER_ORDER_CHANGES = {
    A2: [["reg. 2(b)(c)", "omitted", OMISSION, "reg. 2"]],
    A4: [["reg. 6(1)", "word substituted", A5, "reg. 27(a)"], ["reg. 6(2)", "word substituted", A5, "reg. 27(b)"]],
    A5: [["reg. 17(2)", "omitted", A8, "reg. 9(2)"], ["reg. 18", "omitted", A8, "reg. 9(2)"]],
}
OMITTED = {f"{A2}/regulation/2/b", f"{A2}/regulation/2/c"}
LIMITING = ("so far as", "for the purpose", "for the purposes", "except", "to the extent", "in so far", "other than", "only",
            "not already", "remaining purposes")
# Clauses whose readings were split by hand, with the words that justify each part.
MIXED = {
    (A1, "regulation/2/c"): ("section 87", "except subsection (1)(b)"),
    (A1, "regulation/2/j"): ("section 94(9), (11) so far as it applies to section 90(13), and (13) to (16)",),
    (A1, "regulation/2/p"): ("paragraphs 3 to 5, 8 and 9 of Schedule 9", "section 270(1) so far as it relates"),
    (A1, "regulation/2/q"): ("paragraph 63 of Schedule 10", "section 271(1) so far as it relates"),
    (A1, "regulation/2/r"): ("in Part 8 of Schedule 10, the repeals", "section 271(1) so far as"),
    (A2, "regulation/2/l"): ("section 238", "other than subsection (6)(b) and (c)"),
    (A3, "regulation/2/d/vi"): ("subsection (8)(a), (d)(i) so far as it applies to deciding whether to approve the grant "
                                "or renewal of an authorisation, (d)(ii), and (j) to (m)",),
    (A4, "regulation/2/b/ii"): ("subsection (3) so far as it relates to paragraph (b)",),
    (A5, "regulation/11/a/ii"): ("subsection (8) so far as it relates to paragraphs (b) and (c)",),
    (A7, "regulation/2/x"): ("paragraph 6 of Schedule 9", "section 270(1) so far as it relates to that paragraph"),
    (A7, "regulation/4/e"): ("paragraph 62 of Schedule 10, and section 271(1) so far as it relates",),
    (A8, "regulation/2/1/g"): ("paragraph 7", "section 270(1) so far as it relates to that paragraph"),
    (A11, "regulation/2/g"): ("section 243(1)(c)", "so far as it inserts", "paragraph (cza), so far as not already in force",
                              "paragraph (czl)(i) and (ii), so far as not already in force"),
    (A7, "regulation/3/g"): ("in section 243", "in subsection (1)", "paragraph (c), so far as it inserts", "(czm) for all "
                             "remaining purposes", "paragraph (h), so far as", "paragraph (i) so far as it inserts"),
}
# Further words required in individual clauses beyond the provision citation.
NEEDLES = {
    (A5, "regulation/10/a"): "Chapter 1 (bulk interception warrants) so far as not already in force",
    (A5, "regulation/10/b"): "Chapter 3 (bulk equipment interference warrants) so far as not already in force",
    (A6, "regulation/2"): "for all remaining purposes",
    (A3, "regulation/2/e"): "for all remaining purposes",
    (A12, "regulation/2/b"): "subsection (1), so far as not already in force",
    (A9, "regulation/3/k"): "Schedule 8, so far as not already in force",
    (A11, "regulation/2/e"): "section 229 (main oversight functions",
    (A7, "regulation/3/b"): "sections 158 to 174 (bulk acquisition provisions), so far as not already in force",
    (A7, "regulation/3/c"): "sections 200 to 225 (bulk personal dataset provisions), so far as not already in force",
    (A7, "regulation/4/a"): "sections 87 to 96 (retention of communications data), so far as not already in force",
    (A5, "regulation/8/p"): "sections 44 to 51",
    (A11, "regulation/2/d"): "sections 62 to 86",
    (A12, "regulation/2/e/iii"): "paragraphs 56 to 60",
}
# The remaining Investigatory Powers Act 2016 addresses are not appointed for
# every purpose. These are reported rather than inferred.
ABSENT_REMAINDER = ("s102/4", "s231/9", "s243/2/b", "s271/1", "sch10/6/4", "sch10/6/5", "sch10/55")


def path_of(spec):
    if spec == SCHEDULE10_PART8:
        return f"{ACT}/schedule/10/part/8"
    if spec.startswith("sch"):
        head, *rest = spec[3:].split("/")
        return f"{ACT}/schedule/{head}" + (f"/paragraph/{'/'.join(rest)}" if rest else "")
    return f"{ACT}/section/{spec[1:]}"


def clause_needle(scopes):
    """The deepest label of the first scope, as printed in the clause."""
    spec = scopes[0]
    if spec == SCHEDULE10_PART8:
        return "8"
    labels = spec[3:].split("/") if spec.startswith("sch") else spec[1:].split("/")
    return re.escape(labels[-1])


def prior_rows():
    for path, sha in PINS.items():
        if path != ANNUAL:
            require(digest(path) == sha, f"Baseline changed at {path}")
    annual = json.loads(ANNUAL.read_bytes())
    require(annual["as_of"] == DAY and annual["ledger_hashes"][LEDGER.name] == PINS[LEDGER], "Annual receipt changed")
    base = json.loads(BASELINE.read_bytes())
    require(base["as_of"] == DAY and base["in_force_denominator"] is None
            and base["unresolved_by_registration"][ACT] == {"extentUnresolved": 200, "noWholeAuthorityLocated": 14780},
            "Unexpected territory-decisions baseline")
    with gzip.open(PROFILES) as fp:
        profiles = json.load(fp)
    states = {
        (path, t): profiles["results"][idx]
        for path, group in profiles["rows"]
        if path.startswith(ACT + "/")
        for t, idx in zip(TERRITORIES, profiles["profiles"][group], strict=True)
    }
    require(profiles["as_of"] == DAY and len(states) == 24500, "Unexpected Investigatory Powers baseline")
    rows, positive = [], {}
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if ACT.encode() not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            first, day, ordinary, reading, source = states.pop((row["path"], row["territory"]))
            require(source == "annual" and first == row["start"][0] and reading == row["edition_reading"]
                    and day == (row["start"][1] if len(row["start"]) > 1 else ""), "Prior assessment differs")
            if first in PRIOR:
                require(ordinary == "startNeedsReview" == row["ordinary"][0]
                        and row["extent_reading"] == PRIOR[first] and not row["whole_days"]
                        and not row["remainder_days"] and row["reported_later_effects"] is True,
                        "Inconsistent open baseline")
                rows.append(row)
            elif first in (EXACT, BOUND):
                positive[row["path"], row["territory"]] = (first, day)
    require(not states and len(rows) == 14980, "Unexpected open population")
    act = next(a for a in annual["acts"] if a["act"] == ACT)
    return rows, positive, act


def made_day(doc):
    (made,) = [e.get("Date") for e in doc.root.iter(META + "Made")]
    return made


def instruments(s, act):
    """Read every order, its appointing words and each transcribed clause."""
    recorded = {o["item"]: o for o in act["orders"]}
    require(recorded.keys() == ORDERS.keys(), "Different set of commencement regulations")
    words, details = {}, {}
    for si, (number, made) in ORDERS.items():
        doc = s.document(si, "made")
        o = recorded[si]
        require(o["status"] == "read" and o["order_xml"]["sha256"] == doc.digest and made_day(doc) == made == o["made"]
                and o["enabling_acts"] == [ACT], f"Check identity of {si}")
        w = source_words(doc, si)
        require(f"(Commencement No. {number}" in " ".join(w["regulation/1" if si in (A6, A10, A12) else "regulation/1/1"]),
                f"Check title of {si}")
        later = changes(s, o["order_change_feed"], si)
        details[si] = {"made": made, "number": number, "later_effects": sorted(
            [r["affected_label"], r["type"], r["affecting_act"], r["affecting_label"]] for r in later
            if r["type"] != "coming into force" or r["affecting_act"] != si)}
        words[si] = {k: " ".join(v) for k, v in w.items()}
    changed = {si: d["later_effects"] for si, d in details.items() if d["later_effects"]}
    require(changed == LATER_ORDER_CHANGES, f"Review later changes to the orders {changed}")
    omission = source_words(s.document(OMISSION, "made"), OMISSION)
    require(" ".join(omission["regulation/2"]) == ("In regulation 2 of the Investigatory Powers Act 2016 (Commencement "
            "No. 2 and Transitory Provision) Regulations 2017 omit paragraphs (b) and (c).")
            and made_day(s.document(OMISSION, "made")) == "2017-02-10" < "2017-02-13", "Check SI 2017/143")
    require(words[A2]["regulation/2/b"].startswith("section 227 ") and words[A2]["regulation/2/c"].startswith("section 228 "),
            "Check omitted paragraphs")
    return words, details


def appointment_day(words, si, clause):
    for (owner, head), phrase in DAYS.items():
        if owner == si and (clause == head or clause.startswith(head + "/")):
            parent = words[si][head] if head in words[si] else words[si][clause]
            require(phrase in parent and "come" in parent and "into force" in parent, f"Check day words {si} {head}")
            return iso(phrase)
    raise ValueError(f"No appointing day for {si} {clause}")


def events(s, original, words):
    """Expand the transcribed clauses and check each against its source."""
    checks, problems = {}, []
    result = []

    def check(ok, message):
        if not ok:
            problems.append(message)

    seen = set()
    for si, clause, readings in EVENTS:
        check((si, clause) not in seen, f"Duplicate clause {si} {clause}")
        seen.add((si, clause))
        if si == ACT:
            body = text(named(original.root, clause.replace("/", "-")))
            day = ASSENT if clause.endswith("/2") else TWO_MONTHS
        else:
            body = " ".join(v for k, v in words[si].items() if k == clause or k.startswith(clause + "/"))
            day = appointment_day(words, si, clause)
        if (si, clause) in MIXED:
            check(all(n in body for n in MIXED[si, clause]), f"Check mixed clause {si} {clause}")
        elif si != ACT:
            (kind, scopes), = readings
            limited = [t for t in LIMITING if re.search(rf"\b{t}\b", body)]
            if kind == ALL:
                check(not limited, f"Unexpected limitation in {si} {clause}: {limited}")
            elif kind == REST:
                check(any(t in body for t in ("not already", "remaining purposes")), f"Check remainder {si} {clause}")
            else:
                check((limited or body.lower().startswith(("the definition", "in part 8")))
                      and not any(t in body for t in ("not already in force", "remaining purposes"))
                      or "not already in force for that purpose" in body,
                        f"Check limitation in {si} {clause}")
            check((si, clause) in NEEDLES or re.search(rf"\b{clause_needle(scopes)}\b", body),
                  f"Check citation in {si} {clause}")
        if (si, clause) in NEEDLES:
            check(NEEDLES[si, clause] in body, f"Check words of {si} {clause}")
        checks[f"{si}/{clause}"] = body
        for kind, scopes in readings:
            for spec in scopes:
                result.append((day, kind, path_of(spec), f"{si}/{clause}"))
    require(not problems, "; ".join(problems))
    return result, checks


def chapters(original):
    found = {}
    for e in original.root.iter(LEG + "Chapter"):
        if (key := e.get("id", "")) in ("part-6-chapter-1", "part-6-chapter-3"):
            found[key] = [x.get("id") for x in e.iter(LEG + "P1") if x.get("id", "").count("-") == 1]
    require(found == {"part-6-chapter-1": [f"section-{n}" for n in range(136, 158)],
                      "part-6-chapter-3": [f"section-{n}" for n in range(176, 199)]}, "Check Part 6 chapters")


def under(path, root):
    return path == root or path.startswith(root + "/")


def model(addresses, schedule):
    """For each address, the dates on which any part was appointed and the
    first date on which each leaf was appointed for every purpose."""
    leaves = {p for p in addresses if not any(q.startswith(p + "/") for q in addresses)}
    by_leaf = defaultdict(list)
    for leaf in sorted(leaves):
        for day, kind, scope, _ in schedule:
            if under(leaf, scope) and kind != PART:
                by_leaf[leaf].append(day)
    readings = {}
    for path in addresses:
        touch = sorted({day for day, _, scope, _ in schedule if under(path, scope) or under(scope, path)})
        if not touch:
            continue
        mine = [leaf for leaf in leaves if under(leaf, path)]
        complete = [min(by_leaf[leaf]) if by_leaf[leaf] else None for leaf in mine]
        if None in complete:
            readings[path] = (None, touch, sorted(set(c for c in complete if c)))
            continue
        hi = max(complete)
        readings[path] = (EXACT if touch[0] == hi else BOUND, touch, sorted(set(complete)))
    return readings


def basis(path, schedule, day):
    used = sorted({ref for d, _, scope, ref in schedule if (under(path, scope) or under(scope, path)) and d <= day})
    return " + ".join(used)


def exclusions(feed, original_keys, current_keys):
    """Addresses whose present text was substituted or renumbered later. The
    most specific reference of each effect identifies the replaced address."""
    replaced = set()
    for r in feed:
        kind = r["type"]
        if kind == "coming into force" or kind.startswith("word") or kind == "substituted for words":
            continue
        if "substituted" in kind or "renumbered" in kind:
            refs = {p for ref in r["affected_refs"] for p in (ref["path"], ref["up_to"]) if p}
            replaced |= {p for p in refs if not any(q.startswith(p + "/") for q in refs)}
    later = current_keys - original_keys
    return replaced, later


def feed_check(feed, schedule):
    """Every published commencement entry must agree with a transcribed clause and day."""
    starts = [r for r in feed if r["type"] == "coming into force"]
    clauses = defaultdict(set)
    for day, _, _, ref in schedule:
        clauses[ref].add(day)
    explained, missing, stale = 0, [], []
    for r in starts:
        label = r["affecting_label"]
        number = re.match(r"reg\. (\d+)", label)[1]
        ref = f"{r['affecting_act']}/regulation/{number}" + "".join("/" + p for p in re.findall(r"\(([^)]+)\)", label))
        days = {v["day"] for v in r["stages"]}
        if ref in OMITTED:
            stale.append([r["affected_label"], r["affecting_act"], label, sorted(days)])
            continue
        candidates = [k for k in clauses if k == ref or k.startswith(ref + "/") or ref.startswith(k + "/")]
        head, *tail = ref.rsplit("/", 2)
        if not candidates and len(tail) == 2 and all(len(x) == 1 and x.isalpha() for x in tail):
            # A label such as "reg. 2(q)(r)" cites two sibling paragraphs.
            candidates = [k for k in clauses if k in (head + "/" + tail[0], head + "/" + tail[1])]
        if candidates and days <= set().union(*(clauses[k] for k in candidates)):
            explained += 1
        else:
            missing.append((r["affected_label"], ref, sorted(days)))
    return len(starts), explained, missing, stale


def inventory(online=False):
    rows, positive, act = prior_rows()
    s = OfficialSources(CACHE / "official", offline=not online)
    original = s.document(ACT, "enacted")
    current = reviewed_edition(s, ACT, DAY)
    require(read_assent(original) == {"day": ASSENT, "printed_dates": (ASSENT,)}, "Unexpected assent")
    require(original.digest == act["sources"]["original"]["sha256"]
            and current.digest == act["sources"]["dated"]["sha256"], "Act captures changed")
    chapters(original)
    words, details = instruments(s, act)
    schedule, clause_text = events(s, original, words)
    before, after = evidence(original, ACT), evidence(current, ACT)
    original_keys, current_keys = set(before), set(after)
    for _, _, scope, ref in schedule:
        require(scope in original_keys or scope == path_of(SCHEDULE10_PART8), f"Unknown address {scope} in {ref}")
    feed = changes(s, feed_for(s, ACT), ACT)
    starts, explained, unexplained, stale = feed_check(feed, schedule)
    replaced, later = exclusions(feed, original_keys, current_keys)
    readings = model(original_keys, schedule)
    # Agreement with the dated annual results for already resolved pairs.
    agree, differ = Counter(), []
    for (path, t), (kind, day) in sorted(positive.items()):
        if path not in readings or readings[path][0] is None:
            agree["unmodelled"] += 1
            continue
        mine = readings[path][0], readings[path][2][-1]
        if mine == (kind, day):
            agree["same"] += 1
        elif kind == BOUND and mine[1] <= day:
            # A whole start, or an earlier bound, inside the annual bound.
            agree["refinesAnnualBound"] += 1
        else:
            differ.append({"path": path, "territory": t, "annual": [kind, day], "review": list(mine)})
    return dict(s=s, rows=rows, positive=positive, original=original, current=current, details=details,
                schedule=schedule, clause_text=clause_text, before=before, after=after, feed=feed,
                feed_starts=starts, feed_explained=explained, feed_unexplained=unexplained, feed_stale=stale, replaced=replaced,
                later=later, readings=readings, agree=agree, differ=differ)


# Section 272(5) gives an amendment or repeal the extent of the enactment it
# changes. Target extents are not verified here, so every address that is or
# contains such a provision stays open in all four territories. The scan is
# deliberately broad: a false match only leaves a pair open.
AMENDING = re.compile(r"\b(is|are) (amended|repealed|revoked)\b|\bamended as follows\b"
                      r"|\b(substitute|insert|omit)\b|\brepeal")
NAMED_ENACTMENT = re.compile(r"^\W*\w*\W*In (the )?[A-Z][^—]*?\b(Act|Order|Regulations|Measure|Rules)\b"
                             r"( \(Northern Ireland\))? \d{4}"
                             r"|^\W*\w*\W*In (Part|Chapter|section|sections|Schedule|article|regulation) [^—]*?"
                             r"\bof (the|that) (Act|Order)\b")
WHOLE_AMENDING_SCHEDULE = f"{ACT}/schedule/10"


def amending(before):
    """Addresses held open under s.272(5): every enacted address whose text,
    including its parts, carries amending wording; every part of an address
    whose own words amend or name the enactment being amended; and the whole
    of Schedule 10 (minor and consequential provisions)."""
    full = {p: signature(v[0][0])[0] if v[0][0] is not None else "" for p, v in before.items()}
    children = defaultdict(list)
    for p in before:
        q = p.rsplit("/", 1)[0]
        while q.count("/") > 3 and q not in before:
            q = q.rsplit("/", 1)[0]
        if q in before:
            children[q].append(p)

    def own(p):
        text = full[p]
        for c in children[p]:
            if full[c]:
                text = text.replace(full[c], " ")
        return text

    matched = {p for p, text in full.items() if AMENDING.search(text)}
    core = {p for p in matched if AMENDING.search(own(p)) or NAMED_ENACTMENT.search(own(p))}
    held = matched | {p for p in before if any(p == c or p.startswith(c + "/") for c in core)}
    held |= {p for p in before if p == WHOLE_AMENDING_SCHEDULE or p.startswith(WHOLE_AMENDING_SCHEDULE + "/")}
    return held


def words_of(node):
    return re.findall(r"\w+", signature(node)[0])


def decide(inv, online=False):
    s = inv["s"]
    readings, replaced, later, before = inv["readings"], inv["replaced"], inv["later"], inv["before"]
    schedule = inv["schedule"]
    held = amending(before)
    candidates, still, amending_open = [], Counter(), set()
    for row in inv["rows"]:
        path, t = row["path"], row["territory"]
        root = "/".join(path.split("/")[3:5])
        if row["start"][0] == "extentUnresolved":
            still["extentUnresolved"] += 1
            continue
        if path not in before:
            still["laterInsertion"] += 1
            continue
        if any(q.startswith(path + "/") for q in later):
            still["containsLaterInsertion"] += 1
            continue
        if any(under(path, r) or under(r, path) for r in replaced):
            still["substitutedOrRenumbered"] += 1
            continue
        if path in held:
            still["amendsOtherEnactment"] += 1
            amending_open.add(path)
            continue
        reading = readings.get(path)
        if reading is None:
            still["noAppointment"] += 1
            continue
        if reading[0] is None:
            still["purposeLimitedWithoutRemainder"] += 1
            continue
        candidates.append((row, reading[0], reading[2][-1]))
    by_day = defaultdict(list)
    for row, kind, day in candidates:
        by_day[day].append((row, kind))
    resolutions, comparison, scope, changed = [], Counter(), Counter(), set()
    for day, items in sorted(by_day.items()):
        idx = evidence(reviewed_edition(s, ACT, day), ACT)
        for row, kind in items:
            path, t = row["path"], row["territory"]
            versions = idx.get(path, [])
            if len(versions) != 1:
                still["historicalEditionAmbiguous"] += 1
                continue
            node, variant = versions[0]
            shown = read_in(variant, day, t)
            if shown != "displayedWording":
                still["historicalEdition:" + shown] += 1
                continue
            old = before[path][0][0]
            same = node is not None and old is not None and words_of(node) == words_of(old)
            comparison["identical" if same else "differentWording"] += 1
            if not same:
                changed.add((path, day))
            scope[t] += 1
            record = {"act": ACT, "path": path, "territory": t, "prior": row["start"],
                      "basis": basis(path, schedule, day), "start": [kind, day]}
            validate(record, (ACT,))
            resolutions.append(record)
    comparison["changedBeforeStart"] = sorted(map(list, changed))
    require(not any(r["path"] in held for r in resolutions), "An amending provision received a date")
    require(all(p == WHOLE_AMENDING_SCHEDULE or p.startswith(WHOLE_AMENDING_SCHEDULE + "/") or p in held
                for p in amending_open), "Check amending set")
    scope["amendingOpen"] = sorted(amending_open)
    return resolutions, still, comparison, scope


def proof(data, resolutions, readings):
    origin = date.fromisoformat(ASSENT)

    def n(day):
        return (date.fromisoformat(day) - origin).days

    lines = [
        "import UKLaw.Interpretation.ProvisionLifecycle",
        "",
        "open Std.Time UKLaw.Interpretation.ProvisionLifecycle",
        "",
        "namespace InvestigatoryPowers2016Check",
        "",
        "/-- Days are counted from Royal Assent on 29 November 2016. `touch` lists",
        "    every day on which any part of an address was appointed. `leaves` gives",
        "    the first day on which each smallest part was appointed for all",
        "    purposes. A single shared day is an exact start, otherwise the last",
        "    leaf supplies a bound. A leaf with no such day leaves the address open. -/",
        "def assess (touch : List Nat) (leaves : List (Option Nat)) : Option (Bool × Nat) :=",
        "  if leaves.any Option.isNone || leaves.isEmpty || touch.isEmpty then none else",
        "  let hi := leaves.foldl (fun m x => max m (x.getD 0)) 0",
        "  let lo := touch.foldl min hi",
        "  some (lo == hi, hi)",
        "",
        "example : assess [0] [some 0, none] = none := by decide",
        "example : assess [10, 20] [some 20, some 20] = some (false, 20) := by decide",
        "example : assess [20] [some 20] = some (true, 20) := by decide",
        f"private def snapshot : PlainDate := {day_term(DAY)}",
        "",
    ]
    classes = {}
    for r in resolutions:
        kind, touch, complete = readings[r["path"]]
        key = (tuple(n(d) for d in touch), tuple(n(d) for d in complete))
        expected = (str(kind == EXACT).lower(), n(r["start"][1]))
        require(classes.setdefault(key, expected) == expected and kind == r["start"][0], "Contradictory class")
    for (touch, complete), (exact, hi) in sorted(classes.items()):
        leaves = ", ".join(f"some {x}" for x in complete)
        lines.append(f"example : assess [{', '.join(map(str, touch))}] [{leaves}] = some ({exact}, {hi}) := by decide")
    groups = Counter((r["prior"][0], r["start"][0], r["start"][1]) for r in resolutions)
    lines.append("")
    for (old, kind, day), count in sorted(groups.items()):
        d = day_term(day)
        evaluation = f"[{d}] []" if kind == EXACT else f"[] [{d}]"
        lines += [f"-- {count} pairs",
                  f"example : readStart snapshot .{PRIOR[old]} [] [] = .{old} ∧",
                  f"    readStart snapshot .insidePublishedExtent {evaluation} = .{kind} {d} ∧",
                  f"    readOrdinary snapshot (.{kind} {d}) none true = .laterEffectNeedsReview := by decide +kernel"]
    counts = Counter(r["start"][0] for r in resolutions)
    still = sum(data["still_open"].values())
    lines += ["",
              "example : " + " + ".join(str(c) for c in groups.values()) + f" = {len(resolutions)} := by decide",
              f"example : {counts[EXACT]} + {counts[BOUND]} = {len(resolutions)} := by decide",
              f"example : {len(resolutions)} + {still} = {data['baseline_open']} := by decide",
              "", "end InvestigatoryPowers2016Check", ""]
    data["proved_classes"] = len(classes)
    return "\n".join(lines)


def report(d):
    dates = "\n".join(f"| {day} | {v.get(EXACT, 0):,} | {v.get(BOUND, 0):,} |" for day, v in d["dates"].items())
    still = "\n".join(f"| {k} | {v:,} |" for k, v in sorted(d["still_open"].items(), key=lambda x: -x[1]))
    orders = "\n".join(f"* No. {v['number']}: [SI {si[5:]}](https://www.legislation.gov.uk/{si}/made), made {v['made']}"
                       for si, v in d["orders"].items())
    return f"""# Investigatory Powers Act 2016

The [Act as passed](https://www.legislation.gov.uk/{ACT}/enacted) and the [11 December 2026 edition](https://www.legislation.gov.uk/{ACT}/{DAY}) give {d['addresses']:,} ledger addresses. The 2016 ledger and the [consolidated territory profile](../../territory-decisions/REPORT.md) agree on **{d['baseline_open']:,} open address and territory pairs**, {d['baseline_by_reason']['noWholeAuthorityLocated']:,} without whole authority and {d['baseline_by_reason']['extentUnresolved']} with unresolved extent. This review gives **{d['counts'].get(EXACT, 0):,} exact whole starts** and **{d['counts'].get(BOUND, 0):,} dates by which the address had fully started**. It adds no territorial exclusion and dates no provision that amends another enactment. {sum(d['still_open'].values()):,} pairs stay open. Every new date keeps the annual warning about later effects. A historical start says nothing about present force.

| Day | Exact starts | Fully started by |
| --- | ---: | ---: |
{dates}

## Appointments

[Section 272](https://www.legislation.gov.uk/{ACT}/section/272/enacted) starts sections 260–269, 270(2), 271(2)–(4) and 272 at assent, sections 227 and 228 two months later (29 January 2017) and leaves the rest to regulations, with different days for different purposes. Section 272(4) gives UK extent subject to subsection (5), which gives an amendment or repeal the extent of the enactment it changes.

{orders}

The reader transcribes {d['clauses']} appointing clauses into readings for whole, remaining and limited purposes. Each single-reading clause is checked against its own words. A clause read as unrestricted may contain no limiting words, a remainder clause must say "not already in force" or "remaining purposes", and a limited clause must contain a limitation. {len(d['mixed_clauses'])} clauses that combine readings are checked by fixed phrases. All {d['feed_entries']} commencement entries in the [changes feed](https://www.legislation.gov.uk/changes/affected/{ACT}) match a transcribed clause and day{"" if not d['feed_unexplained'] else " except those listed in the receipt"}.

An address starts on one day only if every part was appointed for all purposes on that day and no part was touched earlier. Otherwise the last full appointment of its smallest parts gives a bound. A purpose-limited appointment without a later remainder gives nothing. Section 102(4), section 231(9), section 243(2)(b), section 271(1) and Schedule 10 paragraphs 6(4), 6(5) and 55 are only appointed for limited purposes. Their containers stay open as well. Schedule 10 Part 8 consists of repeal entries without separate addresses, so Schedule 10 as a whole stays open.

The three readings that turn "so far as it relates to paragraph (b)" into a whole start of that paragraph are SI 2018/341 regulation 2(b)(ii) for section 229(3)(b) and SI 2018/652 regulation 11(a)(ii) for section 229(8)(b) and (c). The containing subsections receive only a bound.

## Checks

* The dated edition on each start day must display the address in the relevant territory as ordinary wording. Of the dated pairs, {d['historical_wording'].get('identical', 0):,} match the enacted words and {d['historical_wording'].get('differentWording', 0):,} show different words on the start day ({", ".join(sorted({p[len(ACT) + 1:] + " on " + day for p, day in d['historical_wording']['changedBeforeStart']}))}). The address itself still starts on that day.
* Addresses first inserted later ({d['still_open'].get('laterInsertion', 0):,} pairs), containers holding such insertions and addresses substituted or renumbered later stay open. Their starts depend on the inserting legislation, including the Investigatory Powers (Amendment) Act 2024 and SI 2018/1123.
* The 200 pairs with unresolved extent stay open.
* [Section 272(5)](https://www.legislation.gov.uk/{ACT}/section/272/5/enacted) gives an amendment or repeal the extent of the enactment it changes. Target extents were not verified, so every address that is or contains a provision amending, inserting into, substituting in, omitting from or repealing another enactment stays open in all four territories ({d['still_open'].get('amendsOtherEnactment', 0):,} pairs). The reader finds these by scanning the enacted words of each address, including its parts, and holds the whole of Schedule 10. The scan is deliberately broad, so a few transitional or appeal provisions that only mention a repeal or the word "substitute" are also held. The build fails if any held address receives a date. Held top-level provisions: {", ".join(d['amending_provisions_open']['top_level'])}.
* The model was also run over the {d['annual_agreement'].get('same', 0) + d['annual_agreement'].get('refinesAnnualBound', 0):,} pairs the annual ledger already dated. It gives the same reading and day for {d['annual_agreement'].get('same', 0):,}. For {d['annual_agreement'].get('refinesAnnualBound', 0):,} annual bounds it finds the same or an earlier full start, which is consistent with the bound. Those rows are not open and are not changed. {len(d['annual_differences'])} contradict the annual ledger.

## Drafting observation

[SI 2017/137 regulation 2(b) and (c)](https://www.legislation.gov.uk/uksi/2017/137/regulation/2/made) appointed 13 February 2017 for sections 227 and 228, which section 272(3) had already brought into force on 29 January 2017. [SI 2017/143](https://www.legislation.gov.uk/uksi/2017/143/made), made on 10 February 2017, omitted both paragraphs before that day. The changes feed still lists the omitted paragraph (c) as a commencement entry for section 228. The reader drops both paragraphs and reports the stale feed entries in the receipt. Sections 227 and 228 are not open here in any case.

Python checks the sources, readings and dated editions. Lean checks the {d['proved_classes']} distinct combinations of appointment days, the lifecycle reading of every new date and the totals. [Ledger](resolutions.jsonl.gz) · [Receipt](coverage.json) · [Lean checks](Checked.lean)

| Still open | Pairs |
| --- | ---: |
{still}

~~~sh
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -m audit.investigatory_powers_2016 --expect {OUTPUT} --output .audit-cache/investigatory-powers-2016/replay
~~~
"""


def top(path):
    parts = path[len(ACT) + 1:].split("/")
    return "/".join(parts[:2] if parts[0] == "section" else parts[:4])


def build(online=False):
    inv = inventory(online)
    require(not inv["feed_unexplained"], f"Unexplained commencement entries {inv['feed_unexplained'][:5]}")
    require(not inv["differ"], f"Disagreement with annual results {inv['differ'][:5]}")
    resolutions, still, comparison, scope = decide(inv, online)
    counts = Counter(r["start"][0] for r in resolutions)
    require(sum(counts.values()) + sum(still.values()) == len(inv["rows"]), "Reconcile all rows")
    dates = defaultdict(Counter)
    for r in resolutions:
        dates[r["start"][1]][r["start"][0]] += 1
    used = dict(sorted(inv["s"].used.items()))
    data = {
        "as_of": DAY,
        "act": ACT,
        "in_force_denominator": None,
        "baseline_open": len(inv["rows"]),
        "baseline_by_reason": dict(Counter(r["start"][0] for r in inv["rows"])),
        "addresses": len(set(inv["before"]) | set(inv["after"])),
        "resolved": len(resolutions),
        "counts": dict(counts),
        "still_open": dict(sorted(still.items())),
        "dates": {k: dict(v) for k, v in sorted(dates.items())},
        "territories": {k: v for k, v in scope.items() if k != "amendingOpen"},
        "amending_provisions_open": {
            "reason": "Section 272(5): an amendment or repeal has the extent of the enactment amended. "
                      "Target extents were not verified, so these addresses stay open in all four territories.",
            "top_level": sorted({top(p) for p in scope["amendingOpen"]}),
            "addresses": scope["amendingOpen"],
        },
        "historical_wording": dict(comparison),
        "annual_agreement": dict(inv["agree"]),
        "annual_differences": inv["differ"],
        "feed_entries": inv["feed_starts"],
        "feed_unexplained": inv["feed_unexplained"],
        "feed_omitted_appointments": inv["feed_stale"],
        "clauses": len(EVENTS),
        "mixed_clauses": sorted(f"{a}/{b}" for a, b in MIXED),
        "orders": inv["details"],
        "clause_text": inv["clause_text"],
        "substituted_or_renumbered": sorted(inv["replaced"]),
        "limited_without_remainder": [path_of(x) for x in ABSENT_REMAINDER],
        "sources": used,
        "dependencies": {str(p): digest(p) for p in FILES},
    }
    for spec in ABSENT_REMAINDER:
        reading = inv["readings"].get(path_of(spec))
        require(reading is not None and reading[0] is None, f"Expected an open limited appointment at {spec}")
    return resolutions, data, inv["readings"]


def run(output=OUTPUT, expected=None, online=False):
    resolutions, data, readings = build(online)
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        path = Path(temp)
        with json_lines(path / "resolutions.jsonl.gz") as emit:
            for row in resolutions:
                emit(row)
        checked = path / "Checked.lean"
        checked.write_text(proof(data, resolutions, readings), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", str(checked)], check=True)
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
    parser.add_argument("--online", action="store_true", help="fetch missing official XML (crawl delay respected)")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.online)["counts"])
