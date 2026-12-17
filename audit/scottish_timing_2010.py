"""Reproduce the two Scottish commencement regimes and the 18 enacted 2010 body partitions."""

import argparse
import re
import subprocess
from collections import Counter
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import originals_2010
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import source_words
from .primary_cohort import authority_passages
from .primary_cohort_sources import feed_for
from .primary_commencement import (
    Rule,
    expected_day,
    lean_outcome,
    lean_timing,
    read_assent,
)
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, OfficialSources, identifier, xml_url

OUTPUT = originals_2010.ROOT / "scottish-timing"
ORIGINALS = originals_2010.OUTPUT / "sources.json"
CAPTURE = "2283a9b820c253a86af36578414482ac4ab7941fc5853711ee82e32497b2d4a2"
REFORM = "asp/2010/10"
ORDER = "uksi/1999/1379"
EARLY = "pre2010ScottishAct"
LATE = "scottishParliamentAct"
ACTS = [f"asp/2010/{n}" for n in range(1, 19)]
PINS = {
    xml_url("uksi/1998/3178", "made"): "a9136b43e77a104657f395cb9c893d226beb3d9dbb9b82dab86776aea7a90d7f",
    xml_url(ORDER, "made"): "88efd387ae69b6b4c92807d10dcc78d9ea427f8e746d9aa3006606215ef801d1",
    xml_url("ukpga/1998/46/section/28", "enacted"): "ffcce37a78d36efe2ef5c4ed41953be7c3adc65e88bb1ea391fa600d77b9b8f6",
    xml_url("ukpga/1998/46/section/28", "2010-01-05"): "1255a53dae8a47857a0e7867bb4abb50e1b3c183b9ec94be0484c94a46e19f33",
}
CHANGES = "94a26db2cabcb2e33f45630937bee15c836ddf4203a2cf178be81b8dd60f4cd3"
DEPENDENCIES = tuple(map(Path, (
    "audit/scottish_timing_2010.py", "audit/originals_2010.py", "audit/primary_cohort.py",
    "audit/primary_commencement.py", "audit/provision_commencement.py", "audit/provision_assessment.py",
    "audit/commencement_catalogue.py", "audit/recovered_appointments.py", "audit/sources.py",
    "audit/bulk_inputs.py", "audit/bulk.py", "audit/primary_cohort_sources.py", "audit/remote_gambling_2014.py",
    "audit/collect_effects.py", "UKLaw/Interpretation/ScottishTiming2010.lean",
    "UKLaw/Interpretation/PrimaryCommencement.lean", "UKLaw/Interpretation/Periods.lean",
    "UKLaw/Interpretation/PrimaryInventory.lean", "UKLaw/Interpretation/Scope.lean",
    "UKLaw/Interpretation/Commencement.lean", "UKLaw/SourceDates.lean", "UKLaw/Core.lean",
)))


def sections(*numbers):
    return [f"section/{n}" for n in numbers]


DEFAULTS = {
    4: ["whole"], 5: sections(1, 2, 19, 64, 65, 66, 106, 133, 157, 165, 166, 168),
    9: sections(18), 12: sections(5), 13: sections(201, 202, 204, 205, 206),
    14: sections(53, 54, 57), 18: sections(17, 18),
}
ON = Rule("commencement", "daysFromAssent", 0)
NEXT = Rule("commencement", "daysFromAssent", 1)
ORDERED = Rule("commencement", "byAppointment")
TWO = Rule("commencement", "monthsFromAssent", 2)
NINE = Rule("commencement", "monthsAndDaysBeginningFromAssent", (0, 9, 0))
REST = ["remainder"]
WHOLE = ["whole"]
# Enacted section number, clause timing, scope and required subject cue.
CLAUSES = {
    1: [("35/1", ON, sections(2, 31, 32, 33, 34, 35, 37), "section 2 sections 31 to 34 this section section 37"),
        ("35/2", ORDERED, REST, "Other provisions")],
    2: [("22/1", NEXT, sections(19, 20, 21, 22), "This section and sections 19 to 21"),
        ("22/2", ORDERED, REST, "The other provisions")],
    3: [("43/2", ON, sections(40, 41, 42, 43), "This Part"),
        ("43/3", ORDERED, REST, "The remaining provisions")],
    4: [],
    5: [("168/1", ORDERED, REST,
         "except this section and sections 1, 2, 19, 64, 65, 66, 106, 133, 157, 165 and 166,")],
    6: [("17/2", ON, sections(14, 15, 16, 17), "This Part"),
        ("17/3", ORDERED, REST, "The remaining provisions")],
    7: [("4/2", TWO, WHOLE, "This Act comes into force")],
    8: [("134/2", ON, sections(103, 109, 132, 133, 134), "Sections 103, 109, 132 and 133 and this section"),
        ("134/7", ORDERED, REST, "The remaining provisions")],
    9: [("18/2", NINE, REST, "except this section,")],
    10: [("58/2", NEXT, REST, "Except as mentioned in subsection (3)"),
         ("58/3", ORDERED, [*sections(*range(27, 38), *range(48, 55)), "section/55/3"],
          "Parts 2, 4 and 5, and, in Part 6, section 55(3)")],
    11: [("31/2", ON, ["section/30", *sections(*(f"31/{n}" for n in range(1, 6)))],
          "Section 30 and subsections (1) to (5) of this section"),
         ("31/3", Rule("commencement", "namedDay", "2010-08-01"), ["schedule/2/paragraph/14"],
          "Paragraph 14 of schedule 2, to the extent that it inserts paragraph 10C (budget)"),
         ("31/4", Rule("commencement", "namedDay", "2010-10-01"), ["schedule/3/paragraph/20"],
          "Paragraph 20 of schedule 3"),
         ("31/5", Rule("commencement", "namedDay", "2011-04-01"), REST, "The rest of this Act")],
    12: [("5/2", TWO, REST, "This Act, other than this section,")],
    13: [("206/1", ORDERED, REST, "other than this section and sections 201, 202, 204 and 205,")],
    14: [("57/2", ORDERED, REST, "other than this section and sections 53 and 54")],
    15: [("9", NEXT, WHOLE, "This Act comes into force")],
    16: [("150/1", NEXT, sections(146, 147, 148, 149, 150), "This section and sections 146 to 149"),
         ("150/2", ORDERED, REST, "The other provisions")],
    17: [("166/1", ON, sections(161, 163, 165, 166, 167), "section 161 section 163 section 165 this section section 167"),
         ("166/2", ORDERED, REST, "each other provision")],
    18: [("18/1", ORDERED, REST, "except this section and section 17,")],
}
COUNTS = [37, 22, 43, 10, 168, 17, 4, 134, 18, 58, 31, 5, 206, 57, 10, 150, 167, 18]
SPLIT = {10: (55, 5), 11: (31, 6)}


def checked_clocks(n, words, assent):
    result = {}
    for location, rule, paths, subject in CLAUSES[n]:
        path = "section/" + location
        phrase = words[path]
        signals = {
            ON: "on Royal Assent" in phrase,
            NEXT: "on the day after Royal Assent" in phrase or
                  "at the beginning of the day after the day on which the Bill" in phrase,
            TWO: "two months after it has received Royal Assent" in phrase,
            NINE: "at the end of the period of 9 months beginning with the date of Royal Assent" in phrase,
            ORDERED: "order" in phrase and ("appoint" in phrase or "in accordance with provision made" in phrase),
        }
        if rule.timing == "namedDay":
            d = date.fromisoformat(rule.value)
            signals[rule] = f"on {d.day} {d.strftime('%B')} {d.year}." in phrase
        require(subject in phrase and "into force" in phrase and signals[rule], f"Review {n}/{path}")
        outcome = expected_day(LATE, assent, rule)
        require(outcome[0] in ("dated", "delegatedAppointment"), f"Uncertain clock in {n}/{path}")
        result[path] = {"kind": rule.timing, "value": rule.value, "role": rule.role, "scope": paths,
                        "day": outcome[2] if outcome[0] == "dated" else None, "text": phrase}
        if n == 11 and location == "31/3":
            result[path]["qualification"] = "onlyInsertionOf10C"
    return result


def checked_parts(n, doc, words):
    body, = doc.root.findall(f"./{LEG}Primary/{LEG}Body")
    numbered = [(p.get("id"), identifier(p.get("IdURI", ""))) for p in body.iter(LEG + "P1")
                if p.get("id", "").startswith("section-")]
    count = COUNTS[n - 1]
    require(numbered == [(f"section-{i}", f"asp/2010/{n}/section/{i}") for i in range(1, count + 1)],
            f"Review section sequence in asp {n}")
    if n in (3, 6, 10):
        parts = {p.get("id"): [c.get("id").replace("-", "/") for c in p.iter(LEG + "P1")
                               if c.get("id", "").startswith("section-")] for p in body.iter(LEG + "Part")}
        if n == 10:
            require([parts[f"part-{i}"] for i in range(1, 7)] ==
                    [sections(*range(a, b + 1)) for a, b in ((1, 26), (27, 37), (38, 47), (48, 53), (54, 54), (55, 58))],
                    "Recheck the Parts governed by section 58")
        else:
            require(parts["part-3"] == CLAUSES[n][0][2], "Review the extent of this Part")
    if n in SPLIT:
        split, size = SPLIT[n]
        section, = body.findall(f".//*[@id='section-{split}']")
        require([c.get("id") for c in section.iter(LEG + "P2")] ==
                [f"section-{split}-{i}" for i in range(1, size + 1)], "Review split section")
    if n == 11:
        para, = doc.root.findall(".//*[@id='schedule-2-paragraph-14']")
        require([text(p.find(LEG + "Pnumber")) for p in para.iter(LEG + "P1")] ==
                ["14", "10B", "10C", "10D", "10E"] and "Budget 10C" in text(para)
                and len(doc.root.findall(".//*[@id='schedule-3-paragraph-20']")) == 1, "Review partial insertion")
    if n == 4:
        schedules, = doc.root.findall(f"./{LEG}Primary/{LEG}Schedules")
        require("financial year 2010/11" in words["section/1/1"]
                and not re.search(r"commenc|into force|into operation|Royal Assent", text(body) + text(schedules), re.IGNORECASE),
                "Check the Budget Act for commencement provisions")


def partition(n, default, clauses):
    count = COUNTS[n - 1]
    split, size = SPLIT.get(n, (0, 0))
    targets = {0: default, **{i: v["scope"] for i, v in enumerate(clauses.values(), 1)}}
    residual = [i for i, paths in targets.items() if paths == REST]
    require(len(residual) <= 1, "Overlapping residual clocks")
    units = [(s, sub) for s in range(1, count + 1) for sub in (range(1, size + 1) if s == split else [0])]
    names = {f"section/{s}" + (f"/{sub}" if sub else "") for s, sub in units}
    bands = []
    for paths in targets.values():
        require(all(p in names for p in paths if p.startswith("section/")), "Scope outside body")
    for s, sub in units:
        path = f"section/{s}" + (f"/{sub}" if sub else "")
        hits = [i for i, paths in targets.items() if path in paths or paths == WHOLE]
        require(len(hits or residual) == 1, f"Overlapping or missing clock in {n}/{path}")
        ref, = hits or residual
        if bands and bands[-1][3] == ref:
            a, b, length, _ = bands[-1]
            if (not sub and not b and a + length == s) or (sub and b and a == s and b + length == sub):
                bands[-1][2] += 1
                continue
        bands.append([s, sub, 1, ref])
    return {"sections": count, "split_at": split, "subsections": size, "units": len(units),
            "references": {str(i): ref for i, ref in enumerate(["default", *clauses]) if targets[i]},
            "bands": bands}


def limits(n, words, assent):
    if n != 8:
        return {}
    clause = words["section/134/8"]
    require("order bringing into force section 3, 130 or 131 or schedule 2 or 3 may not be made before "
            "the expiry of the period of 12 months beginning with Royal Assent" in clause
            and "cease to have effect 5 years after" in words["section/134/3"]
            and "may by order extend" in words["section/134/4"], "Check the separate limit and sunset")
    after = expected_day(LATE, assent, Rule("earliestAppointment", "monthsAndDaysBeginningFromAssent", (0, 12, 0)))
    return {"section/134/8": {"text": clause, "first_permitted_making": after[2],
                              "scope": [*sections(3, 130, 131), "schedule/2", "schedule/3"]}}


def governing(sources, reform):
    initial, order, original, dated = (pinned(sources, {"url": url, "sha256": sha}) for url, sha in PINS.items())
    old = source_words(order, ORDER)
    new = source_words(reform, REFORM)
    assent = source_words(dated, "ukpga/1998/46")["section/28/3"]
    scope, = dated.root.iter(LEG + "P1group")
    require(assent == source_words(original, "ukpga/1998/46")["section/28/3"]
            and "receives Royal Assent at the beginning of the day" in assent[0]
            and "recorded in the Register of the Great Seal" in assent[0]
            and scope.get("RestrictStartDate") <= "2010-01-05" and "2010-12-15" < scope.get("RestrictEndDate"),
            "Review section 28(3) and its historical currency")
    require(source_words(initial, "uksi/1998/3178")["article/3"] == ("The principal appointed day is 1st July 1999.",)
            and "come into force on the principal appointed day" in old["article/1"][0]
            and "Schedule 1 shall apply" in old["article/6/1"][0]
            and "listed in Schedule 2" in old["article/6/2"][0]
            and "shall cease to have effect on the day appointed" in old["article/8"][0]
            and "“Month” means calendar month" in text(order.root.find(".//*[@id='schedule-2']"))
            and "or provision of such an Act" in old["schedule/1/paragraph/2"][0]
            and "at the beginning of that day" in old["schedule/1/paragraph/2/a"][0]
            and "where no provision is made for its coming into force, when the Bill for the Act receives Royal Assent"
            in old["schedule/1/paragraph/2/b"][0], "Review the older order")
    checks = {
        "1/1/a": "receive Royal Assent on or after the day on which this Part comes into force",
        "1/1/c": "this Act.", "1/2/a": "provides otherwise", "1/2/b": "context of the Act or instrument",
        "1/6": "include references to a provision", "2/1": "where no provision is made",
        "2/2": "at the beginning of the day after the day on which the Bill for the Act receives Royal Assent",
        "3/1": "on a particular day", "3/2": "at the beginning of the day",
        "25/1": "listed in schedule 1", "55/1": "(S.I. 1999/1379) as the day on which the Order ceases",
        "55/2": "continue to apply on and after that day", "55/2/a": "received Royal Assent before that day",
        "58/2": "at the beginning of the day after the day on which the Bill for the Act receives Royal Assent",
        "58/3": "Parts 2, 4 and 5, and, in Part 6, section 55(3)",
    }
    require(all(v in new["section/" + k][0] for k, v in checks.items())
            and "day on which Part 1 comes into force" in new["section/55/1"][0]
            and "“month” means calendar month" in text(reform.root.find(".//*[@id='schedule-1']")),
            "Check the transition to Part 1")
    event = read_assent(reform)["day"]
    cutover = (date.fromisoformat(event) + timedelta(days=1)).isoformat()
    require((event, cutover) == ("2010-06-03", "2010-06-04"), "Review the cutover")
    return {"reform_assent": event, "cutover": cutover, "order_start": "1999-07-01",
            "assent_rule": assent[0], "order": {k: v[0].removesuffix("(") for k, v in old.items()
                                             if k in ("article/1", "article/6/1", "article/6/2", "article/8",
                                                      "schedule/1/paragraph/2", "schedule/1/paragraph/2/a",
                                                      "schedule/1/paragraph/2/b")},
            "reform": {f"section/{k}": new["section/" + k][0] for k in checks}}


def verify(sources):
    require(digest(ORIGINALS) == CAPTURE, "Review the pinned intake")
    captures = originals_2010.read(ORIGINALS)["acts"]
    require({k for k in captures if k.startswith("asp/")} == set(ACTS), "Scottish roster changed")
    docs = {k: pinned(sources, captures[k]["original"]) for k in ACTS}
    law = governing(sources, docs[REFORM])
    rows = {}
    for n, owner in enumerate(ACTS, 1):
        doc = docs[owner]
        title = originals_2010.identity(doc, owner, "enacted", captures[owner]["title"].removesuffix(" (repealed)"))
        event = read_assent(doc)
        day = event["day"]
        require(event["printed_dates"] == (day,) and day.startswith("2010-"), f"Recheck assent for {owner}")
        earlier = day < law["cutover"] and owner != REFORM
        require(earlier == (n <= 9), "Check the boundary")
        regime = EARLY if earlier else LATE
        words, authorities, headings = authority_passages(doc, owner)
        checked_parts(n, doc, words)
        clauses = checked_clocks(n, authorities, day)
        paths = DEFAULTS.get(n, [])
        default = {"scope": paths, "day": None, "authority": ORDER + "/schedule/1/paragraph/2/b" if earlier
                   else REFORM + "/section/2/2", "url": xml_url(ORDER, "made") if earlier else docs[REFORM].url}
        if paths:
            default["day"] = (date.fromisoformat(day) + timedelta(days=int(not earlier))).isoformat()
        require(bool(headings) == bool(clauses), "Recheck the Budget Act exception")
        rows[owner] = {"title": title, "day": day, "regime": regime, "default": default, "clauses": clauses,
                       "limits": limits(n, words, day), "original": captures[owner]["original"],
                       "body": partition(n, paths, clauses)}
    control = earlier_changes(sources)
    urls = [*PINS, control["changes_page"]["url"], *[v["url"] for v in control["definitions"]],
            *[doc.url for doc in docs.values()]]
    return {"law": law, "acts": rows, "intake_sha256": CAPTURE, "summary": summary(rows),
            "earlier_order_controls": control, "source_hashes": {url: sources.used[url] for url in sorted(urls)},
            "dependencies": {str(p): digest(p) for p in DEPENDENCIES}}


# Each recorded change to Schedule 2 was checked at its source to distinguish
# a change to the meaning of "month" from a change to another definition.
AMENDMENTS = {
    "uksi/2002/3135": ("made", "schedule-1-paragraph-43", "registered medical practitioner",
                       "5a95d04a9237ec04b7f5c2cb5f5a9a8172ff90d47990670c9f213bb75d966158"),
    "ukpga/2006/51/section/26": ("enacted", "section-26-3", "EEA agreement",
                                 "1373980df84303224cfe3b411d74f021bfa747af4009518bbed412882369c3e6"),
    "uksi/2004/1771": ("made", "schedule-paragraph-38", "nurses, midwives and health visitors",
                       "01b038d0dd87a1f16f07c4a77a1f28cd936185b7b9d5015f223d85ee8d1d3270"),
    "uksi/2002/881": ("made", "schedule-paragraph-17", "nurses, midwives and health visitors",
                      "0171f9a53e3d518dfcdd7babd32018ffcca4fc3e797bb30fb4b51383fb40b0ae"),
    "ssi/2005/572/article/35": ("made", "article-35", "civil partnership",
                                "d819faa9b6bf32375f8c8c2ba17c9d2fdf0cf1f683504c08000da1c0511e8e04"),
}


def earlier_changes(sources):
    feed = feed_for(sources, ORDER)
    require([p["sha256"] for p in feed["pages"]] == [CHANGES], "Check the changes to the earlier Order")
    rows = changes(sources, feed, ORDER)
    refs = [r["attributes"] for r in rows]
    require(Counter(r["AffectedProvisions"] for r in refs) == {
        "Order": 1, "Sch. 1 para. 4": 1, "Sch 1, para 13": 2, "Sch. 1 para. 16": 1, "Sch. 2": 5},
        "Review the older rule's change history")
    cessation, = [r for r in rows if r["attributes"]["AffectedProvisions"] == "Order"]
    require(cessation["affecting_path"] == ORDER + "/article/8" and cessation["type"] == "ceases to have effect",
            "Check article 8")
    modifications = {identifier(r["AffectingURI"]): r["AffectingProvisions"] for r in refs
                     if r["AffectedProvisions"] == "Sch. 2"}
    require(modifications == {"uksi/2002/3135": "Sch. 1 para. 43", "ukpga/2006/51": "s. 26(3)",
                              "uksi/2004/1771": "Sch. para. 38", "uksi/2002/881": "Sch. para. 17",
                              "ssi/2005/572": "art. 35"}, "Recheck the definition amendments")
    checks = []
    for location, (version, path, cue, sha) in AMENDMENTS.items():
        doc = pinned(sources, {"url": xml_url(location, version), "sha256": sha})
        provision, = doc.root.findall(f".//*[@id='{path}']")
        clause = text(provision)
        require("Schedule 2" in clause and "Acts of" in clause and "Order 1999" in clause and cue in clause
                and "month" not in clause.lower(), "Review the preserved meaning of month")
        checks.append({"url": doc.url, "provision": path, "subject": cue})
    return {"changes_page": feed["pages"][0], "definitions": checks,
            "entries": [{"id": r["EffectId"], "target": r["AffectedProvisions"], "type": r["Type"],
                         "source": identifier(r["AffectingURI"]), "location": r["AffectingProvisions"]}
                        for r in refs]}


def summary(rows):
    by_type = Counter()
    for row in rows.values():
        for _, _, count, index in row["body"]["bands"]:
            ref = row["body"]["references"][str(index)]
            kind = "default" if not index else ("dated" if row["clauses"][ref]["day"] else "appointment")
            by_type[kind] += count
    return {"sections": sum(r["body"]["sections"] for r in rows.values()),
            "units": sum(r["body"]["units"] for r in rows.values()), "units_by_route": dict(by_type),
            "clauses": sum(len(r["clauses"]) for r in rows.values()),
            "appointment_clauses": sum(c["day"] is None for r in rows.values() for c in r["clauses"].values()),
            "acts_using_default": sum(bool(r["default"]["scope"]) for r in rows.values())}


def proof(data):
    lines = ["import UKLaw.Interpretation.ScottishTiming2010", "",
             "open UKLaw UKLaw.Interpretation UKLaw.Interpretation.PrimaryInventory",
             "open UKLaw.Interpretation.ScottishTiming2010 UKLaw.Interpretation.PrimaryCommencement",
             "set_option maxHeartbeats 0", "set_option maxRecDepth 8192", ""]

    def check(expression):
        lines.append("example : " + expression + " := by decide +kernel")

    law = data["law"]
    check(f'SourceDates.scottishInterpretationAssent = {day_term(law["reform_assent"])}')
    check(f'Scope.scotlandCutover.day = {day_term(law["cutover"])}')
    check("regime false SourceDates.scottishInterpretationAssent = .savedOrder")
    check("regime false Scope.scotlandCutover.day = .reformPartOne")
    for owner in ACTS:
        row = data["acts"][owner]
        earlier = row["regime"] == EARLY
        route = "savedOrder" if earlier else "reformActItself" if owner == REFORM else "reformPartOne"
        day = day_term(row["day"])
        lines += ["", f"-- {owner}"]
        check(f"regime {str(owner == REFORM).lower()} {day} = .{route}")
        check(f'registeredRoute "{owner}" true (.day {day}) .unverified = .established (Regime.{route}.route)')
        if row["default"]["scope"]:
            check(f"start .{route} {day} .ruledOut .silent = "
                  f".established (.beginningOfDay {day_term(row['default']['day'])})")
        for path, c in row["clauses"].items():
            lines.append("-- " + path)
            rule = Rule(c["role"], c["kind"], c["value"])
            result = ("dated", rule.role, c["day"]) if c["day"] else ("delegatedAppointment",)
            check(f"readClause .scottishParliamentAct {day} .{rule.role} {lean_timing(rule)} .unconditional = "
                  + lean_outcome(result))
            if c["day"]:
                value = day_term(c["day"])
                check(f"start .{route} {day} .ruledOut (.specified {value}) = .established (.beginningOfDay {value})")
            else:
                check(f"start .{route} {day} .ruledOut .appointment = .needsEvidence .appointment")
        body = row["body"]
        indices = sorted(int(i) for i in body["references"])
        bands = ", ".join("⟨" + ", ".join(map(str, band)) + "⟩" for band in body["bands"])
        check(f'complete {body["sections"]} {body["split_at"]} {body["subsections"]} {indices} [{bands}] = true')
    row = data["acts"]["asp/2010/8"]
    start = day_term(row["day"])
    limit = row["limits"]["section/134/8"]["first_permitted_making"]
    before = (date.fromisoformat(limit) - timedelta(days=1)).isoformat()
    check(f"firstPermittedMaking {start} = {day_term(limit)}")
    check(f"satisfiesMakingLimit {start} .established (some {day_term(before)}) = .ruledOut")
    check(f"satisfiesMakingLimit {start} .established (some {day_term(limit)}) = .established")
    for finding, path in (("established", "section/31/3"), ("ruledOut", "section/31/5")):
        target = data["acts"]["asp/2010/11"]["clauses"][path]["day"]
        check(f"insertionDate .{finding} = .established {day_term(target)}")
    check("insertionDate .unverified = .needsEvidence .subjectMatter")
    check("complete 2 0 0 [0, 1] [⟨1, 0, 1, 0⟩, ⟨1, 0, 1, 1⟩] = false")
    check("complete 1 1 2 [1] [⟨1, 0, 1, 1⟩] = false")
    return "\n".join(lines) + "\n"


def display(path):
    if path.startswith("section/"):
        _, number, *sub = path.split("/")
        return number + "".join(f"({p})" for p in sub)
    if path.startswith("schedule/"):
        _, number, _, para = path.split("/")
        return f"Sch. {number} para. {para}"
    return path


def report(data):
    summary = data["summary"]
    rows = []
    for n, owner in enumerate(ACTS, 1):
        row = data["acts"][owner]
        link = row["original"]["url"].removesuffix("/data.xml")
        default = row["default"]
        implicit = ", ".join(map(display, default["scope"]))
        clocks = []
        for path, c in row["clauses"].items():
            scope = ", ".join(map(display, c["scope"]))
            if c.get("qualification"):
                scope += " (10C only)"
            clocks.append(f"[{display(path)}]({link.removesuffix('/enacted')}/{path}/enacted) "
                          f"applies to {scope} → {c['day'] or 'order'}")
        rows.append(f"| [{n}]({link}) | {row['day']} | {implicit + ' → ' + default['day'] if implicit else '—'} "
                    f"| {'<br>'.join(clocks) or '—'} |")
    table = "\n".join(rows)
    return f"""# When Scotland’s 2010 Acts were to commence

The 18 enacted Acts contain {summary['sections']:,} sections. Splitting section 55 of Act 10
and section 31 of Act 11 into their subsections gives {summary['units']:,} units of body text.
**148 have express date calculations, 34 use statutory defaults and 982 require an order.**
The last figure counts original directions to appoint a date. It does not say how many
appointments were subsequently made or how much legislation is in force today.

## Which law sets the default?

* **Acts 1–9.** The [1999 Order](https://www.legislation.gov.uk/uksi/1999/1379/made)
  began on the [principal appointed day](https://www.legislation.gov.uk/uksi/1998/3178/article/3/made),
  1 July 1999. Article 6 and [Schedule 1 paragraph 2](https://www.legislation.gov.uk/uksi/1999/1379/schedule/1/paragraph/2/made)
  give a silent provision the time of Royal Assent. Under [Scotland Act 1998 section 28(3)](https://www.legislation.gov.uk/ukpga/1998/46/section/28/2010-01-05)
  that is the beginning of the day the Letters Patent are recorded.
* **Act 10 itself.** Royal Assent was 3 June 2010. [Section 58](https://www.legislation.gov.uk/asp/2010/10/section/58/enacted)
  started Part 1 and the relevant parts of section 55 on **4 June 2010**. Parts 2, 4 and 5
  and section 55(3) require an order. Section 1(1)(c) includes this Act itself.
  [Section 55(1)–(2)](https://www.legislation.gov.uk/asp/2010/10/section/55/enacted)
  ends the earlier Order generally under article 8 and saves its application to earlier
  assents. The express section 58 rules resolve Act 10’s own start without choosing
  between competing defaults.
* **Acts 11–18.** Under [sections 1–3](https://www.legislation.gov.uk/asp/2010/10/part/1/enacted)
  a silent provision begins at the start of the day after Royal Assent, subject to contrary
  provision or context. Both regimes ordinarily start a specified day at its beginning.

## The enacted clauses

Numbers in the last two columns are sections unless labelled otherwise. “Remainder”
excludes the provisions separately identified in that row. “Order” records a power to
appoint. The table identifies the relevant timing rules and the body partition. Schedules
are outside the body counts. Two express schedule exceptions in Act 11 are also shown.

| 2010 asp | Royal Assent | Default scope and date | Clause, scope and outcome |
|---|---|---|---|
{table}

## Checks and boundaries

* The Budget Act’s financial year and its legal commencement answer separate questions.
  The original body and schedules have no commencement clause. Its assent-day start
  is 10 March 2010. For the other six Acts using a default, the scope is confined to
  the express exclusions in the table.
* [Act 8 section 134(8)](https://www.legislation.gov.uk/asp/2010/8/section/134/8/enacted)
  prevents making an order for sections 3, 130 or 131 or schedule 2 or 3 before
  28 April 2011. The proof tests both sides of that boundary. The five-year expiry and
  extension rules in subsections (3)–(6) do not supply a commencement day.
* [Act 11 schedule 2 paragraph 14](https://www.legislation.gov.uk/asp/2010/11/schedule/2/paragraph/14/enacted)
  inserts paragraphs 10B–10E. Only 10C has the special 1 August 2010 start.
  The other insertions fall in the 1 April 2011 remainder. An unidentified insertion
  receives neither date. Section 31(6) also falls in the remainder.
* A dated edition of the 1999 Order was unavailable. The [changes listing](https://www.legislation.gov.uk/changes/affected/uksi/1999/1379)
  returned ten entries, including the general cessation under article 8. None singles
  out Schedule 1 paragraph 2. Five affect Schedule 2. The five amending provisions were
  read separately and concern other definitions. The original definition of a calendar
  month is used for Acts 7 and 9. Act 12 uses Act 10 section 25 and schedule 1.
* The scope assignments are reviewed readings of pinned originals. Later amendments,
  detailed application and saving rules, the allocation of every schedule, the exercise
  of appointment powers and current legal status are outside this review.

The [source receipt](sources.json) records the exact clauses, scopes, commencement
authorities and hashes. In each body, the four numbers per band identify the first
section, first subsection (zero for a whole section), number of consecutive units and
clause reference. The [Lean checks](Checked.lean) verify the two routes, clock arithmetic,
guarded defaults and gap-free body partitions. They rely on the reader’s mapping of
words to rules. Replay with `python -m audit.scottish_timing_2010 --expect` uses the
captured inputs and compares the three output files byte for byte.
"""


def run(output=OUTPUT, expect=False):
    data = verify(OfficialSources(CACHE / "official", offline=True))
    with TemporaryDirectory() as temp:
        work = Path(temp)
        path = work / "Checked.lean"
        path.write_text(proof(data), encoding="utf-8")
        subprocess.run(["lake", "build", "UKLaw.Interpretation.ScottishTiming2010"], check=True)
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        data["proof_sha256"] = digest(path)
        json_file(work / "sources.json", data)
        (work / "README.md").write_text(report(data), encoding="utf-8")
        reference = OUTPUT if expect is True else expect
        for name in ("sources.json", "README.md", "Checked.lean"):
            raw = (work / name).read_bytes()
            if expect:
                require((reference / name).read_bytes() == raw, f"Scottish timing evidence changed at {name}")
            if not expect or output != reference:
                output.mkdir(exist_ok=True, parents=True)
                (output / name).write_bytes(raw)
    return data


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path, nargs="?", const=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["summary"])
