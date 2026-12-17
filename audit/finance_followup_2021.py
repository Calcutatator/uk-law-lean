"""Finance Act 2021. Historical commencement at previously unresolved UK addresses."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import clml
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import authority_passages
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .provision_versions import TERRITORIES
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources

ROOT = Path("results") / str(AS_OF) / "primary-2021"
OUTPUT = ROOT / "finance-followup"
WORK = CACHE / "primary-cohorts/2021/finance-followup"
MODULE = "UKLaw.Legislation.FinanceFollowup2021"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
ACT = "ukpga/2021/26"
TITLE = "Finance Act 2021"
IA = "ukpga/1978/30"
FA22 = "ukpga/2022/3"
FA23 = "ukpga/2023/30"
FA24 = "ukpga/2024/3"
FA25 = "ukpga/2025/8"
FA26 = "ukpga/2026/11"
ASSENT = "2021-06-10"
MARCH = "2021-03-09"
PLASTIC = "2022-04-01"
ASSENTS = {FA22: "2022-02-24", FA23: "2023-07-11", FA24: "2024-02-22", FA25: "2025-03-20", FA26: "2026-03-18"}
LEDGER = ROOT / "lifecycle.jsonl.gz"
CAPTURE = ROOT / "source-capture.json"
CONTROLS = ROOT / "order-changes.json"
FILES = (
    LEDGER,
    CAPTURE,
    CONTROLS,
    ROOT / "coverage.json",
    MODEL,
    *map(
        Path,
        (
            "audit/finance_followup_2021.py",
            "audit/primary_cohort.py",
            "audit/primary_commencement.py",
            "audit/provision_assessment.py",
            "audit/provision_versions.py",
            "audit/sources.py",
            "audit/remote_gambling_2014.py",
            "UKLaw/Interpretation/ProvisionLifecycle.lean",
        ),
    ),
)
TIMES = {
    "defaultDay": ASSENT,
    "direct": ASSENT,
    "earlierInstruction": ASSENT,
    "march": MARCH,
    "july": "2021-07-06",
    "distance": "2026-03-31",
    "collective": "2022-08-01",
    "plastics": PLASTIC,
    "diesel": PLASTIC,
    "vatInterest": "2023-01-01",
    "assessmentPower": "2024-11-12",
    "figurePower": "2025-03-28",
}
EXACT = {"defaultDay", "direct", "march", "diesel"}
SKIP = "unresolved"
ORDERS = {
    "2021/1409": (
        260,
        "section 85",
        "10th December 2021",
        "other than section 68(3)",
        "1st April 2022",
        "sections 68(1), (2) and (4) and 80(7)(e)",
        "for all other purposes",
    ),
    "2021/770": (9, "95(3)", "1st July 2021", "exceptions and restrictions", "Part 3 of Schedule 9ZF"),
    "2021/799": (1, "section 131", "5th July 2021", "section 131 of the Finance Act 2021"),
    "2022/874": (23, "paragraph 25 of Schedule 5", "1st August 2022", "amendments made by Schedule 5"),
    "2022/1277": (
        4,
        "120(2)",
        "1st January 2023",
        "Schedule 29",
        "paragraph 3(3)",
        "paragraph 4(1) of Schedule 11",
    ),
    "2022/1278": (
        73,
        "116(3)",
        "1st January 2023",
        "VAT returns",
        "prescribed accounting periods beginning on or after",
    ),
    "2024/130": (2, "95(7)", "1st March 2024", "subject to the exceptions"),
    "2024/440": (120, "116(3)", "6th April 2024", "eligible volunteers", "trustees or partnerships"),
    "2024/1132": (22, "117(2)", "12th November 2024", "purpose of making regulations under paragraph 16(2)"),
    "2025/399": (22, "117(2)", "28th March 2025", "purpose of making regulations under paragraphs 11 and 22(4)"),
    "2026/315": (
        2,
        "95(7)",
        "31st March 2026",
        "section 95(1) of and Schedule 18",
        "so far as not already in force",
    ),
    "2026/370": (
        120,
        "116(3)",
        "1st April 2026",
        "digitally obligated person",
        "2026-27",
        "trustees or partnerships",
        "item 1 of the Table",
        "paragraph 14(1A) or 15(3)",
    ),
}
RATES = (
    (FA23, 329, "200", "210.82"),
    (FA24, 31, "210.82", "217.85"),
    (FA25, 78, "217.85", "223.69"),
    (FA26, 104, "223.69", "228.82"),
)


def text(n):
    return " ".join(" ".join(n.itertext()).split())


def element(doc, key):
    (item,) = [n for n in doc.root.iter() if n.get("id") == key.replace("/", "-")]
    return item


def witness(doc, key, *parts):
    v = text(element(doc, key))
    require(all(q in v for q in parts), f"Recheck {doc.url} {key}")
    return v


def numbered(doc):
    return {
        x.get("IdURI").split(".uk/id/")[-1]: x
        for x in doc.root.iter()
        if x.tag in clml.PROVISIONS and x.get("IdURI")
    }


def compact(n):
    return re.sub(r"[\s“”]", "", "".join(n.itertext())).replace("’", "'")


def original(path):
    kind, number, *tail = path.removeprefix(ACT + "/").split("/")
    require(path.startswith(ACT + "/") and number.isdigit(), path)
    n = int(number)
    default = "Interpretation Act 1978 s.4(b)"
    if kind == "section":
        require(1 <= n <= 136, path)
        j = int(tail[0]) if n in (80, 95, 99) and tail else 0
        invoice = n == 80 and tail in (["7"], ["7", "e"])
        subject = f"sectionOfAct {n} {j} {str(invoice).lower()}"
        if n == 68 or (n == 80 and (not tail or invoice)):
            return subject, SKIP, "SI 2021/1409 exceptions"
        if 42 <= n <= 85:
            return subject, "plastics", "s.85 and SI 2021/1409 regs.3-4"
        if n == 95:
            if j <= 1:
                return subject, "distance", "s.95(6)-(8), SI 2021/770, SI 2024/130 and SI 2026/315 reg.2"
            return subject, "direct", "s.95(6)"
        if n == 96:
            return subject, "direct", "s.96(9)"
        if n == 99 and j == 1:
            return subject, "march", "s.99(2)"
        if n == 131:
            return subject, "july", "s.131(3), SI 2021/799 reg.2, made at 18:22 on 5 July"
        if n in (27, 38, 98) or (n == 99 and j == 0):
            return subject, "earlierInstruction", f"s.{n} and {default}"
    else:
        require(kind == "schedule" and 1 <= n <= 34 and (not tail or tail[0] == "paragraph"), path)
        p = int(tail[1]) if tail and n in (5, 21, 26, 29) else 0
        j = int(tail[2]) if len(tail) > 2 and (n, p) in ((26, 16), (26, 22), (29, 3)) else 0
        subject = f"schedule {n} {p} {j}"
        if n == 5 and p != 25:
            return subject, "collective", "Sch.5 para.25, SI 2022/874 reg.2 and " + default
        if 9 <= n <= 15:
            return subject, "plastics", "Part 2 s.85 and SI 2021/1409 regs.3-4"
        if n == 18:
            return subject, "distance", "s.95(6)-(8), SI 2021/770, SI 2024/130 and SI 2026/315 reg.2"
        if n == 19:
            return subject, "march", "s.99(2)"
        if n == 21:
            if p in (0, 5, 6, 14, 15, 18):
                return subject, SKIP, "Sch.21 overlapping 2022 omissions"
            return subject, "diesel", "s.102(2)"
        if (n, p, j) == (26, 16, 2):
            return subject, "assessmentPower", "s.117, SI 2024/1132 reg.2, pure regulation power"
        if n == 26 and (p == 11 or (p, j) == (22, 4)):
            return subject, "figurePower", "s.117, SI 2025/399 reg.2, pure regulation power"
        if 24 <= n <= 27:
            return subject, SKIP, "purpose-specific penalty directions"
        if n == 29:
            if p == 0 or (p == 3 and j in (0, 3)):
                return subject, SKIP, "SI 2022/1277 excepted VAT matter or parent"
            return subject, "vatInterest", "s.120, SI 2022/1277 reg.2(2)(a)"
        if n == 31:
            return subject, "direct", "Sch.31 paras.44-46"
        if n in (7, 8, 16, 20):
            return subject, "earlierInstruction", f"Sch.{n} and {default}"
    return subject, "defaultDay", default


def start(rule):
    if rule == SKIP:
        return ()
    return ("wholeStarted" if rule in EXACT else "fullyStartedBy", TIMES[rule])


def appointments(sources, capture, effects):
    controls = json.loads(CONTROLS.read_bytes())["orders"]
    selected = [r for r in effects if r["type"] == "coming into force"]
    require(
        Counter(x["affecting_act"] for x in selected) == {"uksi/" + k: v[0] for k, v in ORDERS.items()},
        "New appointment",
    )
    result = {}
    for label, (_, power, *phrases) in ORDERS.items():
        act = "uksi/" + label
        d = sources.document(act, "made")
        require(reference(d) == capture["orders"][act], act)
        preamble = text(next(d.root.iter(LEG + "SecondaryPreamble")))
        maker = "The Commissioners for Her Majesty’s Revenue and Customs" if label == "2021/799" else "Treasury"
        require(TITLE in preamble and power in preamble and maker in preamble, act + " preamble")
        body = text(next(d.root.iter(LEG + "Body")))
        require(all(t in body for t in phrases), act + " appointments")
        made = next(d.root.iter(META + "Made"))
        if label == "2021/799":
            require(made.get("Date") == "2021-07-05" and made.get("Time") == "18:22:00", act)
        rows = changes(sources, controls[act], act)
        require(controls[act]["complete"] and not any(d.root.iter(META + "CorrectionSlip")), act)
        if label == "2021/770":
            require(
                len(rows) == 9
                and [
                    (x["affecting_act"], x["affected_label"], x["type"])
                    for x in rows
                    if x["type"] != "coming into force"
                ]
                == [("uksi/2021/1164", "reg. 5-8", "omitted")],
                act,
            )
        else:
            require(not rows, act + " changed")
        result[act] = {
            **reference(d),
            "made": dict(made.attrib),
            "control": controls[act],
            "stages": [r["id"] for r in selected if r["affecting_act"] == act],
        }
    for act in ("uksi/2021/1417", "uksi/2021/1164"):
        d = sources.document(act, "made")
        if act.endswith("1164"):
            witness(d, "regulation/35", "Omit regulations 5 to 8")
            witness(d, "regulation/36", "Any notice published under regulation 8")
        else:
            witness(d, "regulation/5", "packaging components", "single-use")
        control = feed_for(sources, act)
        require(control["complete"] and not changes(sources, control, act), act)
        result[act] = {**reference(d), "control": control}
    return result


def financial_notices(enacted, early, dated, effects):
    phrase = (
        "the period beginning with the date on which this Schedule comes into force and ending with 31 March 2022"
    )
    words = {}
    for doc in (enacted, early, dated):
        section = element(doc, "section/126")
        require(
            any(x is section for x in next(doc.root.iter(LEG + "Body")).iter(LEG + "P1")),
            "Expected a standalone section",
        )
        n = element(doc, "section/126/8")
        require(
            phrase in text(n)
            and n in list(section.iter(LEG + "P2"))
            and not any(n in list(x.iter()) for x in section.iter(LEG + "BlockAmendment")),
            "Wording is not a host subsection",
        )
        words[doc.url] = {"sha256": doc.digest, "text": text(n)}
    witness(enacted, "section/126/7", "31 January following the end")
    witness(enacted, "section/126/9", "amendments made by subsections (2) to (4)")
    require(
        not list(enacted.root.iter(META + "CorrectionSlip"))
        and not any(re.match(r"s\. 126\b", x["affected_label"]) for x in effects),
        "Check correction or effect",
    )
    pdf = WORK / "ukpga_20210026_en.pdf"
    require(digest(pdf) == "485737a31650d7ba6e82b06feaf4dd6bba32ca2b1344f60359aa38730058d662", "Print changed")
    page = " ".join(
        subprocess.check_output(["pdftotext", "-layout", "-f", "85", "-l", "85", pdf, "-"], text=True).split()
    )
    require(
        page.startswith("Finance Act 2021 (c. 26) 75")
        and "(a) " + phrase + ", and (b)" in page
        and "127 Collection of tax debts" in page,
        "Check printed page",
    )
    context = []
    for f, key, excerpt, sha in [
        (
            "ch232050.html",
            "hmrc-internal-manuals/compliance-handbook/ch232050",
            "applies from 10 June 2021",
            "b4fa49f12e7ddf503237115f5e21796744d6319580f04509543754003aa644e4",
        ),
        (
            "reports.html",
            "government/publications/hm-revenue-and-customs-financial-institution-notice-powers",
            "covers 1 July 2021 to 31 March 2022",
            "441c6c4d982906ec6d4888a4a8ca71aa0066524b34d0969f125b73675218be34",
        ),
    ]:
        file = WORK / f
        require(digest(file) == sha and excerpt in file.read_text(), key)
        context.append({"url": "https://www.gov.uk/" + key, "sha256": sha, "words": excerpt})
    return {
        "path": ACT + "/section/126/8",
        "wording": phrase,
        "editions": words,
        "print": {
            "url": f"{TNA}/{ACT}/pdfs/{pdf.name}",
            "sha256": digest(pdf),
            "printed_page": 75,
            "pdf_page": 85,
            "text": phrase,
        },
        "context": context,
        "listed_slips": [],
        "named_effects": [],
        "host_start": ASSENT,
        "reporting_period_start": None,
        "first_end": "2022-03-31",
        "first_deadline": "2023-01-31",
    }


def timing_evidence(enacted, early, ia):
    require(
        read_assent(enacted)["day"] == ASSENT and TITLE in text(element(enacted, "section/136")),
        "Act title or assent",
    )
    witness(
        ia,
        "section/4",
        "where no provision is made",
        "at the beginning of the day on which the Act receives the Royal Assent",
    )
    witness(ia, "section/22", "to any Act passed after the commencement of this Act")
    witness(ia, "section/26", "1st January 1979")
    passages = authority_passages(enacted, ACT)[0]
    cues = {p: t for p, t in passages.items() if re.search("into force", t, re.IGNORECASE)}
    application = {
        p: t
        for p, t in passages.items()
        if re.search(
            r"have effect|has effect|appl(?:ies|y) (?:to|in relation|only)|treated as having|deemed always",
            t,
            re.IGNORECASE,
        )
    }
    require((len(passages), len(cues), len(application)) == (3796, 48, 210), "Review host timing statements")
    for k, value in {
        "section/38/3": "21 July 2020",
        "section/85/1/a": "Treasury may by regulations appoint",
        "section/95/6": "day on which this Act is passed",
        "section/95/7": "all remaining purposes",
        "section/99/2": "9 March 2021",
        "section/102/2": "1 April 2022",
        "section/116/3": "Schedules 24 and 25",
        "section/117/2": "Schedule 26",
        "section/118/2": "Schedule 27",
        "section/120/2": "Schedule 29",
        "section/131/3": "Commissioners may by regulations",
        "schedule/5/paragraph/25/1": "amendments made by this Schedule",
        "schedule/20/paragraph/6/2/a": "IP completion day",
        "schedule/31/paragraph/44": "subject to paragraphs 45 and 46",
    }.items():
        require(value in cues[k], k)
    for n in (45, 46):
        witness(enacted, f"schedule/31/paragraph/{n}", "applies only", "on or after the commencement date")
    witness(enacted, "section/95/6", "subsection (1) and Schedule 18", "subsections (2) to (5)", "(7) and (8)")
    witness(enacted, "schedule/26/paragraph/11", "may by regulations amend this Part")
    witness(enacted, "schedule/26/paragraph/16/2", "HMRC may by regulations")
    witness(enacted, "schedule/26/paragraph/22/4", "Regulations under this Schedule may include")
    part = element(enacted, "part/2")
    require(
        [n.get("id") for n in part.iter(LEG + "P1") if n.get("id", "").startswith("section-")]
        == [f"section-{n}" for n in range(42, 86)],
        "Part 2 boundary",
    )
    for n in range(9, 16):
        witness(enacted, f"schedule/{n}", "Plastic packaging tax")
    prospective = [f"schedule/{a}/paragraph/{b}" for a, b in [(2, 6), (28, 8), (33, 9)]]
    for k in prospective:
        require(element(early, k).get("Status") == "Prospective", k)
    for k in ("section/126", "section/129"):
        (group,) = [x for x in early.root.iter(LEG + "P1group") if element(early, k) in list(x)]
        require(group.get("RestrictStartDate") == ASSENT, k)
    return {"into_force": cues, "applications": application, "prospective_despite_default": prospective}


def additional_evidence(enacted, dated, later, effects, fa22dated):
    fa22, fa26 = later[FA22], later[FA26]
    witness(
        enacted,
        "section/43",
        "produced in the United Kingdom",
        "imported into the United Kingdom",
        "subject to section 52",
    )
    witness(enacted, "section/44", "the person who produces", "the person on whose behalf")
    witness(enacted, "section/45", "£200 per metric tonne", "proportionately reduced")
    witness(enacted, "section/47", "less than 30%", "it is finished", "unless it is shown that it does not")
    witness(enacted, "section/85", "on or after 1 April 2022")
    witness(fa22, "section/84", "Schedule 12", "Part 2 of FA 2021")
    witness(fa22, "schedule/12/paragraph/2", "neither registered nor liable to be registered")
    witness(dated, "section/43/2A", "neither registered nor liable to be registered")
    witness(dated, "section/45", "£228.82")
    witness(fa26, "section/105", "attributed recycled plastic")
    witness(
        fa26, "section/107", "on the day on which this Act is passed", "power to make regulations", "1 April 2027"
    )
    witness(dated, "section/47", "attributed recycled plastic")
    rates = {PLASTIC: 20000}
    for act, n, previous, current in RATES:
        year = act.split("/")[1]
        witness(
            later[act],
            f"section/{n}",
            "section 45(1)",
            "£" + previous,
            "£" + current,
            "on or after 1 April " + year,
        )
        rates[year + "-04-01"] = int(current.replace(".", ""))
    require(
        {
            r["affecting_act"]
            for r in effects
            if r["affected_label"] == "s. 45(1)" and r["type"] == "sum substituted"
        }
        == set(ASSENTS) - {FA22},
        "Changed rate history",
    )
    witness(fa22, "section/76/2", "Part 1 of Schedule 11 comes into force on 1 April 2022")
    witness(fa22, "schedule/11/part/2", "Schedule 21 to FA 2021", "are omitted")
    require(
        element(fa22dated, "schedule/11/paragraph/10").get("RestrictStartDate") == ASSENTS[FA22],
        "2022 omission date",
    )
    omitted = [r for r in effects if r["affecting_act"] == FA22 and r["affected_label"].startswith("Sch. 21")]
    require(
        len(omitted) == 11
        and all(x["type"] == "omitted" and [s["day"] for s in x["stages"]] == [PLASTIC] for x in omitted),
        "2022 omissions",
    )
    witness(later[FA23], "section/349/11/d", "section 129")
    witness(
        fa26, "schedule/17/paragraph/56/1", "paragraph 55", "(4) and (5) of paragraph 24 of Schedule 24 to FA 2021"
    )
    indexed = [r for r in effects if r["affecting_act"] == FA26 and r["affecting_label"] == "Sch. 17 para. 56"]
    require(
        {x["affected_label"] for x in indexed} == {"Sch. 24 para. 24(4)(5)", "Sch. 24 para. 55(4)(5)"},
        "Index labels changed",
    )
    for doc in (enacted, dated):
        ids = {n.get("id") for n in element(doc, "schedule/24").iter(LEG + "P1")}
        require("schedule-24-paragraph-24" in ids and "schedule-24-paragraph-55" not in ids, "Target paragraphs")
    return {
        "pence_per_tonne": rates,
        "omissions": [r["affected_label"] for r in omitted],
        "omitting_provision": reference(fa22dated),
        "index_discrepancy": {x["id"]: x["affected_label"] for x in indexed},
    }


def later_rules(paths, orig, dated, later, effects):
    n = numbered(dated)
    notes = {x.get("id"): text(x) for x in dated.root.iter(LEG + "Commentary") if x.get("Type") == "F"}
    matches = {x["id"]: x for x in effects if x["affecting_act"] == FA22}
    inserted = numbered(later[FA22])
    rules = {}
    for p in sorted(paths):
        part, number, *_ = p.removeprefix(ACT + "/").split("/")
        if part == "schedule" and number in ("24", "25", "26"):
            rules[p] = ("unidentified", SKIP, "later penalty provision")
            continue
        if part == "section" and number in ("49", "49A", "49B"):
            rules[p] = ("possibleFuture", SKIP, "FA 2026 s.107 split purposes")
            continue
        require(
            (part == "schedule" and number == "13")
            or (part == "section" and number in ("43", "50", "55", "63", "71", "84")),
            p,
        )
        x = n[p]
        number = x.find(LEG + "Pnumber")
        (tag,) = {a.get("CommentaryRef") for a in number.iter() if a.get("CommentaryRef") in notes}
        event = matches[tag]
        require([s["day"] for s in event["stages"]] == [ASSENTS[FA22]] and "24.2.2022" in notes[tag], p)
        key = event["affecting_refs"][-1]["path"]
        require(key.startswith(FA22 + "/schedule/12/paragraph/"), key)
        if p == ACT + "/section/71/2/a":
            require(
                key.endswith("/6/3/b")
                and "renumbered" in event["type"]
                and "after “if” insert" in text(inserted[key]),
                key,
            )
            require(
                "it were liable to pay the amount instead of P" in text(x)
                and "as if it were liable to pay the amount instead of P" in text(element(orig, "section/71/2")),
                p,
            )
        else:
            require(compact(x) in compact(inserted[key]), p)
        rules[p] = ("insertedPackaging", "plastics", f"{key} ({tag}), FA 2021 s.85 and SI 2021/1409 regs.3-4")
    require(
        Counter(v[0] for v in rules.values())
        == {"insertedPackaging": 24, "possibleFuture": 37, "unidentified": 34},
        "Later-only inventory",
    )
    return rules


def verify(sources, emit=None):
    from .commencement_followups import match, validate

    capture = json.loads(CAPTURE.read_bytes())
    registered = capture["acts"][ACT]
    enacted = sources.document(ACT, "enacted")
    early = sources.document(ACT, ASSENT)
    dated = sources.document(ACT, str(AS_OF))
    ia = sources.document(IA, ASSENT)
    require(
        registered["original"] == reference(enacted)
        and registered["dated"] == reference(dated)
        and registered["title"] == TITLE,
        "Cohort mismatch",
    )
    require(
        early.digest == "5dd21a74314829be6772bcdfbf91b6eff1e96c27e58a8a3f0816cf25be285091"
        and ia.digest == "9684100f6ed5d6e99e39cbc0083b826f480238235941388bb0b62aa05467ffd7",
        "Review assent-day sources",
    )
    effects = changes(sources, registered["effects"], ACT)
    require(registered["effects"]["complete"] and len(effects) == 801, "Effects changed")
    orders = appointments(sources, capture, effects)
    timing = timing_evidence(enacted, early, ia)
    notices = financial_notices(enacted, early, dated, effects)
    later = {a: sources.document(a, "enacted") for a in ASSENTS}
    for a, doc in later.items():
        require(read_assent(doc)["day"] == ASSENTS[a], a)
    checks = additional_evidence(enacted, dated, later, effects, sources.document(FA22, str(AS_OF)))
    old = publication(enacted, ACT, False)
    today = publication(dated, ACT, True)
    at_assent = publication(early, ACT, True)
    require(
        (len(old), len(today), len(at_assent), len(old.keys() - today.keys())) == (4233, 4312, 4239, 16),
        "Address inventory",
    )
    links = later_rules(today.keys() - old.keys(), enacted, dated, later, effects)
    source_nodes, early_nodes = numbered(enacted), numbered(early)
    seen = set()
    pending = Counter()
    counts = Counter()
    unresolved = Counter()
    detail = Counter()
    groups = Counter()
    recovered = []
    with gzip.open(LEDGER) as lines:
        for line in lines:
            if ACT.encode() not in line:
                continue
            r = json.loads(line)
            if r["act"] != ACT:
                continue
            path, t = r["path"], r["territory"]
            require((path, t) not in seen and (path in old or path in today), path)
            seen.add((path, t))
            prior = r["start"][0]
            if prior not in ("noWholeAuthorityLocated", "extentUnresolved"):
                require(
                    path.startswith(ACT + "/section/96") and r["start"] == ["wholeStarted", ASSENT],
                    "Prior decision",
                )
                continue
            pending[prior] += 1
            subject, rule, basis = original(path) if path in old else links[path]
            new = start(rule)
            groups[subject, prior, rule, new] += 1
            if not new:
                unresolved[basis] += 1
                continue
            if path not in today:
                require(
                    path.startswith(ACT + "/section/129/")
                    and compact(source_nodes[path]) == compact(early_nodes[path]),
                    path,
                )
                if t == "england":
                    recovered.append(path)
            data = (today if path in today else at_assent)[path]
            require(
                len(data) == 1 and data[0]["uri"].endswith("/" + path) and data[0]["extent"] == TERRITORIES, path
            )
            row = {
                "act": ACT,
                "path": path,
                "territory": t,
                "prior": r["start"],
                "start": list(new),
                "basis": basis,
            }
            validate(row, (ACT,))
            match(row, r)
            if emit:
                emit(row)
            counts[new[0]] += 1
            detail[rule] += 1
    require(
        len(seen) == 17312 and pending == {"noWholeAuthorityLocated": 17176, "extentUnresolved": 64},
        "Previous annual states changed",
    )
    require(counts.total() + unresolved.total() == pending.total() and len(recovered) == 10, "Partition")
    return {
        "as_of": str(AS_OF),
        "act": ACT,
        "title": TITLE,
        "sources": {
            "enacted": reference(enacted),
            "dated": reference(dated),
            "early": reference(early),
            "interpretation": reference(ia),
            "later": {a: reference(d) for a, d in later.items()},
            "orders": orders,
            "effects": registered["effects"],
        },
        "financial_notices": notices,
        "timing": timing,
        "controls": checks,
        "inputs": {str(p): digest(p) for p in FILES},
        "prior": dict(pending),
        "previous_open": pending.total(),
        "counts": dict(counts),
        "remaining_open": unresolved.total(),
        "held": dict(unresolved),
        "detail": dict(sorted(detail.items())),
        "later_matches": links,
        "historical_extent": sorted(recovered),
        "groups": [[s, p, rule, list(new), n] for (s, p, rule, new), n in sorted(groups.items())],
        "in_force_denominator": None,
    }


def proof(data):
    lines = [
        f"import {MODULE}",
        f"open Std.Time {MODULE} UKLaw.Interpretation.ProvisionLifecycle",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        """private def check (rows : List (Subject × StartReading × Nat))
    (rule : Rule) (expected : Option StartReading) (weight : Nat) : Bool :=
  rows.all (fun (s,p,w) => w > 0 && decide (select s = rule ∧ evaluate p s = expected)) &&
    decide ((rows.map (fun x => x.2.2)).sum = weight)""",
    ]
    totals = {}
    for route in sorted({r[2] for r in data["groups"]}):
        rows = [r for r in data["groups"] if r[2] == route]
        target = start(route)
        expected = f"(some (.{target[0]} {day_term(target[1])}))" if target else "none"
        weights = []
        for i in range(0, len(rows), 48):
            batch = rows[i : i + 48]
            count = sum(x[-1] for x in batch)
            weights.append(count)
            lines += [
                "example : check [",
                ",\n".join(f"  (.{s}, .{p}, {w})" for s, p, _, _, w in batch),
                f"] .{route} {expected} {count} = true := by decide +kernel",
            ]
        total = data["detail"].get(route, data["remaining_open"])
        lines.append(f"example : ({weights} : List Nat).sum = {total} := by decide +kernel")
        totals.setdefault(target[0] if target else "open", []).append(total)
    summary = {**data["counts"], "open": data["remaining_open"]}
    for k, n in summary.items():
        lines.append(f"example : ({totals[k]} : List Nat).sum = {n} := by decide +kernel")
    lines.append(
        f"example : ({list(summary.values())} : List Nat).sum = {data['previous_open']} := by decide +kernel"
    )
    lines.append("open Packaging")
    for d, pence in data["controls"]["pence_per_tonne"].items():
        lines.append(f"example : rate {day_term(d)} = some {pence} := by decide +kernel")
    lines.append("""example : rate ⟨2022,3,31,by decide⟩ = none := by decide +kernel
example : rate ⟨2026,3,31,by decide⟩ = some 22369 := by decide +kernel
example : initialDeadline = ⟨2023,1,31,by decide⟩ := by decide +kernel
example : compare (chemicalChange true) review = .lt ∧
    compare (chemicalChange false) review = .gt := by decide +kernel
example : returnsRoute .established .ruledOut .ruledOut .established 2027 =
    .established := by decide +kernel
example : returnsRoute .established .established .ruledOut .established 2027 =
    .ruledOut := by decide +kernel
private def batch : Facts :=
  ⟨⟨2026,4,1,by decide⟩,.producedInUK,.established,.established,.established,
    .ruledOut,.ruledOut,.established,500000,400000,.measured 119999⟩
example : charge batch = .charged .producer 11441000000 := by decide +kernel
example : charge {batch with event := .importedIntoUK} =
    .charged .personRepresented 11441000000 := by decide +kernel
example : charge {batch with evidence := .measured 120000} = .noCharge := by decide +kernel
example : charge {batch with evidence := .contraryNotShown} =
    .charged .producer 11441000000 := by decide +kernel
example : charge {batch with evidence := .unverified} = .notDetermined := by decide +kernel
example : charge {batch with registered := .ruledOut} = .noCharge := by decide +kernel
example : charge {batch with exempt := .established} = .noCharge := by decide +kernel
example : charge {batch with finished := .ruledOut} = .noCharge := by decide +kernel
example : charge {batch with evidence := .measured 450000} =
    .notDetermined := by decide +kernel""")
    return "\n".join(lines) + "\n"


def report(data):
    table = "\n".join(f"| {k} | {start(k)[0]} | {TIMES[k]} | {n:,} |" for k, n in data["detail"].items())
    return f"""# Finance Act 2021, 2021 c.26

The review advances **{sum(data["counts"].values()):,} of {data["previous_open"]:,}** previously open address and territory
pairs at 11 December 2026. Of these, {data["counts"]["wholeStarted"]:,} have an exact historical start
and {data["counts"]["fullyStartedBy"]:,} an upper bound. The 72 existing section 96 decisions stand.
All new starts require review of later effects. This exercise cannot
establish present force, resolve individual tax liabilities or count errors in force.

| Route | Reading | Day | Pairs |
|---|---|---|---:|
{table}

## Sources and scope

The [enacted Act]({TNA}/{ACT}/enacted) has 4,233 addresses and the
[dated edition]({TNA}/{ACT}/{AS_OF}) has 4,312. They share 4,217. The
[assent-day publication]({TNA}/{ACT}/{ASSENT}) supplies historical UK-wide
extent and matching text for ten section 129 addresses absent after
[repeal]({TNA}/{FA23}/section/349/enacted). Six other missing addresses are
among reserved Schedule 21 amendments. The reported extent otherwise
comes from the dated address. A UK-wide legislative extent does not mean
every transaction in every UK territory is within a charge.

[Interpretation Act 1978 ss.4 and 22]({TNA}/{IA}/section/4/{ASSENT}) supply the
default day of 10 June 2021 after review of commencement provisions.
The receipt preserves 48 passages containing “into force” and 210 possible
application signals. These searches support the review without proving
exhaustiveness. Section 86 displays a later version in the assent-day XML,
and Schedule 2 paragraph 6, Schedule 28 paragraph 8 and Schedule 33
paragraph 9 carry prospective XML markers. No separate statutory
commencement was located there. The reader uses section 4(b) for the
original hosts, preserving the metadata warning and any conditions on
claims, assessments and applications.

* Sections 27, 38 and 98 and Schedules 7, 8, 16 and 20 refer to earlier
  instructions or effects. The assent bound avoids assigning a whole provision
  the date of one amendment. [Section 99(2)]({TNA}/{ACT}/section/99/enacted)
  expressly deems subsection (1) and Schedule 19 to have started on
  9 March. Section 99 as a whole gets the later bound. Schedule 31 paragraph
  44 appoints assent, with 45–46 limiting application.
* [SI 2022/874]({TNA}/uksi/2022/874/made) appoints the Schedule 5 amendments on
  1 August 2022. Paragraph 25 stands on the default day. [SI 2021/799]({TNA}/uksi/2021/799/made)
  appoints section 131 on 5 July 2021 and was made at 18:22 that day.
  The next day bounds the start without deciding any earlier instant.
* [Section 95(6)–(8)]({TNA}/{ACT}/section/95/enacted) gives assent to the
  specified powers and subsections. [SI 2021/770]({TNA}/uksi/2021/770/made)
  regulations 3–4 and [SI 2024/130]({TNA}/uksi/2024/130/made) regulations
  3–4 leave exceptions. [SI 2021/1164]({TNA}/uksi/2021/1164/made) regulations
  35–36 omit the former regulations 5–8 and save notices.
  [SI 2026/315]({TNA}/uksi/2026/315/made) completes subsection (1)
  and Schedule 18 on 31 March 2026.
* [Section 102(2)]({TNA}/{ACT}/section/102/enacted) starts Schedule 21 on
  1 April 2022. We reserve 144 pairs comprising its parent and paragraphs
  5, 6, 14, 15 and 18. [FA 2022 s.76(2)]({TNA}/{FA22}/section/76/enacted)
  appoints only Part 1 of its Schedule 11 on 1 April. Part 2
  [paragraph 10]({TNA}/{FA22}/schedule/11/paragraph/10/{AS_OF}) carries
  a 24 February start while the 11 omission records against FA 2021 use
  1 April. These may describe different events. No intervening period
  of operation is inferred.
* [SI 2022/1277 reg.2(2)(a)]({TNA}/uksi/2022/1277/made) starts Schedule 29
  except part of paragraph 3(3). That subparagraph and both parents
  account for 12 holds.

## Penalty appointments and an index discrepancy

[SI 2022/1278]({TNA}/uksi/2022/1278/made) specifies VAT purposes and
accounting periods. [SI 2024/440]({TNA}/uksi/2024/440/made) and
[SI 2026/370]({TNA}/uksi/2026/370/made) concern eligible volunteers
and digitally obligated persons. The latter is modelled for regulation
3(1), with the 2026–27 gateway, trustee and partnership exclusion and
listed return requirement. These limited directions leave 3,128 original
and 136 later pairs open across Schedules 24–27. Only the pure regulation
powers in Schedule 26 paragraphs 11, 16(2) and 22(4) get bounds under
[SI 2024/1132]({TNA}/uksi/2024/1132/made) and [SI 2025/399]({TNA}/uksi/2025/399/made).

Two index records concern [FA 2026 Schedule 17 paragraph 56]({TNA}/{FA26}/schedule/17/paragraph/56/enacted).
One maps to Schedule 24 paragraph 55(4)–(5) of FA 2021. Paragraph 55
belongs to the review context in the 2026 Schedule. The text applies
[paragraph 24(4)–(5)]({TNA}/{ACT}/schedule/24/paragraph/24/enacted)
of the 2021 Schedule, consistent with the other record. There is no paragraph
55 in that Schedule. The two record identifiers are in the receipt. This is
an indexing discrepancy.

## Plastic packaging

[SI 2021/1409 regs.3–4]({TNA}/uksi/2021/1409/made) separates 10 December
2021 regulation powers from 1 April 2022 remaining purposes. Section 68
has exceptions in both directions. It and the section 80(7)(e) branch
including both parents account for 40 holds. The bound also covers 24
numbered additions or replacements linked to [FA 2022 Schedule 12]({TNA}/{FA22}/schedule/12/enacted).
The check requires quoted wording or the explicit section 71(2)(a)
renumbering and matching effect records. [FA 2026 s.107]({TNA}/{FA26}/section/107/enacted)
separates regulation powers at assent from substantive changes on 1 April
2027. We reserve 148 pairs, including the new sections 49A–49B. The
published section 47 already displays attributed recycled plastic. The
worked examples use the earlier proportion test for general purposes.

[Sections 43–47]({TNA}/{ACT}/section/43/enacted) and section 85 supply
the trigger, payer, weight, recycling and timing rules. The rates per
metric tonne from each 1 April were £200 in 2022,
[£210.82 in 2023]({TNA}/{FA23}/section/329/enacted),
[£217.85 in 2024]({TNA}/{FA24}/section/31/enacted),
[£223.69 in 2025]({TNA}/{FA25}/section/78/enacted) and
[£228.82 in 2026]({TNA}/{FA26}/section/104/enacted). These are retrospective
readings of the effective rates, including the 2023 provision enacted in July.

A qualifying finished 500 kg component of one specification with 400 kg
plastic and 119.999 kg recycled plastic gives a gross £114.41 on 1 April
2026. Exactly 120 kg recycled reaches 30% and removes the charge.
The model distinguishes absent contrary proof from unknown evidence.
It assumes a verified commercial event, classification including
[SI 2021/1417]({TNA}/uksi/2021/1417/made), registration status, exemption
finding, accepted weights and applicable event day. It retains fractional
pence and leaves export deferral, credits and net payment separate.

## First reporting period under section 126(8)

The [printed Act, p.75, PDF p.85]({TNA}/{ACT}/pdfs/ukpga_20210026_en.pdf#page=85),
[enacted XML]({TNA}/{ACT}/section/126/enacted), assent-day and
[dated XML]({TNA}/{ACT}/section/126/{AS_OF}) all use “this Schedule” in the
opening financial-year definition. Subsection (8) sits outside the quotation
amending Schedule 36 to FA 2008. Its own section has no enclosing Schedule.
There is no listed correction slip or named section 126 effect in the
checked records. The phrase raises an unresolved referent, without proof
of a particular correction or legal consequence.

[HMRC guidance]({data["financial_notices"]["context"][0]["url"]}) says the
notice power applied from 10 June 2021. The [publication index]({data["financial_notices"]["context"][1]["url"]})
describes the first report as covering 1 July 2021 to 31 March 2022.
Neither supplies a statutory correction. The model preserves the initial
reporting start as unknown, the express end of 31 March 2022 and the
following 31 January deadline. The default commencement of the host
section is a separate question.

## Replay

Run `python -m audit.finance_followup_2021 --expect` with the cache and
Poppler. [Coverage](coverage.json) pins the annual files, XML, print and
guidance, all 658 incoming appointment entries, 12 appointing instruments
and their incoming controls. [Lean](Checked.lean) checks {len(data["groups"]):,}
grouped decisions including holds, counts and substantive cases against
the [model](../../../../UKLaw/Legislation/FinanceFollowup2021.lean).
XML extraction, address mapping, legal interpretation and weights stay
external. Replays compare all four files byte for byte.
"""


def run(output=OUTPUT, expected=None):
    if expected is True:
        expected = OUTPUT
    if expected and expected.is_file():
        require(expected.name == "coverage.json", "Expected receipt or its directory")
        expected = expected.parent
    with TemporaryDirectory() as tmp:
        work = Path(tmp)
        with json_lines(work / "resolutions.jsonl.gz") as emit:
            data = verify(OfficialSources(CACHE / "official", offline=True), emit)
        path = work / "Checked.lean"
        script = proof(data)
        path.write_text(script, encoding="utf-8")
        subprocess.run(["lake", "build", MODULE], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        (work / "REPORT.md").write_text(report(data), encoding="utf-8")
        data["kernel_checks"] = script.count("example :")
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected:
            for p in work.iterdir():
                require(
                    (expected / p.name).read_bytes() == p.read_bytes(),
                    f"Changed finance evidence {p.name}",
                )
        if expected is None or (output != OUTPUT and output != expected):
            output.mkdir(exist_ok=True, parents=True)
            for p in work.iterdir():
                (output / p.name).write_bytes(p.read_bytes())
        return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
