"""Recheck selected historical starts for the Data Protection Act 2018 offline."""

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
from .primary_cohort_events import reference
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources

ROOT = Path("results") / str(AS_OF) / "primary-2018"
OUTPUT = ROOT / "data-protection-followup"
MODULE = "UKLaw.Legislation.DataProtection2018"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
A = "ukpga/2018/12"
DU = "ukpga/2025/18"
LEDGER = ROOT / "lifecycle.jsonl.gz"
CAPTURE = ROOT / "source-capture.json"
CONTROLS = ROOT / "order-changes.json"
FIRST = "2018-05-25"
JULY = "2018-07-23"
FEB = "2026-02-05"
JUNE = "2026-06-19"
AUG = "2025-08-20"
ORDERS = ("uksi/2018/625", "uksi/2019/1188", "uksi/2019/1434", "uksi/2025/904", "uksi/2025/996", "uksi/2026/82")
DAYS = (
    "25th May 2018",
    "16th September 2019",
    "00:01 on 2nd December 2019",
    "20th August 2025",
    "17th November 2025",
    "5th February 2026",
)


def text(n):
    return " ".join(" ".join(n.itertext()).split())


def clause(doc, key, *parts):
    (n,) = [n for n in doc.root.iter() if n.get("id") == key]
    content = text(n)
    require(all(p in content for p in parts), key)
    return content


def by(day):
    return ("fullyStartedBy", day)


def initial(path, t):
    kind, number, *children = path.removeprefix(A + "/").split("/")
    n = int(number)
    if kind == "section":
        require(1 <= n <= 215, path)
        sub = int(children[0]) if n in (211, 213) and children else 0
        arg = f"sectionOfAct {n} {sub}"
        if n == 199 and t in ("scotland", "northernIreland"):
            return arg, ("outsidePublishedExtent",), "s.214(2)"
        if n in (188, 189, 190) and t == "scotland":
            return arg, ("outsidePublishedExtent",), "s.214(3)"
        if n in (1, 3, 182, 204, 205, 206, 209, 210, 212, 214, 215) or (n, sub) == (213, 2):
            return arg, ("wholeStarted", "2018-05-23"), "s.212(2)"
        if n in (93, 102, 103, 104, 105, 108):
            return arg, by("2019-09-16"), "SI 2018/625 reg.2(2), SI 2019/1188 reg.2"
        if n in (124, 177, 178, 179):
            return arg, by(JULY), "s.212(3)"
        if n in (125, 126, 127):
            return arg, by(JULY), "s.212(3)(b), SI 2018/625 regs.2(1)(e) and 3(b)-(d)"
        if n in (123, *range(188, 196)) or (n == 211 and sub <= 1):
            return arg, (), "mixed, linked or previously reviewed"
        letter = next(l for stop, l in zip((3, 28, 81, 113, 141, 181, 215), "abcdefg") if n <= stop)
    else:
        require(kind == "schedule" and 1 <= n <= 20 and (not children or children[0] == "paragraph"), path)
        p = int(children[1]) if children and n in (6, 12, 19) else 0
        sub = int(children[2]) if n == 12 and p == 1 and len(children) > 2 else 0
        arg = f"schedule {n} {p} {sub}"
        if n == 6 and p in (0, 62):
            return arg, (), "Sch.6 para.62 or its parent"
        if n == 12 and t == "scotland":
            if p in (7, 8) or (p, sub) == (1, 1):
                return arg, ("outsidePublishedExtent",), "s.214(1)(b), Sch.12 para.12"
            if p == 0 or (p, sub) == (1, 0):
                return arg, (), "mixed Scottish extent"
        if n == 17:
            return arg, by(JULY), "s.212(3)(d)"
        if n == 19:
            if p == 227:
                return arg, by("2019-12-03"), "s.214(4), s.204, SI 2019/1434 reg.2(b) at 00:01 on 2 December"
            if p == 187:
                return (
                    arg,
                    by(FIRST) if t in ("england", "wales") else ("outsidePublishedExtent",),
                    "s.214(4), Care Act 2014 ss.67 and 128, SI 2018/625 reg.2(1)(g)",
                )
            if p in (199, 200, 202, 203) or 215 <= p <= 224:
                extent = "Investigatory Powers Act 2016 s.272" if p < 215 else "Digital Economy Act 2017 s.119"
                return arg, by(FIRST), f"s.214(4), {extent}, SI 2018/625 reg.2(1)(g)"
            if p not in (433, 434):
                return arg, (), "Sch.19 consequential changes or parent"
        letter = next(l for stop, l in zip((6, 8, 11, 14, 17, 20), "bcdefg") if n <= stop)
    return arg, by(FIRST), f"s.212(1)-(2), SI 2018/625 reg.2(1)({letter})"


def insertion(path):
    kind, number, *children = path.removeprefix(DU + "/").split("/")
    n = int(number)
    if kind == "section":
        sub = int(children[0]) if children else 0
        arg = f"duaSection {n} {sub}"
        if (n == 106 and sub in (3, 5)) or (n == 117 and sub == 4):
            return
        if n in (69, 96):
            return arg, "2025-08-19", "s.142(3)"
        if n in (79, 88):
            return arg, "2025-09-05", "SI 2025/996 reg.2(1)"
        if n in (89, 90):
            return arg, "2025-11-17", "SI 2025/996 reg.2(2)"
        if n == 72 and sub == 8 or n in (74, 84, 91, 92, 93, 95, 102, 104, 106, 117):
            return arg, AUG, "SI 2025/904 reg.2"
        if n == 72 and sub == 7 or n in (75, 76, 80, 87, 94, 98, 100, 101):
            return arg, FEB, "SI 2026/82 reg.2"
        if n == 103:
            return arg, JUNE, "SI 2026/82 reg.3(a)"
    if kind == "schedule" and children and children[0] == "paragraph":
        p = int(children[1])
        arg = f"duaSchedule {n} {p}"
        if (n, p) == (14, 1):
            return arg, AUG, "SI 2025/904 reg.2(z)"
        if n in (8, 9) or n == 11 and p in (28, 30):
            return arg, FEB, "SI 2026/82 reg.2(z10)-(z12)"
        if n == 10:
            return arg, JUNE, "SI 2026/82 reg.3(b)"


def numbered(doc):
    return {
        x.get("IdURI").split(".uk/id/")[-1]: x
        for x in doc.root.iter()
        if x.tag in clml.PROVISIONS and x.get("IdURI")
    }


def compact(n):
    return re.sub(r"[\s“”]", "", "".join(n.itertext())).replace("’", "'")


def linked(dated, dua, effects, extra):
    notes = {x.get("id"): x for x in dated.root.iter(LEG + "Commentary") if x.get("Type") == "F"}
    nodes = numbered(dated)
    blocks = numbered(dua)
    result = {}
    relevant = [
        r for r in effects if r["affecting_act"] == DU and r["type"] in ("inserted", "substituted for ss. 49, 50")
    ]
    for p in sorted(extra):
        if p not in nodes:
            continue
        node = nodes[p]
        number = node.find(LEG + "Pnumber")
        if number is None:
            number = node.find(LEG + "Number")
        if number is None:
            continue
        tags = {x.get("CommentaryRef") for x in number.iter() if x.get("CommentaryRef")}
        if len(tags) != 1:
            continue
        tag = tags.pop()
        if tag not in notes:
            continue
        note = notes[tag]
        content = text(note)
        if "Data (Use and Access) Act 2025" not in content or not (
            " inserted (" in content or "substituted for ss. 49, 50" in content
        ):
            continue
        refs = [x.get("URI", "").split(".uk/id/")[-1] for x in note.iter(LEG + "CitationSubRef")]
        key = next(
            (k for k in refs if k.startswith((DU + "/section/", DU + "/schedule/")) and "/section/142/" not in k),
            None,
        )
        if key not in blocks or not (route := insertion(key)):
            continue
        arg, day, basis = route
        y, m, d = map(int, day.split("-"))
        if f"{d}.{m}.{y}" not in content:
            continue
        candidates = [
            r
            for r in relevant
            if (tag == r["id"] or tag.startswith("M_F_"))
            and key in [x["path"] for x in r["affecting_refs"]]
            and day in [x["day"] for x in r["stages"]]
        ]
        if len(candidates) != 1:
            continue
        target, block = compact(node), compact(blocks[key])
        renaming = target not in block
        if renaming:
            if target not in block.replace("Commissioner", "Commission"):
                continue
            if not any(
                "2026/386" in text(notes[t]) and "30.9.2026" in text(notes[t])
                for x in node.iter()
                if (t := x.get("CommentaryRef")) in notes
            ):
                continue
        result[p] = {
            "subject": arg,
            "day": day,
            "basis": basis,
            "instruction": key,
            "commentary": tag,
            "effect": candidates[0]["id"],
            "commission_change": renaming,
        }
    return result


def extra_routes(sources, dated, effects, extra, docs, routes):
    k = "uksi/2019/419"
    captures = {}
    for owner, version in [
        (k, "made"),
        (k, "2020-12-31"),
        ("ukpga/2020/1", "enacted"),
        ("uksi/2020/75", "made"),
        ("ukpga/2018/16", str(AS_OF)),
        ("uksi/2020/1586", "made"),
        ("uksi/2026/1015", "made"),
        ("uksi/2026/386", "made"),
        ("uksi/2024/342", "made"),
    ]:
        captures[owner, version] = sources.document(owner, version)
    docs["other_sources"] = [reference(x) for x in captures.values()]
    controls = {}
    for name in ("uksi/2026/1015", "uksi/2026/386", "uksi/2024/342"):
        feed = feed_for(sources, name)
        require(feed["complete"] and not changes(sources, feed, name), name)
        controls[name] = feed
    clause(captures["uksi/2026/386", "made"], "regulation-1", "section 119", "whichever is the later")
    clause(
        captures["uksi/2026/386", "made"],
        "schedule-2-paragraph-23",
        "for “Commissioner”",
        "substitute “Commission”",
    )
    clause(captures["uksi/2026/1015", "made"], "regulation-2", "30th September 2026", "section 119")
    safeguards = captures["uksi/2024/342", "made"]
    require(next(safeguards.root.iter(META + "Made")).get("Date") == "2024-03-07", "Safeguards")
    clause(
        safeguards,
        "regulation-1",
        "8th March 2024",
        "if later, the day after",
        "England and Wales, Scotland and Northern Ireland",
    )
    clause(safeguards, "regulation-3", "For paragraphs 4A and 4B", "substitute")
    made = captures[k, "made"]
    transferred = captures[k, "2020-12-31"]
    require(next(made.root.iter(META + "Made")).get("Date") == "2019-02-28", "Before exit")
    for d in (made, transferred):
        clause(
            d,
            "regulation-1",
            "on exit day",
            "Regulations 7 and 8 and Schedule 4",
            "29th March 2019",
            "same extent",
        )
        clause(d, "schedule-4-paragraph-3", "omit paragraphs 76 and 201")
    clause(
        captures["uksi/2020/1586", "made"], "regulation-1", "immediately before IP completion day", "Regulation 7"
    )
    clause(captures["uksi/2020/1586", "made"], "regulation-5", "paragraph 102")
    clause(captures["ukpga/2018/16", str(AS_OF)], "section-20-1", "31 January 2020 at 11.00 p.m.")
    wa = captures["ukpga/2020/1", "enacted"]
    clause(wa, "section-39", "11.00 p.m. on 31 December 2020")
    clause(wa, "section-42-6", "31 to 40", "day on which this Act is passed")
    clause(
        wa,
        "schedule-5-paragraph-1",
        "made before exit day",
        "any other enactment",
        "on IP completion day",
        "expressly disapplied",
    )
    clause(
        captures["uksi/2020/75", "made"],
        "regulation-3",
        "immediately before exit day",
        "paragraph 1(1) and (2) of Schedule 5",
    )
    controls[k] = feed_for(sources, k)
    docs["other_controls"] = controls
    incoming = changes(sources, controls[k], k)
    require(controls[k]["complete"] and len(incoming) == 366, k)
    stages = {
        r["affected_label"]
        for r in incoming
        if r["type"] == "coming into force"
        and r["affecting_label"] == "reg. 1(2)"
        and [q["day"] for q in r["stages"]] == ["2020-12-31"]
    }
    notes = {x.get("id"): text(x) for x in dated.root.iter(LEG + "Commentary") if x.get("Type") == "F"}
    nodes = numbered(dated)
    blocks = numbered(transferred)
    candidates = {r["id"]: r for r in effects if r["affecting_act"] in (k, "uksi/2024/342")}
    for p in sorted(extra - routes.keys()):
        if p not in nodes:
            continue
        node = nodes[p]
        number = node.find(LEG + "Pnumber")
        if number is None:
            number = node.find(LEG + "Number")
        if number is None:
            continue
        tags = {x.get("CommentaryRef") for x in number.iter() if x.get("CommentaryRef")}
        if len(tags) != 1:
            continue
        tag = tags.pop()
        if tag not in notes or tag not in candidates:
            continue
        r = candidates[tag]
        if r["affecting_act"] == k:
            if "inserted (31.12.2020)" not in notes[tag] or r["type"] != "inserted":
                continue
            key = r["affecting_refs"][-1]["path"]
            if not key.startswith(k + "/schedule/2/paragraph/") or key not in blocks:
                continue
            num = int(key.split("/")[6])
            if f"Sch. 2 para. {num}" not in stages:
                continue
            if compact(node) not in compact(blocks[key]):
                continue
            arg, day, basis, stage = (
                "exitInsertion",
                "2021-01-01",
                "SI 2019/419 reg.1(2), 2020 c.1 Sch.5 para.1 and s.39 (23:00)",
                "2020-12-31",
            )
        else:
            if "8.3.2024" not in notes[tag] or not p.startswith(
                (A + "/schedule/2/paragraph/4A", A + "/schedule/2/paragraph/4B")
            ):
                continue
            if compact(node) not in compact(
                next(n for n in safeguards.root.iter() if n.get("id") == "regulation-3")
            ):
                continue
            arg, day, basis, stage = "safeguards", "2024-03-08", "SI 2024/342 regs.1(2)-(3), 3", "2024-03-08"
            key = "uksi/2024/342/regulation/3"
        require([x["day"] for x in r["stages"]] == [stage], p)
        routes[p] = {
            "subject": arg,
            "day": day,
            "basis": basis,
            "instruction": key,
            "commentary": tag,
            "effect": tag,
            "commission_change": False,
        }


def receiving(sources, old):
    from .provision_versions import TERRITORIES

    result = {}
    for act, extent, targets in (
        ("ukpga/2017/30", 119, {216: 40, 217: 43, 218: 49, 219: 52, 220: 57, 221: 60, 222: 65, 223: 70, 224: 108}),
        ("ukpga/2016/25", 272, {199: 1, 200: 199, 202: 206, 203: 237}),
        ("ukpga/2014/23", 128, {187: 67}),
    ):
        original = sources.document(act, "enacted")
        dated = sources.document(act, str(AS_OF))
        words = (
            "extends to England and Wales only"
            if extent == 128
            else "extends to England and Wales, Scotland and Northern Ireland"
        )
        for d in (original, dated):
            clause(d, f"section-{extent}", words)
        pub = publication(dated, act, True)
        clause(
            old,
            "schedule-19-paragraph-" + str({119: 215, 272: 198, 128: 187}[extent]),
            {119: "Digital Economy Act 2017", 272: "Investigatory Powers Act 2016", 128: "Care Act 2014"}[extent],
        )
        for p, n in targets.items():
            source = clause(old, f"schedule-19-paragraph-{p}")
            require(f"section {n}" in source.lower() or p == 224 and "sections 108 to 110" in source, source)
            for section in [108, 109, 110] if p == 224 else [n]:
                clause(original, f"section-{section}")
                require(
                    set(pub[f"{act}/section/{section}"][0]["extent"])
                    == ({"england", "wales"} if p == 187 else set(TERRITORIES)),
                    source,
                )
        result[act] = {
            "original": reference(original),
            "dated": reference(dated),
            "extent": extent,
            "targets": {str(p): ([108, 109, 110] if p == 224 else [n]) for p, n in targets.items()},
        }
    return result


def evidence(sources):
    capture = json.loads(CAPTURE.read_bytes())
    controls = json.loads(CONTROLS.read_bytes())["orders"]
    registered = capture["acts"][A]
    old = sources.document(A, "enacted")
    early = sources.document(A, FIRST)
    dated = sources.document(A, str(AS_OF))
    dua = sources.document(DU, "enacted")
    require(
        registered["original"] == reference(old)
        and registered["dated"] == reference(dated)
        and registered["title"] == "Data Protection Act 2018",
        A,
    )
    require(
        reference(early)["sha256"] == "a4f07eb0b03b984d2b8038baef23e2439335999616f3865bad57bfe5882272a3", FIRST
    )
    require(reference(dua)["sha256"] == "1549378b8f727389592a08aebe5c690427bf14164f063bf88b705e3a55325e34", DU)
    require(
        next(old.root.iter(META + "EnactmentDate")).get("Date") == "2018-05-23"
        and next(dua.root.iter(META + "EnactmentDate")).get("Date") == "2025-06-19",
        "assent",
    )
    clause(
        old,
        "section-212",
        "the Secretary of State may by regulations appoint",
        "section 182",
        "so far as it confers power",
        "period of 2 months",
        "section 178 and Schedule 17",
    )
    clause(
        old, "section-214", "Section 199 extends to England and Wales only", "same extent in the United Kingdom"
    )
    clause(old, "schedule-12-paragraph-12", "Paragraphs 1(1), 7 and 8 do not extend to Scotland")
    clause(old, "section-125", "section 121, 122, 123 or 124")
    clause(old, "schedule-19-paragraph-227", "Section 204 of this Act")
    require(
        clause(
            old,
            "section-208",
            "determined in Scotland",
            "under 16",
            "general understanding",
            "12 or over",
            "unless the contrary is shown",
        )
        == clause(dated, "section-208"),
        "Changed capacity rule",
    )
    clause(
        dua,
        "section-141",
        "paragraph 23 of Schedule 12A",
        "extends to England and Wales and Northern Ireland only",
    )
    clause(dua, "section-142", "section 69", "section 96", "period of two months", "so far as it confers power")
    clause(
        dua,
        "section-103",
        "164A",
        "period of 30 days beginning when the complaint is received",
        "without undue delay",
    )
    for i, (start, end) in enumerate(
        ((1, 3), (4, 28), (29, 81), (82, 113), (114, 141), (142, 181), (182, 215)), 1
    ):
        (part,) = [n for n in old.root.iter(LEG + "Part") if n.get("id") == f"part-{i}"]
        ids = [n.get("id") for n in part.iter(LEG + "P1") if n.get("id", "").startswith("section-")]
        require(ids == [f"section-{n}" for n in range(start, end + 1)], f"Part {i}")
    (slip,) = old.root.iter(META + "CorrectionSlip")
    url = slip.get("URI").replace("http:", "https:")
    pdf = CACHE / "primary-cohorts/2018/data-protection-followup" / url.split("/")[-1]
    if not pdf.exists() and not sources.offline:
        from .local_act_prints import download_pdf

        download_pdf(url, pdf, sources)
    require(digest(pdf) == "6b9f1263ea719dc13e4b605f51720be7637dc2f54dbb5b10852e78493b4724ec", "Correction")
    require(
        "inserted paragraph 73S should be re-numbered as paragraph 73T"
        in " ".join(subprocess.check_output(["pdftotext", "-layout", pdf, "-"], text=True).split()),
        url,
    )
    effects = changes(sources, registered["effects"], A)
    totals = Counter(x["affecting_act"] for x in effects if x["type"] == "coming into force")
    require(totals == dict(zip(ORDERS[:3], (1017, 6, 2))), "External appointments")
    orders = {}
    for i, (k, day) in enumerate(zip(ORDERS, DAYS, strict=True)):
        doc = sources.document(k, "made")
        title = "Data Protection Act 2018" if i < 3 else "Data (Use and Access) Act 2025"
        preamble = text(next(doc.root.iter(LEG + "SecondaryPreamble")))
        require(
            title in preamble
            and "Secretary of State" in preamble
            and ("212(1)" if i < 3 else "142(1)") in preamble,
            k,
        )
        if i < 3:
            require(reference(doc) == capture["orders"][k], k)
        control = controls[k] if i < 3 else feed_for(sources, k)
        require(control["complete"] and not changes(sources, control, k), k)
        made = next(doc.root.iter(META + "Made")).get("Date")
        clause(doc, "regulation-2", day)
        if i in (0, 1):
            clause(doc, "regulation-2", *(f"section {n} (" for n in (93, 102, 103, 104, 105, 108)))
        if i == 0:
            clause(
                doc,
                "regulation-2",
                "other than paragraph 62 of Schedule 6",
                "paragraph 76",
                "paragraph 201",
                "paragraph 211",
                "paragraph 227",
                *(f"Part {n} (" for n in range(2, 8)),
            )
            clause(doc, "regulation-3", "23rd July 2018", "section 123", "section 195")
        if i == 2:
            clause(doc, "regulation-2", "paragraph 227 of Schedule 19")
        if i == 3:
            clause(doc, "regulation-2", "section 72", "subsection (7)", "except subsection (4)(a)", "Schedule 14")
        if i == 4:
            clause(doc, "regulation-2", "on the day after the day on which these Regulations are made")
            require(made == "2025-09-04", k)
        if i == 5:
            clause(
                doc, "regulation-2", "section 72", "Schedule 8", "Schedule 9", "Schedule 11", "except paragraph 32"
            )
            clause(doc, "regulation-3", "19th June 2026", "section 103", "Schedule 10")
            clause(
                doc,
                "regulation-7",
                "section 164A(3) and (4)",
                "received by the controller on or after the 19th June 2026",
            )
        orders[k] = {**reference(doc), "made": made, "control": control}
    sources_used = {
        "original": reference(old),
        "early": reference(early),
        "dated": reference(dated),
        "amending_act": reference(dua),
        "correction": {"url": url, "sha256": digest(pdf), "date": slip.get("Date")},
        "orders": orders,
        "effects": registered["effects"],
        "appointments": dict(totals),
    }
    return old, early, dated, dua, effects, sources_used


def verify(sources, emit=None):
    from .commencement_followups import match, validate

    old, early, dated, dua, effects, docs = evidence(sources)
    enacted = publication(old, A, False)
    dated_paths = publication(dated, A, True)
    first = publication(early, A, True)
    routes = linked(dated, dua, effects, dated_paths.keys() - enacted.keys())
    extra_routes(sources, dated, effects, dated_paths.keys() - enacted.keys(), docs, routes)
    docs["receiving"] = receiving(sources, old)
    seen = set()
    pending = Counter()
    counts = Counter()
    unresolved = Counter()
    detail = Counter()
    groups = Counter()
    with gzip.open(LEDGER) as lines:
        for line in lines:
            if A.encode() not in line:
                continue
            r = json.loads(line)
            if r["act"] != A:
                continue
            path, t = r["path"], r["territory"]
            require((path, t) not in seen and (path in enacted or path in dated_paths), path)
            seen.add((path, t))
            prior = r["start"][0]
            if prior not in ("noWholeAuthorityLocated", "extentUnresolved"):
                continue
            pending[prior] += 1
            if path in enacted:
                subject, start, basis = initial(path, t)
                if start:
                    require(len(enacted[path]) == 1 and enacted[path][0]["uri"].endswith("/" + path), path)
                    require(len(first.get(path, ())) == 1, path)
                    if start[0] != "outsidePublishedExtent":
                        require(t in first[path][0]["extent"], path)
                category = "enacted"
            elif path in routes and not (path == A + "/schedule/12A" and t == "scotland"):
                route = routes[path]
                require(len(dated_paths[path]) == 1 and t in dated_paths[path][0]["extent"], path)
                require(not (t == "scotland" and path.startswith(A + "/schedule/12A/paragraph/23")), "Sch.12A")
                subject, start, basis = (
                    route["subject"],
                    by(route["day"]),
                    f"{route['instruction']} via {route['basis']} ({route['effect']})",
                )
                category = "inserted"
            else:
                subject, start, basis = "unlinked", (), "unmatched later wording or mixed extent"
            groups[subject, t, prior, start] += 1
            if not start:
                unresolved[basis] += 1
                continue
            row = {
                "act": A,
                "path": path,
                "territory": t,
                "prior": r["start"],
                "start": list(start),
                "basis": basis,
            }
            validate(row, (A,))
            match(row, r)
            if emit:
                emit(row)
            counts[start[0]] += 1
            detail[(category, *start)] += 1
    require(
        len(seen) == 28476 and pending == {"noWholeAuthorityLocated": 25690, "extentUnresolved": 1548},
        "Baseline changed",
    )
    require(counts.total() + unresolved.total() == pending.total(), "Partition")
    return {
        "as_of": str(AS_OF),
        "act": A,
        "title": "Data Protection Act 2018",
        "sources": docs,
        "inputs": {
            str(p): digest(p)
            for p in (
                MODEL,
                Path("audit/data_protection_2018.py"),
                ROOT / "coverage.json",
                LEDGER,
                CAPTURE,
                CONTROLS,
            )
        },
        "previous_open": pending.total(),
        "prior": dict(pending),
        "counts": dict(counts),
        "remaining_open": unresolved.total(),
        "held": dict(unresolved),
        "detail": {" ".join(k): v for k, v in sorted(detail.items())},
        "later_matches": routes,
        "groups": [[s, t, p, list(new), n] for (s, t, p, new), n in sorted(groups.items())],
        "in_force_denominator": None,
    }


def proof(data):
    lines = [
        f"import {MODULE}",
        f"open Std.Time {MODULE}",
        "open UKLaw.Interpretation.ProvisionLifecycle UKLaw.Interpretation.AppointedCommencement",
        "set_option maxHeartbeats 0",
        "set_option maxRecDepth 8192",
        f"private def snapshot : PlainDate := {day_term(str(AS_OF))}",
        """private def check (rows : List (Subject × Territory × StartReading × Nat))
    (expected : Option StartReading) (weight : Nat) : Bool :=
  rows.all (fun (s,t,p,w) => w > 0 && decide (evaluate snapshot (propose p s t) = expected)) &&
    decide ((rows.map (fun x => x.2.2.2)).sum = weight)""",
    ]
    totals = {}
    starts = sorted({tuple(row[3]) for row in data["groups"]})
    for start in starts:
        expected = "none"
        if start:
            expected = "(some (." + start[0] + (" " + day_term(start[1]) if len(start) > 1 else "") + "))"
        rows = [r for r in data["groups"] if tuple(r[3]) == start]
        for i in range(0, len(rows), 48):
            batch = rows[i : i + 48]
            count = sum(x[-1] for x in batch)
            totals.setdefault(start[0] if start else "open", []).append(count)
            lines += [
                "example : check [",
                ",\n".join(f"  (.{s}, .{t}, .{p}, {w})" for s, t, p, _, w in batch),
                f"] {expected} {count} = true := by decide +kernel",
            ]
    summary = {**data["counts"], "open": data["remaining_open"]}
    for k, n in summary.items():
        lines.append(f"example : ({totals[k]} : List Nat).sum = {n} := by decide +kernel")
    lines.append(
        f"example : ({list(summary.values())} : List Nat).sum = {data['previous_open']} := by decide +kernel"
    )
    lines.append("""example : capacity ⟨.established,11,.exercisingRight,.established,.unverified⟩ =
    ⟨.established,.ruledOut,.established⟩ := by decide +kernel
example : capacity ⟨.established,12,.givingConsent,.unverified,.ruledOut⟩ =
    ⟨.established,.established,.unverified⟩ := by decide +kernel
example : capacity ⟨.established,15,.givingConsent,.unverified,.established⟩ =
    ⟨.established,.ruledOut,.unverified⟩ := by decide +kernel
example : capacity ⟨.established,16,.givingConsent,.established,.ruledOut⟩ =
    ⟨.ruledOut,.ruledOut,.unverified⟩ := by decide +kernel
example : capacity ⟨.unverified,14,.givingConsent,.established,.ruledOut⟩ =
    ⟨.unverified,.unverified,.unverified⟩ := by decide +kernel
example : handling .established (some ⟨2026,6,18,by decide⟩) =
    ⟨.ruledOut,none,.ruledOut⟩ := by decide +kernel
example : handling .established (some june) =
    ⟨.established,some ⟨2026,7,18,by decide⟩,.established⟩ := by decide +kernel
example : handling .established none =
    ⟨.unverified,none,.unverified⟩ := by decide +kernel""")
    return "\n".join(lines) + "\n"


def report(data):
    table = "\n".join(
        f"| {k.replace(' ', ' | ')} | {v:,} |" for k, v in data["detail"].items() if "outside" not in k
    )
    return f"""# Data Protection Act 2018, 2018 c.12

The review resolves **{sum(data["counts"].values()):,} of {data["previous_open"]:,}** previously
open address and territory pairs in the 11 December 2026 snapshot. It leaves
{data["remaining_open"]:,} open and all 1,238 prior decisions unchanged.
An original address may now carry different words or have disappeared.
A bound records that the relevant historic commencement was reached by
the stated day. Every positive result still requires a later-effects review.
There is no count here of provisions currently in force.

| Source of address | Reading | Day | Pairs |
|---|---|---|---:|
{table}

The other {data["counts"]["outsidePublishedExtent"]} resolutions are statutory exclusions.
The name of the ledger category, `outsidePublishedExtent`, can mask
disagreement with an inherited XML extent. The statutory text controls here.

## The original Act

[Sections 212–214](https://www.legislation.gov.uk/ukpga/2018/12/section/212/enacted)
give the assent exceptions, outstanding power, two-month period and extent rules.
The 16 remaining assent pairs are in section 182. Section 212(2)(f) can start
a power early, so appointments in this review supply whole-address bounds.
[SI 2018/625](https://www.legislation.gov.uk/uksi/2018/625/made) regulation
2(1)(a)–(g) covers section 2 and Parts 2–7 including the specified schedules.
Regulation 3 and section 212(3) leave the four code purposes of sections
125–127 covered in two stages. The sharing and marketing codes fall under
the May appointment, the age design and journalism codes under July rules.
[SI 2019/1188](https://www.legislation.gov.uk/uksi/2019/1188/regulation/2/made)
completes sections 93, 102–105 and 108. Transitional and saving provisions
can preserve earlier rules for particular facts.

* [Section 214](https://www.legislation.gov.uk/ukpga/2018/12/section/214/enacted)
  restricts section 199 to England and Wales. [Schedule 12 paragraph 12](https://www.legislation.gov.uk/ukpga/2018/12/schedule/12/paragraph/12/enacted)
  excludes Scotland for paragraphs 1(1), 7 and 8. The 25 May 2018 XML
  inherits wider extent at 1(1). The two mixed Scottish parents stay open.
  Section 118 of the [2025 Act](https://www.legislation.gov.uk/ukpga/2025/18/section/118/enacted)
  later omits Schedule 12.
* Section 214(4) makes the receiving law material. Schedule 19 paragraph 187
  follows [Care Act 2014 s.128](https://www.legislation.gov.uk/ukpga/2014/23/section/128/enacted)
  for section 67. Paragraphs 199, 200, 202, 203 and 215–224 use
  [Investigatory Powers Act 2016 s.272](https://www.legislation.gov.uk/ukpga/2016/25/section/272/enacted)
  and [Digital Economy Act 2017 s.119](https://www.legislation.gov.uk/ukpga/2017/30/section/119/enacted).
  The receipt maps the receiving sections, including the omitted sections
  108–110. Paragraph 227 amends section 204 of this Act.
  [SI 2019/1434](https://www.legislation.gov.uk/uksi/2019/1434/regulation/2/made)
  specifies 00:01 on 2 December 2019. The next calendar day bounds that
  instant. Paragraphs 433 and 434 are direct supplementary rules.
* The remaining 4,664 Schedule 19 pairs include paragraph 211 despite
  its express appointment, pending receiving extent. Paragraphs 76 and
  201 were excepted and [omitted](https://www.legislation.gov.uk/uksi/2019/419/schedule/4/paragraph/3/made).
  The [correction slip](https://www.legislation.gov.uk/ukpga/2018/12/pdfs/ukpgacs_20180012_en_001.pdf)
  concerns inserted numbering in paragraph 73(b). Twenty Schedule 6
  pairs remain open for paragraph 62 and its parent. Another 24 pairs
  concern the Schedule 19 link in section 211.

## Later numbered provisions

The reader requires a numbered change annotation, matching dated feed
evidence and a text match within the inserting instruction after removing
spacing and quotation differences. A separately annotated change from
Commissioner to Commission can pass that text comparison under
[SI 2026/386](https://www.legislation.gov.uk/uksi/2026/386/made) Schedule 2
paragraph 23 and [SI 2026/1015](https://www.legislation.gov.uk/uksi/2026/1015/made).
These checks associate historical instructions with addresses. They
cannot establish that all words have survived unchanged.

* [SI 2019/419](https://www.legislation.gov.uk/uksi/2019/419/2020-12-31) regulation
  1(2) and Schedule 2 are checked in the transfer edition, including the
  changes in [SI 2020/1586](https://www.legislation.gov.uk/uksi/2020/1586/made).
  The pre-exit instrument is subject to [2020 c.1 Schedule 5 paragraph 1](https://www.legislation.gov.uk/ukpga/2020/1/schedule/5/paragraph/1/enacted)
  as commenced by [SI 2020/75](https://www.legislation.gov.uk/uksi/2020/75/made)
  absent displacement. Section 39 fixes 23:00 on 31 December 2020.
  Each accepted paragraph has a matching commencement entry. Regulation 5
  concerns interpretation. The day-only bound is 1 January 2021.
* [SI 2024/342](https://www.legislation.gov.uk/uksi/2024/342/made)
  substitutes Schedule 2 paragraphs 4A and 4B. Regulation 1 takes the later
  of 8 March and the day after making on 7 March 2024. The bound concerns
  this substitution. Earlier versions and judicial treatment are separate
  in the [immigration study](../immigration-exemption-sources.json).
* For 2025 c.18 [sections 141–142](https://www.legislation.gov.uk/ukpga/2025/18/section/142/enacted),
  the power exception again warrants bounds. The two-month rule covers
  sections 69 and 96. [SI 2025/904](https://www.legislation.gov.uk/uksi/2025/904/made)
  splits section 72(7) and excepts section 117(4)(a). No deemed dates in
  section 106(3) or (5) are used. [SI 2025/996](https://www.legislation.gov.uk/uksi/2025/996/made)
  uses the day after making for sections 79 and 88, then 17 November for
  sections 89–90. [SI 2026/82](https://www.legislation.gov.uk/uksi/2026/82/made)
  completes selected February and June appointments. Application and
  transitional qualifications remain separate. The Scottish parent of
  Schedule 12A stays open because section 141(4) excludes paragraph 23.
  Together with unmatched later addresses this leaves 579 pairs open.

## Worked applications

[Section 208](https://www.legislation.gov.uk/ukpga/2018/12/section/208/enacted)
addresses a capacity question determined in Scotland for someone under 16
exercising a data protection right or giving consent. A child of 11 with
established general understanding satisfies subsection (2). At 12, absent
rebuttal, subsection (3) presumes sufficient age and maturity for such
understanding. The model keeps actual understanding separate, makes no
adverse inference and does not decide the legality of processing.

Under [section 164A](https://www.legislation.gov.uk/ukpga/2018/12/section/164A/2026-12-11)
and [regulation 7](https://www.legislation.gov.uk/uksi/2026/82/regulation/7/made),
a qualifying complaint received on 18 June 2026 falls outside the new
subsections (3) and (4). For receipt on 19 June the 30-day acknowledgement
period ends 18 July inclusive using ordinary UK civil dates. Appropriate
steps to respond and communication of the outcome have a separate
requirement to act without undue delay. The model assumes a qualifying
complaint and receipt date where supplied.

## Replay

Run `python -m audit.data_protection_2018 --expect` with the official cache,
correction PDF, pdftotext and Lake available. [Coverage](coverage.json)
pins the input ledgers and official sources. The replay validates each row
against the previous ledger and compares all four output files byte for byte.
[Lean](Checked.lean) checks {len(data["groups"]):,} weighted subject, territory
and prior-state combinations, including holds, the partition and worked
examples against the [model](../../../../UKLaw/Legislation/DataProtection2018.lean).
XML extraction, mapping, weight assignment, interpretation and completeness
of the publisher's effects index remain external.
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
                    f"Changed data protection evidence {p.name}",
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
