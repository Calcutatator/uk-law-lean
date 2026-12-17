"""Initial timing of the 2009 Assembly Acts, their appointments and two cross-referenced repeal clauses."""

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
from .editions_2009 import AS_OF, ROOT, ROSTER, WORK, read
from .effects_2009 import OUTPUT as EFFECTS
from .local_act_prints import download_pdf
from .loss_relief_numbering_2010 import named
from .ni_timing_2010 import interpretation
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .provision_versions import index_variants, read_in
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, TNA, OfficialSources

OUTPUT = ROOT / "ni-timing"
PRINTS = WORK / "2009/building-regulations"
MODEL = Path("UKLaw/Legislation/NorthernIrelandTiming2009.lean")
BUILDING = "nia/2009/4"
PRINCIPAL = "nisi/1979/1709"
INPUTS = (ROSTER, EFFECTS / "coverage.json", EFFECTS / "changes.jsonl.gz", ROOT / "editions/dated-sources.json",
          MODEL, *map(Path, ("audit/ni_timing_2009.py", "audit/ni_timing_2010.py", "audit/primary_cohort.py",
              "audit/primary_commencement.py", "audit/primary_cohort_sources.py", "audit/provision_assessment.py",
              "audit/remote_gambling_2014.py", "audit/local_act_prints.py", "audit/collect_effects.py",
              "audit/sources.py", "UKLaw/Interpretation/NorthernIrelandPeriods.lean",
              "UKLaw/Interpretation/PrimaryCommencement.lean", "UKLaw/Interpretation/ProvisionLifecycle.lean")))
PRINT = {
    "nia_20090001_en.pdf": (1, "b475dd02c8b03dbaab8bebab9667eded846964f77cb0d76e56cf1ca0060eb03f"),
    "nia_20090004_en.pdf": (4, "1c8bc5fcd67b064d4b3a4646f6ef774047783b02369e58bc8913fcf76be63258"),
    "niaen_20090004_en.pdf": (4, "5e92f5eaa0334a12158502dd2651b68cc72a3fcf59c8a1e0e05bafc543613621"),
}
ORDERS = {
    "nisr/2009/114": (1, "section 34(3)", ("not already in operation", "1st April 2009")),
    "nisr/2009/172": (3, "section 7(1)", ("1st June 2009", "Parts 1 and 2 of Schedule 1", "except to the extent")),
    "nisr/2015/230": (3, "section 7(1)", ("1st May 2015", "section 6 and Schedule 3", "to the extent")),
    "nisr/2009/272": (4, "section 15(4)", ("31st August 2009", "Section 4(c)", "Section 10")),
    "nisr/2012/186": (4, "section 15(4)", ("15th May 2012", "section 4(b)", "31st October 2012", "section 14")),
    "nisr/2012/187": (0, "Article 1(2)", ("Article 8", "Article 12", "15th May 2012", "Article 22", "31st October 2012")),
    "nisr/2009/356": (6, "section 20(2)", ("not already in operation", "9th November 2009")),
    "nisr/2009/375": (8, "section 19(1)", ("23rd November 2009", "14th December 2009", "section 8(1) and (2)")),
    "nisr/2011/16": (8, "section 19(1)", ("10th February 2011", "1st October 2011", "Paragraphs 8 and 10")),
    "nisr/2014/306": (8, "section 19(1)", ("1st April 2015", "Section 8(3)", "Paragraphs 1, 4 and 6")),
}
CHAPTERS = {1: 35, 2: 6, 3: 8, 4: 16, 5: 7, 6: 21, 7: 7, 8: 20, 9: 7}
HEADS = {1: 34, 2: 6, 3: 7, 4: 15, 6: 20, 8: 19}
MAY, OCT = "2012-05-15", "2012-10-31"
FIVE = "2015-05-01"
D = "wholeStarted"
B = "fullyStartedBy"
U = "noWholeAuthorityLocated"


def body(*numbers):
    return [f"section/{n}" for n in numbers]


def split(chapter, path):
    parts = path.split("/")
    if parts[0] == "schedule":
        if len(parts) == 1:
            require(chapter in (4, 9), "Unexpected unnamed Schedule")
            return ("schedule", 0, 0)
        return ("schedule", int(parts[1]), int(parts[3]) if chapter == 8 and len(parts) >= 4 else 0)
    require(parts[0] == "section" and int(parts[1]) in range(1, CHAPTERS[chapter] + 1), f"Check subject {path}")
    sec = int(parts[1])
    split_sections = {1: {24, 26}, 4: {4}, 6: {9, 11}, 8: {6, 8}}
    return ("body", sec, parts[2] if sec in split_sections.get(chapter, ()) and len(parts) >= 3 else "")


def policy(chapter, day):
    """Affirmative statutory scopes. A parent never inherits a child's date by prefix."""
    exact = (D, day, "apni/1954/33/section/14/1")
    routes = {}

    def add(keys, result, when, ref):
        for key in keys:
            require(key not in routes, f"Contradictory assignment {key}")
            routes[key] = result, when, ref

    if chapter == 1:
        add([*body(23, 28, 29, 30, 31, 34, 35), "schedule/5", *body("24/4", "24/5", "24/6", "24/7",
            "26/3", "26/4", "26/5", "26/6")], D, day, "section/34/1")
        return routes, (B, "2009-04-01", "nisr/2009/114/article/2")
    if chapter == 2:
        return routes, (D, "2009-02-05", "section/6/2")
    if chapter == 3:
        add([*body(1, 3, 5), "schedule/1"], D, "2009-06-01", "nisr/2009/172/article/2")
        add([*body(2, 4), "schedule/2"], D, FIVE, "nisr/2015/230/article/2")
        add(["section/6", "schedule/3"], B, FIVE, "nisr/2009/172/article/2/e + nisr/2015/230/article/2/d")
        return routes, exact
    if chapter == 4:
        add(body(12, 15, 16), *exact)
        add(body(1, 2, 3, "4/c", 10), D, "2009-08-31", "nisr/2009/272/article/2")
        add(body("4/b", 5, 8, 13), D, MAY, "nisr/2012/186/article/2")
        add(body("4/a", 14), D, OCT, "nisr/2012/186/article/3")
        add(body(4), B, OCT, "nisr/2009/272/article/2 + nisr/2012/186/articles/2-3")
        for sec, para, ref, when in ((6, 1, "2/a", MAY), (7, 2, "2/b", MAY), (11, 3, "3", OCT)):
            add(body(sec), D, when, f"section/15/{para} + nisr/2012/187/article/{ref}")
        return routes, (U, "", "Check the unappointed register or split repeals")
    if chapter == 6:
        add(body(8, "9/1", "11/5", 13, 16, 17, 18, 20, 21), D, "2009-08-03", "section/20/1")
        return routes, (B, "2009-11-09", "nisr/2009/356/article/2")
    if chapter == 8:
        add(body("6/5", "6/6", 12, 13, 16, 19, 20), *exact)
        add([*body(5), "schedule/1/paragraph/2"], D, "2009-11-23", "nisr/2009/375/schedule/1")
        add(body(1, 2, 3, 4, "8/1", "8/2", 9, 10, 11, 15), D, "2009-12-14", "nisr/2009/375/schedule/2")
        add([*body("6/1", "6/2", "6/3", 7), "schedule/1/paragraph/5", "schedule/1/paragraph/7"],
            D, "2011-02-10", "nisr/2011/16/schedule/1")
        add([*body("6/4", 14), "schedule/1/paragraph/8", "schedule/1/paragraph/10"],
            D, "2011-10-01", "nisr/2011/16/schedule/2")
        add([*body("8/3"), *(f"schedule/1/paragraph/{n}" for n in (1, 4, 6))],
            D, "2015-04-01", "nisr/2014/306/schedule")
        add(body(6), B, "2011-10-01", "section/19/2 + nisr/2011/16/schedules/1-2")
        add(body(8), B, "2015-04-01", "nisr/2009/375/schedule/2 + nisr/2014/306/schedule")
        return routes, (U, "", "Check purpose-limited s.17 and entries in both schedules")
    require(chapter in (5, 7, 9), "Unreviewed default")
    return routes, exact


def review_path(chapter, path, routes, fallback):
    subject = split(chapter, path)
    matching = [p for p in routes if path == p or (routes[p][0] != B and path.startswith(p + "/"))]
    require(len(matching) <= 1, f"Two timing scopes at {path}")
    route = routes[matching[0]] if matching else fallback
    return subject, route


def check_orders(sources):
    results = {}
    for key, (chapter, power, phrases) in ORDERS.items():
        doc = sources.document(key, "made")
        preamble = text(next(doc.root.iter(LEG + "SecondaryPreamble")))
        terms = " ".join(text(e) for tag in ("Body", "Schedules") for e in doc.root.iter(LEG + tag))
        feed = feed_for(sources, key)
        require(power in preamble and all(p in terms for p in phrases) and not changes(sources, feed, key),
                f"Check order wording, authority or changes at {key}")
        results[key] = {"url": doc.url, "sha256": doc.digest, "chapter": chapter, "preamble": preamble,
                        "operative_text": terms, "changes": feed}
    return results


def prints(sources):
    out = {}
    for name, (chapter, sha) in PRINT.items():
        file = PRINTS / name
        url = f"{TNA}/nia/2009/{chapter}/pdfs/{name}"
        if not sources.offline:
            download_pdf(url, file, sources)
        require(digest(file) == sha, "Different official print")
        pages = subprocess.check_output(["pdftotext", "-layout", str(file), "-"], encoding="utf-8").split("\f")
        flattened = [" ".join(p.split()) for p in pages]
        if chapter == 1:
            pdf, printed = 22, 20
            require("(d) section 28 to 31;" in flattened[21], "Review the printed range")
        elif name.startswith("niaen"):
            pdf, printed = 3, 3
            require("Schedule Repeals: The Schedule sets out the provisions of the 1979 Order" in flattened[2],
                    "Check explanatory notes")
        else:
            pdf, printed = 8, 7
            require(flattened[7].count("in the Schedule to this Order") == 2
                    and "In Article 8, paragraphs (8), (9) and (13)." in flattened[8]
                    and "In Article 22, paragraph (3)." in flattened[8], "Check both print references and table")
        out[name] = {"url": url, "sha256": sha, "pdf_page": pdf, "printed_page": printed}
    return out


def building_review(sources, original, dated, records):
    earlier, now = (sources.document(PRINCIPAL, d) for d in ("2009-03-02", str(AS_OF)))
    feed = feed_for(sources, PRINCIPAL)
    effects = changes(sources, feed, PRINCIPAL)
    started = {r["affected_label"]: r for r in effects if r["type"] == "coming into force"}
    require(len(effects) == 51 and set(started) == {"art. 8", "art. 12", "art. 22"}, "Recheck appointments")
    for number, day in ((8, MAY), (12, MAY), (22, OCT)):
        r = started[f"art. {number}"]
        require(r["affecting_act"] == "nisr/2012/187"
                and [(a["day"], a["qualification"]) for a in r["stages"]] == [(day, "whole")], "Wrong principal clock")
    for doc in (earlier, now):
        titles = [text(e) for e in doc.root.iter(LEG + "Schedule") if e.get("id")]
        require(len(titles) == 3 and not any("In Article 8, paragraphs (8)" in t or "In Article 22, paragraph (3)" in t
                                             for t in titles), "Check the principal Order's schedules")
    clauses = {}
    for doc in (original, dated):
        require("the principal Order" in text(named(doc.root, "section-12"))
                and "Building Regulations (Northern Ireland) Order 1979" in text(named(doc.root, "section-12"))
                and "statutory provisions mentioned in the Schedule" in text(named(doc.root, "section-14"))
                and "Act (Northern Ireland) 2009" in text(named(doc.root, "section-16")), "Review identity and repeal")
        table = text(named(doc.root, "schedule"))
        require("In Article 8, paragraphs (8), (9) and (13)." in table and "In Article 22, paragraph (3)." in table,
                "Check the table in the Act")
        clauses[doc.url] = {}
        for n, article in ((1, 8), (3, 22)):
            t = text(named(doc.root, f"section-15-{n}"))
            require(t.count("the Schedule to this Order") == 1 and t.count(f"Article {article}") == 2,
                    "Check the two occurrences")
            clauses[doc.url][str(n)] = t
    own = [r for r in records if r["affecting_act"] == BUILDING]
    require(sorted((r["affected_label"], stage["day"]) for r in own for stage in r["stages"]) ==
            sorted([("s. 6", MAY), ("s. 7", MAY), ("s. 11", OCT), ("Sch.", MAY), ("Sch.", OCT)]),
            "Review the linked clocks and schedule entries")
    return {"clauses": clauses, "linked_act_effects": own, "principal_feed": feed,
            "principal_appointments": started, "schedule_start": None,
            "reason": "Two references to this Order inside an Act. Do not silently substitute the Act."}


def scope_checks(chapter, original, dated):
    _, clauses, headings = authority_passages(original, f"nia/2009/{chapter}")
    expected = {f"section/{HEADS[chapter]}"} if chapter in HEADS else set()
    require(set(headings) == expected, "Review original timing sections")
    terms = " ".join(clauses.values())
    controls = {
        1: ("on Royal Assent", "section 28 to 31", "insofar as they confer power", "by order appoint"),
        2: ("on the day after that on which it receives Royal Assent",),
        3: ("preceding provisions", "and the Schedules", "transitional or saving provisions"),
        4: ("Article 8", "Article 12", "Article 22", "apart from this section and sections 12 and 16"),
        6: ("one month after the day", "section 9(1)", "section 11(5)", "by order appoint"),
        8: ("section 6(5) and (6)", "so far as it relates to paragraphs 3 and 9", "by order appoint"),
    }
    require(all(t in terms for t in controls.get(chapter, ())), "Unexpected original timing terms")
    if chapter not in HEADS:
        require(not clauses and not re.search(r"into (operation|force)", text(next(original.root.iter(LEG + "Body"))),
                                              re.IGNORECASE), "Another commencement appears in the original")
    elif chapter == 3:
        require([e.get("id") for e in named(original.root, "schedule-1").iter(LEG + "Part")] ==
                ["schedule-1-part-1", "schedule-1-part-2"], "Check full scope of the 2009 order")
    elif chapter == 6:
        require(any("s. 9(1) in operation at 3.8.2009" in text(e) for e in dated.root.iter(LEG + "Commentary")),
                "Review the one-month date")
    elif chapter == 8:
        require("section 17 so far" in terms and "section 20" in terms,
                "Check the s.17 purpose limitation")
    return clauses


def proof(result):
    lines = ["import UKLaw.Legislation.NorthernIrelandTiming2009", "",
             "open Std.Time UKLaw.Legislation.NorthernIrelandTiming2009",
             "open UKLaw.Interpretation.ProvisionLifecycle", "",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", "",
             f"private def snapshot : PlainDate := {day_term(str(AS_OF))}", "",
             "private def check (chapter : Nat) (passed : PlainDate)",
             "    (entries : List (Subject × StartReading × Nat)) (count : Nat) : Bool :=",
             "  entries.all (fun (s, r, n) => n > 0 &&",
             "      decide (UKLaw.Legislation.NorthernIrelandTiming2009.read snapshot passed (route chapter s) = r)) &&",
             "    decide ((entries.map (fun x => x.2.2)).sum = count)", ""]
    for owner, row in result["acts"].items():
        entries = []
        for g in row["groups"]:
            tag, n, limb = g["subject"]
            out = "." + g["start"][0]
            if len(g["start"]) == 2:
                out += " " + day_term(g["start"][1])
            entries.append(f"  (.{tag} {n} {json.dumps(limb)}, {out}, {g['count']})")
        lines.extend([f"example : check {owner[-1]} {day_term(row['day'])} [",
                      ",\n".join(entries), f"] {row['addresses']} = true := by decide +kernel", ""])
    terms = " + ".join(str(a["addresses"]) for a in result["acts"].values())
    lines.append(f"example : {terms} = {sum(result['counts'].values())} := by decide +kernel")
    return "\n".join(lines) + "\n"


def check_versions(sources):
    checks = [
        (1, "2009-01-21", ("28", "29", "30", "31", "34/1/d")),
        (4, "2009-03-02", ("15/1", "15/3")),
        (4, MAY, ("6", "7")), (4, OCT, ("11", "14")),
        (4, str(AS_OF), ("15/1", "15/3")),
        (6, "2009-08-03", ("8", "9/1", "11/5", "20")),
        (8, "2009-11-03", ("6/5", "6/6", "17")),
    ]
    reviewed = {}
    for number, day, parts in checks:
        owner = f"nia/2009/{number}"
        doc = sources.document(owner, day)
        paths = {f"{owner}/section/{p}" for p in parts}
        rows = [(p, v) for p, _, _, v, _ in index_variants(doc.root, owner, "")[0] if p in paths]
        require(len(rows) == len(paths) and {p for p, _ in rows} == paths
                and all(v.scope.extent == ("northernIreland",) and read_in(v, day, "northernIreland") == "displayedWording"
                        and (day == str(AS_OF) or v.scope.start == day) for _, v in rows),
                f"Check editions and extent at {doc.url}")
        if number == 4 and "15/1" in parts:
            require(all("in the Schedule to this Order" in text(named(doc.root, "section-15-" + n))
                        for n in ("1", "3")), "Updated section 15 text")
        reviewed[doc.url] = {p: v.scope.start for p, v in rows}
    return reviewed


def verify(sources, emit=None):
    roster = read(ROSTER)["acts"]
    dated = read(ROOT / "editions/dated-sources.json")["by_act"]
    controls = read(EFFECTS / "coverage.json")
    require(digest(EFFECTS / "changes.jsonl.gz") == controls["outputs"]["changes.jsonl.gz"],
            "Different published changes")
    acts, totals, outstanding = {}, Counter(), []
    notes = prints(sources)
    versions = check_versions(sources)
    orders = check_orders(sources)
    with gzip.open(EFFECTS / "changes.jsonl.gz") as stream:
        events = [entry["record"] for entry in map(json.loads, stream)
                  if entry["record"]["affected_act"].startswith("nia/2009/") and entry["record"]["type"] == "coming into force"]
    for chapter, maximum in CHAPTERS.items():
        owner = f"nia/2009/{chapter}"
        original, revised = (sources.document(owner, version) for version in ("enacted", str(AS_OF)))
        data = roster[owner]
        day = data["day"]
        require(original.digest == data["original"]["sha256"] and revised.digest == dated[owner]["sha256"]
                and read_assent(original) == {"day": day, "printed_dates": (day,)}, "Check the original and assent")
        default = interpretation(sources, day)
        clauses = scope_checks(chapter, original, revised)
        relevant = [r for r in events if r["affected_act"] == owner]
        order_keys = sorted(k for k, row in orders.items() if row["chapter"] == chapter)
        require(set(order_keys) == {r["affecting_act"] for r in relevant if r["affecting_act"] != owner},
                "Check the complete set of instruments")
        if chapter == 4:
            building = building_review(sources, original, revised, relevant)
        routes, fallback = policy(chapter, day)
        index = publication(original, owner, False)
        require({owner + "/" + key for key in routes} <= set(index) and len(index) == data["address_count"],
                "Unexpected original address scope")
        require({int(p.split("/")[-1]) for p in index if p.startswith(owner + "/section/") and p.count("/") == 4}
                == set(range(1, maximum + 1)), "Unexpected section numbers")
        groups, counts = Counter(), Counter()
        for path, entries in sorted(index.items()):
            sub, (outcome, when, ref) = review_path(chapter, path.removeprefix(owner + "/"), routes, fallback)
            ids = [e["uri"] for e in entries]
            require(len(ids) == 1 or (path == "nia/2009/1/schedule/6/paragraph/3/9" and len(set(ids)) == 2),
                    "Unexpected label ambiguity")
            start = [outcome, when] if when else [outcome]
            if outcome == U:
                outstanding.append(path)
            if emit:
                emit({"act": owner, "path": path, "source_ids": ids, "subject": sub, "start": start, "basis": ref})
            groups[sub, tuple(start)] += 1
            counts[outcome] += 1
        totals.update(counts)
        acts[owner] = {"day": day, "maker": "northernIrelandAct", "event": "royalAssent", "title": data["title"],
                       "original": data["original"], "dated": dated[owner]["url"], "interpretation": default,
                       "clauses": clauses, "instruments": order_keys, "commencement_effects": len(relevant),
                       "counts": dict(counts), "addresses": counts.total(),
                       "groups": [{"subject": list(sub), "start": list(start), "count": n}
                                  for (sub, start), n in sorted(groups.items())]}
    require(set(acts) == {k for k in roster if k.startswith("nia/")}, "Incomplete Assembly coverage")
    return {"as_of": str(AS_OF), "in_force_denominator": None, "acts": acts, "counts": dict(totals),
            "unresolved": outstanding, "orders": orders, "building": building, "prints": notes, "historical_controls": versions,
            "sources": dict(sorted(sources.used.items())), "inputs": {str(p): digest(p) for p in INPUTS}}


def report(result):
    counts = result["counts"]
    lines = []
    for owner, row in result["acts"].items():
        values = " | ".join(str(row["counts"].get(kind, 0)) for kind in (D, B, U))
        lines.append(f"| [{row['title']}]({TNA}/{owner}/enacted) | {values} |")
    table = "\n".join(lines)
    return f"""# Commencement of the nine Northern Ireland Acts of 2009

The [reader](../../../../audit/ni_timing_2009.py) and [Lean model](../../../../{MODEL})
check **{counts[D]:,} exact dates and {counts[B]:,} upper bounds** across {sum(counts.values()):,}
original addresses. {counts[U]} remain open. The [ledger](timing.jsonl.gz) retains both identifiers
for the repeated label at Health and Social Care (Reform) Act Schedule 6 paragraph 3(9).
Each normalized address counts once. These are historical dates before any territorial assessment.
They add no rows to the 2010–2025 series.

| As enacted | Exact day | Started by | Open |
| --- | ---: | ---: | ---: |
{table}

## A wrong reference in the Building Regulations (Amendment) Act

[Section 15(1) and (3)]({TNA}/nia/2009/4/section/15/{AS_OF}) each say “the Schedule to this Order”.
They occur in an Act. Its [section 14]({TNA}/nia/2009/4/section/14/enacted) gives effect to its
[own repeal table]({TNA}/nia/2009/4/schedule/enacted), which names exactly the Article 8 and 22 entries.
The [official print]({TNA}/nia/2009/4/pdfs/nia_20090004_en.pdf#page=8) shows the two references on
printed page 7, PDF page 8, and the table on the next page. The [notes]({TNA}/nia/2009/4/pdfs/niaen_20090004_en.pdf#page=3)
identify that table. The [principal Order at assent]({TNA}/{PRINCIPAL}/2009-03-02) has three schedules.
None contains those entries. Both references persist in the dated Act. They share a drafting issue.
The two commencement clauses themselves started on 2 March 2009 under the default in
[section 14(1) of the 1954 Act]({TNA}/apni/1954/33/section/14/2009-03-02).
Their [assent-day XML]({TNA}/nia/2009/4/section/15/2009-03-02) and the December 2026 edition
show the same references and Northern Ireland extent. A later edition date is not a new commencement.

The unambiguous linked sections 6, 7 and 11 depend on articles 8, 12 and 22 of the 1979 Order.
[S.R. 2012/187]({TNA}/nisr/2012/187/made) started the first two articles on 15 May 2012 and the last
on 31 October 2012. [S.R. 2012/186]({TNA}/nisr/2012/186/made) separately appointed section 14 for
31 October 2012. Lean returns the corresponding repeal dates only if the reader expressly identifies
the Schedule as that of the Act. We leave the table's overall start and section 9 open. The model
does not determine the effect of any inconsistent timing or saving in a particular case.

## Other limits

* The [1954 Act]({TNA}/apni/1954/33/2009-07-02) supplies the default day and calendar rules.
  [Presumption of Death Act s.20]({TNA}/nia/2009/6/section/20/enacted) uses a month after the assent day.
  We exclude 2 July, end the month on 2 August and use 3 August 2009, also recorded in the dated annotations.
  [S.R. 2009/356]({TNA}/nisr/2009/356/made) establishes a later bound for the rest.
* [Health and Social Care (Reform) Act s.34(1)(d)]({TNA}/nia/2009/1/section/34/{AS_OF})
  uses the singular “section 28 to 31” in both XML editions and [print]({TNA}/nia/2009/1/pdfs/nia_20090001_en.pdf#page=22)
  (printed page 20, PDF page 22). We read it as the inclusive range. Subsection (2) starts powers
  only for specified purposes. [S.R. 2009/114]({TNA}/nisr/2009/114/made) supplies a later bound.
* The two Public Authorities orders divide the repeals by subject. The Rates orders divide
  sections and entries across several dates. Section 17's exception for amendments relating to
  two paragraphs needs a separate scope decision for the paragraphs themselves. The [receipt](coverage.json)
  names all reserved addresses and records the ten instruments, their operative terms and change searches.

The [generated proof](Checked.lean) checks the initial reading of every distinct subject group and its
address count. Python matches source text, identifiers and authorities. The [2009 effects](../effects/REPORT.md)
supply an independent check on the instrument list. Later amendments, personal rights and an in-force count
are outside this timing assessment.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.ni_timing_2009 --expect {OUTPUT} --output .audit-cache/ni-timing-2009-replay
~~~
"""


def run(output=OUTPUT, expected=None, online=False):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        with json_lines(work / "timing.jsonl.gz") as emit:
            result = verify(OfficialSources(CACHE / "official", offline=not online, timeout=80), emit)
        path = work / "Checked.lean"
        path.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        (work / "REPORT.md").write_text(report(result), encoding="utf-8")
        result["outputs"] = {p.name: digest(p) for p in sorted(work.iterdir())}
        json_file(work / "coverage.json", result)
        if expected:
            for p in work.iterdir():
                require(digest(expected / p.name) == digest(p), f"Different {p.name}")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            for p in work.iterdir():
                p.replace(output / p.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--collect", action="store_true")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    if args.collect and args.expect:
        parser.error("Replay only reads cached sources")
    print(run(args.output, args.expect, args.collect)["counts"])
