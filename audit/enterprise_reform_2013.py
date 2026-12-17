"""Reconcile ERRA 2013 starts, territorial exceptions and later insertions."""
import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from datetime import timedelta
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory

from . import territory_extensions as ext
from .bulk import json_file
from .bulk_inputs import digest
from .enterprise_appointments_2013 import ACT, act_passages, act_terms
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .provision_commencement import day_term
from .provision_versions import edition
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .social_housing_2013 import making_day
from .sources import CACHE, LEG, OfficialSources
from .tax_insertions_2017 import named
from .tax_parts import evidence, signature
from .tax_publications import extract, passage

tp = ext.tp
PROFILE = ext.OUTPUT / "profiles.json.gz"
PROFILE_SHA = "9080cd275f34b872d4e5570df57465e042108e1786b72922c650b45393cb1b2a"
OUTPUT = ext.ROOT / "primary-2013/enterprise-reform"
PINS = Path("audit/enterprise_reform_2013.json")
MODEL = Path("UKLaw/Legislation/EnterpriseReform2013.lean")
RICE = "https://supremecourt.uk/uploads/uksc_2026_0005_0008_judgment_57cbacc166.pdf"
RICE_SHA = "7169335caaa1b288929851cbf027c9219ad2531a54c4c203006409bda23f4e44"
EXACT, BOUND, OUT = "wholeStarted", "fullyStartedBy", tp.OUTSIDE
UK = tp.TERRITORIES
GB, EW, SC, NI = UK[:3], UK[:2], UK[2:3], UK[3:]
JUNE, OCT, DEC = "2013-06-25", "2013-10-01", "2013-12-16"
MARCH, CMA, APR = "2014-03-06", "2014-04-01", "2014-04-06"
BANK, COPY = "2016-04-06", "2016-07-28"
DIGITAL, CONSUMER = "2025-01-01", "2025-04-06"
A = ACT + "/section/"
EXTENT, EARLY = A + "102/", A + "103/"
FIRST, THIRD, FOURTH = "uksi/2013/1455/article/", "uksi/2013/2227/article/", "uksi/2013/2979/article/"
FIFTH, SIXTH = "uksi/2014/253/article/", "uksi/2014/416/article/"
NINTH, TENTH = "uksi/2016/191/article/", "uksi/2016/593/article/"
RENT = "ukpga/1976/80"
ORDERS = ("2013/1455", "2013/2227", "2013/2979", "2014/253", "2014/416",
          "2015/641", "2015/1558", "2016/191", "2016/593")


def address(path):
    require(path.startswith(ACT + "/"), "Wrong owner")
    pieces = path[len(ACT) + 1:].split("/")
    typ, num = pieces[:2]
    require(typ in ("section", "schedule") and num.isdigit(), "Expected an original provision")
    if typ == "schedule" and len(pieces) > 2:
        require(pieces[2] == "paragraph" and pieces[3].isdigit(), "Expected numbered paragraph")
        pieces.pop(2)
    return typ, int(num), *(int(k) if k.isdigit() else 0 for k in (pieces[2:] + ["", ""])[:2])


def extent(key):
    """Section 102 on the reviewed addresses. For containers use the union."""
    typ, n, p, _ = key
    if typ == "section":
        if n <= 6:
            return UK, "1"
        if n <= 24:
            return (UK if n == 23 and p in (0, 3) else GB), "2"
        if n <= 28:
            return UK, "3"
        if n <= 58:
            return UK, "4"
        if n in (60, 61, 63) or (n == 72 and p in (1, 2, 3)):
            return EW, "5/d"
        if n == 66:
            return GB, "5/c"
        if n == 73:
            return UK, "5/a + " + EXTENT + "5/d"
        if n >= 74:
            return (EW if 83 <= n <= 88 or n in (94, 96) else GB if n in (92, 93, 95, 97, 98) else UK), "8"
        return None
    if n <= 3:
        if n == 1 and p in (0, 11):
            return UK, "2/b"
        if n == 2 and (p == 0 or 36 <= p <= 39):
            return UK, "2/c"
        return GB, "2"
    if n == 6:
        if 15 <= p <= 44 or 69 <= p <= 84 or 101 <= p <= 107:
            return GB, "3/a"
        if 52 <= p <= 68 or p == 96 or 108 <= p <= 123 or 127 <= p <= 139:
            return EW, "3/b"
        if 9 <= p <= 14 or 45 <= p <= 51 or 171 <= p <= 180 or 192 <= p <= 209:
            return SC, "3/c"
        if 149 <= p <= 170 or 181 <= p <= 191:
            return NI, "3/d"
    if n == 14:
        if 1 <= p <= 7 or 11 <= p <= 14:
            return GB, "4/a"
        if 8 <= p <= 10 or 20 <= p <= 22:
            return EW, "4/b"
        if 23 <= p <= 29:
            return NI, "4/c"
    if n == 15:
        if p in (2, 3, 7, 13, 41):
            return GB, "4/a"
        if 4 <= p <= 6 or 47 <= p <= 49:
            return EW, "4/b"
        if 53 <= p <= 55:
            return NI, "4/c"
    if 4 <= n <= 15:
        return UK, "3" if n <= 6 else "4"
    if 16 <= n <= 18:
        return EW, "5/d"
    if n == 19:
        return (GB, "5/c") if p in (0, 1, 56, 57, 58, 60, 66) else (EW, "5/d")
    if n == 20 and p == 1:
        return EW, "5/e + " + RENT + "/section/40"
    if n == 21:
        return (UK, "5/a") if p <= 3 else (EW, "5/d")
    return None


def original_clock(key, area):
    """For an original address only. The s.103(1)(i) power can precede a full start."""
    typ, n, p, sub = key
    if typ == "section":
        if 1 <= n <= 6:
            return BOUND, JUNE, EARLY + "2/a"
        if n == 7:
            return BOUND, APR, FIFTH + "3/a + " + FIFTH + "3/b"
        if n in (8, 9, 16):
            return BOUND, APR, FIFTH + "3/" + {8: "c", 9: "d", 16: "e"}[n]
        if n == 19:
            return EXACT, JUNE, FIRST + "2/a"
        if n in (25, 26):
            if n == 25 and p in (1, 2, 4):
                return BOUND, OCT, THIRD + "2/a"
            return BOUND, CMA, SIXTH + "2/1/a" + (" + " + THIRD + "2/a" if n == 25 and not p else "")
        if 29 <= n <= 51 or 54 <= n <= 58:
            if n == 51 and p in (0, 5):
                if area in EW:
                    return None
                return BOUND, CMA, SIXTH + "2/1/b + " + SIXTH + "2/1/e + " + EXTENT + "4/b"
            return BOUND, CMA, SIXTH + "2/1/b"
        if n in (60, 61, 66):
            return BOUND, APR, SIXTH + "3/" + {60: "a", 61: "b", 66: "c"}[n]
        if n == 63:
            return original_clock(("schedule", 17, 0, 0), area)
        if n == 72 and p in (1, 2, 3):
            return (EXACT, JUNE, FIRST + "2/b") if p == 1 else (EXACT, DEC, FOURTH + ("2/a" if p == 2 else "2/b"))
        if n == 73:
            return original_clock(("schedule", 21, 0, 0), area)
        if n == 74:
            return EXACT, COPY, TENTH + "2/1 + " + TENTH + "3 + uksi/2015/1558/article/2"
        if n == 90 and p == 7:
            return BOUND, OCT, THIRD + "2/i"
        return None
    if n == 1 and p in (2, 3):
        return BOUND, MARCH, FIFTH + "2"
    if 1 <= n <= 3:
        return BOUND, APR, FIFTH + "3/" + "fgh"[n - 1]
    if n == 4:
        if (1 <= p <= 18 or 20 <= p <= 28 or (p, sub) == (29, 1) or p in (31, 32, 34, 35, 59, 60)
                or (p == 61 and 1 <= sub <= 4) or 62 <= p <= 65):
            return BOUND, OCT, THIRD + "2/j"
        return BOUND, CMA, SIXTH + "2/1/c"
    if 5 <= n <= 13:
        return BOUND, CMA, SIXTH + "2/1/d"
    if n == 14:
        if 20 <= p <= 22 or (p == 0 and area in EW):
            return None
        return BOUND, CMA, SIXTH + "2/1/e"
    if n == 15:
        return BOUND, CMA, SIXTH + "2/1/f"
    if n == 16:
        return BOUND, APR, SIXTH + "3/d"
    if n == 17:
        if p == 0:
            return BOUND, APR, " + ".join([EARLY + "2/f", FIRST + "2/d", THIRD + "2/m", SIXTH + "3/e"])
        if p in (7, 8):
            return BOUND, JUNE, EARLY + "2/f"
        if p in (9, 20):
            return BOUND, JUNE, FIRST + "2/d"
        if 1 <= p <= 6 or p in (10, 12, 13):
            return BOUND, OCT, THIRD + "2/m"
        if p == 11 or 14 <= p <= 19:
            return BOUND, APR, SIXTH + "3/e"
    if n in (18, 19):
        return BOUND, BANK, NINTH + "2 + " + A + ("71/2" if n == 18 else "71/3")
    if n == 20 and p == 1:
        return EXACT, OCT, FIRST + "3/a"
    if n == 21:
        if p in (1, 2, 3, 4) or (p == 0 and area not in EW):
            return BOUND, JUNE, EARLY + "2/g"
        if p in (0, 5):
            return BOUND, OCT, EARLY + "2/g + " + THIRD + "2/n"
    return None


def original(path, area):
    key = address(path)
    scope = extent(key)
    if scope is None:
        return None
    areas, clause = scope
    if area not in areas:
        return OUT, None, EXTENT + clause
    clock = original_clock(key, area)
    if clock:
        kind, day, basis = clock
        return kind, day, basis + " + " + EXTENT + clause
    return None


def words(node):
    """Compare visible words across link/quote layout. Hash pins preserve full punctuation."""
    return re.findall(r"\w+", signature(node)[0])


def check_text(doc, ref, *fragments):
    body = passage(doc, ref)
    require(all(t in body for t in fragments), f"Review {doc.url} {ref}")


def controls(s, act, current, effects):
    require(read_assent(act) == {"day": "2013-04-25", "printed_dates": ("2013-04-25",)}, "Check assent")
    act_terms(act_passages(act))
    require(words(named(act.root, "section-102")) == words(named(current.root, "section-102")),
            "Extent terms changed")
    check_text(act, "section-102-3", "15 to 44, 69 to 84 and 101 to 107", "52 to 68, 96, 108 to 123 and 127 to 139",
               "9 to 14, 45 to 51, 171 to 180 and 192 to 209", "149 to 170 and 181 to 191")
    check_text(act, "section-102-4", "1 to 7 and 11 to 14", "2, 3, 7, 13 and 41", "8 to 10 and 20 to 22",
               "4 to 6 and 47 to 49", "23 to 29", "53 to 55")
    check_text(act, "section-102-5", "1, 56 to 58, 60 and 66", "72(1) to (3)", "same extent as the provision")
    check_text(act, "section-71-2", "insert the Chapter set out in Schedule 18")
    check_text(act, "section-71-3", "Schedule 19", "has effect")
    check_text(act, "section-24-6", "Section 17, 18, 19 or 20 does not apply to a qualifying disclosure made before")
    check_text(act, "section-19-1", "after subsection (1) insert", "all reasonable steps", "reasonable for the worker")
    target = s.document("ukpga/1996/18", tp.DAY)
    check_text(target, "section-47B-1", "by his employer", "protected disclosure")
    check_text(target, "section-47B-2", "This section does not apply", "worker is an employee", "meaning of Part X")
    check_text(target, "section-47B-3", "extended meaning given by section 43K")
    block, = named(act.root, "section-19-1").iter(LEG + "BlockAmendment")
    require(words(block) == [w for suffix in "ABCDE" for w in words(named(target.root, "section-47B-1" + suffix))],
            "Section 19 insertion differs from s.47B(1A)–(1E)")
    judgment = extract(CACHE / "uksc-judgments" / (sha256(RICE.encode()).hexdigest() + ".pdf"), RICE_SHA)
    require("[2026] UKSC 39" in judgment and "112. As the whole of section 47B does not apply" in judgment
            and "113. We would allow both appeals." in judgment and "Barton Turns Developments Limited" in judgment,
            "Check the conjoined appeals")
    rent = s.document(RENT, OCT)
    check_text(rent, "section-40-5", "shall not extend to Scotland or Northern Ireland")
    check_text(rent, "section-28-3", "If the dwelling-house is in Wales, the authority")
    check_text(act, "schedule-20-paragraph-1", "Rent (Agriculture) Act 1976", "If the dwelling-house is in Wales")
    docs = {}
    for year_number in ORDERS:
        k = "uksi/" + year_number
        doc = docs[year_number] = s.document(k, "made")
        preamble = " ".join(" ".join(doc.root.find(".//" + LEG + "SecondaryPreamble").itertext()).split())
        require("103(3)" in preamble and "Enterprise and Regulatory Reform Act 2013" in preamble,
                f"Check appointment power {k}")
        if year_number != "2015/1558":
            rows = changes(s, feed_for(s, k), k)
            changed = {r["affected_label"] for r in rows if r["type"] != "coming into force"}
            allowed = {"2013/1455": {"art. 3(b)", "art. 4", "art. 4(1)", "art. 4(1)(b)", "art. 4(4)",
                                    "Sch. 3 para. 10"},
                       "2013/2979": {"art. 3", "art. 3A"},
                       "2014/416": {"Sch. para. 16(8)", "Sch. para. 16(8)(e)", "Sch. para. 16(8)(g)"},
                       "2015/641": {"Order"}}
            require(changed == allowed.get(year_number, set()), f"Review changes to {k}")
    check_text(docs["2013/1455"], "article-2", "25th June 2013", "section 19", "section 72(1)",
               "paragraphs 9 and 20 of Schedule 17")
    check_text(docs["2013/1455"], "article-3", "1st October 2013", "paragraph 1 of Schedule 20")
    check_text(docs["2013/2227"], "article-2", "1st October 2013", "section 25(1), (2) and (4)",
               "section 90(7)", "1 to 18, 20 to 28, 29(1), 31, 32, 34, 35, 59, 60, 61(1) to (4), 62 to 65",
               "making and publishing rules", "preparing and issuing guidance",
               "1 to 6, 10, 12 and 13 of Schedule 17", "paragraph 5 of Schedule 21")
    check_text(docs["2013/2979"], "article-2", "16th December 2013", "section 72(2)", "section 72(3)")
    check_text(docs["2014/253"], "article-2", "Paragraphs 2 and 3 of Schedule 1", "6th March 2014")
    check_text(docs["2014/253"], "article-3", "6th April 2014", "section 7(1)", "section 7(2)", "section 8",
               "section 9", "section 16", "Schedule 1", "Schedule 2", "Schedule 3")
    check_text(docs["2014/416"], "article-2", "so far as not already brought into force", "1st April 2014",
               "section 25(3)", "section 26", "sections 29 to 51", "sections 54 to 58", "Schedule 4",
               "Schedules 5 to 13", "paragraphs 1 to 19 and 23 to 29 of Schedule 14", "Schedule 15",
               "transitional provisions and savings")
    check_text(docs["2014/416"], "article-3", "6th April 2014", "section 60", "section 61", "section 66",
               "Schedule 16", "11 and 14 to 19 of Schedule 17")
    check_text(docs["2016/191"], "article-2", "Section 71", "6th April 2016")
    check_text(docs["2016/191"], "article-3", "section 71(3) and Schedule 19")
    check_text(docs["2015/641"], "article-2", "section 74", "6th April 2020")
    check_text(docs["2015/1558"], "article-2", "Commencement No. 8", "is revoked")
    check_text(docs["2016/593"], "article-2", "“commencement date” means 28th July 2016")
    check_text(docs["2016/593"], "article-3", "section 74", "is the commencement date")
    require(str(making_day(docs["2015/1558"].root)) == "2015-07-20" and
            any(r["type"] == "revocation of earlier commencing SI 2015/641" and
                r["affecting_act"] == "uksi/2015/1558" for r in effects), "Check revoked commencement")
    starts = [r for r in effects if r["type"] == "coming into force"]
    require(len(starts) == 912, "Review complete appointment set")
    for clause, wanted in (("2/1/e", {f"Sch. 14 para. {p}" for p in range(1, 30) if not 20 <= p <= 22}),
                           ("2/1/f", {f"Sch. 15 para. {p}" for p in range(1, 56)})):
        actual = [r["affected_label"] for r in starts if r["affecting_path"] == SIXTH + clause and
                  [t["day"] for t in r["stages"]] == [CMA]]
        require(Counter(actual) == Counter(wanted), "Review competition appointments")
    # Article 2(1)(d) names the complete schedules. The affected feed and
    # annotations disagree at the end of Schedule 12. Neither overrides it.
    printed = {f"Sch. {n} para. {p}" for n, last in enumerate((229, 209, 5, 13, 9, 33, 6, 17, 10), 5)
               for p in range(1, last + 1)}
    recorded = [r["affected_label"] for r in starts if r["affecting_path"] == SIXTH + "2/1/d"
                and [t["day"] for t in r["stages"]] == [CMA]]
    require(Counter(recorded) == Counter(printed - {"Sch. 12 para. 17"}), "Schedules 5 to 13 changed")
    check_text(act, "schedule-12-paragraph-17", "section 184", "market investigation reference")
    require(any("Sch. 12 para. 17 in force at 1.4.2014" in " ".join(" ".join(n.itertext()).split())
                for n in current.root.iter(LEG + "Commentary")), "Review Schedule 12 annotation")
    return len(starts)


# Scope is matched independently of the feed's sometimes shortened target URI.
# Each reference names the source paragraph and the receiving family. A new
# child must occur in that source's actual inserted text, and nowhere else
# within the family. The split in Schedule 4A is checked below.
S4 = "schedule/4/paragraph/"
AMENDMENTS = {
    "ukpga/2013/33": {
        "section/67/4": "section/52/4/g", "section/67/5": S4 + "16/7/h",
        "schedule/5/paragraph/2/2": S4 + "35/1/ca", "schedule/5/paragraph/2/3": S4 + "38/5A",
        "schedule/5/paragraph/2/4": S4 + "48/4/c/v", "schedule/8/paragraph/11": "section/52/4/h",
        "schedule/8/paragraph/12": S4 + "16/7/i"},
    "uksi/2015/16": {"regulation/2/3": S4 + "48/4/c"},
    "ukpga/2016/12": {"section/37/3/c": "section/2", "section/37/6": "section/6A"},
    "uksi/2017/447": {"regulation/20/b": S4 + "48/4/c/vi"},
    "ukpga/2019/4": {"section/29/2/a": "section/85/4A", "section/29/2/b": "section/85"},
    "ukpga/2020/27": {
        **{"schedule/3/paragraph/" + src: S4 + dst for src, dst in {
            "2/2/e": "1/1/b", "2/3": "1", "3/2": "3/2A", "3/3": "3", "4/2": "4/1A",
            "5/4": "6/4", "6/b": "9/c"}.items()},
        "schedule/3/paragraph/8": "schedule/4", "section/40/2": S4 + "12",
        "section/40/3": S4 + "13", "section/40/4": S4 + "14"},
    "ukpga/2021/12": {"schedule/7/paragraph/11": S4 + "48/4/c/iic"},
    "ukpga/2023/52": {"schedule/16/paragraph/36/3": S4 + "56"},
    "ukpga/2024/13": {"section/327/1": "section/25/5", "section/327/2": "schedule/4A",
                      **{f"section/106/{i}": S4 + "29" for i in (7, 8, 9)}},
}


def amendment_controls(s, docs):
    def order(number, ref, *words):
        check_text(s.document("uksi/" + number, "made"), ref, *words)
    order("2014/377", "article-2", "1st March 2014", "Part 1 of the Schedule for all purposes")
    order("2014/377", "schedule-part-1", "Schedules 4 and 5")
    order("2014/823", "article-2", "1st April 2014", "section 67(3), (4) and (5)")
    order("2014/2458", "article-3", "1st April 2015", "Schedule 8")
    order("2015/16", "regulation-1", "6th February 2015")
    order("2017/447", "regulation-1", "21 days beginning with the day on which they are made")
    order("2017/842", "regulation-2", "Section 37", "day after the day on which these Regulations are made")
    for k, n, day in (("2017/447", 21, "2017-04-07"), ("2017/842", 1, "2017-08-18")):
        require(str(making_day(s.document("uksi/" + k, "made").root) + timedelta(days=n)) == day,
                f"Check relative appointment {k}")
    order("2019/857", "regulation-2", "15th April 2019", "section 29")
    order("2020/1621", "regulation-2", "on IP completion day", "Schedule 3")
    check_text(s.document("ukpga/2020/1", "enacted"), "section-39-1",
               "“IP completion day” means 31 December 2020 at 11.00 p.m")
    order("2021/1062", "regulation-2", "20th September 2021", "section 40")
    order("2021/748", "regulation-2", "29th June 2021", "Schedule 7")
    energy = docs["ukpga/2023/52"]
    require(read_assent(energy)["day"] == "2023-10-26", "Energy Act assent")
    check_text(energy, "section-334-2", "day on which this Act is passed", "section 204 (including Schedule 16)")
    order("2024/1226", "regulation-1", "1st January 2025")
    order("2024/1226", "regulation-2", "Parts 1 (digital markets) and 2", "section 327", "subsections (1), (3)",
          "Parts 1, 2, and 4 of Schedule 4A")
    order("2025/272", "regulation-2", "6th April 2025", "subsection (2) of section 327", "Part 3 of Schedule 4A")


def amendment_clock(source, path):
    if source.startswith("ukpga/2013/33/"):
        if "/schedule/5/" in source:
            # 1 March insertion, with the remaining CMA provisions appointed in April.
            return BOUND, CMA, "uksi/2014/377/article/2/1/a + " + SIXTH + "2/1/c"
        if "/schedule/8/" in source:
            return BOUND, "2015-04-01", "uksi/2014/2458/article/3/b/v"
        return EXACT, CMA, "uksi/2014/823/article/2/g"
    if source.startswith("ukpga/2020/27/"):
        if "/section/40/" in source:
            return EXACT, "2021-09-20", "uksi/2021/1062/regulation/2/i"
        return EXACT, "2020-12-31", "uksi/2020/1621/regulation/2/r + ukpga/2020/1/section/39/1"
    if source.startswith("ukpga/2024/13/"):
        reg = "uksi/2024/1226/regulation/2/"
        if "/section/106/" in source:
            return BOUND, DIGITAL, reg + "2"
        if source.endswith("/327/1"):
            return EXACT, DIGITAL, reg + "5/b/i"
        one, two = reg + "5/b/ii", "uksi/2025/272/regulation/2/4"
        if path == ACT + "/schedule/4A":
            return BOUND, CONSUMER, one + " + " + two
        if 7 <= int(path.split("/")[6]) <= 10:
            return EXACT, CONSUMER, two
        return EXACT, DIGITAL, one
    return {
        "uksi/2015/16": (EXACT, "2015-02-06", "uksi/2015/16/regulation/1"),
        "ukpga/2016/12": (EXACT, "2017-08-18", "uksi/2017/842/regulation/2"),
        "uksi/2017/447": (EXACT, "2017-04-07", "uksi/2017/447/regulation/1"),
        "ukpga/2019/4": (EXACT, "2019-04-15", "uksi/2019/857/regulation/2/d"),
        "ukpga/2021/12": (EXACT, "2021-06-29", "uksi/2021/748/regulation/2/j"),
        "ukpga/2023/52": (EXACT, "2023-10-26", "ukpga/2023/52/section/334/2/j"),
    }["/".join(source.split("/")[:3])]


def under(path, parent):
    return path == parent or path.startswith(parent + "/")


def displayed(table, path, areas):
    (node, version), = table[path]
    scope = version.scope
    require(node is not None and not scope.suppressed and scope.marker == "ordinary"
            and not scope.issues and scope.extent == areas, f"Check dated display {path}")
    return node


def amendments(s, current, new, effects):
    docs = {o: s.document(o, "enacted" if o.startswith("ukpga/") else "made") for o in AMENDMENTS}
    amendment_controls(s, docs)
    rows = [r for r in effects if r["type"] in ("inserted", "substituted for words")]
    sources = {r["affecting_refs"][-1]["path"]: r for r in rows}
    require(len(rows) == len(sources) == 31 and len(new) == 170, "Review newly numbered addresses")
    receiving = {}
    for owner, refs in AMENDMENTS.items():
        for ref, family in refs.items():
            source = owner + "/" + ref
            row = sources.pop(source)
            require(row["attributes"]["Applied"] == "true", f"Check applied amendment {ref}")
            stages = {v["day"] for v in row["stages"] if v["day"]}
            node = named(docs[owner].root, ref.replace("/", "-"))
            block, = node.iter(LEG + "BlockAmendment")
            text = " " + " ".join(words(block)) + " "
            matches = 0
            for path in sorted(new):
                if not under(path, ACT + "/" + family):
                    continue
                target = displayed(current, path, EW if path.startswith(A + "85/") else UK)
                body = " " + " ".join(words(target)) + " "
                if body not in text:
                    continue
                kind, day, basis = amendment_clock(source, path)
                feed_day = "2014-03-01" if source.startswith("ukpga/2013/33/schedule/5/") else day
                require(feed_day in stages and path not in receiving and body.strip(),
                        f"Ambiguous source or inconsistent date {path}")
                receiving[path] = kind, day, source + " + " + basis
                matches += 1
            require(matches > 0, f"Missing insertion {source}")
    require(not sources and receiving.keys() == new, f"Unchecked insertions {new - receiving.keys()}")
    return receiving


def dated(s, day):
    doc = s.document(ACT, day)
    view = edition(doc.root)
    require(view and view["act"] == ACT and view["scope"] == "whole" and view["edition_selector"] == day,
            f"Check dated selection {day}")
    return doc


def profiles():
    require(digest(PROFILE) == PROFILE_SHA, "Earlier profiles changed")
    with gzip.open(PROFILE) as stream:
        data = json.load(stream)
    cells = {}
    for path, idx in data["rows"]:
        if not path.startswith(ACT + "/"):
            continue
        require(path not in cells, f"Duplicate profile {path}")
        cells[path] = dict(zip(UK, (data["results"][i] for i in data["profiles"][idx]), strict=True))
    require(len(cells) == 4397, "Act inventory changed")
    return cells


def review(s):
    enacted, now = s.document(ACT, "enacted"), dated(s, tp.DAY)
    before, after = evidence(enacted, ACT), evidence(now, ACT)
    effects = changes(s, feed_for(s, ACT), ACT)
    appointments = controls(s, enacted, now, effects)
    inserted = amendments(s, after, after.keys() - before.keys(), effects)
    for n, part in enumerate(((1,), (2, 3, 4, 5, 6), (7, 8, 9, 10), (11,)), 1):
        block = named(now.root, f"schedule-4A-part-{n}")
        require([node.get("id") for node in block.iter(LEG + "P1")] ==
                [f"schedule-4A-paragraph-{p}" for p in part], "Schedule 4A Part boundary changed")
    tables = {day: evidence(dated(s, day), ACT) for day in
              (JUNE, OCT, DEC, MARCH, CMA, APR, BANK, COPY, DIGITAL, CONSUMER)}
    for path, (_, day, _) in inserted.items():
        if day in (DIGITAL, CONSUMER):
            require(words(displayed(tables[day], path, UK)) == words(displayed(after, path, UK)),
                    f"Review inserted text {path}")
    return before, inserted, tables, appointments


def witness(before, tables, path, day):
    """Match the enacted address on the reviewed day. Never date a law from a version marker."""
    key = address(path)
    areas, _ = extent(key)
    # The UK marker inherited from the parent is broader than the operative text.
    if path == ACT + "/schedule/20/paragraph/1" or path.startswith(A + "72/"):
        areas = UK
    scope = tables[day][path][0][1].scope
    fallback = scope.issues == ("conflicting_edition_dates",)
    if fallback:
        require(day < CMA and scope.start == CMA and scope.next_version < CMA,
                "Unexpected date conflict")
    node = displayed(tables[APR if fallback else day], path, areas)
    (old, _), = before[path]
    require(old is not None, f"Ambiguous original node {path}")
    if words(old) == words(node):
        return "confirmedOn6April2014" if fallback else "matchingWords"
    _, n, p, _ = key
    if n == 4 and p in (0, 38, 48):
        return "earlierBankingInsertions"
    if n == 14 and p == 0:
        return "healthParagraphsExcluded"
    if n == 21 and p == 0:
        require(re.sub(r"\s", "", "".join(old.itertext())) == re.sub(r"\s", "", "".join(node.itertext())),
                "Review table cell boundaries")
        return "tableSpacing"
    expected = {(6, i): ["a", "b", "i", "ii"] for i in (29, 44, 107, 148)}
    expected.update({(10, 24): ["a", "b"], (10, 29): ["ba", "i", "ii", "iii", "iv"],
                     (19, 66): ["1", "2", "1", "2"]})
    if p == 0 and n in (6, 10, 19):
        return "nestedLabels"
    a, b = words(old), words(node)
    if n == 10 and p == 29:
        a, b = b, a
    # Numbered in one CLML edition, implicit list numbering in the other.
    labels = []
    i = 0
    for word in b:
        if i < len(a) and word == a[i]:
            i += 1
        else:
            labels.append(word)
    require(i == len(a) and labels == expected.get((n, p)), f"Review differing wording {path}")
    return "nestedLabels"


def ledger(cells, before, inserted, tables):
    require(cells.keys() == before.keys() | inserted.keys(), "Different address populations")
    records, pending, groups, checks, seen = [], Counter(), Counter(), Counter(), set()
    for path, territories in cells.items():
        for area, cell in territories.items():
            code, prior_day, later, _, source = cell
            if code not in tp.OPEN:
                continue
            require(not prior_day and later == "startNeedsReview" and source == "annual", "Changed prior")
            result = inserted[path] if path in inserted else original(path, area)
            if result is None:
                pending["/".join(path.split("/")[3:5])] += 1
                continue
            kind, day, basis = result
            if day and path in before and (path, day) not in seen:
                checks[witness(before, tables, path, day)] += 1
                seen.add((path, day))
            row = {"act": ACT, "path": path, "territory": area, "prior": [code], "basis": basis,
                   "start": [kind, day] if day else [kind]}
            tp.latest.validate(row, (ACT,))
            records.append(row)
            groups[kind, day or "", code, "inserted" if path in inserted else "enacted"] += 1
    require(groups.total() + pending.total() == 12152 and groups.total() == 11661, "Reconcile review totals")
    return records, pending, groups, checks


def study(work):
    s = OfficialSources(CACHE / "official", offline=True)
    before, inserted, tables, starts = review(s)
    require(s.used == json.loads(PINS.read_bytes()), "Official captures changed")
    records, pending, groups, checks = ledger(profiles(), before, inserted, tables)
    data = "".join(json.dumps(row, separators=(",", ":")) + "\n" for row in records)
    (work / "resolutions.jsonl.gz").write_bytes(gzip.compress(data.encode(), mtime=0))
    files = [PROFILE, PINS, MODEL, MODEL.with_name("EnterpriseAppointments2013.lean"),
             Path("UKLaw/Interpretation/AppointedCommencement.lean"),
             *(Path(f"audit/{name}.py") for name in ("enterprise_reform_2013", "enterprise_appointments_2013",
               "provision_versions", "tax_parts", "tax_insertions_2017", "tax_publications", "social_housing_2013",
               "primary_cohort_sources", "primary_commencement", "remote_gambling_2014", "sources",
               "territory_profiles", "territory_extensions", "additional_followups", "commencement_followups"))]
    return {"as_of": tp.DAY, "in_force_denominator": None, "resolved": len(records), "prior_open": 12152,
            "still_open": pending.total(), "unresolved": dict(sorted(pending.items())),
            "appointments": starts, "inserted_addresses": len(inserted), "dated_comparisons": dict(sorted(checks.items())),
            "captures": {**s.used, RICE: RICE_SHA}, "dependencies": {str(p): digest(p) for p in files},
            "groups": [{"kind": k, "day": d, "prior": c, "origin": o, "pairs": n}
                       for (k, d, c, o), n in sorted(groups.items())]}


def proof(inv):
    lines = ["import UKLaw.Legislation.EnterpriseReform2013",
             "open UKLaw UKLaw.Legislation UKLaw.Legislation.EnterpriseReform2013 Std.Time",
             "set_option maxHeartbeats 1500000", "set_option maxRecDepth 8192"]
    for n, last in ((6, 209), (14, 29), (15, 55)):
        for p in range(1, last + 1):
            area = extent(("schedule", n, p, 0))[0]
            term = {EW: "ew", GB: "gb", UK: "uk", SC: "scotland", NI: "northernIreland"}[area]
            lines.append(f"example : competitionArea {n} {p} = some .{term} := by decide +kernel")
            if n == 14:
                is_appointed = original_clock(("schedule", n, p, 0), area[0]) is not None
                lines.append(f"example : aprilSchedule14 {p} = {str(is_appointed).lower()} := by decide +kernel")
    for p in range(1, 12):
        path = f"{ACT}/schedule/4A/paragraph/{p}"
        _, day, _ = amendment_clock("ukpga/2024/13/section/327/2", path)
        lines.append(f"example : scheduleDay {p} = some {day_term(day)} := by decide +kernel")
    lines += [
        f"example : EnterpriseAppointments2013.remainderDay = {day_term(JUNE)} := by decide +kernel",
        f"private def cut : PlainDate := {day_term(JUNE)}",
        f"example : january = {day_term(DIGITAL)} ∧ april = {day_term(CONSUMER)} := by decide +kernel",
        ("private def early : Detriment := { distinctHarm with byEmployer := .established,"
         " disclosureOnOrAfter25June2013 := disclosureDate (some (cut.addDays (-1))) }"),
        'private def action : CMAAction := ⟨january, .established, some (.mergers "22"),',
        "    .established, .ruledOut⟩",
    ]
    examples = {
        "disclosureDate none": "unverified", "disclosureDate (some cut)": "established",
        "personal early": "ruledOut", "directEmployer early": "established", "attributed early": "ruledOut",
        "attributed {distinctHarm with disclosureOnOrAfter25June2013 := .unverified}": "unverified",
        "personal {distinctHarm with reliedOnEmployerAssurance := .ruledOut}": "established",
        "employerViaAttribution {distinctHarm with allReasonableSteps := .established}": "ruledOut",
        "employerViaAttribution {distinctHarm with authorisedAgent := .established, allReasonableSteps := .established}": "established",
        "employer pleaded": "ruledOut", "rejectedOsipovRoute pleaded": "established",
        "failureToHaveRegard action": "established", "duty {action with source := none}": "unverified",
        "duty {action with applies := .unverified}": "unverified",
        "failureToHaveRegard {action with hadRegardToNeedForExpedition := .established}": "ruledOut",
        "failureToHaveRegard {action with hadRegardToNeedForExpedition := .unverified}": "unverified",
        "liveFunction (january.addDays (-1)) (some (.mergers \"22\"))": "ruledOut",
        "liveFunction january (some (.digital \"2\"))": "established",
        "liveFunction (april.addDays (-1)) (some .unfairTrading)": "ruledOut",
        "liveFunction april (some .unfairTrading)": "established",
        'scheduled (.unfairTerms "7" (some 1))': "established",
        'scheduled (.unfairTerms "7" none)': "unverified",
        'scheduled (.misleading "20" (some 1))': "established",
        'scheduled (.water "32")': "established",
        'scheduled (.water "35")': "established",
    }
    for family, ids in (("mergers", "94B 106 116"), ("markets", "166 167C 171 174E"), ("cartel", "190A"),
                        ("competition", "31D 35C 38 40B 51 52 54"), ("water", "31 36"),
                        ("consumerEnforcement", "199 210 211 212"), ("investigatory", "16F"),
                        ("digital", "60 67 91 114")):
        for label in ids.split():
            examples[f'scheduled (.{family} "{label}")'] = "ruledOut"
    for sub in range(2, 6):
        examples[f'scheduled (.unfairTerms "7" (some {sub}))'] = "ruledOut"
    examples['scheduled (.misleading "20" (some 2))'] = "ruledOut"
    for term, answer in examples.items():
        lines.append(f"example : {term} = .{answer} := by decide +kernel")
    for kind in (EXACT, BOUND, OUT):
        counts = [r["pairs"] for r in inv["groups"] if r["kind"] == kind]
        lines += ["-- " + kind, "example : " + " + ".join(map(str, counts)) + f" = {sum(counts)} := by decide +kernel"]
    lines += [f"example : {inv['resolved']} + {inv['still_open']} = {inv['prior_open']} := by decide +kernel"]
    return "\n".join(lines) + "\n"


def report(inv):
    counts = Counter()
    for r in inv["groups"]:
        counts[r["kind"]] += r["pairs"]
    pending = "\n".join(f"| {k} | {v} |" for k, v in inv["unresolved"].items())
    return f"""# Enterprise and Regulatory Reform Act 2013

The [reader](../../../../audit/enterprise_reform_2013.py) resolves **{inv['resolved']:,} of {inv['prior_open']:,} open address and territory pairs** from the [previous profile](../../territory-extensions/REPORT.md). It records {counts[EXACT]:,} whole starts, {counts[BOUND]:,} dates by which a provision had fully started and {counts[OUT]} territorial exclusions. These are historical results. They do not measure current force, decide transitional protection or establish that a power was exercised.

## Appointments and extent

[Section 103](https://www.legislation.gov.uk/ukpga/2013/24/section/103/enacted) allows some instrument-making purposes to start on assent. Earlier operation can coexist with a later date for the remainder. The reader keeps an upper bound where that distinction matters. It checks {inv['appointments']} commencement entries alongside the original Act, made instruments, relevant changes feeds and dated editions.

* [SI 2013/2227 article 2](https://www.legislation.gov.uk/uksi/2013/2227/article/2/made) starts parts of the CMA machinery in October 2013, including limited purposes in Schedule 4 paragraphs 51–53. [SI 2014/416 article 2](https://www.legislation.gov.uk/uksi/2014/416/article/2/made) supplies the remaining competition appointments on 1 April 2014. [Section 102](https://www.legislation.gov.uk/ukpga/2013/24/section/102/enacted) gives distinct territorial lists for Schedules 6, 14 and 15. Schedule 14 paragraphs 20–22 were outside this appointment and confined to England and Wales. The later omission does not fill the gap. It affects both the schedule as a whole and section 51(5) there.
* Article 2(1)(d) expressly covers Schedules 5–13. The changes feed records 530 of their 531 paragraphs. [Schedule 12 paragraph 17](https://www.legislation.gov.uk/ukpga/2013/24/schedule/12/paragraph/17) is missing from those entries. The made order covers it, and the published annotation also gives 1 April 2014.
* [SI 2014/253](https://www.legislation.gov.uk/uksi/2014/253/made) starts two conciliation paragraphs in March and completes the remainder on 6 April. Its claim-specific rules operate separately. [SI 2016/191](https://www.legislation.gov.uk/uksi/2016/191/made) starts section 71. Subsections (2) and (3) bring in Schedules 18 and 19. The latter includes 66 numbered paragraphs and has exceptions to its England and Wales extent.
* Section 72(1)–(3) and Schedule 20 paragraph 1 inherit a broad UK display marker. The reader applies section 102(5)(d) directly and checks the receiving [Rent (Agriculture) Act 1976 sections 28 and 40](https://www.legislation.gov.uk/ukpga/1976/80/2013-10-01) for paragraph 1 under section 102(5)(e). The reference to a dwelling-house in Wales concerns application within that extent. Other agricultural changes still need review.
* [SI 2015/1558](https://www.legislation.gov.uk/uksi/2015/1558/made) revoked the 2020 appointment for section 74 before it took effect. [SI 2016/593 articles 2–3](https://www.legislation.gov.uk/uksi/2016/593/made) give 28 July 2016. The separate savings still matter for individual copies.

The dated text is a cross-check. The reader compares word sequences and identifies nested list numbers, table spacing, banking insertions and the Schedule 14 gap separately. For 36 comparisons where the early edition gives conflicting version dates, the 6 April 2014 text corroborates the address. An XML version start never supplies a commencement date.

For {inv['inserted_addresses']} later addresses the reader checks the actual amending block, receiving family and changes entry. In Schedule 4, the printed paragraph 9(2)(c) uses the shorter receiving key 9/c. Schedule 4 paragraph 48(4)(c) has abbreviated references in the feed. Date checks include [IP completion day](https://www.legislation.gov.uk/ukpga/2020/1/section/39/enacted) at 11 pm on 31 December 2020. The ledger records calendar days only.

## Duties checked in Lean

[Section 19](https://www.legislation.gov.uk/ukpga/2013/24/section/19/enacted) inserted subsections (1A)–(1E) into [Employment Rights Act 1996 section 47B](https://www.legislation.gov.uk/ukpga/1996/18/section/47B). [Section 24(6)](https://www.legislation.gov.uk/ukpga/2013/24/section/24/enacted) and [SI 2013/1455 article 2(a)](https://www.legislation.gov.uk/uksi/2013/1455/article/2/made) make the date of the qualifying disclosure decisive for those routes. A disclosure before 25 June 2013 leaves the pre-existing employer route available. The [Lean model](../../../../UKLaw/Legislation/EnterpriseReform2013.lean) separates attribution, reasonable steps and personal reliance. In [Rice and Treadwell, paragraphs 102–114]({RICE}#page=33), the employee dismissal exclusion reaches the entire section. A distinct earlier detriment needs a separate assessment. The example facts test the legal exclusion and do not determine disclosure, causation or compensation in either appeal.

[Section 25(5) and Schedule 4A](https://www.legislation.gov.uk/ukpga/2024/13/section/327/enacted) require the CMA to consider the need to act as soon as reasonably practicable for listed functions. Competition and digital functions begin on [1 January 2025](https://www.legislation.gov.uk/uksi/2024/1226/regulation/2/made), consumer functions on [6 April 2025](https://www.legislation.gov.uk/uksi/2025/272/regulation/2/made). The model tests each statutory exclusion. Callers must identify the legal source, action and applicable transitional rules. Elapsed time alone cannot establish failure to have regard.

## Remaining questions

{inv['still_open']} pairs remain open. A purpose-specific power, an incomplete agricultural appointment or a later omission cannot supply a whole start. Sections 89–91 include omitted text. The appointment of section 90(7) supports that subsection alone.

| Address family | Open pairs |
| --- | ---: |
{pending}

[Ledger](resolutions.jsonl.gz) · [Coverage and hashes](coverage.json) · [Lean checks](Checked.lean)

Python checks the source joins and open cells. Lean checks the printed territorial exceptions, Schedule 14 gap, Schedule 4A dates, legal examples and grouped arithmetic. To replay offline with the captured sources, run

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.enterprise_reform_2013 --expect {OUTPUT} --output .audit-cache/enterprise-reform-replay
~~~
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        inv = study(work)
        (work / "Checked.lean").write_text(proof(inv))
        subprocess.run(["lake", "env", "lean", "-DwarningAsError=true", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(inv))
        inv["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", inv)
        if expected:
            for path in work.iterdir():
                require(digest(expected / path.name) == digest(path), f"Different {path.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for path in work.iterdir():
                path.replace(output / path.name)
    return inv


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["resolved"])
