"""Finance Act 2016, c.24. Historical commencement for previously unresolved source addresses."""

import argparse
import gzip
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .finance_followup_2023 import canonical, node, numbered, read, witness
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import TERRITORIES, json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier

ROOT = Path(f"results/{AS_OF}/primary-2016")
OUTPUT = ROOT / "finance-followup"
MODEL = Path("UKLaw/Legislation/FinanceFollowup2016.lean")
ANNUAL = ROOT / "provision-assessment/coverage.json"
LEDGER = ROOT / "provision-assessment/lifecycle.jsonl.gz"
INTAKE = ROOT / "source-capture.json"
ORDERS = ROOT / "order-changes.json"
PINS = {
    ANNUAL: "27385b810647a3bd77d1e9da0e5edfa179826b5d1418296af28c7129bb8d0906",
    LEDGER: "78ebac0125513432565c77522074ab78bc8acf18ce8baec135c1d8f12aea62f8",
    INTAKE: "9a19849693b6f3085eeb6bae8c4e9f32c411a73c75c32dc6a8b3d5b075dda0b9",
    ORDERS: "ac2083df3eba20eaf5c073f109331cac9fe59921968489e67588b076235db6a1",
}
FILES = (*PINS, MODEL, *map(Path, (
    "audit/finance_followup_2016.py", "audit/finance_followup_2023.py", "audit/provision_assessment.py",
    "audit/provision_versions.py", "audit/sources.py", "audit/recovered_appointments.py", "audit/primary_cohort.py",
    "audit/primary_cohort_sources.py", "audit/primary_commencement.py", "audit/provision_commencement.py",
    "audit/remote_gambling_2014.py", "audit/collect_effects.py", "UKLaw/Interpretation/ProvisionLifecycle.lean",
)))
ACT = "ukpga/2016/24"
TITLE = "Finance Act 2016"
IA = "ukpga/1978/30"
SCOT = "ukpga/2016/11"
FA17 = "ukpga/2017/32"
SI24 = "uksi/2024/1012"
VAT = "uksi/2020/1642"
ASSENT = "2016-09-15"
SECOND = "2017-11-16"
REVIEW = str(AS_OF)
CONTROLS = {
    (ACT, ASSENT): "fbc0a2f974b7b6d8b1dc1b18dd447fd7d160984e991d3aed98db2bab8a11f067",
    (IA, ASSENT): "09bafe92f549229c8f91949dec48fea89da9f88295a4897c4ea76ec9de31242c",
    (IA, SECOND): "acfe8534281dd6f8d8970af53fb9355c7f0f305203dd6adf8205511f9d6ad0d4",
    (SCOT, "enacted"): "8e8387fa0a05cec4a5c020de3194e6f87a2d79846d35dce8392b3d99ec1962f8",
    (FA17, "enacted"): "24118b8f41650bc33abb14a9138fece8aafaf981502493c837f59f98603599e4",
    (SI24, "made"): "3e67d4b3940ebd302bf74ad1b6134b857adcb300d935e2097b43c50f3cc6c165",
    (VAT, "made"): "c03659cae309f0d846cacdb072cb819184294e943e7997dbdc39a532c2a6e714",
}
APPOINTMENTS = {
    # Date made, enabling power, direct article checks. Parentheses are purpose limits.
    "uksi/2016/1005": ("2016-10-17", "20(6)", {
        1: ["8th November 2016", "reductions in payments", "6th April 2016"],
        2: ["section 20(2) to (5)", "6th April 2016"]}),
    "uksi/2016/1010": ("2016-10-19", "173(2)", {3: ["section 173(1)", "14th November 2016"]}),
    "uksi/2016/1133": ("2016-11-22", "189", {2: ["sections 184 to 188 and Schedule 25", "28th November 2016"]}),
    "uksi/2016/1161": ("2016-11-29", "13(14) and (15)", {
        2: ["Section 13", "30th November 2016"], 3: ["2017-18", "section 13(15)"]}),
    "uksi/2016/1171": ("2016-12-05", "179(5) and (6)", {
        2: ["subsections (1) to (4) of section 179", "6th December 2016", "section 8L(1)", "1st April 2017"]}),
    "uksi/2016/1249": ("2016-12-19", "162(2) and (3)", {
        2: ["Section 162(1)", "Schedule 20", "1st January 2017", "acts or omissions occurring on or after"]}),
    "uksi/2017/259": ("2017-03-03", "163(2) and (3)", {
        2: ["Schedule 21", "1st April 2017", "except as described in regulation 3", "6th April 2016"],
        3: ["paragraph 2(4)", "paragraph 6(4)", "paragraph 10(5)", "8th March 2017"]}),
    "uksi/2017/261": ("2017-03-03", "164(7)", {2: ["section 164", "1st April 2017"]}),
    "uksi/2017/277": ("2017-03-06", "165(2) and (3)", {
        2: ["Schedule 22", "paragraph 8", "8th March 2017", "all other purposes", "1st April 2017", "6th April 2016"]}),
    "uksi/2017/355": ("2017-03-09", "113(16)", {2: ["Section 113(1) to (4)", "6th April 2017"]}),
    "uksi/2017/970": ("2017-10-05", "166(2) and (3)", {2: ["section 166", "7th October 2017", "6th April 2017"]}),
}
TIMES = {
    "defaultDay": ASSENT, "earlierAmendment": ASSENT, "pensions": ASSENT, "scottishRates": "2016-11-30",
    "nextDay": "2016-09-16", "oil": "2016-11-14", "gifts": "2016-11-14", "simplification": "2016-11-28",
    "tobacco": "2016-12-06", "facilitation": "2017-01-01", "facilitationAll": "2017-01-01",
    "vehicle": "2017-04-01", "amendments": "2017-04-01", "stagedPenalty": "2017-04-01",
    "assetPenalty": "2017-04-01", "tobaccoMixed": "2017-04-01", "levyErrors": "2017-04-06",
    "offences": "2017-10-07", "serialChanges": "2018-01-01", "offshoreChanges": SECOND,
    "pensionRegulations": "2024-11-18",
}
EXACT = {"defaultDay", "simplification", "facilitationAll", "assetPenalty"}
DEFAULT = "Interpretation Act 1978 ss.4(b), 22, Finance Act 2016 assent (source provision only)"


def start(route):
    require(route in TIMES, "No positive start for a reserved address")
    return ["wholeStarted" if route in EXACT else "fullyStartedBy", TIMES[route]]


def originals(path):
    require(path.startswith(ACT + "/"), "Wrong owner")
    label = path[len(ACT) + 1:]
    match = re.fullmatch(r"section/(\d+)(?:/([a-z]|\d+)(?:/.*)?)?", label)
    if match:
        n = int(match[1])
        j = int(match[2]) if match[2] and match[2].isdigit() else 0
        require(1 <= n <= 191 and (not match[2] or j > 0 or n in {55, 132, 133}), "Unknown section")
        subject = f".sectionNo {n} {j}"
        if n == 144 and j in {0, 2}:
            return subject, "hold", "s.144(3), no whole appointment verified for the repeals in (2)"
        if n == 6 and j <= 23:
            return subject, "scottishRates", "s.6(24), Scotland Act 2016 s.13(14), SI 2016/1161 regs.2–3"
        if n == 20 and j in {0, 2, 3, 4, 5}:
            return subject, "pensions", "s.20(6), SI 2016/1005 regs.1–2, backdated amendments bounded at assent"
        for section, keep, clause in (
            (17, j <= 3, "17(4)"), (19, j in {0, 5}, "19(9)"), (21, j <= 5, "21(6)"),
            (56, True, "56(1),(5),(7),(13)–(14)"), (94, j in {0, 4}, "94(5)"),
            (154, j <= 1, "154(2)"), (155, j <= 3, "155(4)"),
        ):
            if n == section and keep:
                return subject, "earlierAmendment", f"s.{clause}, earlier effects bounded at assent"
        if n == 113 and j <= 4:
            return subject, "levyErrors", "s.113(16), SI 2017/355 reg.2"
        if n == 151 and j <= 3:
            return subject, "vehicle", "s.151(4), amendment day"
        if n == 162 and j <= 1:
            return subject, "facilitationAll" if j else "facilitation", "s.162(2), SI 2016/1249 reg.2"
        if n == 164 and j <= 6:
            return subject, "amendments", "s.164(7), SI 2017/261 reg.2"
        if n == 166 and j <= 1:
            return subject, "offences", "s.166(2)–(4), SI 2017/970 reg.2"
        if n == 173 and j <= 1:
            return subject, "gifts", "s.173(2), SI 2016/1010 reg.3"
        if n == 179 and j <= 4:
            return subject, "tobaccoMixed" if j <= 1 else "tobacco", "s.179(5)–(6), SI 2016/1171 reg.2"
        if 184 <= n <= 188:
            return subject, "simplification", "s.189, SI 2016/1133 reg.2"
    else:
        match = re.fullmatch(r"schedule/(\d+)(?:/paragraph/(\d+)(?:/.*)?)?", label)
        require(match and 1 <= int(match[1]) <= 25, "Unknown Schedule")
        n, p = int(match[1]), int(match[2] or 0)
        subject = f".scheduleNo {n} {p}"
        if n == 23 and p in {0, 9}:
            return subject, "hold", "s.167(3)–(4), Sch.23 para.9, no whole appointment verified"
        if n == 5 and p in {0, 6}:
            return subject, "nextDay", "Sch.5 para.6(4), amendments on the day after assent"
        if (n == 3 and p in {0, 1, 8}) or (n == 4 and p in {0, 28}) or (n == 5 and p == 11):
            clauses = {3: "1(2), 8(2)", 4: "28(3)–(4)", 5: "11(2)(a)"}
            return subject, "earlierAmendment", f"Sch.{n} para.{clauses[n]}, earlier amendments bounded at assent"
        if n == 17 and p < 14:
            return subject, "oil", "Sch.17 para.14, regulation and order powers on assent, remainder later"
        if n == 20:
            return subject, "facilitationAll", "s.162(2), SI 2016/1249 reg.2"
        if n == 21:
            return subject, "amendments", "s.163(2), SI 2017/259 regs.2–3 including early powers"
        if n == 22:
            return subject, "stagedPenalty" if p in {0, 8} else "assetPenalty", "s.165(2), SI 2017/277 reg.2"
        if n == 25:
            return subject, "simplification", "s.189, SI 2016/1133 reg.2"
    return subject, "defaultDay", DEFAULT


def base_evidence(original, docs, events):
    require(read_assent(original)["day"] == ASSENT and TITLE in text(node(original, "section/191")), "Act identity")
    passages = authority_passages(original, ACT)[0]
    signals = {p: t for p, t in passages.items() if "into force" in t.lower()}
    require(len(passages) == 4467 and len(signals) == 41, "Review original timing clauses")
    for p, phrase in {
        "section/6/24": "section 13(14) of the Scotland Act 2016", "section/6/25/b": "saving provision",
        "section/17/4": "6 April 2016", "section/19/9/a/i": "6 April 2015", "section/19/9/b/i": "6 April 2016",
        "section/20/6": "subsections (2) to (5)", "section/20/6/b": "not earlier than 6 April 2016",
        "section/21/6": "6 April 2016", "section/94/5/a/ii": "6 April 2011", "section/94/5/b/ii": "6 April 2015",
        "section/113/16": "subsections (1) to (4)", "section/113/18": "Schedule 56 to FA 2009",
        "section/144/3": "repeals made by subsection (2)", "section/151/4": "1 April 2017",
        "section/154/2": "6pm on 16 March 2016", "section/155/4": "21 March 2016",
        "section/162/2": "Subsection (1) and that Schedule", "section/163/2": "That Schedule comes into force",
        "section/164/7": "amendments made by this section", "section/165/2": "That Schedule comes into force",
        "section/166/2": "amendment made by this section", "section/167/3": "Paragraph 9 of that Schedule",
        "section/173/2": "amendment made by this section", "section/179/5": "Commissioners for",
        "section/189": "Sections 184 to 188 and Schedule 25", "schedule/3/paragraph/1/2": "1 October 2014",
        "schedule/3/paragraph/8/2": "17 July 2013", "schedule/4/paragraph/28/3": "6 April 2014",
        "schedule/4/paragraph/28/4": "6 April 2012", "schedule/5/paragraph/6/4": "day after the day",
        "schedule/5/paragraph/11/2/a": "6 April 2015", "schedule/8/paragraph/16": "power to make regulations",
        "schedule/17/paragraph/14": "amendments made by this Schedule",
    }.items():
        require(phrase in signals[p], f"Review {p}")
    for p, phrase in {
        "section/6/24/a": "section 13(15)", "section/56/1": "always to have had effect",
        "section/56/14/b": "always to have had effect", "section/113/17": "section 106 of FA 2009",
        "section/126/5": "have effect in relation to supplies made", "section/167/2": "Paragraphs 1 to 8",
        "schedule/17/paragraph/14/a": "power to make regulations or an order",
        "schedule/17/paragraph/14/b": "14 November 2016", "schedule/8/paragraph/18/1": "accounting periods",
    }.items():
        require(phrase in passages[p], f"Review {p}")
        signals[p] = passages[p]
    for n, phrase in [(14, "Treasury may by regulations appoint"), (15, "and subsequent tax years")]:
        witness(docs[SCOT], "section/13/" + str(n), phrase)
    witness(docs[VAT], "regulation/3", "section 126", "have effect in relation to supplies", "IP completion day")
    require(any(e["affected_label"] == "s. 126" and e["affecting_act"] == VAT and
                e["type"] == "having effect as specified" for e in events), "Recheck application date")
    return dict(sorted(signals.items()))


def appointments(sources, capture, events):
    starts = [e for e in events if e["type"] == "coming into force"]
    cross = "uksi/2016/1161"
    require(len(events) == 210 and len(starts) == 92 and
            {e["affecting_act"] for e in starts} == APPOINTMENTS.keys() - {cross}, "Review appointment inventory")
    controls = read(ORDERS)["orders"]
    record = {}
    for key, (made, power, clauses) in APPOINTMENTS.items():
        doc = sources.document(key, "made")
        require(capture["orders"][key] == {"url": doc.url, "sha256": doc.digest}, "Order receipt changed")
        day, = [e.get("Date") for e in doc.root.iter(META + "Made")]
        recital, = doc.root.iter(LEG + "EnactingText")
        name = "Scotland Act 2016" if key == cross else TITLE
        require(made == day and ASSENT <= made and f"{power} of the {name}" in text(recital), "Enabling authority")
        regs = {f"regulation/{n}": witness(doc, "regulation/" + str(n), *parts) for n, parts in clauses.items()}
        if key == "uksi/2017/259":
            require(regs["regulation/3"].count("8th March 2017 for the purpose") == 3, "Early powers")
        require(not changes(sources, controls[key], key), f"New effects on {key}")
        record[key] = {"made": made, "authority": text(recital), "clauses": regs, "changes": 0,
                       "recorded_stages": sorted({s["day"] for e in starts if e["affecting_act"] == key
                                                  for s in e["stages"]})}
    return record


def substantive(original, early):
    results = {}
    for label, anchors in {
        "99": ["pay bill for a tax year", "exceeds the amount", "N−A", "is liable to pay", "section 103",
               "£15,000", "section 101 or 102", "0.5%"],
        "100": ["secondary contributor", "secondary Class 1 contributions", "total amount of the earnings",
                "would incur but for the condition", "on the same basis"],
        "101": ["companies which are not charities", "beginning of the tax year", "may be zero", "must equal £15,000"],
        "102": ["Two or more charities", "beginning of the tax year", "may be zero", "must equal £15,000"],
        "103": ["avoidance arrangements", "but for the avoidance arrangements", "cannot be counteracted",
                "not entitled to a levy allowance", "6 April 2016"],
        "120/2": ["12 months beginning with 6 April in 2017 or any subsequent year"],
    }.items():
        key = "section/" + label
        witness(original, key, *anchors)
        left = canonical(node(original, key))
        require(left == canonical(node(early, key)), f"Review historical levy wording {key}")
        results[key] = f"{TNA}/{ACT}/{key}/enacted"
    return {"sources": results, "rate": [1, 200], "standard_pence": 1500000, "first_tax_year": 2017,
            "threshold_pence": 300000000, "subsequent_law_checked": False}


def index_nodes(doc):
    rows = {}
    for e in doc.root.iter():
        if e.get("id") and e.get("IdURI") and e.tag != LEG + "InternalLink":
            key = identifier(e.get("IdURI"))
            require(key not in rows, f"Repeated identifier in source at {key}")
            rows[key] = e
    return rows


LIMITS = {"170": ("scotland",), "171": ("northernIreland",), "172": ("england", "wales")}


def extent(p):
    _, _, _, kind, number, *_ = p.split("/")
    return LIMITS.get(number, TERRITORIES) if kind == "section" else TERRITORIES


def inventory(original, early, revised):
    first, historical, dated = (publication(doc, ACT, updated)
                                for doc, updated in [(original, False), (early, True), (revised, True)])
    require(first.keys() == historical.keys() and len(first) == 4890 and len(dated) == 4929 and
            len(first.keys() & dated.keys()) == 4819, "Different address populations")
    require(all(len(items) == 1 and items[0]["uri"] for group in (first, historical, dated) for items in group.values()),
            "Check address variants")
    for group in (historical, dated):
        require(all(items[0]["extent"] == extent(p) for p, items in group.items()), "Review territorial extent")
    headings = {g.find(LEG + "P1").get("id"): text(g.find(LEG + "Title")) for g in original.root.iter(LEG + "P1group")
                if g.find(LEG + "P1") is not None and g.find(LEG + "Title") is not None}
    for sec, place in zip(LIMITS, ("Scotland", "Northern Ireland", "England and Wales"), strict=True):
        require(headings["section-" + sec].endswith(place), "Revisit extent of judgments")
    missing = first.keys() - dated.keys()
    left, before, now = map(index_nodes, (original, early, revised))
    for p in missing:
        row, = historical[p]
        require(row["uri"] == first[p][0]["uri"] and row["extent"] == TERRITORIES and
                canonical(left[identifier(row["uri"])]) == canonical(before[identifier(row["uri"])]),
                f"Check historical evidence for {p}")
    additional = {p: now[identifier(dated[p][0]["uri"])] for p in sorted(dated.keys() - first.keys())}
    return first, missing, additional


def later_paths(sources, docs, additional, events):
    fa, si = docs[FA17], docs[SI24]
    require(read_assent(fa)["day"] == SECOND, "Review 2017 assent")
    witness(fa, "section/66/4", "Schedule 17 come into force", "making of regulations", "1 January 2018")
    witness(fa, "section/67", "Schedule 18", "6 April 2017")
    witness(fa, "schedule/17/paragraph/55/1", "Schedule 18 to FA 2016")
    witness(fa, "schedule/17/paragraph/55/2/a", "number the current text as sub-paragraph (1)")
    witness(fa, "schedule/17/paragraph/55/2/b", "indirect taxes")
    witness(fa, "schedule/18/paragraph/28/1", "Schedule 22 to FA 2016")
    witness(si, "regulation/1", "come into force on 18th November 2024", "tax year 2024-25")
    witness(si, "regulation/16/1", "Schedule 4 to FA 2016")
    feed = feed_for(sources, SI24)
    require(not changes(sources, feed, SI24) and feed["pages"][0]["sha256"] ==
            "789c6487c6f45c3ff4fccc6d61e96c0b66e0afd3e3c9e88b91e6f256acad3458", "Recheck pension regulations")
    # Target paths are the newly appearing addresses only, including the
    # two cross-headings that the effects feed names instead of the paragraphs.
    mapping = [
        (18, "serialTax", "serialChanges", FA17, "schedule/17/paragraph/55/", {
            "4/1": "2/a", "4/2": "2/c", "8A": "3", "9A": "6", "16A": "10", "17/12": "11/d",
            "32/1/d": "14/a", "35/1/d": "15", "43/8": "16", "55/8A": "17"}),
        (22, "offshore", "offshoreChanges", FA17, "schedule/18/paragraph/28/", {
            "2/4A": "2/b", "2/5A": "2/c", "3/4": "3", "3/5": "3", "6A": "6", "13/2A": "7"}),
        (4, "pensionChanges", "pensionRegulations", SI24, "regulation/16/", {
            "1/2": "2", "1/3": "2", "9/2A": "3/b", "9/2B": "3/b"}),
    ]
    paths = {}
    for number, subject, route, key, prefix, items in mapping:
        for target, label in items.items():
            parent = ACT + f"/schedule/{number}/paragraph/{target}"
            source = key + "/" + prefix + label
            event, = [e for e in events if e["affecting_act"] == key and e["affecting_refs"] and e["type"] != "words substituted" and
                      e["affecting_refs"][-1]["path"] == source]
            require(event["affected_label"].startswith(f"Sch. {number} para. {target.split('/')[0]}") and
                    any(s["day"] == TIMES[route] for s in event["stages"]), f"Recheck instruction {source}")
            blocks = list(numbered(node(docs[key], prefix + label)))
            selected = {p: x for p, x in additional.items() if p == parent or p.startswith(parent + "/")}
            require(selected, f"Missing later addresses under {parent}")
            for p, target_node in selected.items():
                require(p not in paths, f"Ambiguous parent at {p}")
                if number == 18 and target == "4/1":
                    mode = "renumbered"
                else:
                    labels = tuple(p.split("/"))
                    matches = [z for trail, z in blocks if labels[-len(trail):] == trail]
                    require(matches, f"No quoted label at {p}")
                    mode = ("matchingText" if any(canonical(z) == canonical(target_node) for z in matches)
                            else "numberedBlock")
                paths[p] = {"instruction": source, "effect": event["id"], "matched": mode,
                            "subject": "." + subject, "route": route, "bound": TIMES[route]}
    held = {ACT + "/schedule/" + key for key in ("20/paragraph/1/4/e", "20/paragraph/3/3/d",
                                                 "20/paragraph/5/5", "22/paragraph/2/4B", "22/paragraph/3/4A")}
    reserved = additional.keys() - paths.keys()
    require(held <= reserved and len(paths) == 102, "Reconcile every addition")
    for p in sorted(reserved):
        root, = [h for h in held if p == h or p.startswith(h + "/")]
        e, = [e for e in events if e["affecting_act"] == "ukpga/2021/26" and e["type"] == "inserted" and
              any(r["path"] == root for r in e["affected_refs"])]
        require(all(v["qualification"] not in {"whole", "remainder"} for v in e["stages"]), "Review staged change")
        paths[p] = {"instruction": e["affecting_refs"][-1]["path"], "effect": e["id"], "matched": "qualifiedOnly",
                    "subject": ".incompleteAppointment", "route": "hold", "bound": None}
    return dict(sorted(paths.items()))


def transition(row, route, basis, is_missing):
    prior = "extentUnresolved" if is_missing else "noWholeAuthorityLocated"
    extent = "unresolvedExtent" if is_missing else "insidePublishedExtent"
    require(row["act"] == ACT and row["path"].startswith(ACT + "/") and row["territory"] in TERRITORIES and
            row["start"] == [prior] and row["extent_reading"] == extent and row["reported_later_effects"] is True
            and not row["whole_days"] and not row["remainder_days"] and row["ordinary"] == ["startNeedsReview"],
            "Not an eligible unresolved pair")
    return {"act": ACT, "path": row["path"], "territory": row["territory"], "prior": row["start"],
            "start": start(route), "basis": basis + ("; extent in 2016-09-15 edition" if is_missing else "")}


def reconcile(first, missing, later, emit):
    groups, routes = Counter(), Counter()
    seen, held = set(), {}
    marker = ACT.encode()
    previous = Counter()
    with gzip.open(LEDGER) as stream:
        for line in stream:
            if marker not in line:
                continue
            row = json.loads(line)
            if row["act"] != ACT:
                continue
            p, t = row["path"], row["territory"]
            pair = p, t
            require(pair not in seen and ((p in first) != (p in later)), f"Invalid or duplicate row for {p}")
            seen.add(pair)
            old = row["start"][0]
            previous[old] += 1
            if t not in extent(p):
                require(row["start"] == ["outsidePublishedExtent"], "Extent conflict")
                continue
            if p in first:
                subject, route, basis = originals(p)
            else:
                r = later[p]
                subject, route, basis = r["subject"], r["route"], r["instruction"]
                basis += {"serialChanges": " and FA (No.2) 2017 s.66(4)",
                          "offshoreChanges": " and Interpretation Act 1978 s.4(b)",
                          "pensionRegulations": " and SI 2024/1012 reg.1(2)",
                          "hold": " limited purposes only"}[route]
            if old == "wholeStarted":
                require((route == "simplification" and row["start"] == start(route)) or
                        (route == "levyErrors" and row["start"] == ["wholeStarted", TIMES[route]]),
                        "Previously resolved inconsistency")
                continue
            if route == "hold":
                require(row["start"] == ["noWholeAuthorityLocated"], "Unexpected prior")
                held[p] = {"subject": subject, "reason": basis}
                continue
            change = transition(row, route, basis, p in missing)
            groups[subject, route, p in missing] += 1
            routes[route] += 1
            emit(change)
    require(seen == {(p, t) for p in first.keys() | later.keys() for t in TERRITORIES} and
            previous == {"wholeStarted": 108, "outsidePublishedExtent": 96, "extentUnresolved": 284,
                         "noWholeAuthorityLocated": 19512} and len(held) == 18, "Incomplete annual population")
    exact = sum(routes[r] for r in EXACT)
    total = sum(routes.values())
    require(total + 4 * len(held) == 19796, "Reconcile reserved pairs")
    return {"groups": [{"subject": s, "route": r, "historical_extent": h, "pairs": n}
                       for (s, r, h), n in sorted(groups.items())],
            "counts": {"pairs": total, "exact": exact, "by": total - exact, "remaining": 4 * len(held),
                       "original": len(first), "later_only": len(later), "original_only": len(missing)},
            "held": held, "prior": dict(previous), "routes": dict(sorted(routes.items()))}


def verify(sources, emit):
    require(all(digest(p) == sha for p, sha in PINS.items()), "Annual source receipt changed")
    baseline = read(ANNUAL)
    require(baseline["as_of"] == REVIEW and baseline["ledger_hashes"][LEDGER.name] == PINS[LEDGER] and
            baseline["capture_sha256"] == PINS[INTAKE] and baseline["order_effect_capture_sha256"] == PINS[ORDERS],
            "Annual review changed")
    intake = read(INTAKE)
    capture = intake["acts"][ACT]
    original, revised = sources.document(ACT, "enacted"), sources.document(ACT, REVIEW)
    require(capture["title"] == TITLE and all(capture[name]["sha256"] == doc.digest and
            capture[name]["url"] == doc.url for name, doc in [("original", original), ("dated", revised)]),
            "Wrong Act or edition")
    docs = {}
    for (key, version), sha in CONTROLS.items():
        doc = sources.document(key, version)
        require(doc.digest == sha, f"Source changed {doc.url}")
        if key == IA:
            witness(doc, "section/4", "where no provision is made", "the day on which the Act receives the Royal Assent")
            witness(doc, "section/22", "to any Act passed after the commencement of this Act")
        docs[key] = doc
    events = changes(sources, capture["effects"], ACT)
    base = base_evidence(original, docs, events)
    orders = appointments(sources, intake, events)
    first, missing, additional = inventory(original, docs[ACT], revised)
    later = later_paths(sources, docs, additional, events)
    require(Counter(v["matched"] for v in later.values()) ==
            {"renumbered": 12, "matchingText": 84, "numberedBlock": 6, "qualifiedOnly": 8}, "Review later paths")
    case = substantive(original, docs[ACT])
    summary = reconcile(first, missing, later, emit)
    return {**summary, "as_of": REVIEW, "act": ACT, "title": TITLE, "assent": ASSENT, "in_force_denominator": None,
            "original_only": sorted(missing), "exceptions": base, "appointments": orders, "later": later,
            "levy": case, "inputs": {str(p): digest(p) for p in FILES},
            "sources": dict(sorted(sources.used.items()))}


def proof(inv):
    lines = ["import UKLaw.Legislation.FinanceFollowup2016",
             "open Std.Time UKLaw.Legislation.FinanceFollowup2016 UKLaw.Interpretation.ProvisionLifecycle",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             "namespace UKLaw.CheckedFinance2016", f"def snapshot : PlainDate := {day_term(REVIEW)}"]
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
                  f"example : g{i}.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))",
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
    for i, count in enumerate([19724, 284, inv["counts"]["exact"], inv["counts"]["by"]]):
        lines += ["example : " + " + ".join(str(t[i]) for t in totals) + f" = {count} := by decide +kernel"]
    for subject in sorted({v["subject"] for v in inv["held"].values()}):
        lines.append(f"example : rule ({subject}) = .hold := by decide +kernel")
    lines += ["""
example : rule (.sectionNo 144 1) = .defaultDay ∧ rule (.sectionNo 144 2) = .hold ∧
    rule (.scheduleNo 23 8) = .defaultDay ∧ rule (.scheduleNo 23 9) = .hold := by decide +kernel
example : rule (.sectionNo 179 1) = .tobaccoMixed ∧ rule (.sectionNo 179 2) = .tobacco ∧
    rule (.sectionNo 179 5) = .defaultDay := by decide +kernel
example : rule (.sectionNo 126 1) = .defaultDay ∧ rule (.sectionNo 166 1) = .offences ∧
    rule (.scheduleNo 22 8) = .stagedPenalty ∧ rule (.scheduleNo 22 9) = .assetPenalty := by decide +kernel
example : tobaccoDutyChange ⟨2016,3,16,by decide⟩ 1079 = false ∧
    tobaccoDutyChange ⟨2016,3,16,by decide⟩ 1080 = true := by decide +kernel
open Levy
private def threshold : Payment := ⟨300000000, true, true, false⟩
private def deemed : Payment := ⟨20000000, true, false, true⟩
example : assess 2016 .established [threshold, deemed] .ruledOut .single = none ∧
    assess 2017 .established [threshold] .ruledOut .single = some 0 ∧
    assess 2017 .established [threshold, deemed] .ruledOut .single = some (200 * 100000) := by decide +kernel
example : assess 2017 .established [threshold] .ruledOut (.unit 1000000 [500000]) = some (200 * 500000) ∧
    assess 2017 .established [threshold] .ruledOut (.unit 0 [1500000]) = some 300000000 ∧
    assess 2017 .established [threshold] .ruledOut (.unit 1500000 [500000]) = none := by decide +kernel
example : assess 2017 .established [threshold] .unverified .single = none ∧
    assess 2017 .established [threshold] .established .unknown = some 300000000 ∧
    assess 2017 .established [] .unverified .unknown = some 0 := by decide +kernel
end UKLaw.CheckedFinance2016
"""]
    return "\n".join(lines)


def report(inv):
    totals = inv["counts"]
    return f"""# Finance Act 2016

Of the 19,796 open address and territory pairs, **{totals['pairs']:,}** acquire a historical start.
There are {totals['exact']:,} exact days and {totals['by']:,} upper bounds. The {totals['remaining']} remaining pairs
stay open. Every positive result retains the flag requiring review of later changes.
The [ledger](resolutions.jsonl.gz) concerns this Act alone at the 11 December 2026 snapshot.
It cannot establish present application, the law of an amended target Act, or a person's liability.

## Population and authority

The [reader](../../../../audit/finance_followup_2016.py) reconciles 4,890 [enacted]({TNA}/{ACT}/enacted)
and 4,929 [dated]({TNA}/{ACT}/{REVIEW}) addresses, 4,819 in common. It leaves 108 established
pairs and 96 territorial exclusions untouched. Sections 170–172 concern Scottish, Northern Irish,
and English and Welsh judgment debts respectively. The [assent edition]({TNA}/{ACT}/{ASSENT})
corroborates every historical extent. The 71 original addresses absent in the dated inventory
have matching identifiers and text after whitespace and quote normalization in that edition.
This includes the former Office of Tax Simplification and wording renumbered in Schedule 18.

[Interpretation Act 1978 ss.4 and 22]({TNA}/{IA}/{ASSENT}) supply the start of 15 September 2016
when the source contains no distinct commencement. An amendment's application to earlier
tax years, transactions or accounting periods does not itself change this date. For example
[s.126(5)]({TNA}/{ACT}/section/126/enacted) and [SI 2020/1642 reg.3]({TNA}/{VAT}/regulation/3/made)
address which supplies count. Schedule 8 paras.16–18 separate a power from accounting periods.
Section 113(17)–(18) deals separately with other Acts' penalty schedules.

The [receipt](coverage.json) preserves 41 original passages containing “into force”, additional
scope checks, replay of all 210 recorded effects through the pinned feed, and appointment evidence.
The 92 commencement records name ten instruments. Section 6(24) separately uses
[Scotland Act 2016 s.13]({TNA}/{SCOT}/section/13/enacted) and [SI 2016/1161 regs.2–3]({TNA}/uksi/2016/1161/made).
The amendments start on 30 November 2016 and apply from tax year 2017–18, subject to savings.
All eleven made instruments have complete affected feeds with no recorded later effects.

* Sections 17, 19, 20, 21, 56, 94, 154, 155 and parts of Schedules 3–5 include earlier or deemed
  effects. These are bounded at assent for the source, including the retrospective pension
  amendments under [SI 2016/1005 reg.2]({TNA}/uksi/2016/1005/regulation/2/made).
  Section 154(2) fixes **18:00 on 16 March 2016** for the tobacco amendment.
  Schedule 5 para.6(4) distinguishes its next-day amendment from application conditions.
* Schedule 17 para.14 starts powers at assent and other amendments on 14 November 2016.
  [SI 2016/1171 reg.2]({TNA}/uksi/2016/1171/regulation/2/made) separates 6 December 2016
  from the insertion of s.8L(1) on 1 April 2017. The bounds for s.151, s.164, s.166 and s.173
  likewise use dates expressly governing amendments. The s.166 offence application year
  can precede its 7 October 2017 start.
* [SI 2016/1133 reg.2]({TNA}/uksi/2016/1133/regulation/2/made) covers ss.184–188 and Schedule 25.
  [SI 2016/1249 reg.2]({TNA}/uksi/2016/1249/regulation/2/made) covers s.162(1) and Schedule 20.
  [SI 2017/259]({TNA}/uksi/2017/259/made) and [SI 2017/277]({TNA}/uksi/2017/277/made) give
  limited regulation powers from 8 March 2017 and wider effect on 1 April. Earlier income and gains
  tax years and the transfer date for inheritance tax are application conditions.
* No verified whole appointment was found for the s.144(2) repeals or Schedule 23 para.9.
  Their parent addresses also stay open. The cutoff for electricity supply in s.144(1) is
  insufficient to start the repeals. A later partial omission of para.9 cannot supply its start.

## Later-only addresses

Of 110 additional addresses, 72 in Schedule 18 are bounded by [Finance (No.2) Act 2017
s.66(4)]({TNA}/{FA17}/section/66/enacted) and Schedule 17 para.55 on 1 January 2018,
17 in Schedule 22 by Schedule 18 para.28 at assent on 16 November 2017, and 13 in Schedule 4
by [SI 2024/1012 regs.1 and 16]({TNA}/{SI24}/made) on 18 November 2024. Of those 102,
84 match normalized quoted wording, 12 derive from express renumbering and six agree by
numbered block with differences in quotation punctuation or subsequent wording. Eight more
under Finance Act 2021 Schedule 27 paras.47–48 have only partial stages and stay open.
These are upper bounds for historical addresses. A reused label does not guarantee text continuity.

## Apprenticeship levy as enacted

[Part 6]({TNA}/{ACT}/part/6/enacted) supplies an annual calculation. The
[Lean model](../../../../UKLaw/Legislation/FinanceFollowup2016.lean) adds qualifying s.100
earnings once, including liabilities deemed under s.100(3), then charges the positive excess
of 0.5% over the applicable allowance. Section 120(2) starts tax years on 6 April 2017 or later.
Section 103(10) reaches 2016 only for the s.103(2) timing rule. The separate s.113(1)–(4)
error penalties were appointed by [SI 2017/355]({TNA}/uksi/2017/355/made).

The [checks](Checked.lean) give £0 on a £3 million pay bill with a £15,000 allowance and
£1,000 after adding £200,000 of qualifying deemed earnings. A valid £10,000 share of the
allowance gives a £5,000 charge on £3 million. A connected unit's ordinary initial allocations
must total £15,000 and may individually be zero. Unknown entitlement, incomplete inputs, or
an invalid allocation cannot yield a positive assessment under that branch. A verified denial
under s.103(4)–(6) removes the allowance.

Examples assume established status, complete earnings measured on the statutory contributions
basis, any s.103 timing correction, and applicable unit classification. Special determinations,
anti-avoidance findings, monthly collection, rounding and later amendments need separate review.
Amounts are exact in two-hundredths of a penny. No personal tax advice follows.
Lean checks the grouped routes, totals, historical-only consequence and the stated arithmetic.
The XML reading, address mapping and legal characterization are external inputs to those proofs.

Run `lake build UKLaw.Legislation.FinanceFollowup2016` then
`python -m audit.finance_followup_2016 --expect {OUTPUT}` with the pinned cache.
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "resolutions.jsonl.gz") as emit:
            data = verify(OfficialSources(CACHE / "official", offline=True, timeout=90), emit)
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
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
