"""Reproduce the original commencement partitions of thirteen non-Budget NI Acts from 2010."""

import argparse
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .local_act_prints import download_pdf
from .primary_cohort import authority_passages
from .primary_cohort_events import checked, reference
from .primary_commencement import (
    AS_OF,
    Rule,
    expected_day,
    lean_outcome,
    lean_timing,
    read_assent,
)
from .provision_assessment import pinned, publication
from .provision_commencement import day_term
from .recovered_appointments import provisions, require, text
from .sources import CACHE, LEG, META, TNA, OfficialSources, xml_url

ROOT = Path("results/2026-12-11/primary-2010")
OUTPUT = ROOT / "ni-timing"
ORIGINALS = ROOT / "originals/sources.json"
CAPTURE = "2283a9b820c253a86af36578414482ac4ab7941fc5853711ee82e32497b2d4a2"
MODEL = Path("UKLaw/Legislation/NorthernIrelandTiming2010.lean")
INTERPRETATION = "apni/1954/33"
ACTS = [f"nia/2010/{n}" for n in range(1, 17) if n not in (6, 8, 11)]
SIZES = dict(zip(ACTS, zip((23, 61, 3, 6, 2, 27, 20, 40, 9, 37, 10, 9, 9),
                           (3, 4, 1, 3, 0, 0, 0, 2, 2, 4, 3, 1, 1), strict=True), strict=True))
FILES = (ORIGINALS, MODEL, *map(Path, (
    "audit/ni_timing_2010.py", "audit/primary_cohort.py", "audit/primary_cohort_events.py",
    "audit/primary_commencement.py", "audit/provision_commencement.py", "audit/provision_assessment.py",
    "audit/commencement_catalogue.py", "audit/recovered_appointments.py", "audit/sources.py",
    "audit/bulk_inputs.py", "audit/bulk.py", "audit/provision_versions.py", "audit/local_act_prints.py",
    "UKLaw/Interpretation/NorthernIrelandPeriods.lean", "UKLaw/Interpretation/PrimaryCommencement.lean",
    "UKLaw/Interpretation/Periods.lean", "UKLaw/Interpretation/Commencement.lean", "UKLaw/Core.lean",
)))
DEFAULT, ON, NEXT, TWO, ORDER, MIX = "statutoryDefault", "assent", "nextDay", "twoMonths", "byOrder", "mixed"
RULES = {DEFAULT: Rule("commencement", "statutoryDefault"), ON: Rule("commencement", "daysFromAssent", 0),
         NEXT: Rule("commencement", "daysFromAssent", 1), TWO: Rule("commencement", "monthsFromAssent", 2),
         ORDER: Rule("commencement", "byAppointment")}
MAKER = "northernIrelandAct"
# Original clause heads. Each entry supplies the source of the corresponding route.
CLAUSES = {
    1: {ORDER: "22/1"}, 2: {ON: "60/1", ORDER: "60/2"}, 3: {ORDER: "3/2"},
    4: {NEXT: "5/1", ORDER: "5/2"}, 5: {}, 7: {NEXT: "26/1", ORDER: "26/2"},
    9: {ORDER: "19/1"}, 10: {ORDER: "39/1"}, 12: {ORDER: "8/1", NEXT: "8/2"},
    13: {ON: "36/1", ORDER: "36/2"}, 14: {NEXT: "9/1", ORDER: "9/2"},
    15: {TWO: "9/2"}, 16: {ORDER: "7/1"},
}
LIMITS = {
    1: "Section 22(2) permits transitional provisions.",
    2: "Section 60(3) permits savings, transitions and consequential amendments.",
    3: "Section 3(2) requires the First Minister and deputy First Minister to act jointly.",
    7: "Section 26(1)(a) covers only regulation-making under s 3. Section 3(7) is an express grant. "
       "No whole date is assigned to s 3 or the other subsections. Section 24(1)(a) requires affirmative procedure.",
    9: "Section 19(2) permits transitional provisions.",
    10: "Section 39(2) requires a laid and approved draft for an order concerning s 10. "
        "Section 39(3) permits transitional or saving provisions.",
    12: "Section 8(3) permits transitional or saving provisions.",
    13: "Section 36(1)(p) covers only part of Schedule 4 Part 2. Sections 14 and 34(2) set a separate day of effect. "
        "Preserve the s 14 exceptions, corrected s 34(3) saving and s 36(3) order power.",
    14: "Section 9(2)(c),(d) splits the introduction of schedules in s 8 by subject. "
        "Neither subsection of s 8 takes a whole date.",
    15: "Section 9(3) excludes payments under earlier contracts or contracts accepting earlier offers.",
    16: "Section 7(2) permits transitional and saving provisions.",
}


def sections(*numbers):
    return [f"section/{n}" for n in numbers]


def split_units(n, roots):
    # Replace split parents only for assigning dated or delegated units.
    # The parents stay in the address census as mixed.
    units = set(roots)
    extra = {}
    if n == 7:
        extra = {"section/3": ["section/3/7"]}
    if n == 13:
        extra = {"section/32": sections("32/1", "32/2", "32/3"),
                 "section/34": sections("34/1", "34/2", "34/3"), "schedule/4": []}
    if n == 14:
        para = "schedule/2/paragraph/"
        extra = {"section/8": [], "schedule/3": [],
                 "schedule/2": [para + str(p) for p in (1, 2, 3, 4, 5, 7, "6/1", "6/2", "6/3", "6/4")]}
    for parent, children in extra.items():
        units.remove(parent)
        units.update(children)
    return units


def assigned(n, roots):
    """Clause-led classification independent of the Lean subject matcher."""
    units = split_units(n, roots)
    primary, selected = {
        1: (DEFAULT, sections(22, 23)),
        2: (ON, sections(54, 57, 58, 60, 61)),
        3: (DEFAULT, sections(3)),
        4: (NEXT, sections(2, 4, 5, 6)),
        5: (DEFAULT, sections(1, 2)),
        7: (NEXT, sections("3/7", *range(9, 28))),
        9: (DEFAULT, sections(18, 19, 20)),
        10: (DEFAULT, sections(35, 36, 37, 39, 40)),
        12: (ORDER, sections(3)),
        13: (ON, sections(1, 2, 3, 8, 14, 19, 20, 22, 23, 24, 27, 28, 29, 30, "32/3", 33, "34/2", "34/3",
                           35, 36, 37) + ["schedule/3"]),
        14: (ORDER, ["section/6", "schedule/1", *[f"schedule/2/paragraph/{p}" for p in (3, 4, 5, "6/1", "6/2")]]),
        15: (TWO, sorted(units)),
        16: (DEFAULT, sections(5, 7, 8, 9)),
    }[n]
    require(set(selected) <= units, f"Bad scope in NI Act {n}")
    residual = NEXT if primary == ORDER else ORDER
    return {p: primary if p in selected else residual for p in sorted(units)}


def subject(n, path):
    branch, number, *tail = path.split("/") if "/" in path else [path, "0"]
    if branch == "section":
        split = (n, number) in ((7, "3"), (13, "32"), (13, "34"), (14, "8"))
        return ("body", int(number), int(tail[0]) if split and tail else 0)
    require(branch == "schedule", f"Non-provision address {path}")
    if number in ("paragraph", "0"):
        number = "1"
    if n == 14 and number == "2" and tail:
        require(tail[0] == "paragraph", "Check schedule 2 subdivision")
        return ("schedule", 2, int(tail[1]), int(tail[2]) if tail[1] == "6" and len(tail) > 2 else 0)
    return ("schedule", int(number), 0, 0)


def classify(path, assignments):
    hits = [r for p, r in assignments.items() if p == path or path.startswith(p + "/")]
    require(len(hits) <= 1, f"Competing authorities at {path}")
    return hits[0] if hits else MIX


def verify_scope(n, doc, words, clauses):
    cues = {
        1: {"22/1": "except this section and section 23"},
        2: {"60/1/a": "section 54", "60/1/b": "section 57", "60/1/c": "section 58", "60/1/d": "this section",
            "60/1/e": "section 61", "60/2": "other provisions"},
        3: {"3/2": ("Sections 1 and 2 and the Schedule", "First Minister and deputy First Minister, acting jointly")},
        4: {"5/1": "Sections 2 and 4 to 6", "5/2": "other provisions"},
        5: {"1": "for “three” substitute “six”"},
        7: {"26/1/a": "section 3 insofar as it confers power to make regulations", "26/1/b": "Part 2",
            "26/1/c": "this Part", "26/2": "other provisions", "3/7": "may by regulations amend subsection (5) or (6)",
            "24/1": "laid before, and approved by a resolution of, the Assembly", "24/1/a": "section 3(7)"},
        9: {"19/1": "Sections 1 to 17"},
        10: {"39/1": "Sections 1 to 34 and 38 (and the Schedules)", "39/2": ("any provision of section 10",
             "laid before, and approved by a resolution of, the Assembly")},
        12: {"8/1": "Section 3 comes", "8/2": "remaining provisions"},
        13: {"36/1/a": "sections 1 and 2", "36/1/b": "section 3", "36/1/c": "section 8", "36/1/d": "section 14",
             "36/1/e": "section 19 and Schedule 3", "36/1/n": "section 32(3)", "36/1/o": "section 33",
             "36/1/p": "section 34(2) and (3) and Part 2 of Schedule 4 so far as relating to",
             "36/1/q": "section 35, this section and section 37", "36/2": "other provisions",
             **{f"36/1/{letter}": f"section {s};" for letter, s in zip("fghijklm", (20, 22, 23, 24, 27, 28, 29, 30), strict=True)}},
        14: {"9/1": "Except as provided by subsection (2)", "9/2/a": "section 6", "9/2/b": "Schedule 1",
             "9/2/c": "paragraphs 3 to 5 and 6(1) and (2) (and section 8(1) so far as relating",
             "9/2/d": ("Street Works (Northern Ireland) Order 1995 and the Street Works (Amendment)",
                       "section 8(2) so far as relating")},
        15: {"9/2": "This Act comes", "9/3": "payment due under a contract entered into",
             "9/3/a": "before this Act comes into operation", "9/3/b": "acceptance of an offer made before"},
        16: {"7/1": "except for section 5, this section and sections 8 and 9"},
    }[n]
    require(all(v in words["section/" + k] for k, parts in cues.items()
                for v in ((parts,) if isinstance(parts, str) else parts)), f"Review scope at c {n}")
    if n == 7:
        require(provisions(doc).parts == {"part/1": tuple(sections(*range(1, 9))),
                                          "part/2": tuple(sections(*range(9, 21))),
                                          "part/3": tuple(sections(*range(21, 28)))}, "Part boundaries changed")
    if n == 5:
        require(not clauses and set(words) == {"section/1", "section/2"} and not any(
            re.search("commencement|into operation|Royal Assent", t) for t in words.values()), "Review silent Act")
    anchors = {"section/" + s for s in CLAUSES[n].values()}
    require(anchors == {k for k, v in clauses.items() if re.search(r"come[s]? into operation", v)
                        and (n != 15 or k not in ("section/9/3/a", "section/9/3/b"))}, f"Check timing clauses in {n}")


def provision_rows(doc, node_id):
    """Retain the originating title on continuation lines of a merged repeal table."""
    node, = doc.root.findall(f".//*[@id='{node_id}']")
    rows = [r for r in node.iter() if r.tag.endswith("}tr")]
    require([text(c) for c in rows[0]] == ["Short Title", "Extent of repeal"], "Check table heading")
    result, remaining = [], 0
    for i, row in enumerate(rows[1:], 1):
        if not remaining:
            header, item = row
            title, remaining = text(header), int(header.get("rowspan", "1"))
        else:
            item, = row
        result.append({"row": i, "title": title, "item": text(item)})
        remaining -= 1
    require(remaining == 0, "Incomplete table entry")
    return result


def repeal_tables(sources):
    roads = provision_rows(sources.document("nia/2010/14", "enacted"), "schedule-3")
    require(len(roads) == 10 and [r["row"] for r in roads if "Street Works" in r["title"]] == [3, 4, 10]
            and "1995" in roads[2]["title"] and "2007" in roads[-1]["title"], "Review the Roads table")
    for row in roads:
        row["route"] = ORDER if "Street Works" in row["title"] else NEXT
    act = "nia/2010/13"
    doc = sources.document(act, "enacted")
    terms = checked(doc, act, {
        "section/14/1": ("omitted on the day after Royal Assent",), "section/14/1/a": ("section 82",),
        "section/14/1/b": ("section 90",), "section/14/2": ("Nothing", "or Part 2 of Schedule 4"),
        "section/14/2/a": ("begins before the relevant date but ends on or after",),
        "section/14/2/b": ("qualifying person", "on or after the relevant date but before the appropriate date"),
        "section/14/3": ("before the relevant date", "immediately before", "section 92", "earlier of",
                         "6 April 2020", "ceases"),
        "section/34/2": ("have effect on the day after Royal Assent",),
        "section/34/2/a": ("other than those of sections 88, 89, 91 and 92",),
        "section/34/2/b": ("paragraph 7 of Schedule 2 to the Jobseekers Order",),
        "section/34/2/c": ("1999 Order", "Tax Credits Act 2002", "Civil Partnership Act 2004", "Child Benefit Act 2005"),
        "section/34/2/d": ("Deregulation", "2002 No. 321"),
        "section/34/3": ("paragraph 9 of Part 4 of Schedule 4", "not to be taken as affecting the operation"),
    })
    rows = provision_rows(doc, "schedule-4-part-2")
    require(len(rows) == 16 and all("Contributions and Benefits" in r["title"] for r in rows[:6])
            and rows[3]["item"] == "Sections 88 to 92." and "paragraphs 3 and 9" in rows[5]["item"]
            and "Jobseekers" in rows[7]["title"] and "paragraphs 7 and 10" in rows[7]["item"]
            and all(name in rows[i]["title"] for i, name in enumerate(
                ("1999", "Tax Credits", "Deregulation", "Civil Partnership", "Child Benefit"), 8)),
            "Check welfare table references")
    for r in rows:
        number = r["row"]
        members = {4: (88, 89, 90, 91, 92), 8: (7, 10)}.get(number, (0,))
        r["members"] = [{"member": k, "route": ON if number in (1, 2, 3, 5, 6, 9, 10, 11, 12, 13)
                         or (number, k) in ((4, 90), (8, 7)) else ORDER} for k in members]
    return {"roads": roads, "welfare": rows, "welfare_terms": terms, "welfare_effect": "2010-08-14"}


def correction(sources):
    act = "nia/2010/13"
    doc = sources.document(act, "enacted")
    dated = sources.document(act, str(AS_OF))
    require(dated.digest == "d096c9cc92bfab2af8f71914fa5ca8c211cec9570a94041bdca3125a4a6bcde9",
            "Review the dated s 34(3) separately")
    target = "nisr/2003/212"
    order = sources.document(target, "made")
    title = "Tax Credits Act 2002 (Transitional Provisions and Savings) Order (Northern Ireland) 2003"
    require(order.digest == "2fbe6c2e626140561593bba27a9f947f37d60eacbf394b2b63691f9e361ecc64"
            and title in source_words(order, target)["article/1/1"][0]
            and "cases to which paragraph (2) applies" in source_words(order, target)["article/2/1"][0],
            "Check the actual NI saving")
    original_text, dated_text = [authority_passages(d, act)[0]["section/34/3"] for d in (doc, dated)]
    cite, = doc.root.find(".//*[@id='section-34-3']").iter(LEG + "Citation")
    require("Article 2 of the " + title + " (S.I. 2003 No. 212)" in original_text
            and cite.get("URI") == "http://www.legislation.gov.uk/id/uksi/2003/212"
            and "Article 2 of the " + title + " (S.R. 2003 No. 212)" in dated_text, "Check citation editions")
    files = {}
    for kind, file, tag, sha, page in (
        ("printed", "nia_20100013_en.pdf", "Alternative",
         "23f6c7e19a1f0b1d88672e16e806b13e780f4e0f021d2b64692d18e7b650f2a7", 42),
        ("slip", "niacs_20100013_en.pdf", "CorrectionSlip",
         "db9c7f528e331b52d2d4b32127d0c7df24874737f6c930cb47a704bad41f5e6b", 1),
    ):
        url = f"{TNA}/{act}/pdfs/{file}"
        link, = [e for e in doc.root.iter(META + tag) if e.get("URI", "").replace("http:", "https:") == url]
        path = CACHE / "ni-timing-2010" / file
        if not sources.offline:
            download_pdf(url, path, sources)
        require(digest(path) == sha, f"Review changed PDF at {url}")
        printed = " ".join(subprocess.check_output(
            ["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(path), "-"], text=True).split())
        require("Article 3 of the Tax Credits Act 2002 (Commencement No. 3" in printed
                and "S.I. 2003 No. 938" in printed, "Printed citation changed")
        if kind == "slip":
            require(link.get("Date") == "2010-11-23" and "Page 39" in printed and "section 34(3)" in printed
                    and "should read “Article 2 of the " + title + " (S.R. 2003 No. 212)”" in printed,
                    "Check the official correction")
        files[kind] = {"url": url, "sha256": sha, "pdf_page": page, "date": link.get("Date")}
    return {**files, "printed_page": 39, "enacted_text": original_text, "enacted_link": cite.get("URI"),
            "correct_reference": target + "/article/2", "instrument": reference(order), "dated": reference(dated),
            "dated_text": dated_text, "finding": "enactedXmlCitationOnly"}


def interpretation(sources, day):
    doc = sources.document(INTERPRETATION, day)
    clauses = checked(doc, INTERPRETATION, {
        "section/1/a": ("Act of the Assembly",), "section/1/b": ("any provision",),
        "section/2/1": ("unless a contrary intention",), "section/13/1": ("receives the Royal Assent",),
        "section/14/1": ("immediately on the expiration of the day before",),
        "section/14/2": ("ascertained in any other manner", "expiration of the day before"),
        "section/39/2": ("shall not be included",), "section/39/3": ("shall be included",),
        "section/39/6/c": ("calendar month",),
    })
    return {**reference(doc), "terms": clauses}


def verify_clock(route, phrase):
    tests = {
        ON: "on Royal Assent" in phrase,
        NEXT: bool(re.search(r"day after (?:the day|that) on which (?:this Act|it) receives Royal Assent", phrase)),
        TWO: "two months after the day on which it receives Royal Assent" in phrase,
        ORDER: "may by order appoint" in phrase,
    }
    require("into operation" in phrase and tests[route], f"Review timing at {phrase}")


def inspect(sources, owner, registration):
    n = int(owner.split("/")[-1])
    require(registration["original"]["url"] == xml_url(owner, "enacted"), "Wrong statutory edition")
    doc = pinned(sources, registration["original"])
    day = read_assent(doc)["day"]
    words, terms, _ = authority_passages(doc, owner)
    verify_scope(n, doc, words, terms)
    sections_count, schedules = SIZES[owner]
    roots = sections(*range(1, sections_count + 1)) + (["schedule"] if schedules == 1 else [
        f"schedule/{i}" for i in range(1, schedules + 1)])
    raw = publication(doc, owner, False)
    paths = sorted(p.removeprefix(owner + "/") for p in raw)
    require(all(p.startswith(owner + "/") and len(v) == 1 for p, v in raw.items()) and
            {p for p in paths if re.fullmatch(r"section/\d+|schedule(?:/\d+)?", p)} == set(roots),
            f"Review the original census at {owner}")
    assigned_units = assigned(n, roots)
    require(assigned_units.keys() <= set(paths), "Unaddressable scope")
    clauses, bindings = {}, []
    default = {"scope": []}
    for route, roots_for_rule in [(r, [p for p, v in assigned_units.items() if v == r]) for r in RULES]:
        if not roots_for_rule:
            continue
        rule = RULES[route]
        outcome = expected_day(MAKER, day, rule)
        date = outcome[2] if outcome[0] == "dated" else None
        if route == DEFAULT:
            authority = INTERPRETATION + "/section/14/1"
            default = {"scope": roots_for_rule, "authority": authority, "url": xml_url(INTERPRETATION, day), "day": date}
        else:
            path = "section/" + CLAUSES[n][route]
            authority = owner + "/" + path
            verify_clock(route, terms[path])
            clauses[path] = {"role": rule.role, "kind": rule.timing, "value": rule.value, "route": route,
                             "day": date, "scope": roots_for_rule, "text": terms[path]}
        if date is not None:
            bindings.append({"clause": authority, "day": date, "roots": roots_for_rule,
                             "basis": DEFAULT if route == DEFAULT else "enactedClause"})
    require(set(clauses) == {"section/" + p for p in CLAUSES[n].values()}, "Unrepresented clock")
    groups, counts = Counter(), Counter()
    held = []
    for path in paths:
        route = classify(path, assigned_units)
        if route == MIX:
            held.append(path)
        counts[route] += 1
        groups[subject(n, path), route] += 1
    require(len(groups) == len({s for s, _ in groups}), "Competing readings in one compressed subset")
    if n in (7, 13, 14):
        path = {7: "section/26/1", 13: "section/36/1", 14: "section/9/2"}[n]
        clauses[path]["qualification"] = {7: "regulationPowerOnlyInSection3", 13: "selectedPart2EntriesOnly",
                                          14: "partialScheduleIntroductions"}[n]
    return {"act": owner, "title": registration["title"], "day": day, "original": registration["original"],
            "clauses": clauses, "default": default, "limits": [LIMITS[n]] if n in LIMITS else [],
            "bindings": bindings, "authority_text": terms, "mixed_or_qualified": held,
            "sections": sections_count, "schedules": schedules, "addresses": len(paths), "counts": dict(counts),
            "groups": [{"subject": list(s), "route": r, "addresses": c} for (s, r), c in sorted(groups.items())]}


def evidence(sources):
    require(digest(ORIGINALS) == CAPTURE, "Changed 2010 inventory")
    records = json.loads(ORIGINALS.read_bytes())["acts"]
    require({o for o in records if o.startswith("nia/")} == set(ACTS) | {f"nia/2010/{n}" for n in (6, 8, 11)},
            "Unexpected NI roster")
    acts = {o: inspect(sources, o, records[o]) for o in ACTS}
    law = {d: interpretation(sources, d) for d in sorted({r["day"] for r in acts.values()})}
    require(all(row["terms"] == next(iter(law.values()))["terms"] for row in law.values()),
            "Interpretation clauses changed")
    counts = Counter()
    for r in acts.values():
        counts.update(r["counts"])
    totals = {k: sum(row[k] for row in acts.values()) for k in ("sections", "schedules", "addresses")}
    totals.update(acts=len(acts), routes=dict(counts), dated=counts[ON]+counts[NEXT]+counts[TWO]+counts[DEFAULT])
    require(sum(counts.values()) == totals["addresses"] == 2416 and totals["sections"] == 256,
            "Check original inventory coverage")
    return {"year": 2010, "inventory_sha256": CAPTURE, "acts": acts, "counts": totals, "law": law,
            "tables": repeal_tables(sources), "correction": correction(sources),
            "official_source_hashes": dict(sorted(sources.used.items())),
            "dependencies": {str(p): digest(p) for p in FILES}}


def proof(data):
    lines = ["import UKLaw.Legislation.NorthernIrelandTiming2010",
             "open UKLaw.Legislation.NorthernIrelandTiming2010 UKLaw.Interpretation.PrimaryCommencement",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    summed = []
    for owner in ACTS:
        row = data["acts"][owner]
        n = int(owner.split("/")[-1])
        day = day_term(row["day"])
        lines.append("-- " + owner)
        for route in row["counts"]:
            if route == MIX:
                check(f"clock {day} .mixed = none")
                continue
            rule = RULES[route]
            if route == DEFAULT:
                reviewed = row["default"]
            else:
                reviewed = row["clauses"]["section/" + CLAUSES[n][route]]
            expected = (("dated", "commencement", reviewed["day"]) if reviewed["day"] else ("delegatedAppointment",))
            term = lean_outcome(expected)
            check(f"clock {day} .{route} = some ({term}) ∧ readTiming .northernIrelandAct {day} "
                  f".commencement {lean_timing(rule)} = {term}")
        groups = []
        for g in row["groups"]:
            tag, *nums = g["subject"]
            groups.append(f"⟨.{tag} {' '.join(map(str, nums))}, .{g['route']}, {g['addresses']}⟩")
        lines.append(f"private def groups{n} : List Group := [\n  " + ",\n  ".join(groups) + "]")
        check(f"partition {n} {row['sections']} {row['schedules']} {row['addresses']} groups{n} = true")
        summed.append(f"(groups{n}.map Group.count).sum")
    check(" + ".join(summed) + f" = {data['counts']['addresses']}")
    for route, total in data["counts"]["routes"].items():
        parts = [f"((groups{o.split('/')[-1]}.filter (·.stated == .{route})).map Group.count).sum" for o in ACTS]
        check(" + ".join(parts) + f" = {total}")
    check("certification true = .nextDay ∧ certification false = .byOrder")
    check("affirmative .established .established = .established ∧ affirmative .established .ruledOut = .ruledOut")
    check("affirmative .unverified .established = .unverified ∧ affirmative .ruledOut .established = .ruledOut")
    check("jointExercise .established .established .ruledOut = .ruledOut")
    check("jointExercise .established .established .established = .established")
    for row in data["tables"]["roads"]:
        check(f"roadsLink 2 {row['row']} 0 = .{row['route']}")
    for group in data["acts"]["nia/2010/14"]["groups"]:
        if group["subject"][:2] == ["schedule", 2]:
            _, _, p, s = group["subject"]
            check(f"roadsLink 1 {p} {s} = .{group['route']}")
    check(f"welfareAssent = {day_term(data['acts']['nia/2010/13']['day'])} ∧ "
          f"relevantDate = {day_term(data['tables']['welfare_effect'])}")
    for row in data["tables"]["welfare"]:
        for item in row["members"]:
            effect = "some relevantDate" if item["route"] == ON else "none"
            key = f"{row['row']} {item['member']}"
            check(f"welfareEntry {key} = .{item['route']} ∧ welfareEffect {key} = {effect}")
    check("welfareEntry 4 0 = .mixed ∧ welfareEntry 8 0 = .mixed")
    check("maternitySaving welfareAssent relevantDate ∧ ¬ maternitySaving relevantDate relevantDate")
    check("¬ maternitySaving welfareAssent welfareAssent")
    check("carerSaving relevantDate .established .established (some carerCutoff) = .established")
    check("carerSaving relevantDate .established .established (some relevantDate) = .ruledOut")
    check("carerSaving relevantDate .established .established none = .unverified")
    check("carerSaving carerCutoff .established .established none = .ruledOut")
    check("carerSaving relevantDate .ruledOut .established none = .ruledOut")
    check("preservedBy34 .unverified = .unverified")
    starts = data["acts"]["nia/2010/15"]["clauses"]["section/9/2"]["day"]
    lines.append(f"private def begins : Std.Time.PlainDate := {day_term(starts)}")
    check("paymentExcluded begins (begins.addDays (-1)) none")
    check("paymentExcluded begins begins (some (begins.addDays (-1)))")
    check("¬ paymentExcluded begins begins (some begins) ∧ ¬ paymentExcluded begins begins none")
    return "\n".join(lines) + "\n"


def verify(sources):
    return evidence(sources)


def report(data):
    counts = data["counts"]
    rows = []
    for owner in ACTS:
        act = data["acts"][owner]
        c = act["counts"]
        dated = sum(c.get(k, 0) for k in (DEFAULT, ON, NEXT, TWO))
        date = ", ".join(sorted({b["day"] for b in act["bindings"]}))
        rows.append(f"| [{owner}](https://www.legislation.gov.uk/{owner}/body/enacted) | {act['sections']} | "
                    f"{act['schedules']} | {date} | {dated} | {c.get(ORDER, 0)} | {c.get(MIX, 0)} |")
    table = "\n".join(rows)
    return f"""# Northern Ireland commencement rules in the thirteen non-Budget Acts of 2010

**{counts["dated"]} of {counts["addresses"]:,} original addresses have a whole commencement day
under the enacted rules.** A further {counts["routes"][ORDER]:,} depend on an appointment and
{counts["routes"][MIX]} are mixed or purpose-sensitive. Appointed days and subsequent changes
are outside this review. A delegated power supplies no evidence here of whether it was exercised.
The [three Budget Acts](../ni-budget/REPORT.md) have a separate review.

## Original sections and schedules

| Act | Sections | Schedules | Date supplied for whole units | Dated | By order | Mixed |
| --- | ---: | ---: | --- | ---: | ---: | ---: |
{table}

The counts include nested addresses, their parents and schedule roots. Table entries have separate
checks and add no addresses. The law governing defaults is checked at each of nine assent dates.
[Interpretation Act (Northern Ireland) 1954 sections 1, 2, 13 and 14](https://www.legislation.gov.uk/apni/1954/33/2010-03-12)
supply the beginning of the assent day unless a different rule applies. This dates 43 addresses.
The other clocks cover 219 by express assent, 285 on the following day and 80 after two months.

## Scope and application

* [Department of Justice Act s 3(2)](https://www.legislation.gov.uk/nia/2010/3/section/3/enacted)
  requires the First Minister and deputy First Minister to exercise the appointment power jointly.
* [Local Government Act ss 3, 24 and 26](https://www.legislation.gov.uk/nia/2010/7/body/enacted)
  start regulation-making under s 3 on 27 March. The reader dates s 3(7), an express regulation
  power, and withholds 18 other addresses within s 3. It checks the laid draft and Assembly approval
  conditions for those regulations. [Forestry Act s 39(2)](https://www.legislation.gov.uk/nia/2010/10/section/39/enacted)
  imposes those conditions on an order concerning any part of s 10.
* [Welfare Reform Act ss 14, 34 and 36](https://www.legislation.gov.uk/nia/2010/13/body/enacted)
  distinguish commencement on 13 August from the effect of selected repeals on 14 August.
  Section 32(3) and subsections 34(2) and (3) start at assent. Their parent sections and Schedule 4
  remain mixed. In [Schedule 4 Part 2](https://www.legislation.gov.uk/nia/2010/13/schedule/4/enacted),
  the row for sections 88–92 takes effect on 14 August only for s 90. The Jobseekers row splits
  paragraph 7 from paragraph 10. The proof tests the maternity-period exception and the earlier
  of 6 April 2020 and cessation of qualifying status for a carer's increase under the original text.
* [Roads Act s 9](https://www.legislation.gov.uk/nia/2010/14/section/9/enacted) holds back section 6,
  Schedule 1, Schedule 2 paragraphs 3–5 and 6(1)–(2), and the Street Works repeals in Schedule 3.
  Each subsection of s 8 follows its respective subjects. The ten repeal lines include continuations
  of merged table cells. Three require appointment. Six addresses have no single route.
* [Unsolicited Services Act s 9](https://www.legislation.gov.uk/nia/2010/15/section/9/enacted) gives
  15 February 2011 using the corresponding day two calendar months after 15 December 2010.
  A payment due under a contract made earlier, or made by accepting an earlier offer, is excluded.
  The tests cover the boundary on the first day.

## Original XML citation discrepancy

The [printed Welfare Reform Act, page 39, PDF page 42](https://www.legislation.gov.uk/nia/2010/13/pdfs/nia_20100013_en.pdf#page=42)
referred to Article 3 of S.I. 2003/938. The [23 November 2010 correction slip](https://www.legislation.gov.uk/nia/2010/13/pdfs/niacs_20100013_en.pdf)
replaced that reference with [Article 2 of S.R. 2003/212](https://www.legislation.gov.uk/nisr/2003/212/article/2/made).
The [enacted XML s 34(3)](https://www.legislation.gov.uk/nia/2010/13/section/34/enacted/data.xml)
adopts the corrected title and article but gives S.I. and links to `uksi/2003/212`.
The [dated text](https://www.legislation.gov.uk/nia/2010/13/section/34/{AS_OF}) gives the correct S.R. number.
This is one original XML discrepancy. The dated text was consulted solely to check this reference.
The model preserves the independent operation of Article 2 and leaves individual eligibility open.

## Verification boundary

Python pins the original inventory, checks each statutory clause, groups original CLML addresses
and reads the printed correction. Lean independently checks the section and schedule sequences,
the route for each group, totals, dates and the specified application conditions. Text extraction,
the meaning of each source phrase and membership of compressed groups remain reviewable inputs.
No conclusion on current force follows.

Offline replay uses the cached official files and Poppler.

~~~sh
python -m audit.ni_timing_2010 --output .audit-cache/ni-timing-2010/replay --expect {OUTPUT}/coverage.json
~~~
"""


def run(output=OUTPUT, expect=None, download=False):
    data = verify(OfficialSources(CACHE / "official", offline=not download))
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandTiming2010"], check=True)
    output.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(data))
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        (work / "REPORT.md").write_text(report(data))
        data.update(proof_sha256=digest(lean), report_sha256=digest(work / "REPORT.md"))
        json_file(work / "coverage.json", data)
        names = ("Checked.lean", "REPORT.md", "coverage.json")
        if expect:
            for name in names:
                ref = expect if name == "coverage.json" else expect.parent / name
                require(ref.read_bytes() == (work / name).read_bytes(), f"Different NI timing review in {name}")
        for name in names:
            (work / name).replace(output / name)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    print(run(args.output, args.expect, args.download)["counts"])
