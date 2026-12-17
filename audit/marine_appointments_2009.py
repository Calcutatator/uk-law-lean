"""Offline appointments for previously open Marine and Coastal Access Act 2009 addresses."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from . import late_timing_2009 as base
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort import enabling_sources
from .primary_cohort_sources import feed_for
from .primary_commencement import AS_OF, read_assent
from .provision_assessment import json_lines, pinned, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, TNA, OfficialSources, identifier

ROOT = base.OUTPUT.parent
OUTPUT = ROOT / "marine-appointments"
OWNER = "ukpga/2009/23"
MODEL = Path("UKLaw/Legislation/MarineAppointments2009.lean")
INPUTS = {
    "originals/coverage.json": "0c55a18e98c4dd16f2362a46131d62dbae120c8ce65db9d3b5371f7a0c82b556",
    "editions/dated-sources.json": "e1bb0ad7a7ed5d71102feaa39e37d1960646a3ce73a63d883bbc40a0f077db48",
    "effects/coverage.json": "92c3b8c38b750e9b94244a17dc8b7df0142eb2ca704f0354fc477191995df282",
    "late-timing/coverage.json": "c045e571df73573b31134ade3653dae39c976442e6057cc28e06ef4c80312f49",
    "late-timing/timing.jsonl.gz": "b71d627aeecbca56d045e1c9198e0658f48140adb6f5b8e9e3346687dbd6d3cd",
}
CODE = (MODEL, *map(Path, (
    "audit/marine_appointments_2009.py", "audit/primary_cohort.py", "audit/primary_cohort_sources.py",
    "audit/primary_commencement.py", "audit/provision_assessment.py", "audit/provision_versions.py",
    "audit/provision_commencement.py", "audit/recovered_appointments.py", "audit/remote_gambling_2014.py",
    "audit/collect_effects.py", "audit/sources.py", "UKLaw/Interpretation/ProvisionLifecycle.lean",
)))
FIRST = "uksi/2009/3345"
SECOND = "uksi/2010/298"
THIRD = "uksi/2010/907"
FOURTH = "uksi/2010/2195"
FIFTH = "uksi/2011/556"
SIXTH = "uksi/2013/3055"
JOINT = "uksi/2010/630"
RESERVED = "wsi/2014/3088"
MADE = {
    FIRST: "7e8c9086589bc8316a86f6f98ec0690a9f600d61d40127b8a8879427be266daf",
    SECOND: "db6977129ed5851a16a195c84cc4a186a7bf4cc15b43bb7161047c104620f58c",
    THIRD: "c18c373f2b7f7435f907af28a9fa448f4988482bd2ca6ade0f706b3bff79865e",
    FOURTH: "11e818a79c079254066642bb6b08389595677cb2509c81240fe315bac438ffde",
    FIFTH: "8c45baf07153bf5b7e3612c1330ad2b2139540b47a6f7789e181fa53b42e3e4a",
    SIXTH: "08466074fff0a30761bfb81aba95b3a8cffef45e9ecae91c40b1a6b5463bc59d",
    JOINT: "75b4d3df53708db15c59280989e9f15788aee1288fdf0df6194c60c72a2e598b",
}
STEPS = {
    "first": (FIRST, 2, "2010-01-12", "12th January 2010"),
    "april": (SECOND, 2, "2010-04-01", "1st April 2010"),
    "january": (SECOND, 3, "2011-01-01", "1st January 2011"),
    "transfer": (THIRD, 2, "2010-04-01", "1st April 2010"),
    "october": (FOURTH, 3, "2010-10-01", "1st October 2010"),
    "fisheries": (FIFTH, 2, "2011-04-01", "1st April 2011"),
    "licensing": (FIFTH, 3, "2011-04-06", "6th April 2011"),
    "zone": (SIXTH, 2, "2014-03-31", "31st March 2014"),
}
# Hold changed addresses and their enclosing nodes where omission, renumbering
# or substitution took effect before or on the date under consideration.
CHANGED = {
    "section/12/5/c": ("s. 12(5)(c)", "uksi/2010/490", "2010-04-01"),
    "section/75/1": ("s. 75(1)(a)", "uksi/2011/405", "2011-04-06"),
    "section/158/6/d": ("s. 158(6)(d)", "uksi/2010/490", "2010-04-01"),
}


def at(doc, label):
    nodes = doc.root.findall(f".//*[@id='{label}']")
    require(len(nodes) == 1, f"Missing or ambiguous {label} at {doc.url}")
    return nodes[0]


def body(*ids):
    return [f"section/{n}" for n in ids]


def schedules(*ids):
    return [f"schedule/{n}" for n in ids]


def paras(schedule, *ids):
    return [f"schedule/{schedule}/paragraph/{n}" for n in ids]


def rules():
    routes = {}

    def add(step, roots, clause, kind="by"):
        for path in roots:
            require(path not in routes, f"Conflicting scope at {path}")
            routes[path] = (step, kind, clause)

    add("first", body(1, 2, 3, 24, 26, 27, 28, 31, 42) + schedules(2), "Sch. paras.1,3,4,6", "exact")
    add("first", body(*range(14, 23), *range(32, 41), 43) + schedules(1, 3) + paras(4, 6),
        "Sch. paras.1,2,5,7 and s.324(1)")
    add("first", body(*range(194, 217), "217/3", "217/4", 220, 221, 222, "223/2", "223/6",
                      *range(224, 233), "233/2") + schedules(15), "Sch. paras.8–14,16 and s.324(1)")
    add("first", paras(16, "3/3", 12, 13, "14/2", 15, "16/2", "16/3", "16/5", "16/6", "16/9",
                       "17/2", "17/4", "17/5", *range(18, 27)), "Sch. para.15")
    add("first", body(235, 237, 238, 239, *range(243, 263), *range(264, 293), 311, 312, 313)
        + schedules(17, 18), "Sch. paras.17–23,25", "exact")
    add("first", body(293, 294, 295, 315) + schedules(21), "Sch. paras.24,26 and s.324(1)")
    add("april", body(*range(9, 14), 23, 25, 29, 30, 234), "Sch. Pt.1 paras.1–9,11", "exact")
    add("april", paras(8, 7, 8), "Sch. Pt.1 para.10 and s.324(1)")
    # The remainder covers all of Chapter 3 and Schedule 16, including earlier
    # limited-purpose clauses. More specific first-order subtrees take precedence.
    add("january", body(217, 218, 219, 223, 233) + schedules(16),
        "Sch. Pt.2 para.13 with SI 2009/3345 Sch. paras.10–16")
    add("transfer", body(4, 5, 6, 7), "(2)(a)–(d)", "exact")
    add("transfer", body(8), "(2)(e) and s.324(1)")
    add("october", body(150, 165, 174, "176/1", 177, 179, 181, 182), "(2)(a),(c)–(g),(i),(j)", "exact")
    add("october", body(151, 180), "(2)(b),(h) and s.324(1)")
    add("october", paras(14, 9, 12, 13, 14, 15, 19), "(2)(l)", "exact")
    add("fisheries", body(*range(153, 159), *range(161, 165), 167, *range(169, 174), 175, "176/2",
                          178, 183, 185), "(2)(a)–(c),(e)–(j),(l)", "exact")
    add("fisheries", body(159, 160, 166, 168), "(2)(c)–(e) and s.324(1)(c)")
    add("fisheries", body(176, 184, 186) + schedules(14),
        "(2)(i),(k),(m) with SI 2010/2195 art.3(2)(e),(k),(l)")
    add("licensing", body(*range(65, 116)) + schedules(7, 8, 9),
        "(2)(a) remainder with SI 2010/298 Sch. para.10 and s.324(1)")
    add("licensing", body(236, 240, 241, 242, 263), "(2)(b)", "exact")
    add("licensing", body(314), "(2)(c)")
    add("zone", body(41) + schedules(4), "with SI 2009/3345 Sch. para.7 and s.324(1)")
    return routes


def classify(path, table):
    if any(path == r or path.startswith(r+"/") or r.startswith(path+"/") for r in CHANGED):
        return None
    parts = path.split("/")
    for j in range(len(parts), 0, -1):
        parent = "/".join(parts[:j])
        if parent in table:
            return table[parent]
    return None


def subject(path):
    parts = path.split("/")
    n = int(parts[1])
    if parts[0] == "section":
        depth = 1 if n in (75, 176, 217, 223, 233) else 0
        if n in (12, 158):
            depth = 2 if parts[2:3] == (["5"] if n == 12 else ["6"]) else 1
        return "body", n, "/".join(parts[2:2+depth])
    require(parts[0] == "schedule", f"Unexpected path {path}")
    p = int(parts[3]) if n in (4, 8, 14, 16) and len(parts) > 3 else 0
    s = int(parts[4]) if n == 16 and p in (3, 14, 16, 17) and len(parts) > 4 else 0
    return "schedule", n, p, s

def original_controls(doc, records):
    clauses = {f"section/{n}": text(at(doc, f"section-{n}")) for n in (323, 324)}
    power = clauses["section/324"]
    require(all(t in power for t in (
        "any power of a Minister of the Crown", "Subject to subsection (4)",
        "in the same way as the provisions of this Act to which the repeal relates",
        "the Secretary of State may by order appoint", "by the Welsh Ministers (and not the Secretary of State)",
        "different days for different purposes", "“Wales” includes the Welsh inshore region",
    )), "Review the appointment, earlier powers and reserved jurisdiction in s.324")
    ranges = {
        "part-4": ("section-", 65, 115), "part-7-chapter-3": ("section-", 215, 233),
        "part-8-chapter-2": ("section-", 245, 262), "part-8-chapter-4": ("section-", 264, 287),
        "schedule-4-part-1": ("schedule-4-paragraph-", 1, 5),
        "schedule-4-part-2": ("schedule-4-paragraph-", 6, 6),
        **{f"schedule-{n}": (f"schedule-{n}-paragraph-", 1, end) for n, end in
           ((2, 6), (7, 13), (8, 8), (14, 20), (16, 26), (17, 10), (18, 20))},
    }
    for key, (prefix, first, last) in ranges.items():
        labels = [x.get("id") for x in at(doc, key).iter(LEG+"P1") if x.get("id", "").startswith(prefix)]
        require(labels == [f"{prefix}{i}" for i in range(first, last+1)], f"Unexpected membership under {key}")
    require([e.get("id") for e in at(doc, "section-176").iter(LEG+"P2")] ==
            ["section-176-1", "section-176-2"], "Check coverage of s.176 accounts")
    holds = {}
    for path, (label, key, day) in CHANGED.items():
        matched = [r for r in records if r["affected_label"] == label and r["affecting_act"] == key
                   and any(s["day"] == day for s in r["stages"])]
        require(len(matched) == 1, f"Review intervening effect at {path}")
        holds[path] = {"day": day, "effect_id": matched[0]["id"], "type": matched[0]["type"],
                       "source": key, "affected_label": label}
    return clauses, holds


def check_joint(doc, events):
    own = [e for e in events if e["type"] == "coming into force"]
    later = [e for e in events if e["type"] != "coming into force"]
    require(len(own) == 38 and all(e["affecting_act"] == JOINT and
            [(s["day"], s["qualification"]) for s in e["stages"]] == [("2010-04-01", "whole")] for e in own)
            and any(e["affected_label"] == "art. 3" for e in own), "Check the joint order's own start")
    require(len(later) == 11 and {e["affected_label"] for e in later} ==
            {"art. 4(a)", "Sch. 1 para. 5", "Sch. 1 para. 6", "Sch. 3 Table", "Sch. 4 Table"} and
            all(e["type"] in ("words deleted", "revoked") and e["stages"] and
                all(s["day"] > "2011-04-01" for s in e["stages"]) for e in later),
            "Check subsequent changes affecting the joint order")
    require("this Order applies in relation to Wales" in text(at(doc, "article-1-4")) and
            "section 158(1) and (3) of the Government of Wales Act 2006" in text(at(doc, "article-2")) and
            "coming into force in relation to Wales" in text(at(doc, "article-3")) and
            "section 187" in text(at(doc, "article-3-a")) and
            all("affects the validity" in text(at(doc, f"article-{n}")) for n in (8, 12)),
            "Check Welsh scope and savings")


def order_sources(sources):
    docs, controls = {}, {}
    for key, checksum in MADE.items():
        doc = docs[key] = sources.document(key, "made")
        power, owners = enabling_sources(doc)
        require(doc.digest == checksum and owners == [OWNER] and "324(3)" in power and
                "Secretary of State" in power, f"Check made order and parent Act at {key}")
        made = doc.root.find(f"{META}Metadata/{META}SecondaryMetadata/{META}Made").get("Date")
        feed = feed_for(sources, key)
        effects = changes(sources, feed, key)
        if key == JOINT:
            check_joint(doc, effects)
        else:
            require(not effects, f"Review a subsequent effect on {key}")
        controls[key] = {"url": doc.url, "sha256": checksum, "made": made, "preamble": power, "feed": feed,
                         "changes": effects, "operative_text": " ".join(
                             text(e) for tag in ("Body", "Schedules") for e in doc.root.iter(LEG+tag))}
    for key, number, iso, literal in STEPS.values():
        article = text(at(docs[key], f"article-{number}"))
        require("appointed" in article and literal in article and
                date.fromisoformat(iso).strftime("%-d %B %Y") ==
                " ".join((literal.split()[0][:-2], *literal.split()[1:])) and
                "2009-11-12" <= controls[key]["made"] <= iso <= str(AS_OF),
                f"Check the operative article and date at {key}")
    phrases = {
        FIRST: ("Sections 215 and 216", "Section 217(3) and (4)", "Section 223(2) and (6)",
                "except for the omission of section 20", "paragraphs 18 to 26"),
        SECOND: ("Part 1 of the Schedule", "Part 2 of the Schedule",
                 "Chapter 3 of Part 7", "so far as not already commenced"),
        THIRD: ("section 4 (transfer", "section 8 (transfer", "so far as not already commenced"),
        FOURTH: ("section 176(1)", "paragraphs 9, 12 to 15 and 19 of Schedule 14",
                 "only for the purpose of preparing"),
        FIFTH: ("sections 176(2) and 178", "section 187 (abolition of local fisheries committees), except",
                "“Wales” includes the Welsh inshore region", "Part 4 (sections 65 to 115)",
                "Schedule 9", "do not apply in relation to a CPA consent"),
        SIXTH: ("section 41 of, and Part 1 of Schedule 4",),
    }
    for key, fragments in phrases.items():
        require(all(fragment in controls[key]["operative_text"] for fragment in fragments), f"Review scope at {key}")
    return docs, controls


def citation_review(second, dated, appointments):
    for art, part, phrase, members in ((2, 1, "1st April 2010", range(1, 13)),
                                       (3, 2, "1st January 2011", (13, 14))):
        clause = text(at(second, f"article-{art}-2"))
        require(f"Part {part} of the Schedule is {phrase}" in clause and
                [e.get("id") for e in at(second, f"schedule-part-{part}").iter(LEG+"P1")] ==
                [f"schedule-paragraph-{n}" for n in members], "Check both parts and appointed days")
    note = text(next(second.root.iter(LEG+"ExplanatoryNotes")))
    require("Article 3 and Part 2 of the Schedule provide for the commencement, on 1st January 2011" in note,
            "Check the explanatory note")
    journal = {r["id"]: r for r in appointments if r["affecting_act"] == SECOND and
               any(s["day"] == "2011-01-01" for s in r["stages"])}
    annotations = {e.get("id"): e for e in dated.root.iter(LEG+"Commentary") if e.get("Type") == "I"
                   and "2010/298" in text(e) and "1.1.2011" in text(e)}
    require(len(journal) == 27 and journal.keys() == annotations.keys(), "Different January cross-references")
    rows = []
    for key, record in sorted(journal.items()):
        paths = [ref["path"] for ref in record["affecting_refs"]]
        article = SECOND + "/article/2"
        paragraph = paths[-1]
        node = annotations[key]
        targets = [identifier(u.get("URI", "")) for u in node.iter(LEG+"CitationSubRef")
                   if identifier(u.get("URI", "")).startswith(SECOND+"/")]
        require(paragraph in {SECOND+"/schedule/paragraph/13", SECOND+"/schedule/paragraph/14"} and
                paths == [article, SECOND+"/schedule", paragraph] and targets == [article, paragraph]
                and "art. 2" in text(node), "Check the published URI, article and schedule paragraph")
        rows.append({"id": key, "label": record["affected_label"], "feed_citation": record["affecting_label"],
                     "note": text(node), "published_article": article, "schedule_paragraph": paragraph,
                     "operative_article": SECOND + "/article/3"})
    return rows


def check_exact(table, appointments):
    """Require a single unqualified matching whole day for every exact root or its schedule paragraphs."""
    controls = []
    for root, (step, kind, _) in table.items():
        if kind != "exact":
            continue
        key, _, iso, _ = STEPS[step]
        number = int(root.split("/")[1])
        targets = [root]
        if root in schedules(2, 17, 18):
            targets = paras(number, *range(1, {2: 6, 17: 10, 18: 20}[number]+1))
        for path in targets:
            matches = [e for e in appointments if e["affected_refs"] and
                       e["affected_refs"][-1]["path"] == OWNER+"/"+path]
            require(len(matches) == 1 and matches[0]["affecting_act"] == key and
                    [(s["day"], s["qualification"]) for s in matches[0]["stages"]] == [(iso, "whole")],
                    f"Check unqualified appointment at {root}, {path}")
            controls.append(matches[0]["id"])
    return controls

def feed_controls(table, appointments):
    counts = Counter()
    for e in appointments:
        refs = e["affected_refs"]
        if not refs or not refs[-1]["path"]:
            counts["multiple_or_unnamed"] += 1
            continue
        path = refs[-1]["path"]
        if any(ref["up_to"] or not ref["path"] or not path.startswith(ref["path"]+"/") for ref in refs[:-1]) or refs[-1]["up_to"]:
            counts["multiple_or_unnamed"] += 1
            continue
        rule = classify(path.removeprefix(OWNER+"/"), table)
        if not rule:
            counts["reserved"] += 1
            continue
        step, kind, _ = rule
        key, _, iso, _ = STEPS[step]
        require(e["stages"] and all(s["day"] and s["day"] <= iso for s in e["stages"]),
                f"Later stage than bound for {path}")
        if kind == "exact":
            require(key == e["affecting_act"] and all(s["day"] == iso and s["qualification"] == "whole"
                    for s in e["stages"]), f"Conflicting exact day for {path}")
        counts[kind] += 1
    return dict(counts)


def baseline(index, receipt, table):
    paths, counts = {}, Counter()
    original_rules = base.rules(23)
    with gzip.open(base.OUTPUT/"timing.jsonl.gz") as journal:
        for record in map(json.loads, journal):
            if record["act"] != OWNER:
                continue
            path = record["path"]
            relative = path.removeprefix(OWNER+"/")
            clock, kind, day, _ = base.classify(23, relative, original_rules)
            ids = [e["uri"] for e in index[path]]
            require(path not in paths and ids == record["source_ids"] and ids and len(ids) == len(set(ids)) and
                    (record["clock"], record["kind"], record["day"]) == (clock, kind, day) and
                    record["subject"] == list(base.subject(23, relative)) and
                    record["start"] == [base.OUTCOMES[kind]] + ([day] if day else []),
                    f"Different base receipt or source identifiers at {path}")
            if kind != "open":
                require(classify(relative, table) is None, f"Appointment duplicates an established start at {path}")
            paths[path] = record
            counts[kind] += 1
    require(set(paths) == set(index) and counts == receipt["acts"][OWNER]["counts"] and
            counts == {"open": 4167, "by": 780, "exact": 174}, "Check the initial ledger")
    return paths, dict(counts)


def verify(sources, emit=None):
    require(sources.offline, "Only cached captures may be used for this review")
    require(all(digest(ROOT/key) == sha for key, sha in INPUTS.items()), "Review a changed parent publication")
    data = json.loads((ROOT/"originals/coverage.json").read_bytes())["acts"][OWNER]
    dated_ref = json.loads((ROOT/"editions/dated-sources.json").read_bytes())["by_act"][OWNER]
    controls = json.loads((ROOT/"effects/coverage.json").read_bytes())
    original, dated = pinned(sources, data["original"]), pinned(sources, dated_ref)
    require(original.url == f"{TNA}/{OWNER}/enacted/data.xml" and dated.url == f"{TNA}/{OWNER}/{AS_OF}/data.xml"
            and read_assent(original) == {"day": "2009-11-12", "printed_dates": ("2009-11-12",)},
            "Unexpected Act, edition or Royal Assent")
    base_receipt = json.loads((base.OUTPUT/"coverage.json").read_bytes())
    require(base_receipt["as_of"] == str(AS_OF) and base_receipt["acts"][OWNER]["original"] == data["original"]
            and base_receipt["outputs"]["timing.jsonl.gz"] == INPUTS["late-timing/timing.jsonl.gz"],
            "Check the base source and digest")
    index = publication(original, OWNER, False)
    table = rules()
    require(len(index) == data["address_count"] and {OWNER+"/"+key for key in table} <= set(index),
            "Check original scope")
    paths, initial = baseline(index, base_receipt, table)
    ledger = ROOT/"effects/changes.jsonl.gz"
    require(controls["outputs"][ledger.name] == digest(ledger), "Check the source changes ledger")
    with gzip.open(ledger) as stream:
        saved = [e["record"] for e in map(json.loads, stream) if e["record"]["affected_act"] == OWNER]
    records = changes(sources, controls["feeds"][OWNER], OWNER)
    require(sorted(saved, key=lambda x: x["id"]) == sorted(records, key=lambda x: x["id"]),
            "Recheck the Act's changes feed")
    appointments = [e for e in records if e["type"] == "coming into force"]
    by_order = Counter(e["affecting_act"] for e in appointments)
    require(set(by_order) == set(MADE) | {RESERVED}, "Review another commencement instrument")
    clauses, held = original_controls(original, records)
    docs, orders = order_sources(sources)
    citations = citation_review(docs[SECOND], dated, appointments)
    matching = check_exact(table, appointments)
    feed_check = feed_controls(table, appointments)
    split = [r for r in appointments if r["affected_label"] == "s. 187"]
    require({(e["affecting_act"], e["affecting_label"], s["day"], s["qualification"])
             for e in split for s in e["stages"]} ==
            {(JOINT, "art. 3(a)", "2010-04-01", "qualified"),
             (FIFTH, "art. 2(2)(n)", "2011-04-01", "qualified")}, "Review s.187")
    counts, groups, stages = Counter(), Counter(), Counter()
    outstanding, repeated = [], {}
    for path, prior in sorted(paths.items()):
        if prior["kind"] != "open":
            continue
        relative = path.removeprefix(OWNER+"/")
        part = subject(relative)
        rule = classify(relative, table)
        if rule is None:
            outstanding.append(path)
            groups[part, "", "open"] += 1
            continue
        step, kind, locator = rule
        key, article, day, _ = STEPS[step]
        citation = f"SI {key.removeprefix('uksi/')} art.{article}" + ("" if locator.startswith("(") else " ") + locator
        ids = prior["source_ids"]
        if len(ids) > 1:
            require(len(ids) == 2 and kind == "by" and step == "licensing" and
                    all(identifier(s).startswith(OWNER+"/schedule/7/paragraph/") for s in ids),
                    "Unexpected repeated labels outside the same whole-schedule appointment")
            repeated[path] = ids
        if emit:
            emit({"act": OWNER, "path": path, "source_ids": ids, "kind": kind, "day": day,
                  "basis": f"{OWNER} s.324 and {citation}", "start": [base.OUTCOMES[kind], day],
                  "subject": part, "step": step})
        counts[kind] += 1
        groups[part, step, kind] += 1
        stages[step] += 1
    require(len(groups) == len({s for s, _, _ in groups}) and groups.total() == initial["open"]
            and counts.total()+len(outstanding) == initial["open"] and len(repeated) == 5,
            "Inconsistent subject, duplicate or omitted address")
    combined = {k: initial[k] + counts[k] for k in ("exact", "by")}
    combined["open"] = len(outstanding)
    return {"as_of": str(AS_OF), "act": OWNER, "original": data["original"], "dated": dated_ref["url"],
            "day": data["day"], "initial": initial, "counts": dict(counts), "addresses": counts.total(),
            "combined": combined, "in_force_denominator": None, "repeated_address_uris": repeated,
            "held_changes": held, "outstanding": outstanding, "orders": orders, "clauses": clauses,
            "appointments_by_order": dict(by_order), "stages": dict(stages), "exact_feed_ids": matching,
            "feed_checks": feed_check, "section_187": split, "citation_review": citations,
            "groups": [{"subject": list(s), "step": step, "kind": kind, "count": n}
                       for (s, step, kind), n in sorted(groups.items())],
            "inputs": {**{str(ROOT/key): pin for key, pin in INPUTS.items()}, str(ledger): digest(ledger),
                       **{str(p): digest(p) for p in (*CODE, Path("audit/late_timing_2009.py"))}},
            "sources": dict(sorted(sources.used.items()))}


def proof(result):
    lines = ["import UKLaw.Legislation.MarineAppointments2009", "",
             "open Std.Time UKLaw.Legislation.MarineAppointments2009",
             "open UKLaw.Interpretation.ProvisionLifecycle", "", "set_option maxHeartbeats 0",
             "set_option maxRecDepth 8192", "",
             f"private def snapshot : PlainDate := {day_term(result['as_of'])}", "",
             "private def check (entries : List (Subject × Route × StartReading × Nat)) (count : Nat) : Bool :=",
             "  entries.all (fun (s, r, a, n) => n > 0 && decide (route s = r) &&",
             "    decide (assess snapshot r = a)) &&",
             "    decide ((entries.map (fun x => x.2.2.2)).sum = count)", ""]
    for step, (key, article, day, _) in STEPS.items():
        _, year, number = key.split("/")
        lines += [f"example : Step.{step}.authority = ({year}, {number}, {article}) ∧",
                  f"    Step.{step}.day = {day_term(day)} := by decide +kernel", ""]
    groups = result["groups"]
    subtotals = []
    for pos in range(0, len(groups), 48):
        batch = groups[pos:pos+48]
        terms = []
        for g in batch:
            tag, *limbs = g["subject"]
            subject_term = "." + tag + " " + " ".join(map(json.dumps, limbs))
            mode, step = g["kind"], g["step"]
            route = ".held" if not step else (".exactDay ." if mode == "exact" else ".byDay .") + step
            start = "." + base.OUTCOMES[mode] + (" " + day_term(STEPS[step][2]) if step else "")
            terms.append(f"  ({subject_term}, {route}, {start}, {g['count']})")
        subtotals.append(str(sum(g["count"] for g in batch)))
        lines += ["example : check [", ",\n".join(terms), f"] {subtotals[-1]} = true := by decide +kernel", ""]
    new = result["counts"]
    lines += [f"example : {' + '.join(subtotals)} = {result['initial']['open']} := by decide +kernel",
              f"example : {new['exact']} + {new['by']} + {len(result['outstanding'])} = {result['initial']['open']} := by decide +kernel"]
    return "\n".join(lines)+"\n"

def report(result):
    c = result["counts"]
    before, after = result["initial"], result["combined"]
    stages = []
    for k, (order, art, day, _) in STEPS.items():
        name = f"SI {order.removeprefix('uksi/')} art.{art}"
        stages.append(f"| [{name}]({TNA}/{order}/article/{art}/made) | {day} | {result['stages'][k]:,} |")
    table = "\n".join(stages)
    return f"""# Marine and Coastal Access Act 2009 appointments

The [original timing review](../late-timing/REPORT.md) left {before['open']:,} of the Act’s
{sum(before.values()):,} addresses open. The [supplementary ledger](timing.jsonl.gz) resolves
**{result['addresses']:,} previously open addresses**, including {c['exact']:,} exact days and
{c['by']:,} upper bounds. It contains no rows already dated by the first review.

| Historical timing | Exact | Started by | Open |
| --- | ---: | ---: | ---: |
| Original review | {before['exact']:,} | {before['by']:,} | {before['open']:,} |
| Combined | {after['exact']:,} | {after['by']:,} | {after['open']:,} |

[Section 324]({TNA}/{OWNER}/section/324/enacted) starts certain powers on passage and
provides different dates for different purposes. An appointment covering the remainder
gives a date by which the entire address has started. It can leave the first day of
a particular power uncertain. The table counts each additional address once under
the final supporting step.

| Authority | Day | Additional addresses |
| --- | --- | ---: |
{table}

## A repeated citation error in the publication

The [dated text of section 219]({TNA}/{OWNER}/section/219/{AS_OF}) gives 1 January 2011
but identifies SI 2010/298 article 2 with Schedule paragraph 13. [Article 2]({TNA}/{SECOND}/article/2/made)
actually specifies 1 April 2010 and Part 1 of the Schedule, paragraphs 1–12.
[Article 3]({TNA}/{SECOND}/article/3/made) specifies 1 January 2011 and
[Part 2]({TNA}/{SECOND}/schedule/part/2/made), paragraphs 13–14.

The same article mismatch occurs under **27 shared effect identifiers** in the Act changes
feed and the dated commentary. The [receipt](coverage.json) links their text and target URIs
under `citation_review`. Twenty-five point to paragraph 13 and two to paragraph 14.
These are two presentations of the same records. The review counts the issue once
and uses the operative article for timing. No enacted wording error is inferred.

## Examples and limits

* Section 176(1) on keeping accounts started on 1 October 2010. Section 176(2)
  on the financial year followed on 1 April 2011. The section as a whole gets
  the later bound. Section 179 started at the earlier step, subject to the
  [preparatory exercise restriction]({TNA}/{FOURTH}/article/4/made).
* [SI 2009/3345 Schedule paragraph 15]({TNA}/{FIRST}/schedule/paragraph/15/made)
  covers selected limbs in Schedule 16. The omission in paragraph 8 is excepted.
  The later remainder gives paragraph 8 as a whole a 1 January 2011 bound.
* Some original labels have multiple identifiers. Five Schedule 7 addresses
  retain both source identifiers because the entire Schedule falls within
  [SI 2011/556 art.3(2)(a)]({TNA}/{FIFTH}/article/3/made). The other repeated
  label at Schedule 10 paragraph 9(5) stays open alongside the rest of Schedule 10.
* The joint [SI 2010/630 art.3]({TNA}/{JOINT}/article/3/made) addresses Wales
  on 1 April 2010. Its 38 self-commencement records and 11 later changes leave
  article 3 intact. Articles 8 and 12 preserve earlier acts and proceedings.
  [SI 2011/556 art.2(2)(n)]({TNA}/{FIFTH}/article/2/made) excepts Welsh
  sea fisheries districts and parts in Wales, including the Welsh inshore region.
  The joint order uses a separate statutory definition. This review has not
  independently reconciled those boundaries and keeps section 187 open.
* Sections 116–148 and Schedules 10–13 await review of Welsh evidence.
  The feed alone for [WSI 2014/3088]({TNA}/{RESERVED}/made) is insufficient.
  Powers already exercisable under section 324(1)(c) do not by themselves prove
  full dates for sections 149, 152, 188 or 189. Section 321 and Schedule 22
  depend on the repeal entries. Sections 12(5)(c), 75(1) and 158(6)(d)
  and their enclosing addresses stay open because the wording changed before
  or on the proposed day.
* Commencement differs from application. [SI 2010/298 art.4]({TNA}/{SECOND}/article/4/made)
  protects certain existing consents and pending applications and
  [SI 2011/556 art.4]({TNA}/{FIFTH}/article/4/made) qualifies the Schedule 9
  treatment of dredging consents. No individual application is decided here.

The [reader](../../../../audit/marine_appointments_2009.py) verifies the Act, the prior ledger,
seven made orders, their changes feeds and the affected Act feed from cached official XML.
The [Lean model](../../../../{MODEL}) checks the order, article, date and
classification of every group of initially open addresses against the
[generated examples](Checked.lean). Translating source language and associating XML
paths with these groups remain review steps. These historical dates do not certify
territorial extent, the survival of the original wording or current legal force.

For offline replay use
`python -m audit.marine_appointments_2009 --expect {OUTPUT}`.
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            result = verify(OfficialSources(CACHE / "official", offline=True), emit)
        path = work / "Checked.lean"
        path.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.MarineAppointments2009"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        (work / "REPORT.md").write_text(report(result), encoding="utf-8")
        result["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", result)
        if expected is not None:
            require({p.name for p in work.iterdir()} == {p.name for p in expected.iterdir()}, "Different replay files")
            for p in work.iterdir():
                require(digest(expected/p.name) == digest(p), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["counts"])
