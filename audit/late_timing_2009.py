"""Initial timing in 2009 cc.20–27, with the three construction contract routes."""

import argparse
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, ROOT, ROSTER, read
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import read_assent
from .provision_assessment import json_lines, publication
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources

OUTPUT = ROOT / "late-timing"
DATED = ROOT / "editions/dated-sources.json"
MODEL = Path("UKLaw/Legislation/LateTiming2009.lean")
INPUTS = (ROSTER, DATED, MODEL, *map(Path, ("audit/late_timing_2009.py", "audit/primary_cohort.py",
    "audit/primary_commencement.py", "audit/primary_cohort_sources.py", "audit/provision_assessment.py",
    "audit/provision_versions.py", "audit/sources.py", "UKLaw/Interpretation/PrimaryCommencement.lean",
    "UKLaw/Interpretation/ProvisionLifecycle.lean")))
HEADS = {20: (148, 149), 21: (40,), 22: (269,), 23: (324,), 24: (61,), 25: (182,), 26: (116,), 27: ()}
SIZES = {20: (150, 7), 21: (41, 6), 22: (270, 16), 23: (325, 22), 24: (62, 7), 25: (183, 23), 26: (117, 8), 27: (5, 0)}
PARTS = {
    20: {"part-1-chapter-4": (25, 26), "part-1-chapter-5": (27, 29), "part-1-chapter-6": (30, 30),
         "part-7": (121, 137), "part-8": (138, 145), "part-9": (146, 150)},
    22: {"part-13": (262, 270)}, 23: {"part-3": (44, 64), "part-9": (296, 310), "part-11": (316, 325)},
    24: {"part-2": (38, 50)}, 25: {"part-3-chapter-2": (86, 97)},
}
PARAGRAPHS = {25: {"schedule-21-part-4": (65, 68), "schedule-22-part-1": (1, 6)},
              26: {"schedule-7-part-13": (122, 134)}}
CONTROL = {
    20: ("Chapters 5 and 6", "sections 32 and 33", "sections 62, 64 and 68 and Schedule 3",
         "Part 7 (multi-area agreements)", "construction operations in Wales", "entered into before"),
    21: ("paragraph 9(2) and (4) of Schedule 4", "for the purposes of making regulations", "9(3) of Schedule 4"),
    22: ("except section 266", "sections 198 to 201", "school leaving date for 2013"),
    23: ("paragraphs 4(1) to (4), 5 and 6 of Schedule 5", "other than section 321 and Schedule 22",
         "So far as not already brought into force", "sections 190 to 193", "Part 9 (coastal access)"),
    24: ("sections 27 and 28", "Schedule 3", "section 34", "Part 2", "section 58(2) and (3)"),
    25: ("paragraphs 62(3) and 94 to 98", "Part 4 of Schedule 21", "on 1 January 2010", "Chapter 2 of Part 3"),
    26: ("Part 12 of Schedule 8", "sections 112(3) to (9)", "Part 13 of Schedule 7"),
}
SPLIT = {21: {9}, 24: {58}, 25: {177}, 26: {112}}
DATES = {"passage": "2009-11-12", "defaultDay": "2009-12-16", "january": "2010-01-01",
         "twoMonths": "2010-01-12", "byTwoMonths": "2010-01-12", "byNovember": "2011-11-01"}
OUTCOMES = {"exact": "wholeStarted", "by": "fullyStartedBy", "open": "noWholeAuthorityLocated"}
ORDERS = {
    "uksi/2011/1569": ("2011-06-23", "not in relation to construction contracts", "the day after this Order is made",
                       "enabling the Secretary of State to make orders"),
    "uksi/2011/1582": ("2011-06-27", "not in relation to construction contracts", "not already in force",
                       "sections 139 to 145", "1st October 2011"),
    "wsi/2011/1514": ("2011-06-17", "construction operations in Wales", "the day after this Order is made",
                      "enabling the Welsh Ministers to make orders"),
    "wsi/2011/1597": ("2011-06-28", "construction operations in Wales", "139 to 145", "1 October 2011", "all remaining purposes"),
    "ssi/2011/269": ("2011-06-15", "section138", "24thJune 2011"),
    "ssi/2011/291": ("2011-06-29", "Sections 139 to 145", "1stNovember 2011"),
    "ssi/2011/337": ("2011-09-15", "Part 5 of Schedule 7", "1st November 2011"),
}


def element(doc, label):
    result, = [e for e in doc.root.iter() if e.get("id") == label]
    return result


def subject(ch, path):
    parts = path.split("/")
    n = int(parts[1])
    if parts[0] == "section":
        return ("body", n, int(parts[2]) if n in SPLIT.get(ch, ()) and len(parts) >= 3 else 0)
    require(parts[0] == "schedule" and (len(parts) == 2 or parts[2] == "paragraph"), "Unknown path")
    p = int(parts[3]) if len(parts) > 3 else 0
    detailed = (ch, n) in {(21, 4), (23, 5), (25, 21), (25, 22), (26, 7)}
    split = (ch, n, p) in {(21, 4, i) for i in [4, 6, 7, 9]} | {(23, 5, 4), (25, 21, 62)}
    return ("schedule", n, p if detailed else 0, int(parts[4]) if split and len(parts) > 4 else 0)


def rules(ch):
    """Reviewed roots. More specific routes displace a containing root."""
    routes = {}

    def add(clock, clause, sections=(), paths=()):
        for p in [*(f"section/{n}" for n in sections), *paths]:
            require(p not in routes, f"Overlapping instruction for {p}")
            routes[p] = clock, clause

    def schedule(n, *subs):
        return [f"schedule/{n}/paragraph/{sub}" for sub in subs]

    if ch == 20:
        add("passage", "148(1)(c)", [25, 26])
        add("passage", "148(3)(a)", [62, 64, 68], ["schedule/3"])
        add("passage", "148(9)", range(146, 151))
        add("twoMonths", "148(1)(d)", range(27, 31))
        add("twoMonths", "148(2)(a)(ii)", [32, 33])
        add("twoMonths", "148(7)", range(121, 138))
        add("byNovember", "148(8), 149(1)–(2) and the six Part 8 orders for sections 138–145", range(138, 146))
    elif ch == 21:
        add("passage", "40(5)(a)", paths=schedule(4, "9/2", "9/4"))
        add("passage", "40(5)(c)", [37, 39, 40, 41])
        add("limited", "40(6)", [8, 10, 20, 21, 22, 23], ["section/9/5", *schedule(4, 11, 12)])
        add("twoMonths", "40(7)(a)–(b)", [34], schedule(4, 1, "4/3", "4/4", "4/6", 5, "6/3", "7/2", "9/3"))
        add("limited", "40(7)(c)", paths=schedule(4, 13))
    elif ch == 22:
        add("passage", "269(1)", [262, 263, 264, 265, 267, 268, 269, 270])
        add("twoMonths", "269(2)", [58, 198, 199, 200, 201])
    elif ch == 23:
        add("passage", "324(1)(a)(i)", paths=schedule(5, "4/1", "4/2", "4/3", "4/4", 5, 6))
        add("passage", "324(1)(b)", [316, 317, 318, 319, 320, 322, 323, 324, 325])
        add("byTwoMonths", "324(1)–(2)(a)", range(44, 65), ["schedule/5", "schedule/6"])
        add("byTwoMonths", "324(1)–(2)(c)", range(190, 194))
        add("byTwoMonths", "324(1)–(2)(d)", range(296, 311), ["schedule/19", "schedule/20"])
    elif ch == 24:
        add("passage", "61(1)", [1, 2, 8, 11, 23, 27, 28, 37, 57, 59, 60, 61, 62], ["schedule/3"])
        add("twoMonths", "61(2)", [15, 34, *range(38, 51)], ["section/58/2", "section/58/3"])
    elif ch == 25:
        add("passage", "182(1)", [47, 48, 116, 143, 151, 152, 154, 176, 179, 181, 182, 183],
            [*(f"section/177/{n}" for n in range(3, 11)), "schedule/18", *schedule(21, "62/3", *range(94, 99)),
             *schedule(22, *range(1, 7), 26, 47)])
        add("twoMonths", "182(2)", [73, 138], [*schedule(21, *range(65, 69)), *schedule(22, 37)])
        add("january", "182(3)", range(86, 98), [*schedule(21, 69, 70, 71), *schedule(22, *range(16, 23))])
    elif ch == 26:
        add("passage", "116(5)", [81, 100, 111, 113, 114, 115, 116, 117], [f"section/112/{i}" for i in range(3, 10)])
        add("twoMonths", "116(6)(a)", paths=schedule(7, *range(122, 135)))
    elif ch == 27:
        add("defaultDay", "Interpretation Act 1978 s.4(b)", range(1, 6))
    else:
        raise ValueError(f"Unreviewed chapter {ch}")
    return routes


def classify(ch, path, routes):
    parts = path.split("/")
    clock, basis = next((routes[r] for i in range(len(parts), 0, -1) if (r := "/".join(parts[:i])) in routes),
                        ("pending", f"{HEADS[ch][0]} (whole start reserved)" if HEADS[ch] else ""))
    day = DATES.get(clock)
    kind = ("by" if clock.startswith("by") else "exact") if day else "open"
    return clock, kind, day, basis


def controls(ch, doc, dated):
    _, clauses, headings = authority_passages(doc, f"ukpga/2009/{ch}")
    require(set(headings) == {f"section/{n}" for n in HEADS[ch]}, "Timing headings changed")
    words = " ".join(clauses.values())
    if ch == 27:
        require(not clauses and "into force" not in text(next(doc.root.iter(LEG + "Body"))), "Review default")
    else:
        require(all(fragment in words for fragment in CONTROL[ch]), f"Timing changed in chapter {ch}")
    for groups, prefix in ((PARTS, "section-"), (PARAGRAPHS, "schedule-")):
        for label, (a, b) in groups.get(ch, {}).items():
            ids = [e.get("id") for e in element(doc, label).iter(LEG + "P1") if e.get("id", "").startswith(prefix)]
            stem = "section-" if groups is PARTS else label.split("-part-")[0] + "-paragraph-"
            require(ids == [stem + str(i) for i in range(a, b + 1)], f"Review {ch} {label}")
    if ch == 23:
        for n, target in [(5, "Sections 44 and 47"), (6, "Section 51"), (19, "Section 302"), (20, "Section 304")]:
            ref = element(doc, f"schedule-{n}").find(LEG + "Reference")
            require(ref is not None and text(ref) == target, f"Check schedule {n} link")
        comments = [text(e) for e in dated.root.iter(LEG + "Commentary") if e.get("Type") == "I"]
        require(all(any(c.startswith(f"Sch. {s} wholly in force at 12.1.2010") for c in comments)
                    for s in ("5 para. 4", "19", "20 para. 4")), "Check marine start notes")
    if ch == 20:
        require("Part 8 extends to England and Wales and Scotland" in text(element(doc, "section-147"))
                and "the repeals in Part 5 of Schedule 7 are part of Part 8" in text(element(doc, "section-146")),
                "Check construction extent and repeal rules")
    return clauses


def appointments(sources):
    orders = {}
    for key, (made, *terms) in ORDERS.items():
        doc = sources.document(key, "made")
        preamble = text(next(doc.root.iter(LEG + "SecondaryPreamble")))
        body = text(next(doc.root.iter(LEG + "Body")))
        history = feed_for(sources, key)
        require("section149" in preamble.replace(" ", "") and "Local Democracy, Economic Development" in preamble
                and all(term in body for term in terms)
                and [e.get("Date") for e in doc.root.iter(META + "Made")] == [made]
                and history["complete"] and history["unique_entries"] == 0, f"Review appointment {key}")
        orders[key] = {"url": doc.url, "sha256": doc.digest, "preamble": preamble, "body": body, "made": made,
                       "changes": history}
    return orders


def verify(sources, emit=None):
    roster = read(ROSTER)["acts"]
    dated = read(DATED)["by_act"]
    default = sources.document("ukpga/1978/30", "2009-12-16")
    require("at the beginning of the day on which the Act receives the Royal Assent" in
            text(element(default, "section-4")), "Default commencement changed")
    orders = appointments(sources)
    acts, totals, repeated = {}, Counter(), {}
    for ch, (body, schedules) in SIZES.items():
        k = f"ukpga/2009/{ch}"
        doc, later = (sources.document(k, v) for v in ("enacted", str(AS_OF)))
        data = roster[k]
        passed = DATES["defaultDay" if ch == 27 else "passage"]
        require(doc.digest == data["original"]["sha256"] and later.digest == dated[k]["sha256"]
                and data["day"] == passed and read_assent(doc) == {"day": passed, "printed_dates": (passed,)},
                f"Different source edition or assent at {k}")
        clauses = controls(ch, doc, later)
        routes = rules(ch)
        index = publication(doc, k, False)
        roots = {f"{k}/{unit}/{n}" for unit, size in (("section", body), ("schedule", schedules))
                 for n in range(1, size + 1)}
        require({p for p in index if p.count("/") == 4} == roots
                and {k + "/" + p for p in routes} <= set(index)
                and len(index) == data["address_count"], f"Check numbered units at {k}")
        groups, counts = Counter(), Counter()
        for full, entries in sorted(index.items()):
            path = full.removeprefix(k + "/")
            category = subject(ch, path)
            clock, kind, day, basis = classify(ch, path, routes)
            first = [OUTCOMES[kind]] + ([day] if day else [])
            ids = [e["uri"] for e in entries]
            if len(ids) > 1:
                require(day is None and len(ids) == len(set(ids)) == 2, f"Ambiguous date or labels {full}")
                repeated[full] = ids
            if emit:
                emit({"act": k, "path": full, "source_ids": ids, "subject": category, "clock": clock, "kind": kind,
                      "day": day, "start": first, "basis": basis if ch == 27 else f"{k} s.{basis}"})
            groups[category, clock, tuple(first)] += 1
            counts[kind] += 1
        require(len(groups) == len({s for s, _, _ in groups}), "One subject yielded inconsistent readings")
        acts[k] = {"day": passed, "title": data["title"], "original": data["original"], "dated": later.url,
                   "clauses": clauses, "counts": dict(counts), "addresses": counts.total(),
                   "groups": [{"subject": list(s), "clock": c, "start": list(r), "count": n}
                              for (s, c, r), n in sorted(groups.items())]}
        totals.update(counts)
    require(len(repeated) == 7, "Check duplicate addresses")
    return {"as_of": str(AS_OF), "in_force_denominator": None, "acts": acts, "counts": dict(totals), "orders": orders,
            "repeated": repeated, "sources": dict(sorted(sources.used.items())), "inputs": {str(p): digest(p) for p in INPUTS}}


def proof(result):
    lines = ["import UKLaw.Legislation.LateTiming2009", "open Std.Time UKLaw.Legislation.LateTiming2009",
             "open UKLaw.Interpretation.ProvisionLifecycle", "set_option maxHeartbeats 0", "set_option maxRecDepth 8192",
             f"private def snapshot : PlainDate := {day_term(str(AS_OF))}",
             "private def check (chapter : Nat) (passed : PlainDate)",
             "    (entries : List (Subject × Clock × StartReading × Nat)) (count : Nat) : Bool :=",
             "  entries.all (fun (s, c, r, n) => n > 0 && decide (route chapter s = c) &&",
             "      decide (UKLaw.Legislation.LateTiming2009.read snapshot passed c = r)) &&",
             "    decide ((entries.map (fun x => x.2.2.2)).sum = count)", ""]
    for owner, row in result["acts"].items():
        entries, weights = [], []
        for g in row["groups"]:
            term = "." + " ".join(map(str, g["subject"]))
            outcome = "." + g["start"][0]
            if len(g["start"]) == 2:
                outcome += " " + day_term(g["start"][1])
            entries.append(f"  ({term}, .{g['clock']}, {outcome}, {g['count']})")
            weights.append(g["count"])
        for i in range(0, len(entries), 60):
            lines.extend([f"example : check {owner[-2:]} {day_term(row['day'])} [",
                          ",\n".join(entries[i:i + 60]), f"] {sum(weights[i:i + 60])} = true := by decide +kernel", ""])
    for scope, day in (("welshOperations", "2011-06-18"), ("otherEW", "2011-06-24"), ("scotland", "2011-06-24")):
        lines.append(f"example : powerStart .{scope} = {day_term(day)} := by decide +kernel")
        for sec in range(138, 146):
            start = (day if sec == 138 else "2011-11-01") if scope == "scotland" else "2011-10-01"
            lines.append(f"example : sectionStart .{scope} {sec} = some {day_term(start)} := by decide +kernel")
    terms = " + ".join(str(a["addresses"]) for a in result["acts"].values())
    lines.append(f"example : {terms} = {sum(result['counts'].values())} := by decide +kernel")
    return "\n".join(lines) + "\n"


def report(result):
    counts = result["counts"]
    lines = []
    for owner, row in result["acts"].items():
        values = " | ".join(f"{row['counts'].get(k, 0):,}" for k in ("exact", "by", "open"))
        lines.append(f"| [{row['title']}]({TNA}/{owner}/enacted) | {values} |")
    return f"""# Eight Westminster Acts passed in November and December 2009

The [reader](../../../../audit/late_timing_2009.py) checked **{sum(counts.values()):,} original addresses**.
The [Lean model](../../../../UKLaw/Legislation/LateTiming2009.lean) supplies {counts['exact']:,} specific whole dates
and {counts['by']:,} upper bounds. {counts['open']:,} addresses still require investigation, mainly of appointments.
The [ledger](timing.jsonl.gz) preserves the two identifiers at each of seven ambiguous addresses.
All seven remain open. No territorial or current force total follows.

| Original Act | Exact date | Started by | Open |
| --- | ---: | ---: | ---: |
{chr(10).join(lines)}

## When did the construction payment amendments apply?

[Sections 147–149](https://www.legislation.gov.uk/ukpga/2009/20/section/149/enacted)
split the appointments. For an otherwise qualifying contract, the time test looks at **when it was entered into**.
The relevant work determines which England and Wales route applies. The payment due date alone cannot decide it.

| Route | Section 138 power | Section 138 generally | Sections 139–145 |
| --- | --- | --- | --- |
| [Operations in Wales](https://www.legislation.gov.uk/wsi/2011/1514/made) | 18 June 2011 | [1 October 2011](https://www.legislation.gov.uk/wsi/2011/1597/made) | 1 October 2011 |
| [Other contracts in the England and Wales extent](https://www.legislation.gov.uk/uksi/2011/1569/made) | 24 June 2011 | [1 October 2011](https://www.legislation.gov.uk/uksi/2011/1582/made) | 1 October 2011 |
| [Scotland](https://www.legislation.gov.uk/ssi/2011/269/made) | 24 June 2011 | 24 June 2011 | [1 November 2011](https://www.legislation.gov.uk/ssi/2011/291/made) |

A contract entered into on 1 October 2011 meets the section 144 date condition on both England and Wales routes.
In Scotland it fails that test until the contract date reaches 1 November. Lean proves an upper bound covering
all three routes. It leaves the construction classification, exclusions, mixed operations and actual debt to separate review.
[Section 146(3)(e)](https://www.legislation.gov.uk/ukpga/2009/20/section/146/enacted) treats Schedule 7 Part 5 as part of Part 8.
[Scotland appointed those repeals separately](https://www.legislation.gov.uk/ssi/2011/337/made).
The original Schedule as a whole remains open.

## Limits on direct commencement

* The Health Act starts some provisions for making regulations. This gives no whole date.
* The duty to bring some apprenticeship provisions into force by a deadline cannot stand in for the order.
* [Marine and Coastal Access Act s.324](https://www.legislation.gov.uk/ukpga/2009/23/section/324/enacted)
  starts certain powers at passage. For provisions in Part 3, sections 190–193 and Part 9, 12 January 2010
  is a conservative outer date where the earlier power might apply. The linked Schedules 5, 6, 19 and 20
  are attributed to the respective Parts by their introductory sections. Part 5 has Welsh exceptions.
* The Coroners and Justice Act separates passage, 1 January 2010 and 12 January 2010.
  Mixed introducing sections and unallocated repeal tables remain open.
* [Interpretation Act 1978 s.4(b)](https://www.legislation.gov.uk/ukpga/1978/30/section/4/2009-12-16)
  supplies the default day for the Consolidated Fund Act. Commencement and financial application are separate.

[Checked groups](Checked.lean) · [Sources, counts and file hashes](coverage.json)

The reader groups identical legal subjects, checks every source address against the original roster and
compares its dates with the Lean evaluation for each group. Source extraction and selection of the clauses
remain review steps. Replay uses the official cache and a built Lean library.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.late_timing_2009 --expect results/2026-12-11/primary-2009/late-timing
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
