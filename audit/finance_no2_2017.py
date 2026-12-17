"""Historical starts and enabler penalties in the Finance (No. 2) Act 2017."""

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
from .commencement_catalogue import source_words
from .finance_scope_2012 import CUE
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .provision_versions import TERRITORIES, edition, index_variants, read_in
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources
from .territory_extensions import match, tp

ACT = "ukpga/2017/32"
TITLE = "Finance (No. 2) Act 2017"
MODULE = "UKLaw.Legislation.FinanceNo2_2017"
MODEL = Path("UKLaw/Legislation/FinanceNo2_2017.lean")
ROOT = Path("results") / str(AS_OF) / "primary-2017"
OUTPUT = ROOT / "finance-no2"
LEDGER = ROOT / "lifecycle.jsonl.gz"
PROFILE = ROOT.parent / "territory-extensions/profiles.json.gz"
FIRST = ROOT / "tax-insertions/resolutions.jsonl.gz"
PINS = {
    LEDGER: "8819acfb312ac0ebd8250a89cfb6c27ca898ad1cc9c4439f449627b8ba617b15",
    PROFILE: "9080cd275f34b872d4e5570df57465e042108e1786b72922c650b45393cb1b2a",
    FIRST: "5a4bfa5151955d9a60ab39b722ae0812491f4f7bbf46a7a8e62b3cbe2b3aa5f3",
}
XML_PIN = "1ce24e0b507d93b1a323da8b2fb6b83a02697afcad280e50e8f2e01a9011348e"
ASSENT, LOANS, FA20, REFORM, FA26 = "2017-11-16", "2018-03-15", "2020-07-22", "2021-06-10", "2026-03-18"
INDIRECT, REVIEWS, REST, EXIT, DIGITAL = "2018-01-01", "2018-04-01", "2019-04-01", "2020-12-31", "2026-04-01"
WHOLE, BY = "wholeStarted", "fullyStartedBy"
DEFAULT = "Interpretation Act 1978 s.4(b)"
PART3 = "s.59(1) and SI 2018/298 reg.2"
REPORTING = "ss.60(4), 61(6) as amended by FA 2026 s.258(7), SI 2026/356 regs.2-3"
VAT = "s.62(6) and SI 2018/261 preamble and reg.1"
RESERVED = "Schedule 14 and s.61(1) removed before appointment, including the original s.61 parent"
PROSPECTIVE = "Prospective annotation or enclosing schedule"
DATES = (ASSENT, LOANS, REFORM, DIGITAL, str(AS_OF))
APPOINTMENTS = (
    "uksi/2018/298",
    "uksi/2021/1079",
    "uksi/2024/422",
    "uksi/2026/356",
    "uksi/2018/261",
    "uksi/2020/1642",
)


def clause(doc, label):
    (node,) = doc.root.findall(f".//*[@id='{label}']")
    return text(node)


def check(doc, expected):
    for label, fragments in expected.items():
        words = clause(doc, label)
        for fragment in fragments:
            require(fragment in words, f"Check {doc.url} {label} {fragment}")


def controls(s):
    enacted = {}
    for item, date in (
        (ACT, ASSENT),
        ("ukpga/2018/3", LOANS),
        ("ukpga/2020/14", FA20),
        ("ukpga/2020/26", "2020-12-17"),
        ("ukpga/2021/26", REFORM),
        ("ukpga/2026/11", FA26),
    ):
        doc = enacted[item] = s.document(item, "enacted")
        require(read_assent(doc) == {"day": date, "printed_dates": (date,)}, item)
    original, f18, f20, post, f21, f26 = enacted.values()
    for date in (ASSENT, str(AS_OF)):
        check(
            s.document("ukpga/1978/30", date),
            {
                "section-4": (
                    "where no provision is made for its coming into force",
                    "receives the Royal Assent",
                )
            },
        )
    # Scan only the enacting text. Quoted replacements can have their own timing.
    cues = [p for p, words in source_words(original, ACT).items() if any(CUE.search(w) for w in words)]
    require(
        set(cues)
        == {"section/" + p for p in ["44/4", "53/6", "57/4", "59/1", "60/4", "61/6", "62/6", "66/4", "68/7"]}
        | {
            "schedule/" + n + "/paragraph/" + p
            for n, ps in {
                "1": "15/a",
                "4": "52/1 55/a 193",
                "5": "34/5 35/2",
                "6": "20 22/2",
                "7": "30/3",
                "13": "10/4",
                "17": "43 45/1 45/3",
            }.items()
            for p in ps.split()
        },
        "Review commencement wording",
    )
    check(
        original,
        {
            "section-44-4": ("treated as having come into force on 23 November 2016",),
            "section-55-1": ("Schedule 13 provides for a penalty",),
            "section-59-1": (
                "This Part comes into force",
                "powers to make regulations",
                "for all other purposes",
            ),
            "section-60-4": ("Subsections (1) to (3) come into force",),
            "section-61-6": ("Subsections (1) to (5) and Schedule 14 come into force",),
            "section-62-6": ("Subsections (3)(a) and (4)", "first regulations under paragraph 6(5)"),
            "section-65": ("Schedule 16 makes provision for penalties",),
            "section-66-4": (
                "This section and Schedule 17 come into force",
                "on the passing of this Act",
                "for all other purposes, on 1 January 2018",
            ),
            "schedule-1-paragraph-15": (
                "paragraph 10",
                "come into force on 6 April 2017",
                "investments made",
            ),
            "schedule-4-paragraph-193": ("Section 5(4) to (6) of CT(NI)A 2015",),
            "schedule-6-paragraph-20": ("comes into force on the day on which this Act is passed",),
            "schedule-6-paragraph-22": ("Section 5(4) to (6) of CT(NI)A 2015",),
            "schedule-7-paragraph-30": ("Section 5(4) to (6) of CT(NI)A 2015",),
        },
    )
    check(
        s.document("ukpga/2015/21", "enacted"),
        {"section-5-4": ("have effect in relation to accounting periods", "appointed financial year")},
    )
    check(
        f18,
        {
            "schedule-1-paragraph-4-2": ("36A",),
            "schedule-1-paragraph-10": ("PART 3A", "35A", "35K"),
            "schedule-2-paragraph-1": ("In Schedule 12 to F(No.2)A 2017", "after paragraph 20 insert", "30"),
        },
    )
    check(
        f20,
        {
            "section-16-2-a": ("6A",),
            "section-16-3": ("1A",),
            "section-16-5-c": ("3A", "3G"),
            "section-17-1": ("1B",),
            "section-17-2": ("Schedule 12", "1A"),
            "section-104-5": ("section 61(6)", "as amended by subsection (4)"),
            "schedule-2-paragraph-38": ("35ZA",),
            "schedule-4-paragraph-23": ("Section 19 of F(No.2)A 2017", "za", "13"),
            "schedule-4-paragraph-42": ("accounting periods beginning on or after 1 April 2020",),
        },
    )
    check(
        post,
        {
            "schedule-2-paragraph-9": ("In section 48 of F(No.2)A 2017", "4A"),
            "section-11-3": ("remaining provisions", "Treasury"),
        },
    )
    check(
        s.document("ukpga/2020/1", "enacted"),
        {"section-39-1": ("“IP completion day” means 31 December 2020",)},
    )
    check(
        s.document("ukpga/2022/3", "enacted"), {"schedule-17-paragraph-32": ("section 61(6)", "paragraph 31")}
    )
    check(
        f21,
        {
            "section-123-2-c": ("tribunal or court defeat", "do not substantively alter"),
            "section-123-2-d-ii": (
                "fewer than 21",
                "50% or more",
                "fewer than 44",
                "11 or more",
                "fewer than 200",
                "25% or more",
                "200 or more",
                "50 or more",
            ),
            "section-123-3": ("the first of condition 1 or condition 2 was met",),
            "section-123-9": ("solely by reason of actions", "before the day on which this Act is passed"),
            "section-123-10": ("other related arrangements before the day",),
            "section-123-12": ("whenever entered into",),
            "schedule-31-paragraph-20": ("PART A1",),
            "schedule-31-paragraph-22": ("21A",),
            "schedule-31-paragraph-23": ("22C",),
            "schedule-31-paragraph-26": ("23A",),
            "schedule-31-paragraph-44": (
                "comes into force on the day on which this Act is passed",
                "45 and 46",
            ),
            "schedule-31-paragraph-46": ("Paragraph 21A of Schedule 17", "commencement date"),
        },
    )
    check(
        f26,
        {
            "section-214-2": ("paragraph 36 of Schedule 17", "become sub-paragraph (i)"),
            "section-216-3-b": ("for paragraphs 39 to 44 substitute",),
            "section-258-6": ("Schedule 14 to F(No.2)A 2017 is repealed",),
            "section-258-7": ("omit subsection (1)", "for “(1)” substitute “(2)”", "omit “and Schedule 14”"),
            "section-258-8": ("subsections (2) to (5)",),
        },
    )
    orders = [s.document(item, "made") for item in APPOINTMENTS]
    part3, old, revision, effective, vat, exit_order = orders
    check(
        part3,
        {
            "regulation-2-1": ("so far as not already brought into force", "1st April 2019"),
            "regulation-2-2": ("amendments made by section 56", "1st April 2018"),
        },
    )
    check(old, {"regulation-2": ("6th April 2024", "61(1) to (5)", "Schedule 14")})
    check(revision, {"regulation-2-2": ("for “2024” substitute “2026”",)})
    check(
        effective,
        {
            "regulation-2": ("1st April 2026", "60(1) to (3) and 61(2) to (5)"),
            "regulation-3": ("revoked", "Regulations 2021", "Regulations 2024"),
        },
    )
    require("6(1), (5)" in text(vat.root.find(".//" + LEG + "SecondaryPrelims")), "VAT enabling power")
    check(vat, {"regulation-1-1": ("come into force on 1st April 2019",)})
    check(
        exit_order,
        {"regulation-9": ("so far as not already in force", "IP completion day", "paragraph 7(3)")},
    )
    effects = {k: changes(s, feed_for(s, k), k) for k in (ACT, *APPOINTMENTS)}
    starts = [e for e in effects[ACT] if e["type"] == "coming into force"]
    require(
        len(effects[ACT]) == 301
        and Counter(e["affecting_act"] for e in starts)
        == {APPOINTMENTS[0]: 12, APPOINTMENTS[1]: 51, APPOINTMENTS[3]: 2},
        "Check appointment inventory",
    )
    external = [
        (k, e["affecting_act"], e["type"], [(st["day"], st["qualification"]) for st in e["stages"]])
        for k, events in effects.items()
        if k != ACT
        for e in events
        if e["affecting_act"] != k
    ]
    require(
        external
        == [
            (APPOINTMENTS[1], APPOINTMENTS[2], "word substituted", [("2024-03-25", "whole")]),
            (APPOINTMENTS[1], APPOINTMENTS[3], "revoked", [("2026-03-24", "whole")]),
            (APPOINTMENTS[2], APPOINTMENTS[3], "revoked", [("2026-03-24", "whole")]),
        ],
        "Check substitution, revocations and other order effects",
    )
    return original, {
        "timing_cues": sorted(cues),
        "effects": {k: len(v) for k, v in effects.items()},
        "commencements": dict(Counter(e["affecting_act"] for e in starts)),
        "order_changes": external,
    }


def enablers(original, dated):
    prefix = "schedule-16-paragraph-"

    def normalized(doc, n):
        return re.sub(r"\s", "", clause(doc, prefix + str(n))).replace("’", "'")

    unchanged = [*range(1, 21), *range(23, 40), 52, 62]
    require(
        all(normalized(original, n) == normalized(dated, n) for n in unchanged),
        "Check wording of Schedule 16",
    )
    check(
        original,
        {
            prefix + k: v
            for k, v in {
                "1": ("a penalty is payable by each person who enabled",),
                "5-3": ("any amounts arising from the adjustments",),
                "6-3": ("a relevant contract settlement", "if no contract settlement has been made"),
                "8-5": ("recommending against",),
                "9-2": ("facilitating", "withdrawing"),
                "10": ("made available", "with a view to T entering"),
                "11": ("in the same capacity",),
                "12-2": ("T or an enabling participant",),
                "13": ("any company in the same group as T",),
                "15": ("not previously been taken into account",),
                "16": ("value added tax", "one bargain"),
                "17": ("which has been assessed",),
                "19": ("assess the penalty", "notify the person", "all reasonable steps"),
                "20": ("30 days beginning with the day",),
                "21-3": ("more than 50%",),
                "22": ("end of 12 months", "request", "material inaccuracy"),
                "23": ("a designated HMRC officer", "must be accompanied by a report"),
                "25-3": ("30 days",),
                "35-3": ("30 days",),
                "38-2": ("before an appeal",),
                "52": ("convicted of an offence",),
                "62-2": ("is to be disregarded",),
            }.items()
        },
    )
    check(
        dated,
        {
            prefix + "21-3": ("fewer than 21", "50% or more", "11 or more", "25% or more", "50 or more"),
            prefix + "22-3": ("first of condition 1 or condition 2",),
        },
    )
    return {"unchanged_paragraphs": unchanged, "compared_before_and_after": [21, 22]}


def added(path):
    """Only invoked for addresses absent from the enacted publication."""
    if path == "section/48/4A":
        return (
            ".imports",
            (BY, EXIT),
            "Taxation (Post-transition Period) Act 2020 Sch.2 para.9(b) and SI 2020/1642 reg.9",
        )
    if path in ("section/19/8/za", "section/19/13"):
        return ".capitalLoss", (BY, FA20), "FA 2020 Sch.4 paras.23,42-46"
    m = re.fullmatch(r"schedule/(11|12|14|16|17)/paragraph/([^/]+)(/.*)?", path)
    require(m is not None, path)
    n, p, suffix = m.groups()
    if n == "14":
        return "(.scheduleNo 14 0)", (), RESERVED
    if n == "11" and re.fullmatch(r"35[A-K]|36A", p):
        return ".loan2018", (BY, LOANS), "FA 2018 Sch.1 paras.4(2),10"
    if n == "12" and p.isdigit() and 21 <= int(p) <= 30:
        return ".loan2018", (BY, LOANS), "FA 2018 Sch.2 para.1"
    if (n == "11" and (p in ("1A", "1B", "35n1") or p == "1" and suffix == "/6A")) or (
        n == "12" and (p == "1A" or p == "1" and re.fullmatch(r"/3[A-G](/.*)?", suffix or ""))
    ):
        return ".loan2020", (BY, FA20), "FA 2020 ss.16-17 and Sch.2 para.38"
    if n == "16":
        if p == "42":
            return "(.scheduleNo 16 42)", (), PROSPECTIVE
        require(p in ("21", "40", "41"), path)
        return ".penaltyChanges", (BY, REFORM), "FA 2021 s.123(2)-(5),(9)-(12)"
    if n == "17":
        if p in ("39", "40", "41") or (p == "36" and suffix in ("/6/b/i", "/6/b/ii")):
            return ".disclosure2026", (BY, FA26), "FA 2026 ss.214(2),216(3)"
        require(p in ("A1", "21A", "22", "22A", "22B", "22C", "23A", "24", "27", "28", "36"), path)
        return ".disclosureChanges", (BY, REFORM), "FA 2021 Sch.31 paras.20-37,44-46"
    raise ValueError(f"Unrecognised insertion at {path}")


def route(path, original):
    """Classify a validated address relative to this Act. Parent readings concern original addresses."""
    if not original:
        return added(path)
    kind, number, *children = path.split("/")
    n = int(number)
    day, basis = (WHOLE, ASSENT), DEFAULT
    if kind == "section":
        require(1 <= n <= 72, path)
        p = int(children[0]) if children and children[0].isdigit() else 0
        subject = f"(.sectionNo {n} {p})"
        if n == 44 and p != 4:
            day, basis = (BY, ASSENT), "s.44(4) and " + DEFAULT
        elif n == 56 and p in (2, 3):
            day, basis = (BY, REVIEWS), PART3 + "(2)"
        elif 48 <= n <= 59:
            day, basis = (BY, REST), PART3
        elif n == 61 and p <= 1:
            day, basis = (), RESERVED
        elif (n == 60 and p <= 3) or (n == 61 and p <= 5):
            day, basis = (WHOLE if p else BY, DIGITAL), REPORTING
        elif path == "section/62/3/b":
            subject = ".vatPower"
        elif n == 62 and p in (0, 3, 4):
            day, basis = (BY, REST), VAT
        elif n == 66:
            day, basis = (BY, INDIRECT), "s.66(4)"
    else:
        require(
            kind == "schedule"
            and 1 <= n <= 18
            and (not children or children[0] == "paragraph" and len(children) > 1),
            path,
        )
        p = int(children[1]) if children else 0
        subject = f"(.scheduleNo {n} {p})"
        if n == 14:
            day, basis = (), RESERVED
        elif p in {2: (0, 59), 12: (0, 2), 16: (0, 42, 43)}.get(n, ()):
            day, basis = (), PROSPECTIVE
        elif n == 1 and p in (0, 10):
            day, basis = (BY, ASSENT), "Sch.1 para.15 and " + DEFAULT
        elif n == 13:
            day, basis = (BY, REST), "s.55(1), " + PART3
        elif n == 17:
            day, basis = (BY, INDIRECT), "s.66(4)"
        elif n in (4, 6, 7):
            basis += f", Sch.{n} para.{ {4: 193, 6: 22, 7: 30}[n] } and CT(NI)A 2015 s.5(4)-(6)"
            if n == 6:
                basis += ", Sch.6 para.20"
    return subject, day, basis


def prior_profiles():
    with gzip.open(PROFILE) as f:
        m = json.load(f)
    require(m["as_of"] == str(AS_OF) and m["acts"][ACT] == TITLE, "Review baseline")
    table = {}
    for path, index in m["rows"]:
        if path.startswith(ACT + "/"):
            for t, idx in zip(TERRITORIES, m["profiles"][index], strict=True):
                require((path, t) not in table, "Duplicate profile")
                table[path, t] = m["results"][idx]
    saved = set()
    with gzip.open(FIRST) as f:
        for record in map(json.loads, f):
            if record["act"] == ACT:
                key = tp.latest.validate(record, (ACT,))
                require(
                    key not in saved
                    and record["start"] == [WHOLE, ASSENT]
                    and table[key][:3] == [WHOLE, ASSENT, "laterEffectNeedsReview"]
                    and table[key][4] == "first",
                    "Check first review",
                )
                saved.add(key)
    require(
        len(saved) == 9332
        and len(table) == 20580
        and {k for k, v in table.items() if v[0] not in tp.OPEN} == saved,
        "Review partition",
    )
    return table


def editions(s, original):
    initial = publication(original, ACT, False)
    require(
        len(initial) == 4659
        and all(len(v) == 1 and v[0]["uri"].endswith("/" + p) for p, v in initial.items()),
        "Original addresses",
    )
    witnesses = {}
    for date in DATES:
        doc = s.document(ACT, date)
        info = edition(doc.root)
        require(
            info
            and info["act"] == ACT
            and info["scope"] == "whole"
            and info["language"] == "en"
            and info["edition_selector"] == date
            and not info["extent_selector"],
            "Check edition",
        )
        seen = set()
        for path, uri, branch, v, _ in index_variants(doc.root, ACT, "")[0]:
            require(
                path not in seen
                and uri.endswith("/" + path)
                and not branch
                and v.scope.extent == TERRITORIES,
                "Edition address or extent: " + path,
            )
            seen.add(path)
            if all(read_in(v, date, t) == "displayedWording" for t in TERRITORIES):
                witnesses.setdefault(path, date)
        if date == str(AS_OF):
            latest = seen
            check(doc, {"schedule-11-paragraph-35n1": ("35ZA",), "section-61-6": ("Subsections (2) to (5)",)})
            wording = enablers(original, doc)
    wording["intermediate_only_addresses"] = sorted(witnesses.keys() - initial.keys() - latest)
    require(
        len(latest) == 4811
        and len(latest - initial.keys()) == 486
        and len(initial.keys() - latest) == 334
        and len(wording["intermediate_only_addresses"]) == 12,
        "Act edition sets changed",
    )
    return set(initial), latest, witnesses, wording


def verify(s, emit):
    for path, h in PINS.items():
        require(digest(path) == h, str(path))
    original, control = controls(s)
    initial, latest, witnesses, wording = editions(s, original)
    require(sha256(json.dumps(s.used, sort_keys=True).encode()).hexdigest() == XML_PIN, "Review XML captures")
    old = prior_profiles()
    seen = set()
    counts, dates, bases, held, groups = (Counter() for _ in range(5))
    recovered, scope, new = Counter(), Counter(), Counter()
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if ACT.encode() not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            path, t = row["path"], row["territory"]
            key = path, t
            require(key not in seen and (path in initial or path in latest), path)
            seen.add(key)
            status, day, ordinary, reading, source = old[key]
            require(reading == row["edition_reading"] and row["reported_later_effects"] is True, path)
            if source == "first":
                continue
            require(
                status in tp.OPEN
                and not day
                and source == "annual"
                and ordinary == "startNeedsReview"
                and row["start"] == [status],
                path,
            )
            rel = path.removeprefix(ACT + "/")
            subject, start, basis = route(rel, path in initial)
            groups[subject, start] += 1
            if not start:
                held[basis] += 1
                continue
            witness = witnesses[path]
            if path not in latest:
                require(witness == ASSENT and status == "extentUnresolved", path)
            else:
                require(status == "noWholeAuthorityLocated", path)
            if path not in initial:
                expected = {LOANS: LOANS, FA20: REFORM, EXIT: REFORM, REFORM: REFORM, FA26: DIGITAL}
                require(witness == expected[start[1]], "Insertion edition: " + path)
                new[start[1]] += 1
            record = {
                "act": ACT,
                "path": path,
                "territory": t,
                "basis": basis,
                "prior": [status],
                "start": list(start),
            }
            require(
                tp.latest.validate(record, (ACT,)) == key and match(record, row) == "laterEffectNeedsReview",
                path,
            )
            emit(record)
            recovered[status] += 1
            scope[witness] += 1
            counts[start[0]] += 1
            dates[" ".join(start)] += 1
            bases[basis] += 1
    require(
        seen == old.keys()
        and {p for p, t in seen} == initial | latest
        and sum(groups.values()) == 11248
        and sum(counts.values()) + sum(held.values()) == 11248,
        "Review coverage",
    )
    return {
        "as_of": str(AS_OF),
        "in_force_denominator": None,
        "registered": ACT,
        "previous_open": 11248,
        "earlier_decisions": 9332,
        "resolved": sum(counts.values()),
        "remaining_open": sum(held.values()),
        "held": dict(held),
        "counts": dict(counts),
        "by_day": dict(dates),
        "by_basis": dict(bases),
        "from_prior": dict(recovered),
        "extent_witnesses": dict(scope),
        "added_address_pairs_by_bound": dict(new),
        "controls": control,
        "wording": wording,
        "sources": s.used,
    }, groups


def proof(record, groups):
    lines = [
        f"import {MODULE}",
        f"open Std.Time {MODULE} {MODULE}.Enablers UKLaw.Interpretation.ProvisionLifecycle",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        """-- A hold leaves the corresponding annual answer unchanged, including unresolved extent.
private def valid (rows : List (Subject × Nat)) (result : Option StartReading) (n : Nat) : Bool :=
  rows.all (fun (x,w) => w > 0 &&
    (if rule x == .hold then result.isNone else result == some (start (rule x)))) &&
  decide ((rows.map Prod.snd).sum = n)""",
    ]
    totals = {}
    for result in sorted({k[-1] for k in groups}):
        decision = "none" if not result else f"(some (.{result[0]} {day_term(result[1])}))"
        rows = [(x, n) for (x, r), n in sorted(groups.items()) if r == result]
        for j in range(0, len(rows), 48):
            batch = rows[j : j + 48]
            total = sum(n for x, n in batch)
            totals.setdefault(result[0] if result else "held", []).append(total)
            lines.extend(
                [
                    "example : valid [",
                    ",\n".join(f"  ({x}, {n})" for x, n in batch),
                    f"] {decision} {total} = true := by decide +kernel",
                    "",
                ]
            )
    for status, n in {**record["counts"], "held": record["remaining_open"]}.items():
        lines.append(f"example : ({totals[status]} : List Nat).sum = {n} := by decide +kernel")
    lines.extend(
        [
            f"example : ({list(record['counts'].values())} : List Nat).sum = {record['resolved']} := by decide +kernel",
            f"example : {record['resolved']} + {record['remaining_open']} = {record['previous_open']} := by decide +kernel",
            f"example : {record['previous_open']} + {record['earlier_decisions']} = 5145 * 4 := by decide +kernel",
            """
-- Schedule 16. Test evidence on both sides of the 2021 change.
private def documentCase : Defeat := ⟨true, true, true, true, none, true⟩
private def firm : Case :=
  ⟨reform, true, true, documentCase,
    [⟨reform, .marketing true true false true true⟩], false, false, false⟩
private def older : Case :=
  { firm with contributions := [⟨assent, .participant true true true⟩] }
private def fiftyPercent : Related := ⟨20, 10, by decide, by decide, true, false, false, false⟩
private def approval : Panel := ⟨true, false, false, false, true⟩
private def absent : Panel := ⟨false, false, false, false, false⟩
private def exampleAssessment : Assessment :=
  ⟨firm, some fiftyPercent, baseLimit (.sameArrangements reform), reform, true, approval, absent⟩

example : review none = none ∧ defeat documentCase = some .document ∧
    defeat ⟨false, true, true, true, some false, true⟩ = none ∧
    defeat ⟨false, true, true, true, some true, false⟩ = some .assessment ∧
    defeat ⟨false, true, true, true, none, true⟩ = some .assessment := by decide +kernel
example : liable older = true ∧ liable firm = true ∧ revised older = false ∧ revised firm = true ∧
    liable {firm with entered := ⟨2017,11,15,by decide⟩} = false ∧
    qualifies (.marketing true true false true false) = false ∧
    qualifies (.financial true true true false) = false ∧
    qualifies (.manager true true true true true) = false ∧
    qualifies (.designer true true (some ⟨true,true,true,true,true⟩)) = false := by decide +kernel
example : assessAndNotify exampleAssessment = true ∧
    assessAndNotify {exampleAssessment with facts := older} = false ∧
    assessAndNotify {exampleAssessment with assessmentDay := ⟨2022,6,10,by decide⟩} = false ∧
    assessAndNotify {exampleAssessment with finalNoticeRoute := ⟨true,true,true,false,true⟩} = false ∧
    reportsIncluded exampleAssessment false true = false := by decide +kernel
private def judicial : Related := ⟨200,1,by decide,by decide,true,false,true,false⟩
example : passesDelay true (some judicial) = true ∧ passesDelay false (some judicial) = false ∧
    passesDelay true (some {fiftyPercent with supportedByReasonableBelief := false}) = false ∧
    passesDelay false (some {judicial with requestedEarlierAssessment := true}) = true := by decide +kernel
private def fee : Share := ⟨1200,200,by decide,.thirdPartyByArrangement,true,false⟩
example : amount [fee,{fee with countedPreviously := true}] [⟨250,true,true,true⟩] = some 750 ∧
    amount [fee] [⟨1100,true,true,true⟩] = none ∧ estimateRoute true false true = false ∧
    estimateRoute true true true = true := by decide +kernel
example : paymentLastDay digital false = some ⟨2026,4,30,by decide⟩ ∧ paymentLastDay digital true = none ∧
    baseLimit (.equivalent digital none) = ⟨2027,4,30,by decide⟩ ∧
    baseLimit (.referralWithNotice digital (some ⟨2026,5,8,by decide⟩)) = ⟨2027,5,8,by decide⟩ ∧
    baseLimit (.referralWithoutNotice ⟨2024,2,29,by decide⟩) = ⟨2025,2,28,by decide⟩ := by decide +kernel
example : lastAssessment reform (some digital) (some reform) none = ⟨2022,6,9,by decide⟩ ∧
    lastAssessment reform (some digital) (some reform) (some digital) = ⟨2027,3,31,by decide⟩ := by decide +kernel
""",
        ]
    )
    for n, least in (
        (2, 1),
        (19, 10),
        (20, 10),
        (21, 11),
        (43, 11),
        (44, 11),
        (45, 12),
        (199, 50),
        (200, 50),
        (201, 50),
    ):
        lines.append(
            f"example : threshold true {n} {least - 1} = false ∧ threshold true {n} {least} = true := by decide +kernel"
        )
    return "\n".join(lines) + "\n"


def report(record):
    rows = "\n".join(
        f"| {k} | {n:,} |" for k, n in sorted(record["by_day"].items(), key=lambda x: x[0].split()[1])
    )
    return f"""# Finance (No. 2) Act 2017

The review resolves **{record["resolved"]:,} of {record["previous_open"]:,} previously open address and territory pairs**
at 11 December 2026. There are {record["counts"][WHOLE]:,} exact starts and {record["counts"][BY]:,} dates by which
the whole address had started. All {record["earlier_decisions"]:,} decisions from the [first review](../tax-insertions/REPORT.md)
stay unchanged. Every new row keeps the annual later-effect warning. Whether a provision
governs a particular case or continues in force remains a separate question.

## Evidence for dates and extent

| Historical reading | Pairs |
| --- | ---: |
{rows}

The [enacted text](https://www.legislation.gov.uk/ukpga/2017/32/enacted) has 4,659 addresses.
The [dated text](https://www.legislation.gov.uk/ukpga/2017/32/2026-12-11) has 4,811, including 486 new ones.
Their union gives 5,145 addresses in the annual ledger. The [reader](../../../../audit/finance_no2_2017.py)
checks the published UK extent and displayed wording for each resolved address in at least
one revised edition, independently of the statutory evidence for its date. The [assent edition](https://www.legislation.gov.uk/ukpga/2017/32/2017-11-16)
recovers {record["from_prior"]["extentUnresolved"] // 4} addresses absent at the snapshot, covering
{record["from_prior"]["extentUnresolved"]:,} pairs. Intermediate editions also contain 12 addresses outside both
endpoints, listed only in the [receipt](coverage.json). The ledger counts parents and children separately.
A parent date concerns the address as first enacted, without backdating later insertions.

* [Interpretation Act 1978 s.4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2017-11-16)
  supplies 16 November 2017 in the absence of another commencement provision. The reader
  checks 22 timing references outside quoted amendments. A tax rule can apply to an accounting period
  that begins on a different day. For example, [Schedule 4 paragraph 193](https://www.legislation.gov.uk/ukpga/2017/32/schedule/4/paragraph/193/enacted),
  Schedule 6 paragraph 22 and Schedule 7 paragraph 30 modify the accounting-period rule in
  [Corporation Tax (Northern Ireland) Act 2015 s.5](https://www.legislation.gov.uk/ukpga/2015/21/section/5/enacted).
  The review dates the 2017 amending directions. It makes no finding about the appointed
  financial year, straddling periods or application of the Northern Ireland rate.
* [Section 44(4)](https://www.legislation.gov.uk/ukpga/2017/32/section/44/enacted) refers in
  the singular to an amendment deemed in force from 23 November 2016, alongside three
  amending subsections. [Schedule 1 paragraph 15](https://www.legislation.gov.uk/ukpga/2017/32/schedule/1/paragraph/15/enacted)
  gives paragraph 10 an April 2017 commencement for one purpose and an investment test
  for others. A common upper bound at assent avoids assigning one retrospective date to all.
* [Section 66(4)](https://www.legislation.gov.uk/ukpga/2017/32/section/66/enacted) starts
  regulation-making at assent, with the balance of s.66 and Schedule 17 on 1 January 2018.
  [Section 59](https://www.legislation.gov.uk/ukpga/2017/32/section/59/enacted) and
  [SI 2018/298 reg.2](https://www.legislation.gov.uk/uksi/2018/298/regulation/2/made)
  split Part 3. Section 56(2)–(3) amendments start by 1 April 2018. Other provisions
  including Schedule 13 via s.55(1) use the Part's outer bound of 1 April 2019.
* [Section 62(6)](https://www.legislation.gov.uk/ukpga/2017/32/section/62/enacted) ties
  subsections (3)(a) and (4) to the first regulations under VATA Schedule 11 paragraph 6(5).
  [SI 2018/261](https://www.legislation.gov.uk/uksi/2018/261/made) expressly uses the power
  and comes into force on 1 April 2019. This establishes an upper bound even without a
  finding of priority. Subsection (3)(b) itself supplies the power at assent.

## Revoked appointment and unresolved dates

[SI 2021/1079 reg.2](https://www.legislation.gov.uk/uksi/2021/1079/regulation/2/made)
originally appointed 6 April 2024. [SI 2024/422](https://www.legislation.gov.uk/uksi/2024/422/made)
substituted 2026 before that day. [Finance Act 2026 s.258(6)–(8)](https://www.legislation.gov.uk/ukpga/2026/11/section/258/enacted)
removed Schedule 14 and s.61(1) on 18 March 2026. The delayed rule in subsection (8)
covers only subsections (2) to (5). [SI 2026/356 regs.2–3](https://www.legislation.gov.uk/uksi/2026/356/made)
revoked both earlier instruments on 24 March and appointed 1 April for ss.60(1)–(3) and
61(2)–(5). This yields 28 exact pairs plus an upper bound for the s.60 parent.
The reader checks the changes to the instruments themselves. Using the Act's 51 earlier
appointment entries alone would miss the revocation.

**{record["remaining_open"]:,} pairs stay open.** The original s.61 parent, s.61(1) and Schedule 14
account for {record["held"][RESERVED]:,}. No whole historical appointment is credited to those addresses.
The other {record["held"][PROSPECTIVE]:,} cover prospective markers on Schedule 2 paragraph 59,
Schedule 12 paragraph 2 and Schedule 16 paragraphs 42–43, their children and the three
enclosing schedules. The reader leaves the conflict with an apparent default start unresolved.
It makes no inference about the status of the rest of Schedule 16 from those markers.

## Added addresses

The {sum(record["added_address_pairs_by_bound"].values()):,} resolved pairs on addresses added since enactment have separate
bounds. The reader matches the inserted subjects to the amending Acts and a later
edition displaying the address. It makes no claim that all subsequent words date from the insertion.

* [Finance Act 2018 Schedules 1–2](https://www.legislation.gov.uk/ukpga/2018/3/schedules/enacted)
  introduced the loan reporting provisions in Schedules 11 and 12. [Finance Act 2020 ss.16–17](https://www.legislation.gov.uk/ukpga/2020/14/section/16/enacted)
  and [Schedule 2 paragraph 38](https://www.legislation.gov.uk/ukpga/2020/14/schedule/2/paragraph/38/enacted)
  added further loan rules. The XML address ending in 35n1 displays paragraph 35ZA.
  [Schedule 4 paragraphs 23 and 42](https://www.legislation.gov.uk/ukpga/2020/14/schedule/4/enacted)
  apply new loss rules to periods from 1 April 2020. Assent on 22 July provides the bound.
* [Taxation (Post-transition Period) Act 2020 Schedule 2 paragraph 9](https://www.legislation.gov.uk/ukpga/2020/26/schedule/2/paragraph/9/enacted)
  added s.48(4A). [SI 2020/1642 reg.9](https://www.legislation.gov.uk/uksi/2020/1642/regulation/9/made)
  completed the applicable start at IP completion, 11 pm on 31 December 2020.
* [Finance Act 2021 s.123](https://www.legislation.gov.uk/ukpga/2021/26/section/123/enacted)
  and [Schedule 31](https://www.legislation.gov.uk/ukpga/2021/26/schedule/31/enacted)
  supply the 10 June 2021 bounds. The information powers have distinct application rules.
  Paragraphs 44–46 of Schedule 31 preserve event-specific limits on the disclosure provisions.
  [Finance Act 2026 ss.214](https://www.legislation.gov.uk/ukpga/2026/11/section/214/enacted)
  and [216](https://www.legislation.gov.uk/ukpga/2026/11/section/216/enacted)
  account for later Schedule 17 addresses including the renumbering at paragraph 36(6)(b).

## Penalties for enablers of defeated tax avoidance

[Section 65](https://www.legislation.gov.uk/ukpga/2017/32/section/65/enacted) introduces
[Schedule 16](https://www.legislation.gov.uk/ukpga/2017/32/schedule/16/2026-12-11).
The [Lean model](../../../../UKLaw/Legislation/FinanceNo2_2017.lean) checks liability per
actor. The document route requires final counteraction. The alternative assessment
route distinguishes a relevant settlement, an ineffective settlement and no settlement.
The model tests five enabling roles, including advice recommending against the design and
withdrawal assistance without a tax purpose. It excludes the taxpayer, qualifying group
companies, pre-assent acts and conduct covered by conviction. Purpose, abuse, reasonable
knowledge and the legally relevant facts remain inputs.

An example uses £1,200 payable to a third party under arrangements with the enabler.
Removing £200 of VAT charged by the enabler and crediting an assessed £250 penalty for
the same conduct leaves £750. The calculation requires the user to supply a just and
reasonable allocation across transactions. Excess credits and discretionary relief remain open.

HMRC's duty to assess and notify depends on the panel route, the designated officer and the
assessment window. Ten defeats among twenty related arrangements meet the new numeric
test but fail the former strict majority. The new rules turn on the actor's conduct from
10 June 2021. They permit earlier related defeats to count and admit a separate tribunal
or court route. A request can remove the delay and replace the threshold extension. The
model also checks the report accompanying a notification and the ordinary 30-day payment
period. It assumes complete evidence and consistent dates. For a representation window
ending at midnight it starts the next period at that boundary. Appeals, discretionary
stays and the sufficiency of evidence require separate review.

## Replay

The [receipt](coverage.json) pins {len(record["sources"])} official XML captures and the inputs to this study.
[Changes](resolutions.jsonl.gz) contain only previously open cells checked against both
the territorial profiles and the annual ledger. [Lean](Checked.lean) checks the selected
subjects, dates, reservations and aggregate multiplicities as well as examples under
Schedule 16. Source extraction and the legal mapping of addresses to subjects remain
outside the kernel.

~~~sh
lake build {MODULE}
uv run --offline --python 3.12 --with 'duckdb==1.4.4' python -B -m audit.finance_no2_2017 --expect {OUTPUT}
~~~
"""


def run(output=OUTPUT, expected=None):
    dependencies = [
        *PINS,
        MODEL,
        Path("UKLaw/Interpretation/Periods.lean"),
        Path("UKLaw/Interpretation/ProvisionLifecycle.lean"),
    ]
    dependencies.extend(
        Path("audit") / (name + ".py")
        for name in (
            "finance_no2_2017",
            "bulk",
            "bulk_inputs",
            "commencement_catalogue",
            "finance_scope_2012",
            "primary_cohort_sources",
            "primary_commencement",
            "provision_assessment",
            "provision_commencement",
            "provision_versions",
            "recovered_appointments",
            "remote_gambling_2014",
            "sources",
            "collect_effects",
            "territory_extensions",
            "territory_profiles",
            "additional_followups",
            "commencement_followups",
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
