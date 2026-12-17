"""Verify the Welsh education order's nested omissions and inspection handover."""

import argparse
import json
import re
from datetime import date
from pathlib import Path

from .appointment_amendments import made_day, receipt
from .bulk import json_file
from .bulk_inputs import digest
from .clml import read_document
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import HTML, WELSH_EDUCATION_SCOPE, enabling_sources, source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import Order, Timing, citation_and_qualifier, condition, lean_list, lean_string, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier
from .welsh_education_periods import REVIEWED
from .welsh_education_repeal import ACT, ORDER, clause_days

INSPECTIONS = "ukpga/2000/21"
MEASURE = "mwa/2009/1"
EARLIER = "wsi/2023/919"
LEAN = Path("UKLaw/Legislation/WelshEducationScopeSources.lean")


def commencement_effects(sources: OfficialSources):
    feed = collect_feed(sources, f"/changes/affected/{ACT}/data.feed")
    require(feed["complete"], "The parent Act effects feed is incomplete")
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for effect in effects_in_entry(entry):
                if effect.get("Type") == "coming into force":
                    yield effect, page


def verify_effects(sources: OfficialSources, expected: set[tuple]) -> list[dict]:
    wanted = {p for p, _, _, _, _ in expected}
    found, records = set(), []
    for effect, page in commencement_effects(sources):
        target = effect.get("AffectedProvisions")
        if target not in wanted:
            continue
        stage, = effect.iter(META + "InForce")
        row = (target, identifier(effect.get("AffectingURI", "")), effect.get("AffectingProvisions"),
               stage.get("Date"), stage.get("Qualification"))
        found.add(row)
        records.append({"target": target, "citing_instrument": row[1], "clause": row[2],
                        "date": row[3], "qualifier": row[4], "feed_page": page["url"], "sha256": page["sha256"]})
    require(found == expected and len(records) == len(expected), "The recorded inspection or omission stages differ")
    return records


def compare_catalogue_dates(sources: OfficialSources) -> str:
    directory = WELSH_EDUCATION_SCOPE.parent
    ledger = json.loads((directory / "appointments.json").read_bytes())
    order, = (o for o in ledger["orders"] if o["item"] == ORDER)
    require(not order["unresolved"], "The catalogue's Welsh appointment review is incomplete")
    confirmed, differences = 0, []
    for effect, _ in commencement_effects(sources):
        if identifier(effect.get("AffectingURI", "")) != ORDER:
            continue
        clause = effect.get("AffectingProvisions", "")
        address = re.fullmatch(r"art\. (\d+)((?:\([a-z0-9]+\))*)", clause)
        require(address is not None, f"Unreadable official appointment address {clause}")
        locus = "/".join(("article", address[1], *re.findall(r"\(([^)]+)\)", address[2])))
        dates = {stage["day"] for stage in order["appointments"] if stage["clause"] == locus
                 or stage["clause"].startswith(locus + "/")}
        require(len(dates) == 1, f"The official record {clause} cannot be matched to a unique day")
        appointed, = dates
        stage, = effect.iter(META + "InForce")
        recorded = stage.get("Date")
        if recorded == appointed:
            confirmed += 1
        else:
            differences.append((clause, effect.get("AffectedProvisions"), recorded, appointed))
    reviewed = json.loads((directory / "welsh-education-repeal.json").read_bytes())
    require(differences == [("art. 26(1)", "Sch. 4 para. 6(3)(a)", reviewed["indexed_day"], reviewed["appointment_day"])],
            f"The official date discrepancies have changed: {differences}")
    return f"Compared {confirmed + len(differences)} official records by clause date. {confirmed} agree and article 26(1) differs."


def inspection_routes(capture, old_index, new_index) -> list[dict]:
    schedule = capture.root.find(f"./{LEG}Secondary/{LEG}Schedules")
    table, = schedule.iter(HTML + "table")
    rows = list(table.iter(HTML + "tr"))
    require([text(th) for th in rows[0].findall(HTML + "th")] ==
            ["Column 1 Provision of the 2000 Act", "Column 2 Provision of the Act"],
            "The inspection schedule identifies different legal sources")
    routes = []
    for row in rows[1:]:
        former, successor = row.findall(HTML + "td")
        old, = old_index.resolve(text(former))
        destinations = [text(c) for c in successor if text(c)] or [text(successor)]
        for wording in destinations:
            citation, qualifier = citation_and_qualifier(wording)
            new, = new_index.resolve(citation)
            condition_path = ""
            if qualifier:
                scope = re.fullmatch(r"where (section [0-9]+\(1\)) applies to the education or training which is the subject of the inspection",
                                     qualifier)
                require(scope is not None, f"Unsupported inspection condition {qualifier}")
                condition_path, = new_index.resolve(scope[1])
            routes.append({"former": old, "continues_under": new, "subject_condition": condition_path, "wording": wording})
    return routes


def continuing_rules(sources: OfficialSources, order: Order, handover: str) -> tuple[dict, dict]:
    clauses = ("article/8/2", "article/9/2", "article/10/2", "article/10/3", "article/11/2", "article/11/3",
               "article/12/2", "article/14", "article/15/1", "article/15/2")
    wording = {p: order.at(p) for p in clauses}
    require(all(printed_date(wording[p]) == (handover,) for p in clauses[:4]),
            "The local curriculum transfer dates differ")
    first, last = printed_date(wording["article/11/2"])
    require(printed_date(wording["article/11/3"]) == (first, last)
            and printed_date(wording["article/12/2"]) == (first, last, handover)
            and (date.fromisoformat(handover) - date.fromisoformat(last)).days == 1,
            "The guidance and consultation windows differ")
    report_start, report_end = printed_date(wording["article/14"])
    plan_end, = printed_date(wording["article/15/1"])
    require(report_end == last and report_start <= report_end < plan_end, "The reporting and planning dates differ")
    old_routes = {
        f"{INSPECTIONS}/section/33A": ("1",),
        f"{INSPECTIONS}/section/33C": ("2",),
        f"{INSPECTIONS}/section/33J": ("3",),
        "anaw/2015/3/section/10": ("1", "5", "6"),
        "ukpga/2005/18/section/21": ("1/a",),
        f"{INSPECTIONS}/section/87": (),
        "ukpga/1998/38/section/104": ("4A",),
    }
    former = {}
    for path, suffixes in old_routes.items():
        capture = sources.document(path, last)
        document = read_document(capture, last, include_prospective=True)
        targets = [f"{path}/{suffix}" for suffix in suffixes] if suffixes else [path]
        require(all(p in document.targets for p in targets), f"The source of a continuing rule needs review: {path}")
        former[path] = {**receipt(capture), "targets": targets}
    sources_used = {"clauses": wording, "former_provisions": former}
    dates = {"guidanceWindowStart": first, "lastDayBeforeHandover": last, "inspectionReportStart": report_start,
             "inspectionPlanYearEnd": plan_end}
    return sources_used, dates


def build(sources: OfficialSources) -> tuple[dict, str]:
    original = sources.document(ORDER, "made")
    parent = sources.document(ACT, "enacted")
    old = sources.document(INSPECTIONS, "enacted")
    measure = sources.document(MEASURE, "enacted")
    earlier = sources.document(EARLIER, AS_OF.isoformat())
    dated57 = sources.document(f"{ACT}/section/57", AS_OF.isoformat())
    require(original.digest == REVIEWED[ORDER], "The reviewed Welsh order has changed")
    index = provisions(parent)
    old_index = provisions(old)
    preamble, _ = enabling_sources(original)
    order = Order(ORDER, original, parent, index, preamble, date.fromisoformat(made_day(sources, original, ORDER)),
                  source_words(original, ORDER))
    earlier_words = source_words(earlier, EARLIER)
    first, = printed_date(" ".join(earlier_words["article/3"]))
    require(" ".join(earlier_words["article/3/bb"]) ==
            "section 57 (duty of the Chief Inspector to inspect and report), for the purposes of making regulations under that section;",
            "The earlier inspection powers were appointed for a different purpose")
    inspection_day, = clause_days(order.at("article/7/1"), "Section 57 (duty of the Chief Inspector to inspect and report) comes into force on ",
                                  " in so far as not already in force subject to the modification in paragraph (2).")
    transfer_day, day_before = clause_days(order.at("article/13"), "An inspection which is being carried out by the Chief Inspector immediately before ",
                                           " under a provision of the 2000 Act specified in the first column of the table in the Schedule to this Order "
                                           "continues to be carried out after ",
                                           " under the corresponding provision of the Act in the second column of that table.")
    require(transfer_day == inspection_day and (date.fromisoformat(transfer_day) - date.fromisoformat(day_before)).days == 1,
            "The inspection continuation and commencement dates do not align")
    notes = [text(n) for n in dated57.root.iter(LEG + "Commentary") if n.get("Type") == "I"]
    require(any("by W.S.I. 2026/62, art. 7(1)" in note and "in so far as not already in force" in note for note in notes),
            "The dated parent does not attribute the inspection commencement to the reviewed provision")
    routes = inspection_routes(original, old_index, index)
    require(len(routes) == 7 and len({r["former"] for r in routes}) == 6, "The inspection mapping differs")
    remainder = order.appointment("article/7/1", Timing(inspection_day, "namedDay", "article/7/1"), ["section 57"],
                                  [condition("subject to the modification in paragraph (2)", "article/7/1", "article/7/2")],
                                  remainder=True, notes=["article/7/2", "article/13"])
    remainder["wording"] = {p: order.at(p) for p in ("article/7/1", "article/7/2", "article/13")}
    omission_root = "article/3/b/ii"
    partial, entire = omission_root + "/aa", omission_root + "/bb"
    partial_words = order.at(partial)
    match = re.fullmatch(r"paragraph 3 of the Schedule to the Learning and Skills \(Wales\) Measure 2009 "
                         r"in so far as that paragraph relates to (.+) of the 2000 Act;", partial_words)
    require(match is not None and order.at(entire) == "paragraphs 4 to 8 of that Schedule;"
            and order.at(omission_root) == "paragraph 25(4) to the extent it omits—",
            "The nested Measure omissions have changed")
    require(source_words(parent, ACT)["schedule/4/paragraph/25/4"] ==
            ("In the Schedule (minor and consequential amendments), omit paragraphs 1 to 9.",),
            "The scope of the parent omission has changed")
    affected = list(old_index.resolve(match[1]))
    measure_index = provisions(measure)
    measure_words = source_words(measure, MEASURE)
    listed = " ".join(measure_words["schedule/paragraph/3"])
    require(listed.startswith("The sections are ") and listed.endswith("."), "The Measure's original subject list has changed")
    original_targets = old_index.resolve("sections " + listed.removeprefix("The sections are ").removesuffix("."))
    require(set(affected) < set(original_targets), "The new scope must cover a strict subset of the original subjects")
    whole_omissions = list(measure_index.resolve("paragraphs 4 to 8 of the schedule"))
    omission_day, = printed_date(order.at("article/3"))
    omissions = []
    for path in (partial, entire):
        appointment = order.appointment(path, Timing(omission_day, "namedDay", "article/3"),
                                        ["paragraph 25(4) of Schedule 4"], [condition(order.at(path), path)],
                                        notes=[omission_root])
        appointment["wording"] = {p: order.at(p) for p in ("article/3", "article/3/b", omission_root, path)}
        omissions.append(appointment)
    effects = verify_effects(sources, {
        ("s. 57", EARLIER, "art. 3(bb)", first, "for specified purposes"),
        ("s. 57", ORDER, "art. 7(1)", inspection_day, "in force in so far as not already in force"),
        ("Sch. 4 para. 25(4)", ORDER, "art. 3(b)(ii)", omission_day, "for specified purposes"),
    })
    continuing, dates = continuing_rules(sources, order, inspection_day)
    data = {"as_of": AS_OF.isoformat(), "order": receipt(original), "parent": receipt(parent), "measure": receipt(measure),
            "former_inspection_act": receipt(old), "earlier_inspection_appointment": receipt(earlier),
            "dated_parent": {**receipt(dated57), "notes": notes}, "inspection_routes": routes,
            "partial_measure_omission": "schedule/paragraph/3", "only_for_affected_provisions": affected,
            "whole_measure_omissions": whole_omissions, "effects": effects,
            "appointments": [*omissions, remainder], "reviewed_flags": [omission_root, "article/7/1"],
            "continuing_rules": continuing}
    continuing_days = "\n".join(f"def {name} : PlainDate := {day_term(value)}" for name, value in dates.items())
    route_rows = ",\n".join(f"  ⟨{lean_string(r['former'])}, {lean_string(r['continues_under'])}, {lean_string(r['subject_condition'])}⟩" for r in routes)
    lean = f"""-- Generated by python -m audit.welsh_education_scope --write.
import UKLaw.Core

namespace UKLaw.WelshEducationScopeSources

open Std.Time

def inspectionMakingRegulations : PlainDate := {day_term(first)}
def inspectionHandover : PlainDate := {day_term(inspection_day)}
def omissionDay : PlainDate := {day_term(omission_day)}
{continuing_days}

structure InspectionRoute where
  former : String
  successor : String
  scopeCase : String
deriving DecidableEq, Repr

def inspectionRoutes : List InspectionRoute := [
{route_rows}
]

def affectedPartsOfParagraph3 : List String := {lean_list(map(lean_string, affected))}
def wholeOmissions : List String := {lean_list(map(lean_string, whole_omissions))}

end UKLaw.WelshEducationScopeSources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    parser.add_argument("--compare-catalogue", action="store_true", help="compare official dates with the completed catalogue")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    if args.compare_catalogue:
        print(compare_catalogue_dates(sources))
        return
    result, lean = build(sources)
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean scope differs from the checked passages")
    result["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(WELSH_EDUCATION_SCOPE, result)
    else:
        require(json.loads(WELSH_EDUCATION_SCOPE.read_bytes()) == json.loads(json.dumps(result)), "The Welsh transition evidence has changed")
    print(f"Verified the inspection dates, {len(result['inspection_routes'])} inspection routes and the nested omissions.")


if __name__ == "__main__":
    main()
