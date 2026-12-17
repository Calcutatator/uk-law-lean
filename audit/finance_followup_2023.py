"""Finance (No. 2) Act 2023 historical commencement. Replays against pinned annual rows."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .local_act_prints import download_pdf
from .primary_cohort import authority_passages
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import TERRITORIES, json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier

ROOT = Path(f"results/{AS_OF}/primary-2023")
OUTPUT = ROOT / "finance-followup"
MODEL = Path("UKLaw/Legislation/FinanceFollowup2023.lean")
ANNUAL = ROOT / "coverage.json"
LEDGER = ROOT / "lifecycle.jsonl.gz"
INTAKE = ROOT / "primary-sources.json"
ORDERS = ROOT / "order-changes.json"
VAT = ROOT.parent / "primary-2021/order-changes.json"
Y24 = ROOT.parent / "primary-2024/source-capture.json"
Y25 = ROOT.parent / "primary-2025/source-capture.json"
PINS = {
    ANNUAL: "54e16206dc217ddf48860f26785321913f7a2ca092148232d62228143f10458e",
    LEDGER: "144046c57d11dbaa29c23e8cb12907e2790efa2d974f7bb42d080eef2ffb9db0",
    INTAKE: "840ee4931d62df4e57afad128e155db82ad6bc3feebace0bdabeafb789e082bd",
    ORDERS: "85d9e304a8b4c70ce2b38cdbf77253d09d9176bcea79e30d8dda315e68a8d12a",
    VAT: "60f61c2670dece559c9098c2976fc4ee3840cfb451aa9e02a101e1b27d1e3c50",
    Y24: "32c1a43d07542c30eaf79f26ba1d3cf876e6b5a818f8f3c097a1ec66376bbcfc",
    Y25: "6f6877e40a7cade28ec8ee6ffcfb6dc8b56bb219546e684cf33203896e2b20dc",
}
FILES = (*PINS, MODEL, *map(Path, (
    "audit/finance_followup_2023.py", "audit/provision_assessment.py", "audit/provision_versions.py",
    "audit/sources.py", "audit/recovered_appointments.py", "audit/primary_cohort.py", "audit/primary_commencement.py",
    "audit/provision_commencement.py", "audit/remote_gambling_2014.py", "audit/collect_effects.py",
    "audit/local_act_prints.py",
    "UKLaw/Interpretation/ProvisionLifecycle.lean", "UKLaw/Interpretation/Periods.lean",
)))
ACT = "ukpga/2023/30"
TITLE = "Finance (No. 2) Act 2023"
IA = "ukpga/1978/30"
FIRST, TRADE, SAFEGUARDS, SECOND = "uksi/2023/884", "uksi/2023/918", "uksi/2024/522", "uksi/2025/96"
FA24, FA25, FA26, ENERGY = "ukpga/2024/3", "ukpga/2025/8", "ukpga/2026/11", "ukpga/2026/26"
LATER = {FA24: "2024-02-22", FA25: "2025-03-20", FA26: "2026-03-18"}
CHARGE = "uksi/2022/1277"
EARLY = "2023-08-01"
ASSENT = "2023-07-11"
APPROVALS = "2025-02-01"
REVIEW = str(AS_OF)
CONTROLS = {
    (ACT, EARLY): "07b815cc321590968879ac1880bbae5d3a3fccc0e9a9a506955ce92207c50242",
    (IA, ASSENT): "7d4e785b3735785266e72c973fdd71cbe705eb7321c2436d5d69ebed593d763f",
    ("ukpga/2021/26", "enacted"): "bd0c5a9a45a9a357d84df6b68b597109b3ee4e19368bdd237170a23afd1d0160",
    (CHARGE, "made"): "fd898a0805e5a3a50c7113d7e128affeec42d536333ad8528761a4aec45046db",
    (FA24, "enacted"): "653ed46e77e0d4f19d4aad9e2b3d6bace67ecfba3d1b9abb27649612292857d8",
    (FA25, "enacted"): "dd3d383fb4e8f184970bbf5367285546fd1a8ad2f5ab8346a9a5d3f2a640d3a4",
    (FA26, "enacted"): "5b9d22185feaaa62d7059acd178dd329e87b4d97ce90a0365062ae339c8e9b9b",
    (ENERGY, "enacted"): "e104457f1e305d1ecb8f2a54a67c0136583f2c4185f94883b9d69ddaf842d028",
    (FIRST, "made"): "2d13410953f0f74dc0bc264444fc97756112a6280e1b693bd62e2c09c2f3c357",
    (TRADE, "made"): "d8397fbbeed5f022fdc9188fc857b46dfc18777985078f9399c3d9806436c58f",
    (SAFEGUARDS, "made"): "12251ef96bd454fb51a3ccb05b6982904b17b3cc00e5bc8a7f48061edd8c86d2",
    (SECOND, "made"): "e22f55b13cef73251548602ac5e420a034e91155e8b1214719377bd3d89c11cd",
}
DEFERRED = {
    FIRST: ("2023-07-31", EARLY, "section 120", "1st August 2023"),
    TRADE: ("2023-08-16", "2023-08-25", "17(2)", "25th August 2023"),
    SAFEGUARDS: ("2024-04-15", "2024-05-13", "3(2) of Schedule 20", "13th May 2024"),
    SECOND: ("2025-01-29", APPROVALS, "section 120", "1st February 2025"),
}
TIMES = {
    "defaultDay": ASSENT, "alcoholChapter": ASSENT, "earlierInstruction": ASSENT,
    "vatInterest": "2023-03-15", "firstRemainder": EARLY, "secondRemainder": APPROVALS,
    "trade": "2023-08-25", "safeguards": "2024-05-13", "hgv": EARLY,
    **{"later" + k.split("/")[1]: v for k, v in LATER.items()},
}
EXACT = {"defaultDay", "vatInterest", "alcoholChapter"}


def read(file):
    return json.loads(file.read_bytes())


def node(doc, key):
    found, = [e for e in doc.root.iter() if e.get("id") == key.replace("/", "-")]
    return found


def witness(doc, key, *phrases):
    words = text(node(doc, key))
    require(all(p in words for p in phrases), f"Check {doc.url}#{key}")
    return words


def canonical(element):
    return re.sub(r"\s+", "", text(element)).translate(str.maketrans("‘’“”", "''\"\""))


def originals(path):
    tag, num, *tail = path.removeprefix(ACT + "/").split("/")
    require(path.startswith(ACT + "/") and tag in {"section", "schedule"} and num.isdigit(), "Unexpected address")
    n = int(num)
    default = "Interpretation Act 1978 s.4(b) on assent"
    if tag == "section":
        require(1 <= n <= 354, "Unknown original section")
        j = int(tail[0]) if n in (30, 36, 319, 320, 348) and tail else 0
        subject = f".sectionNo {n} {j}"
        if n == 334:
            return subject, "vatInterest", "s.334(5) deemed commencement"
        if 117 <= n <= 120:
            return subject, "alcoholChapter", "s.120(1)(a) Chapter 10"
        if 44 <= n <= 116:
            if n in (74, 82, 83, 84, 85, 89, 110, 111):
                return subject, "secondRemainder", "s.120, SI 2023/884 reg.2 and SI 2025/96 reg.2(a)–(d)"
            return subject, "firstRemainder", "s.120 and SI 2023/884 reg.2(1)"
        if j in {30: (0, 1), 36: (0, 5), 319: range(5), 320: range(3), 335: (0,),
                 336: (0,), 348: range(3), 352: (0,)}.get(n, ()):
            heading = {30: 2, 36: 6, 319: 6, 320: 3, 335: 5, 336: 4, 348: "3)–(4", 352: 7}[n]
            return subject, "earlierInstruction", f"s.{n}({heading}) and {default}"
    else:
        require(1 <= n <= 24, "Unknown original schedule")
        p = int(tail[1]) if tail and n in (4, 13) else 0
        subject = f".scheduleNo {n} {p}"
        if n == 13 and (p == 0 or p >= 21):
            require(p <= 33, "Check Schedule 13 part")
            return subject, "secondRemainder", "s.120, SI 2023/884 reg.2(1)(j) and SI 2025/96 reg.2(e)"
        if 6 <= n <= 13:
            return subject, "firstRemainder", "s.120 and SI 2023/884 reg.2(1)"
        if n == 19:
            return subject, "trade", "Sch.19 para.17, SI 2023/918 regs.2–3"
        if n == 20:
            return subject, "safeguards", "Sch.20 para.3, SI 2024/522 reg.2"
        if n == 22:
            return subject, "hgv", "Sch.22 para.12 and " + default
        if n == 21:
            return subject, "earlierInstruction", "Sch.21 para.8 and " + default
        if n == 4 and p in (0, 8, 9, 11, 14):
            return subject, "earlierInstruction", "Sch.4 paras.8–9,11,14 and " + default
    return subject, "defaultDay", default


def start(route):
    return ["wholeStarted" if route in EXACT else "fullyStartedBy", TIMES[route]]


def base_evidence(original, docs, events):
    require(read_assent(original)["day"] == ASSENT and TITLE in text(node(original, "section/354")), "Title or assent")
    witness(docs[IA], "section/4", "where no provision is made", "the day on which the Act receives the Royal Assent")
    witness(docs[IA], "section/22", "to any Act passed after the commencement of this Act")
    passages = authority_passages(original, ACT)[0]
    signals = {p: t for p, t in passages.items() if re.search(r"into force", t, re.IGNORECASE)}
    require(len(signals) == 28 and len(passages) == 5519, "Check original timing language")
    for p, phrase in {
        "section/30/2": "15 December 2022", "section/36/6": "17 November 2022",
        "section/319/6": "subsections (2) to (4)", "section/320/3": "6pm on 15 March 2023",
        "section/334/5": "This section is treated as having come into force on 15 March 2023",
        "section/336/4": "immediately after the coming into force of Schedule 29",
        "section/348/3": "the day on which this Act is passed", "section/348/4": "6 June 2022",
        "schedule/4/paragraph/8/3": "15 March 2023", "schedule/4/paragraph/9/2": "20 July 2022",
        "schedule/21/paragraph/8": "1 April 2023 in relation to soft drinks",
        "schedule/22/paragraph/12": "1 August 2023",
    }.items():
        require(phrase in signals[p], "Review amended instruction " + p)
    for p in ("section/335/5", "section/352/7", "schedule/4/paragraph/11/2", "schedule/4/paragraph/14/2"):
        require("always" in passages[p] and "effect" in passages[p], "Check retrospective application")
    witness(docs[CHARGE], "regulation/2/2", "1st January 2023", "except that paragraph 3(3)", "paragraph 4(1)")
    witness(docs["ukpga/2021/26"], "schedule/29/paragraph/3/3", "12E", "paragraph 4(1) or (1A)")
    witness(original, "section/336/2", "4(1A)", "production of evidence")
    for p in ("section/264", "section/278"):
        witness(original, p, "has effect in relation to accounting periods commencing on or after 31 December 2023")
    witness(original, "section/120", "this Chapter", "so far as it confers a power to make regulations",
            "the Commissioners may by regulations appoint", "different purposes or different areas")
    for schedule, paragraph in [(19, 17), (20, 3)]:
        witness(original, f"schedule/{schedule}/paragraph/{paragraph}", "power to make regulations",
                "The remaining provisions", "Secretary of State may by regulations appoint")
    for i, (lo, hi) in enumerate([(44, 49), (50, 53), (54, 71), (72, 81), (82, 89),
                                    (90, 97), (98, 107), (108, 112), (113, 116), (117, 120)], 1):
        block = node(original, f"part/2/chapter/{i}")
        require([e.get("id") for e in block.iter(LEG + "P1") if e.get("id")] ==
                [f"section-{n}" for n in range(lo, hi + 1)], "Check Part 2 labels")
    for i, (lo, hi) in enumerate([(1, 20), (21, 33)], 1):
        block = node(original, f"schedule/13/part/{i}")
        require([e.get("id") for e in block.iter(LEG + "P1") if e.get("id")] ==
                [f"schedule-13-paragraph-{n}" for n in range(lo, hi + 1)], "Check Schedule 13 labels")
    rows = [e for e in events if e["type"] == "coming into force"]
    counts = Counter((e["affecting_act"], t["day"]) for e in rows for t in e["stages"])
    require(len(events) == 993 and len(rows) == 339 and
            counts == {(ACT, ""): 120, (ACT, ASSENT): 51, (FIRST, EARLY): 127, (SECOND, APPROVALS): 21,
                       (TRADE, "2023-08-25"): 17, (SAFEGUARDS, "2024-05-13"): 3}, "Revisit appointment history")
    return {"signals": signals, "events": len(events), "commencements": len(rows),
            "application_phrases": [p for p, t in passages.items() if re.search(r"\b(?:has|have) effect\b", t)]}


def appointments(sources, docs):
    feeds = read(ORDERS)["orders"]
    record = {}
    for key, (made, when, enabling, printed) in DEFERRED.items():
        doc = docs[key]
        day, = [e.get("Date") for e in doc.root.iter(META + "Made")]
        recital, = doc.root.iter(LEG + "EnactingText")
        clause = witness(doc, "regulation/2", printed, "not already in force")
        require(day == made and ASSENT <= made < when and enabling in text(recital)
                and "Finance (No.2) Act 2023" in text(recital).replace("No. 2", "No.2"), "Revisit appointment")
        effects = changes(sources, feeds[key], key)
        if key == FIRST:
            require(all(t in clause for t in ("Chapters 1 to 3", "Schedules 6 to 9", "excepting section 74",
                    "sections 86 to 88", "subsection (1)(b) to (d)", "Chapters 6 and 7", "Schedule 10",
                    "section 108", "Schedule 11", "section 109", "section 112", "Schedule 12", "section 113",
                    "section 114", "Part 1 of Schedule 13", "sections 115", "116")), "First alcohol stage")
            amended = [e for e in effects if e["type"] != "coming into force"]
            require(len(effects) == 33 and len(amended) == 8 and
                    {(e["affected_label"], e["type"], e["affecting_act"]) for e in amended} ==
                    {(f"reg. {n}", "omitted", SECOND) for n in ("3(1)", 4, 5, 6, 7, 8, 9)} |
                    {("Sch. para. 10", "revoked", FA25)}, "Check whether appointment changed")
            witness(docs[SECOND], "schedule/2/paragraph/11", "Omit", "regulation 3(1)", "regulation 9")
            witness(docs[FA25], "section/64/3/j", "paragraph 10 of the Schedule", "2023/884")
            witness(docs[FA25], "section/64/4", "1 May 2025")
            witness(doc, "regulation/10", "excise duty point", "discounted rate", "produced and had become chargeable")
        else:
            require(not effects, f"Check later effect at {key}")
        record[key] = {"made": day, "appointment": when, "power": text(recital), "text": clause,
                       "changes": len(effects)}
    witness(docs[SECOND], "regulation/2", "section 74", "sections 82 to 85", "section 89",
            "sections 110 and 111", "Part 2", "Schedule 13")
    witness(docs[SECOND], "regulation/3", "immediately before", "must be approved", "same terms, conditions")
    witness(docs[SECOND], "regulation/4", "excise duty point", "payment and returns")
    witness(docs[TRADE], "regulation/2", "Schedule 19")
    witness(docs[TRADE], "regulation/3", "before the appointed date", "dumping or subsidisation", "safeguarding")
    witness(docs[SAFEGUARDS], "regulation/2", "Schedule 20")
    require(not changes(sources, read(VAT)["orders"][CHARGE], CHARGE), "Check the VAT commencement order")
    return record


def substantive(original, revised, docs, events):
    checks = [
        ("section/48", "rates shown in Schedule 7"),
        ("section/115", "at least 11.5%", "not exceeding 14.5%", "12.5%", "18 months", "section 48"),
        ("section/279/1", "45%"),
        ("section/279/3", "exceeds the levy threshold"),
        ("section/279/4", "50,000 megawatt hours", "by 365"),
        ("section/279/5", "Step 6", "allowable costs", "revenue allowance", "nil or less"),
        ("section/279/6", "£10 million", "by 365"),
        ("section/279/7", "joint venture", "anti-avoidance"),
        ("section/280/2", "1 January 2023", "31 March 2028"),
        ("section/281", "£75", "nearest whole penny", "fair and reasonable basis", "applied separately"),
    ]
    for key, *phrases in checks:
        witness(original, key, *phrases)
    witness(docs[FA24], "section/21", "qualifying new generating plant", "21 November 2023")
    witness(docs[ENERGY], "section/1", "45%", "55%", "beginning on or after 1 July 2026",
            "straddling period", "on a time basis", "30 June 2026", "pre-commencement instalments")
    witness(revised, "section/279/1", "55%")
    row, = [e for e in events if e["affecting_act"] == ENERGY]
    require(row["affected_label"] == "s. 279(1)" and read_assent(docs[ENERGY])["day"] ==
            row["stages"][0]["day"] == "2026-07-15", "Rate amendment changed")
    return {"original": [c[0] for c in checks], "later": [FA24 + "/section/21", ENERGY + "/section/1"],
            "rate_effect": row["id"], "rate_day": "2026-07-01", "rate_assent": "2026-07-15"}


def instruments(sources, docs):
    for k, day in LATER.items():
        require(read_assent(docs[k])["day"] == day, "Change in amending Act assent")
    witness(docs[FA24], "section/22", "Schedule 12", "F(No.2)A 2023")
    witness(docs[FA24], "schedule/12/paragraph/1", "Parts 2 to 4", "31 December 2023")
    witness(docs[FA25], "section/19", "UTPR", "Parts 3 and 4")
    witness(docs[FA25], "section/82", "349")
    witness(docs[FA25], "schedule/4/paragraph/10", "31 December 2024")
    witness(docs[FA25], "schedule/4/paragraph/51/4", "(1)(f), (2)(f) and (3)(b)(i) and (iv)", "7 November 2024")
    witness(docs[FA25], "schedule/4/paragraph/72", "paragraph 52", "31 December 2023", "retrospection election")
    witness(docs[FA26], "section/50", "Schedule 8", "F(No.2)A 2023")
    witness(docs[FA26], "schedule/8/paragraph/1", "2 to 31 and 33 to 51")
    witness(docs[FA26], "schedule/8/paragraph/53", "31 December 2025", "21 July 2025",
            "Paragraph 32", "2 December 2025", "retrospection election")
    for item, file, sch in [(FA24, Y24, 12), (FA25, Y25, 4)]:
        src = read(file)["acts"][item]
        require(src["original"]["sha256"] == docs[item].digest, "Different later Act edition")
        events = changes(sources, src["effects"], item)
        require(not any(re.match(rf"Sch\. {sch}\b", e["affected_label"]) for e in events),
                "Check later schedule amendments")


def index_nodes(doc):
    rows = {}
    for e in doc.root.iter():
        if e.get("id") and e.get("IdURI"):
            key = identifier(e.get("IdURI"))
            require(key not in rows, f"Repeated identifier in source at {key}")
            rows[key] = e
    return rows


def inventory(original, early, revised):
    first, aug, dated = (publication(doc, ACT, updated)
                         for doc, updated in [(original, False), (early, True), (revised, True)])
    require(first.keys() == aug.keys() and len(first) == 6028 and len(dated) == 7024 and
            len(first.keys() & dated.keys()) == 5854, "Different English inventories")
    require(all(len(items) == 1 and items[0]["uri"] for group in (first, aug, dated) for items in group.values()),
            "Check identifier variants")
    missing = first.keys() - dated.keys()
    left, before, now = map(index_nodes, (original, early, revised))
    for p in missing:
        row, = aug[p]
        require(row["uri"] == first[p][0]["uri"] and row["extent"] == TERRITORIES and
                canonical(left[identifier(row["uri"])]) == canonical(before[identifier(row["uri"])]),
                f"Check missing historical address {p}")
    require(all(r[0]["extent"] == TERRITORIES for r in dated.values()), "Review changed dated extent")
    additional = {p: now[identifier(dated[p][0]["uri"])] for p in sorted(dated.keys() - first.keys())}
    return first, missing, additional


def numbered(element, trail=()):
    for child in element:
        label = child.find(LEG + "Pnumber")
        sub = trail
        if label is not None:
            sub = (*trail, text(label))
            yield sub, child
        yield from numbered(child, sub)


# Old labels which no longer have a complete insertion wrapper, explicit
# renumberings, and a new Schedule root. The key must also match the effect
# feed, the cited amending text and a real dated-only address.
P24 = FA24 + "/schedule/12/paragraph/"
P25 = FA25 + "/schedule/4/paragraph/"
P26 = FA26 + "/schedule/8/paragraph/"
OVERRIDES = {
    "schedule/15/paragraph/2/1/za": (P24 + "16/2", "za"),
    "schedule/16/paragraph/2/11/a": (P24 + "34/2/d/i", "become paragraph (a)"),
    **{"schedule/16/paragraph/10/1" + s: (P24 + "58/3/a", "become sub-paragraph (1)")
       for s in ("", "/a", "/b", "/c")},
    **{"schedule/16/paragraph/5/1" + s: (P25 + "46/7/a", "becomes sub-paragraph (1)")
       for s in ("", "/a", "/b")},
    "schedule/16A": (P24 + "41/1", "After Schedule 16 insert— Schedule 16A"),
    "schedule/16A/paragraph/2/1": (P25 + "51/3/b/i", "becomes sub-paragraph (1)"),
    "schedule/16A/paragraph/2/2": (P25 + "51/3/b/iv", "at the end insert— 2"),
    "schedule/16A/paragraph/2/3": (P25 + "51/3/b/iv", "at the end insert— 2"),
    **{"section/165/2/a/" + s: (P24 + "50/6/b", "sub-paragraphs (i) and (ii)") for s in ("i", "ii")},
    "section/168/12": (P24 + "14/8", "12"),
    "section/183/5/a": (P25 + "29/a/i", "become paragraph (a)"),
    "section/241/4": (P25 + "51/1/f", "4"),
    "section/256/5": (P25 + "51/2/f", "5"),
}
RETRO = {P25 + "51/" + t for t in ("1/f", "2/f", "3/b/i", "3/b/iv")}


def later_paths(docs, revised, additional, events):
    by_ref = defaultdict(list)
    for e in events:
        if e["affecting_act"] in LATER:
            for ref in e["affecting_refs"]:
                by_ref[ref["path"]].append(e)
    source = {key: elem for owner in LATER for key, elem in index_nodes(docs[owner]).items()
              if key in by_ref and key.startswith((P24, P25, P26, FA24 + "/section/21/", FA25 + "/section/82/"))}
    comments = {e.get("id"): {identifier(t.get("URI")) for t in e.iter() if t.get("URI")} & source.keys()
                for e in revised.root.iter(LEG + "Commentary")}
    blocks = {k: [(trail, child.tag, canonical(child)) for group in el.iter(LEG + "BlockAmendment")
                  for trail, child in numbered(group)] for k, el in source.items()}
    result = {}
    for p, target in additional.items():
        rel = p.removeprefix(ACT + "/")
        if rel in OVERRIDES:
            key, phrase = OVERRIDES[rel]
            require(key in source and phrase in text(source[key]), "Check individually bound address " + p)
            mode = "individual"
        else:
            marker = target.find(LEG + "Pnumber")
            require(marker is not None, f"Missing revised number at {p}")
            refs = {r for x in marker.iter() if x.tag in (LEG + "Addition", LEG + "Substitution")
                    for r in comments[x.get("CommentaryRef")]}
            terms = tuple(rel.split("/"))
            body = canonical(target)
            # Three new sub-paragraphs in FA 2025 Sch.4 para.52 use P4 in the
            # quotation, P2 in the target. Require all text for that exception.
            candidates = [(r, wording == body) for r in refs for t, tag, wording in blocks[r]
                          if terms[-len(t):] == t and (tag == target.tag or
                          (r.startswith(P25 + "52/") and wording == body))]
            exact = {r for r, same in candidates if same}
            selected = exact or {r for r, _ in candidates}
            require(len(selected) == 1, f"Ambiguous source for {p}: {selected}")
            key, = selected
            mode = "matchingText" if exact else "numberedBlock"
        owner = "/".join(key.split("/")[:3])
        day = "2024-11-07" if key in RETRO else LATER[owner]
        evidence = [e for e in by_ref[key] if e["affecting_act"] == owner and
                    any(t["day"] == day for t in e["stages"])]
        require(evidence, f"Check effect stage in {key}")
        year = owner.split("/")[1]
        result[p] = {"instruction": key, "matched": mode, "stage": day, "bound": LATER[owner],
                     "effects": sorted(e["id"] for e in evidence), "year": year}
    require(len(result) == 1170 and sum(x["matched"] == "individual" for x in result.values()) == len(OVERRIDES),
            "Recheck the insertion cohort")
    require(Counter(x["matched"] for x in result.values()) ==
            {"matchingText": 1080, "numberedBlock": 71, "individual": 19}, "Revisit wording comparisons")
    for event in events:
        if event["type"] == "omitted":
            for ref in event["affected_refs"]:
                path = ref["path"]
                if path in result and path != ACT + "/schedule/16A":
                    result[path].setdefault("omission_refs", []).append(event["id"])
    return result


PRINT = CACHE / "primary-cohorts/2025/originals/ukpga_20250008_en.pdf"
PRINT_SHA = "09e3310a18d3699e2b8c8691fce3fbda823f44d554b863dccbe56ffb1ff63b60"
TARGET = ACT + "/schedule/14/paragraph/13/11"


def wording(sources, docs, revised, later):
    key = P25 + "52/3"
    phrase = "is instead 30 June 2026 instead."
    doc = docs[FA25]
    dated = sources.document(FA25, REVIEW)
    require(dated.digest == read(Y25)["acts"][FA25]["dated"]["sha256"], "Review revised Finance Act 2025")
    for d in (doc, dated):
        witness(d, "schedule/4/paragraph/52/3", phrase)
    for i, t in [(8, "15 months"), (9, "first accounting period"), (10, "18 months"), (11, phrase)]:
        witness(revised, "schedule/14/paragraph/13/" + str(i), t)
    witness(doc, "schedule/4/paragraph/72/1", "paragraph 52", "31 December 2023")
    require(later[TARGET]["instruction"] == key and later[TARGET]["matched"] == "matchingText",
            "Check the insertion source")
    url = f"{TNA}/{FA25}/pdfs/{PRINT.name}"
    if not sources.offline and not PRINT.exists():
        download_pdf(url, PRINT, sources)
    require(any(n.get("URI", "").replace("http:", "https:", 1) == url and n.get("Print") == "true"
                for n in doc.root.iter(META + "Alternative")) and digest(PRINT) == PRINT_SHA, "Check print")
    page = subprocess.check_output(["pdftotext", "-q", "-layout", "-f", "176", "-l", "176", str(PRINT), "-"],
                                   text=True)
    words = " ".join(page.split())
    require(words.startswith("168 Finance Act 2025 (c. 8)") and words.count(phrase) == 1
            and "below-threshold notification" in words, "Review duplicate instead")
    return {"phrase": phrase, "source": key, "target": TARGET, "print": url, "print_sha256": PRINT_SHA,
            "printed_page": 168, "pdf_page": 176, "source_edition": dated.url, "effect_ids": later[TARGET]["effects"],
            "application": P25 + "72/1/e", "start": LATER[FA25], "registration_decision": None}


def transition(row, route, basis, is_missing):
    prior = "extentUnresolved" if is_missing else "noWholeAuthorityLocated"
    extent = "unresolvedExtent" if is_missing else "insidePublishedExtent"
    require(row["act"] == ACT and row["path"].startswith(ACT + "/") and row["territory"] in TERRITORIES and
            row["start"] == [prior] and row["extent_reading"] == extent and row["reported_later_effects"] is True
            and not row["whole_days"] and not row["remainder_days"] and row["ordinary"] == ["startNeedsReview"],
            "Not an eligible unresolved pair")
    return {"act": ACT, "path": row["path"], "territory": row["territory"], "prior": row["start"],
            "start": start(route), "basis": basis + ("; extent in 2023-08-01 edition" if is_missing else "")}


def reconcile(first, missing, later, emit):
    groups, routes = Counter(), Counter()
    seen = set()
    marker = ACT.encode()
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if marker not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            p = row["path"]
            pair = p, row["territory"]
            require(pair not in seen and ((p in first) != (p in later)), f"Invalid or duplicate row for {p}")
            seen.add(pair)
            if p in first:
                subject, route, basis = originals(p)
            else:
                r = later[p]
                subject = ".added" + r["year"]
                route = "later" + r["year"]
                basis = r["instruction"] + " and Interpretation Act 1978 s.4, bound at amending assent"
            change = transition(row, route, basis, p in missing)
            groups[subject, route, p in missing] += 1
            routes[route] += 1
            emit(change)
    require(seen == {(p, t) for p in first.keys() | later.keys() for t in TERRITORIES} and
            len(seen) == 28792 and all(n % 4 == 0 for n in groups.values()), "Incomplete annual population")
    exact = sum(routes[r] for r in EXACT)
    return {"groups": [{"subject": s, "route": r, "historical_extent": h, "pairs": n}
                       for (s, r, h), n in sorted(groups.items())],
            "counts": {"pairs": len(seen), "exact": exact, "by": len(seen) - exact, "remaining": 0,
                       "original": len(first), "later_only": len(later), "original_only": len(missing)},
            "routes": dict(sorted(routes.items()))}


def verify(sources, emit):
    require(all(digest(p) == sha for p, sha in PINS.items()), "Annual source receipt changed")
    baseline = read(ANNUAL)
    require(baseline["as_of"] == REVIEW and baseline["ledger_hashes"][LEDGER.name] == PINS[LEDGER],
            "Annual review changed")
    capture = read(INTAKE)["acts"][ACT]
    original, revised = sources.document(ACT, "enacted"), sources.document(ACT, REVIEW)
    require(capture["title"] == TITLE and all(capture[name]["sha256"] == doc.digest and
            capture[name]["url"] == doc.url for name, doc in [("original", original), ("dated", revised)]),
            "Wrong Act or edition")
    docs = {}
    for (key, version), sha in CONTROLS.items():
        doc = sources.document(key, version)
        require(doc.digest == sha, f"Source changed {doc.url}")
        docs[key] = doc
    events = changes(sources, capture["effects"], ACT)
    base = base_evidence(original, docs, events)
    orders = appointments(sources, docs)
    instruments(sources, docs)
    first, missing, additional = inventory(original, docs[ACT], revised)
    later = later_paths(docs, revised, additional, events)
    case = substantive(original, revised, docs, events)
    observation = wording(sources, docs, revised, later)
    summary = reconcile(first, missing, later, emit)
    return {**summary, "as_of": REVIEW, "act": ACT, "title": TITLE, "assent": ASSENT, "in_force_denominator": None,
            "original_only": sorted(missing), "exceptions": base, "appointments": orders, "later": later,
            "levy": case, "wording": observation, "inputs": {str(p): digest(p) for p in FILES},
            "sources": dict(sorted(sources.used.items()))}


def proof(inv):
    lines = ["import UKLaw.Legislation.FinanceFollowup2023",
             "open Std.Time UKLaw.Legislation.FinanceFollowup2023 UKLaw.Interpretation.ProvisionLifecycle",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             "namespace UKLaw.CheckedFinance2023", f"def snapshot : PlainDate := {day_term(REVIEW)}"]
    for route in sorted(inv["routes"]):
        k, day = start(route)
        day = day_term(day)
        args = f"[{day}] []" if k == "wholeStarted" else f"[] [{day}]"
        lines.extend([f"example : start .{route} = .{k} {day} ∧",
                      f"    readStart snapshot .insidePublishedExtent {args} = start .{route} := by decide +kernel"])
    groups = inv["groups"]
    totals = []
    for i in range(0, len(groups), 40):
        chunk = groups[i:i+40]
        values = [f'  ({r["subject"]}, .{r["route"]}, {str(r["historical_extent"]).lower()}, {r["pairs"]})'
                  for r in chunk]
        lines += [f"private def g{i} : List (Subject × Rule × Bool × Nat) := [",
                  ",\n".join(values), "]",
                  f"example : g{i}.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0 ∧ n % 4 = 0))",
                  "    = true := by decide +kernel"]
        tally = []
        for expression, test in [
            ("n", lambda r: True), ("if h then n else 0", lambda r: r["historical_extent"]),
            ("match start r with | .wholeStarted _ => n | _ => 0", lambda r: r["route"] in EXACT),
            ("match start r with | .fullyStartedBy _ => n | _ => 0", lambda r: r["route"] not in EXACT),
        ]:
            count = sum(r["pairs"] for r in chunk if test(r))
            tally.append(count)
            pattern = ("_, r, _, n" if "start r" in expression else
                       "_, _, h, n" if "if h" in expression else "_, _, _, n")
            lines += [f"example : (g{i}.map (fun ({pattern}) => {expression})).sum = {count} := by decide +kernel"]
        totals.append(tally)
    for i, count in enumerate([28792, 696, inv["counts"]["exact"], inv["counts"]["by"]]):
        lines += ["example : " + " + ".join(str(t[i]) for t in totals) + f" = {count} := by decide +kernel"]
    lines += ["""
example : rule (.sectionNo 89 1) = .secondRemainder ∧
    rule (.scheduleNo 13 0) = .secondRemainder ∧ rule (.scheduleNo 13 20) = .firstRemainder ∧
    rule (.scheduleNo 13 21) = .secondRemainder := by decide +kernel
example : rule (.sectionNo 319 5) = .defaultDay ∧ rule (.sectionNo 319 4) = .earlierInstruction ∧
    rule (.sectionNo 320 2) = .earlierInstruction := by decide +kernel
example : savedInvestigation .established ⟨2023,8,24,by decide⟩ = .established ∧
    savedInvestigation .established ⟨2023,8,25,by decide⟩ = .ruledOut := by decide +kernel
example : deemedApproval .established .unverified = .unverified ∧
    deemedApproval .established .established = .established := by decide +kernel
example : transition .established .established approvals = .producedAndChargedOnAugustFirst ∧
    transition .established .ruledOut approvals = .chargedAt approvals ∧
    transition .unverified .established alcohol = .unverified := by decide +kernel
example : lastWineDay = ⟨2025,1,31,by decide⟩ ∧ deemedStrength alcohol .established 1150 = some 1250 ∧
    deemedStrength lastWineDay .established 1450 = some 1250 ∧
    deemedStrength lastWineDay .established 1451 = none ∧
    deemedStrength approvals .established 1250 = none := by decide +kernel

open Filing
example : deadline periodBoundary ⟨2024,12,31,by decide⟩ .established .belowThresholdNotification =
    some earliest ∧
    deadline ⟨2025,1,1,by decide⟩ ⟨2025,12,31,by decide⟩ .established (.selfAssessment .established) =
    some ⟨2027,6,30,by decide⟩ ∧
    deadline ⟨2025,1,1,by decide⟩ ⟨2025,12,31,by decide⟩ .established .belowThresholdNotification =
    some ⟨2027,3,31,by decide⟩ := by decide +kernel
example : applyMinimum earliest = earliest ∧
    deadline ⟨2023,12,30,by decide⟩ ⟨2024,11,30,by decide⟩ .established .belowThresholdNotification =
    none ∧ deadline periodBoundary ⟨2024,12,30,by decide⟩ .established (.selfAssessment .unverified) =
    none := by decide +kernel

open Levy
private def annual : Inputs :=
  ⟨⟨⟨2023,1,1,by decide⟩, ⟨2023,12,31,by decide⟩, true⟩, [⟨25000,7500⟩,⟨75000,7500⟩],
    2000000000,150000000,.established⟩
example : benchmarkTotal annual = 750000000 ∧
    assess annual = some ⟨45000000 * (365 * 100 * 365),365 * 100 * 365⟩ := by decide +kernel
example : assess { annual with scopeAndAttribution := .unverified } = none ∧
    assess { annual with allocated := [⟨50000,7500⟩] } = some ⟨0,365 * 100 * 365⟩ ∧
    qualifies { annual with allocated := [⟨50001,7500⟩] } = true := by decide +kernel

private def straddling : Inputs :=
  ⟨⟨⟨2026,6,27,by decide⟩, ⟨2026,7,6,by decide⟩, false⟩, [⟨2000,8200⟩],46000000,1600000,.established⟩
example : straddling.period.before = 4 ∧ straddling.period.after = 6 ∧
    rateWeight straddling.period = 510 ∧ scaledExcess straddling = 220000000 ∧
    assess straddling = some ⟨112200000000,365000⟩ := by decide +kernel
example : rateWeight ⟨change,change,false⟩ = 55 ∧
    adjustment .established 10000 12000 = some 2000 ∧
    adjustment .unverified 10000 12000 = none := by decide +kernel
end UKLaw.CheckedFinance2023
"""]
    return "\n".join(lines)


def report(inv):
    totals = inv["counts"]
    table = []
    for r, count in inv["routes"].items():
        label, date = start(r)
        table.append(f"| {r} | {label} | {date} | {count:,} |")
    return f"""# Finance (No. 2) Act 2023

**All {totals['pairs']:,} previously open address and territory pairs have historical commencement evidence.**
There are {totals['exact']:,} exact days and {totals['by']:,} upper bounds. The review date is 11 December 2026.
Every pair retains the annual flag for later changes. These results cannot establish present application,
survival or a person's liability.

| Route | Reading | Day | Pairs |
| --- | --- | --- | ---: |
{chr(10).join(table)}

## Addresses and date evidence

The [reader](../../../../audit/finance_followup_2023.py) checks 6,028 [enacted]({TNA}/{ACT}/enacted)
and 7,024 [dated]({TNA}/{ACT}/{REVIEW}) addresses, 5,854 in common. Each address is checked in all four
UK territories. The [1 August 2023 edition]({TNA}/{ACT}/{EARLY}) supplies historical UK-wide extent
for 174 addresses missing from the dated edition. Each has the identical source identifier and matching
descendant text after normalising whitespace and quotation marks. The other 7,024 addresses use the
territorial labels in the dated publication. A historical date for an original address need not be
the date of the words now found there.

[Interpretation Act 1978 s.4]({TNA}/{IA}/section/4/{ASSENT}) supplies the default day of Royal Assent,
11 July 2023, unless another commencement provision governs. This classification depends on the review
of the enacted text. The [receipt](coverage.json) retains all 28 matches for “into force” in the indexed
passages and a separate application index. The signal search supports the human reading. It cannot
establish that every exception has been identified.

* [Section 334(5)]({TNA}/{ACT}/section/334/enacted) deems the **section** to have started on 15 March
  2023. Sections 30, 36, 319, 320 and 348 and Schedule 4 refer to specified **amendments**. Their
  containing provisions use the later assent bound. This includes the 6 pm March 15 tobacco change
  in s.320(3). Section 319(5) falls outside s.319(6). Sections 335 and 352 and parts of Schedule 4
  address earlier effect. The bound avoids inventing an exact retrospective day for a whole address.
* [Section 336(4)]({TNA}/{ACT}/section/336/enacted) places the VAT changes immediately after the
  [Schedule 29 appointment]({TNA}/{CHARGE}/regulation/2/made) on 1 January 2023. That appointment
  expressly excludes part of paragraph 3(3) concerning VATA Schedule 11 paragraph 4(1). The bound
  concerns the amending instructions. It leaves the excluded matter and entitlement to interest undecided.
  Schedule 21 has an April 2023 packaging or import condition. Schedule 22 fixes 1 August 2023
  for its amendments. In each case the outer date covers both the instructions and default provisions.
* [Section 120]({TNA}/{ACT}/section/120/enacted) starts Chapter 10 of Part 2 and specified regulatory
  powers on assent. [SI 2023/884 reg.2]({TNA}/{FIRST}/regulation/2/made) appoints the first remainder
  on 1 August 2023. It reaches s.89 only for identified purposes and Schedule 13 only for Part 1.
  [SI 2025/96 reg.2]({TNA}/{SECOND}/regulation/2/made) covers the outstanding sections, s.89 and Part 2
  of that Schedule on 1 February 2025. The reader checks the actual Chapter and Schedule boundaries.
  Eight later changes to the first instrument affect regulations 3–9 or Schedule paragraph 10.
  Regulation 2 is unaffected by those changes.
* The wine rule in [s.115]({TNA}/{ACT}/section/115/enacted) treats strengths from 11.5% to 14.5%
  inclusive as 12.5% for the charge. The 18-month window runs from the s.48 start to 31 January 2025
  inclusive. The model separately checks SI 2023/884 reg.10 for old charges with a later duty point,
  including the discounted-rate branch. SI 2025/96 reg.3 carries forward qualifying approvals with the
  applicable existing terms. Regulation 4 preserves specified payment and return rules for earlier duty points.
* [SI 2023/918]({TNA}/{TRADE}/made) and [SI 2024/522]({TNA}/{SAFEGUARDS}/made) appoint the remainder
  of Schedules 19 and 20. The former preserves the position of two specified types of investigation
  initiated before 25 August 2023. This saving limits application without changing the general bound.

## Later numbered provisions

Of 1,170 addresses appearing only in the dated text, 1,080 match the entire numbered wording quoted
in an amending instrument, after whitespace and quote normalisation. A further 71 use the number,
block structure and dated editorial reference, allowing subsequent text changes. Nineteen have explicit
individual bindings, including renumberings, omitted insertions and Schedule 16A. The reader checks the
amending XML, reference and corresponding stage evidence. The dated text need not remain operative.
The bounds use the assent of the amending Act, preserving any earlier deemed stage in the receipt.
They make no claim to identify first use of a label. The relevant tax periods and elections require
separate evidence under [FA 2024 Sch.12]({TNA}/{FA24}/schedule/12/enacted),
[FA 2025 Sch.4]({TNA}/{FA25}/schedule/4/enacted) and [FA 2026 Sch.8]({TNA}/{FA26}/schedule/8/enacted).
The November 2024 deeming in FA 2025 paragraph 51(4) is confined to its named amendments.
FA 2026 paragraph 53(3) singles out paragraph 32, outside the group amending this Act.

The [dated filing clause]({TNA}/{TARGET}/{REVIEW}) repeats “instead” as in the
[Finance Act 2025 print, p.168, PDF p.176]({TNA}/{FA25}/pdfs/{PRINT.name}#page=176).
The model reads a single 30 June 2026 minimum under paragraph 13(11). It checks 15 months
from the day after the accounting period ends, or 18 months for a self-assessment return for
the first registered period, and preserves any later date. A below-threshold notification does
not get that 18-month exception. The floor had passed at review. This observation leaves
correction review and any register decision separate.

## Electricity generator levy

[Section 279]({TNA}/{ACT}/section/279/enacted) uses a strict threshold of more than 50,000 MWh
for a year. A shorter period scales both that threshold and the £10 million allowance by days
divided by 365. The calculation deducts the benchmark amount, allowable costs and allowance with
a zero floor. The [2026 change]({TNA}/{ENERGY}/section/1/enacted) raises 45% to 55% for qualifying
periods starting from 1 July 2026. A straddling period allocates exceptional receipts by actual days
either side. Separate instalment rules refer to 15 July, the day of assent.

The checked annual example uses 100,000 MWh at £75 per MWh, £20 million in receipts and £1.5 million
in costs. The resulting £1 million of exceptional receipts gives £450,000 at 45%. A hypothetical
ten-day example has four days at 45% and six at 55%, giving an effective 51%. Its illustrative £82
benchmark is an input. The calculation works in whole MWh and pence, retaining fractional results.
Confirmed inputs must establish the period, undertaking, generation and financial-year allocations,
applicable indexed benchmarks, new plant exclusion, costs and other adjustments. The model reserves
unknown inputs. It does not compute a real tax bill.

## Replay

The [model](../../../../UKLaw/Legislation/FinanceFollowup2023.lean) and [checks](Checked.lean) cover
the grouped scope decisions and counts, transition examples, deadline boundaries and levy calculations.
Source interpretation, XML extraction and address binding remain outside Lean. The [ledger](resolutions.jsonl.gz)
contains only transitions from unresolved annual rows. Reproduce with the official cache and Poppler.

~~~sh
lake build UKLaw.Legislation.FinanceFollowup2023
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.finance_followup_2023 --expect {OUTPUT}
~~~
"""


def run(output=OUTPUT, expected=None, online=False):
    output.parent.mkdir(exist_ok=True, parents=True)
    require(not (expected and online), "Replay uses the offline cache")
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "resolutions.jsonl.gz") as emit:
            data = verify(OfficialSources(CACHE / "official", offline=not online, timeout=90), emit)
        (work / "Checked.lean").write_text(proof(data))
        subprocess.run(["lake", "env", "lean", "-j1", str(work / "Checked.lean")], check=True)
        (work / "REPORT.md").write_text(report(data))
        data["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", data)
        if expected:
            for p in work.iterdir():
                require((expected / p.name).read_bytes() == p.read_bytes(), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--online", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.online)["counts"])
