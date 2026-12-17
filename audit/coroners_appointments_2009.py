"""Offline appointments for previously open Coroners and Justice Act 2009 addresses."""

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
from .sources import CACHE, LEG, META, TNA, OfficialSources

ROOT = base.OUTPUT.parent
OUTPUT = ROOT / "coroners-appointments"
OWNER = "ukpga/2009/25"
MODEL = Path("UKLaw/Legislation/CoronersAppointments2009.lean")
INPUTS = {
    "originals/coverage.json": "0c55a18e98c4dd16f2362a46131d62dbae120c8ce65db9d3b5371f7a0c82b556",
    "editions/dated-sources.json": "e1bb0ad7a7ed5d71102feaa39e37d1960646a3ce73a63d883bbc40a0f077db48",
    "effects/coverage.json": "92c3b8c38b750e9b94244a17dc8b7df0142eb2ca704f0354fc477191995df282",
    "late-timing/coverage.json": "c045e571df73573b31134ade3653dae39c976442e6057cc28e06ef4c80312f49",
    "late-timing/timing.jsonl.gz": "b71d627aeecbca56d045e1c9198e0658f48140adb6f5b8e9e3346687dbd6d3cd",
}
CODE = (MODEL, *map(Path, (
    "audit/coroners_appointments_2009.py", "audit/primary_cohort.py", "audit/primary_cohort_sources.py",
    "audit/primary_commencement.py", "audit/provision_assessment.py", "audit/provision_versions.py",
    "audit/provision_commencement.py", "audit/recovered_appointments.py", "audit/remote_gambling_2014.py",
    "audit/collect_effects.py", "audit/sources.py", "UKLaw/Interpretation/ProvisionLifecycle.lean",
)))
MADE = {
    "uksi/2009/3253": "a4e819eb93f7e2aa0863a714f1e308d109b1dac24022788aea285680c201366e",
    "uksi/2010/28": "307a1e642cbb6f096f6d5a1fda7bd08eb160eb403ee399a3049d34d4ad05826b",
    "uksi/2010/145": "391686e86d30e3d059df7f802747a2c6dc2555785a64b5dd8e741828562f4a50",
    "uksi/2010/186": "be0562a67be6e25eeb966e664f7ae5d19ae86c2af1fc2699a9f2cf01905a5548",
    "uksi/2010/816": "ee549fb13711f044ba50d79201b2fdec8374975c744cacb46b63373b2da8ec7c",
    "uksi/2010/1858": "1921657cd41ca91783e8920760ad6cec4142a9552b5d21494361a3a9fce1b921",
    "uksi/2011/722": "a510a5ee9ea8fbad154430746121b211f3b132771557d6a142b3eee4f30786b9",
    "uksi/2011/1452": "a01c7c5057c6736ddea56b3e23f4448799ec495687ca86391e05e910b3f61c52",
    "uksi/2012/2374": "6a10da7f48123df22fc710eff0f7fb4039bacfdac5fda29c60675b268379511d",
    "uksi/2013/1104": "75ca8eef5663f2e50fdcf7a079af7585920cde941c70ae20b93312a97f7e8757",
    "uksi/2013/1869": "91011186a69de6f13552b14d3a924aabf29b57735a99a37a957c541f386de63e",
    "uksi/2013/2908": "3d0da02c623b2cf9df487ecbcc274161629d8dd95c1eab88eab250f67f2f41db",
}

STEPS = {
    "december": ("uksi/2009/3253", 2, "2009-12-14", "14th December 2009"),
    "january": ("uksi/2010/28", 2, "2010-01-12", "12th January 2010"),
    "february": ("uksi/2010/145", 2, "2010-02-01", "1st February 2010"),
    "april": ("uksi/2010/816", 2, "2010-04-06", "6th April 2010"),
    "october": ("uksi/2010/816", 5, "2010-10-04", "4th October 2010"),
    "parole": ("uksi/2010/1858", 2, "2010-08-02", "2nd August 2010"),
    "convictions": ("uksi/2010/1858", 3, "2010-08-15", "15th August 2010"),
    "witnesses": ("uksi/2011/1452", 2, "2011-06-27", "27th June 2011"),
    "service": ("uksi/2012/2374", 2, "2012-09-24", "24th September 2012"),
    "links": ("uksi/2012/2374", 3, "2012-10-08", "8th October 2012"),
    "may": ("uksi/2013/1104", 2, "2013-05-28", "28th May 2013"),
    "coroners": ("uksi/2013/1869", 2, "2013-07-25", "25th July 2013"),
    "tribunals": ("uksi/2013/2908", 2, "2013-11-18", "18th November 2013"),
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

    def add(step, roots, clause, kind="exact"):
        for path in roots:
            require(path not in routes, f"Conflicting scope at {path}")
            routes[path] = (step, kind, clause)


    add("december", body("106/2", "106/4", "106/5", 109, 110), "(a)–(c)")
    add("january", body(139) + paras(22, 38), "(a),(c)")
    add("february", body(35, 59, 60, 61, 72, 112, 114, 115, 140, 141, 149, 150, 153, 174, 180) +
        schedules(8, 12) + paras(15, 1, 2, 3, 4, 6, 9) + paras(20, 1, 2, 3) +
        paras(21, *range(53, 62), *range(74, 79)) + paras(22, *range(7, 12), 25, 28, 39),
        "(2) Sch. paras.1–8,10–14,16,20–26")
    add("april", body(*range(62, 72), 84, 113, *range(119, 137), 146, 147, *range(155, 173)) +
        schedules(13, 19) + paras(20, *range(5, 15)) + paras(21, 63, 64, *range(79, 90)) +
        paras(22, 12, 13, 14, 15, 27, 44, 45, 46), " Sch. paras.1–6,8–11,16,18–21")
    add("april", body(118, 173) + schedules(15), " Sch. paras.7,12,17 with SI 2010/145 Sch. paras.9,15,23", "by")
    add("october", body(52, "56/2/a", 57) + paras(21, 52), "(a)–(c),(f)")
    add("parole", body(145) + paras(22, 43), "(a),(d)")
    add("convictions", paras(17, 1, 3, 6, 7, *range(10, 16)), "(d)")
    add("witnesses", body(*range(98, 104), 105, 111) + schedules(14) + paras(21, 72, 73) +
        paras(22, 23, 24), "(a)–(c),(f)–(h)")
    add("service", body(12, 50), "(a)–(b)")
    add("links", body(106, 107, 108), "(a)–(c), so far as not already in force", "by")
    add("may", paras(17, 4, 5), "(b)")
    add("coroners", body(*range(1, 12), *range(13, 18), 22, 23, 33, 34, 37, 46) +
        schedules(2, 3, 6, 7) + paras(1, *range(2, 12)) + paras(5, 1, 2, 6, 7) + paras(10, 1, 3, 5) +
        paras(21, *range(1, 8), "8/4", "9/3/d", "11/3", "15/1", "15/3", "15/4", "18/3", "18/4",
              *range(22, 26), 28, 30, *range(32, 37), 44, 45), "(a)–(e),(h)–(o)")
    add("tribunals", body(148), "")
    return routes


def subject(path):
    bits = path.split("/")
    n = int(bits[1])
    if bits[0] == "section":
        return "body", n, "/".join(bits[2:4] if n == 56 else bits[2:3] if n == 106 else [])
    para = int(bits[3]) if len(bits)>3 and n in (1, 5, 10, 15, 17, 20, 21, 22) else 0
    return "schedule", n, para, "/".join(bits[4:6] if n == 21 and para in (8, 9, 11, 15, 18) else [])


def classify(path, table):
    parts = path.split("/")
    for j in range(len(parts), 0, -1):
        parent = "/".join(parts[:j])
        if parent in table:
            return table[parent]
    return None

def order_sources(sources):
    docs, controls = {}, {}
    for key, pin in MADE.items():
        doc = docs[key] = sources.document(key, "made")
        preamble, owners = enabling_sources(doc)
        require(doc.digest == pin and "Coroners and Justice Act 2009" in preamble and
                "182(" in preamble.replace(" ", "") and (owners == [OWNER] or
                (key in ("uksi/2013/1869", "uksi/2013/2908") and text(at(doc, "f00001")) == "2009 c.25.")),
                f"Check official order and enabling Act at {key}")
        made = doc.root.find(f"{META}Metadata/{META}SecondaryMetadata/{META}Made").get("Date")
        feed = feed_for(sources, key)
        effects = changes(sources, feed, key)
        own = [e for e in effects if e["type"] == "coming into force"]
        other = [e for e in effects if e["type"] != "coming into force"]
        amendments = {
            "uksi/2010/145": (30, "Sch. para. 27(a)", "uksi/2010/186", "words omitted", "2010-01-29"),
            "uksi/2010/816": (29, "art. 7(2)", "uksi/2011/722", "words inserted", "2011-03-11"),
        }
        if key in amendments:
            n, label, later, operation, day = amendments[key]
            require(len(own) == n and all(e["affecting_act"] == key for e in own)
                    and len(other) == 1 and other[0]["affected_label"] == label and
                    other[0]["affecting_act"] == later and other[0]["type"] == operation and
                    [s["day"] for s in other[0]["stages"]] == [day], f"Different amendment at {key}")
        else:
            require(not effects, f"Unreviewed changes to {key}")
        controls[key] = {"url": doc.url, "sha256": pin, "made": made, "preamble": preamble, "feed": feed,
                         "changes": effects, "operative_text": " ".join(
                             text(e) for tag in ("Body", "Schedules") for e in doc.root.iter(LEG+tag))}
    for key, art, iso, literal in STEPS.values():
        article = text(at(docs[key], f"article-{art}"))
        require(literal in article and date.fromisoformat(iso).strftime("%-d %B %Y") ==
                " ".join((literal.split()[0][:-2], *literal.split()[1:])) and
                "2009-11-12" <= controls[key]["made"] <= iso <= str(AS_OF),
                f"Review the appointed day in {key}, article {art}")
    require("paragraph 27(a) omit" in text(at(docs["uksi/2010/186"], "article-2")) and
            "2010/145" in text(at(docs["uksi/2010/186"], "f00002")) and
            "Article 7" in text(at(docs["uksi/2011/722"], "article-2")) and
            "In paragraph (2)" in text(at(docs["uksi/2011/722"], "article-2")), "Check later amendments")
    require("immediately before 1st February" in text(at(docs["uksi/2010/145"], "article-2-1")) and
            "for the purposes of making appointments" in text(at(docs["uksi/2010/145"], "schedule-paragraph-23"))
            and "so far as it is not already in force" in text(at(docs["uksi/2010/816"], "schedule-paragraph-17"))
            and "so far as they are not already in force" in text(at(docs["uksi/2012/2374"], "article-3"))
            and "exclusion of subsection (4)(c)" in text(at(docs["uksi/2013/1869"], "article-2-d")),
            "Check precision and scope exceptions")
    return controls


def check_exact(table, appointments):
    ids = set()
    sizes = {2: 4, 3: 19, 6: 10, 7: 11, 8: 9, 12: 7, 13: 6, 19: 18}
    for path, (step, kind, _) in table.items():
        if kind != "exact":
            continue
        key, _, iso, _ = STEPS[step]
        number = int(path.split("/")[1])
        targets = [path]
        if path.startswith("schedule/") and path.count("/") == 1 and number in sizes:
            targets = paras(number, *range(1, sizes[number]+1))
        if path in ("section/158", "section/170"):
            targets = [f"{path}/{i}" for i in range(1, 4 if number == 158 else 3)]
        for target in targets:
            matches = [e for e in appointments if any(r["path"] == OWNER+"/"+target for r in e["affected_refs"])]
            require(len(matches) == 1 and matches[0]["affecting_act"] == key and
                    [(s["day"], s["qualification"]) for s in matches[0]["stages"]] == [(iso, "whole")],
                    f"Review the whole appointment at {target}")
            ids.add(matches[0]["id"])
    return sorted(ids)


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
    original_rules = base.rules(25)
    with gzip.open(base.OUTPUT/"timing.jsonl.gz") as journal:
        for record in map(json.loads, journal):
            if record["act"] != OWNER:
                continue
            path = record["path"]
            relative = path.removeprefix(OWNER+"/")
            clock, kind, day, _ = base.classify(25, relative, original_rules)
            ids = [e["uri"] for e in index[path]]
            require(path not in paths and ids == record["source_ids"] and ids and len(ids) == len(set(ids)) and
                    (record["clock"], record["kind"], record["day"]) == (clock, kind, day) and
                    record["subject"] == list(base.subject(25, relative)) and
                    record["start"] == [base.OUTCOMES[kind]] + ([day] if day else []),
                    f"Different base receipt or source identifiers at {path}")
            if kind != "open":
                require(classify(relative, table) is None, f"Appointment duplicates an established start at {path}")
            paths[path] = record
            counts[kind] += 1
    require(set(paths) == set(index) and counts == receipt["acts"][OWNER]["counts"] and
            counts == {"open": 2823, "exact": 497}, "Check the initial ledger")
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
    clauses = {"section/182": text(at(original, "section-182")),
               "dated/section/182/6": text(at(dated, "section-182-6")),
               "dated/section/182/7": text(at(dated, "section-182-7"))}
    require("the Lord Chancellor may by order appoint" in clauses["section/182"] and
            "the Secretary of State may by order appoint" in clauses["section/182"], "Review appointment powers")
    require("Department of Justice in Northern Ireland" in clauses["dated/section/182/6"] and
            "must consult the Department of Justice" in clauses["dated/section/182/7"] and
            [(e["affecting_act"], e["type"], s["day"]) for e in records
             if e["affected_label"].startswith("s. 182") for s in e["stages"]] ==
            [("uksi/2010/976", "inserted", "2010-04-12")], "Review the Northern Ireland gateway")
    orders = order_sources(sources)
    matching = check_exact(table, appointments)
    feed_check = feed_controls(table, appointments)
    counts, groups, stages = Counter(), Counter(), Counter()
    outstanding = []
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
        require(len(ids) == 1, "Non-unique original address")
        if emit:
            emit({"act": OWNER, "path": path, "source_ids": ids, "kind": kind, "day": day,
                  "basis": f"{OWNER} s.182 and {citation}", "start": [base.OUTCOMES[kind], day],
                  "subject": part, "step": step})
        counts[kind] += 1
        groups[part, step, kind] += 1
        stages[step] += 1
    require(len(groups) == len({s for s, _, _ in groups}) and groups.total() == initial["open"]
            and counts.total()+len(outstanding) == initial["open"],
            "Inconsistent subject, duplicate or omitted address")
    combined = {k: initial.get(k, 0) + counts[k] for k in ("exact", "by")}
    combined["open"] = len(outstanding)
    return {"as_of": str(AS_OF), "act": OWNER, "original": data["original"], "dated": dated_ref["url"],
            "day": data["day"], "initial": initial, "counts": dict(counts), "addresses": counts.total(),
            "combined": combined, "in_force_denominator": None, "original_addresses": len(paths),
            "outstanding": outstanding, "orders": orders, "clauses": clauses,
            "appointments_by_order": dict(by_order), "stages": dict(stages), "exact_feed_ids": matching,
            "feed_checks": feed_check, "reserved_orders": sorted(set(by_order)-set(orders)),
            "groups": [{"subject": list(s), "step": step, "kind": kind, "count": n}
                       for (s, step, kind), n in sorted(groups.items())],
            "inputs": {**{str(ROOT/key): pin for key, pin in INPUTS.items()}, str(ledger): digest(ledger),
                       **{str(p): digest(p) for p in (*CODE, Path("audit/late_timing_2009.py"))}},
            "sources": dict(sorted(sources.used.items()))}


def proof(result):
    lines = ["import UKLaw.Legislation.CoronersAppointments2009", "",
             "open Std.Time UKLaw.Legislation.CoronersAppointments2009",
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
    return f"""# Coroners and Justice Act 2009 appointments

The [initial review](../late-timing/REPORT.md) left {before['open']:,} of {result['original_addresses']:,}
original addresses open. The [supplementary ledger](timing.jsonl.gz) dates {result['addresses']:,}
previously open addresses. It preserves the initial dates by excluding those rows.

| Historical timing | Exact | Started by | Open |
| --- | ---: | ---: | ---: |
| Initial | {before['exact']:,} | 0 | {before['open']:,} |
| Additional | {c['exact']:,} | {c['by']:,} | |
| Combined | {after['exact']:,} | {after['by']:,} | {after['open']:,} |

The Lord Chancellor and Secretary of State have different appointment powers under
[section 182(4) and (5)]({TNA}/{OWNER}/section/182/enacted).
Each additional address is counted under its final supporting step.

| Authority | Day | Additional addresses |
| --- | --- | ---: |
{table}

## Boundaries

* [Section 182(6)–(7)]({TNA}/{OWNER}/section/182/{AS_OF}) added Northern Ireland
  competence and consultation rules on 12 April 2010. The dates here record what the
  named provisions of published orders appoint. This review does not certify observance
  of consultation obligations, assign those dates across jurisdictions, or combine
  restricted Northern Ireland and England and Wales appointments.
* [SI 2010/145 art.2(1)]({TNA}/uksi/2010/145/article/2/made) specifies the instant immediately
  before 1 February for section 142. This day-level ledger leaves that instant open.
  Article 2(2) separately starts the scheduled provisions on 1 February. Under Schedule
  paragraph 23, only appointment purposes start for paragraphs 5, 7 and 10 of Schedule 15.
  [SI 2010/816 Schedule paragraph 17]({TNA}/uksi/2010/816/schedule/paragraph/17/made)
  supplies a 6 April bound for the remainder.
* [SI 2010/186 art.2]({TNA}/uksi/2010/186/article/2/made) names the amendment order itself.
  Its footnote and the changes record refer to SI 2010/145. The reviewed starts exclude
  paragraph 27(a) under either reading and leave Schedule 23 open. [SI 2011/722]({TNA}/uksi/2011/722/made)
  amends the saving in article 7(2) of SI 2010/816. This review uses the distinct
  appointments in articles 2 and 5, preserving the saving question.
* [SI 2012/2374 art.3]({TNA}/uksi/2012/2374/article/3/made) covers the remainder of
  sections 106–108. Earlier unqualified subsection dates under SI 2009/3253 remain
  separate. Local justice areas and England and Wales appointments cannot by
  themselves supply unrestricted dates.
* The [July 2013 order]({TNA}/uksi/2013/1869/article/2/made) specifies parts of sections
  32 and 41. Those sections stay open. The reader also withholds mixed or changed
  provisions including sections 24, 36 and 42, and Schedule 1 paragraph 1.
  The evidence covers selected appointments only. Remaining orders, territorial
  issues, application, later amendments and current legal force need separate review.

## Replay

The [reader](../../../../audit/coroners_appointments_2009.py) checks the original and dated Act,
the prior ledger, ten made commencement orders, two amendments and the associated changes
feeds. The [receipt](coverage.json) stores the text and hashes. The
[Lean model](../../../../{MODEL}) supplies independent grouped routes.
[Kernel checks](Checked.lean) compare each initially open group with the reader's
classification. XML interpretation remains an external premise.

Offline replay uses `python -m audit.coroners_appointments_2009 --expect {OUTPUT}`.
"""


def run(output=OUTPUT, expected=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            result = verify(OfficialSources(CACHE / "official", offline=True), emit)
        path = work / "Checked.lean"
        path.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Legislation.CoronersAppointments2009"], check=True)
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

