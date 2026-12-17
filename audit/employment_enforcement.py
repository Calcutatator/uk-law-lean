"""Verify the staggered labour-market definitions and transitional rules."""

import argparse
import json
import re
from datetime import date, timedelta
from pathlib import Path

from .appointment_amendments import full_clause, made_day, matching_effects, receipt
from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import EMPLOYMENT_ENFORCEMENT, enabling_sources, source_words
from .employment_leave import ACT, ORDER, only_day
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import Order, Timing, citation_and_qualifier, condition, lean_list, lean_string, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier

SECOND = "uksi/2026/323"
AMENDMENT = "uksi/2026/954"
LEAN = Path("UKLaw/Legislation/EmploymentEnforcementSources.lean")


def definition_appointments(first: Order, second: Order, january: str, april: str) -> tuple[dict, list[str], list[str]]:
    root = "regulation/2/34/a"
    require(first.at("regulation/2/34") == "In section 151 (interpretation: general)—"
            and first.at(root) == "the following definitions in subsection (1)—",
            "The January definitions refer to a different subsection")
    named_paths = [p for p in first.words if p.rpartition("/")[0] == root]
    january_terms = []
    for path in named_paths:
        match = re.fullmatch(r"“([^”]+)”[,;]?", first.at(path))
        require(match is not None, f"Unresolved definition at {path}")
        january_terms.append(match[1])
    subsection, = [node for node in first.parent.root.iter(LEG + "P2")
                   if identifier(node.get("IdURI", "")) == f"{ACT}/section/151/1"]
    all_terms = [text(term) for term in subsection.iter(LEG + "Term")]
    require(len(january_terms) == len(set(january_terms)) == 11 and set(january_terms) < set(all_terms)
            and "labour market offence" in all_terms and "labour market offence" not in january_terms,
            "The selected and remaining definitions have changed")
    linked_paths = ("regulation/4/1", "regulation/4/2", "regulation/4/51", "regulation/7/1",
                    "regulation/7/2/a", "regulation/7/2/b")
    special = second.at("regulation/4/51")
    require(special == "Section 151 (interpretation: general), in so far as not already in force, except that the definition of "
                       "“labour market offence” is to be commenced only in so far as it relates to the specified labour market legislation.",
            "The special scope of the labour market offence definition has changed")
    requires_transition = condition("subject to the transitional provisions in regulation 7", "regulation/4/1", "regulation/7/1")
    first_reading = first.appointment(root, Timing(january, "dayAfterMaking", "regulation/2/1"), ["section 151(1)"],
                                     [condition("the query concerns one of the eleven listed definitions", root, *named_paths)])
    first_reading["wording"] = {p: first.at(p) for p in ("regulation/2/1", "regulation/2/34", root, *named_paths)}
    second_readings = [
        second.appointment("regulation/4/51", Timing(april, "namedDay", "regulation/4/1"), ["section 151"],
                           [requires_transition, condition("the query concerns the definition of “labour market offence”",
                                                          "regulation/4/51", holds=False)], remainder=True),
        second.appointment("regulation/4/51/labour-market-offence", Timing(april, "namedDay", "regulation/4/1"),
                           ["section 151(1)"], [requires_transition,
                           condition("the query concerns the definition of “labour market offence”", "regulation/4/51"),
                           condition("the query relates to the specified labour market legislation", "regulation/4/2", "regulation/4/51")],
                           remainder=True),
    ]
    for reading in second_readings:
        reading["wording"] = {p: second.at(p) for p in linked_paths}
    orders = {
        first.item: {"capture": receipt(first.capture), "reviewed_flags": [root], "appointments": [first_reading]},
        second.item: {"capture": receipt(second.capture), "reviewed_flags": ["regulation/4/51"], "appointments": second_readings},
    }
    return orders, january_terms, all_terms


def specified_laws(order: Order) -> list[str]:
    match = re.fullmatch(r"In this regulation— “specified labour market legislation” means the labour market legislation "
                         r"listed in (.+) of Part 1 of Schedule 7 to the 2025 Act\.", order.at("regulation/4/2"))
    require(match is not None, "The specified labour market legislation definition changed")
    provision, restriction = citation_and_qualifier(match[1], "schedule/7/part/1")
    require(not restriction, "Unresolved restriction on the specified legislation")
    paths = list(order.index.resolve(provision))
    require(set(paths) <= set(order.index.parts["schedule/7/part/1"]), "Specified legislation crosses the Part 1 boundary")
    actual = order.at("regulation/4/52")
    require(actual.endswith(f", {match[1]}."), "The April appointments and the specified legislation have different scope")
    return paths


def supporting_effects(sources: OfficialSources, january: str, april: str) -> dict:
    feed = collect_feed(sources, f"/changes/affected/{ACT}/data.feed")
    require(feed["complete"], "The Employment Rights Act effects feed is incomplete")
    expected = {("s. 151(1)", ORDER, "reg. 2(34)(a)", january, "for specified purposes"),
                ("s. 151(2)(5)", ORDER, "reg. 2(34)(b)", january, "wholly in force"),
                ("s. 151(1)(3)(4)", SECOND, "reg. 4(1)(2)(51)", april, "for specified purposes"),
                ("s. 6(1)", ORDER, "reg. 2(2)(f)", january, "for specified purposes")}
    targets = {record[0] for record in expected}
    found, rows = set(), []
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for record in effects_in_entry(entry):
                target = record.get("AffectedProvisions", "")
                if target not in targets or record.get("Type") != "coming into force":
                    continue
                stage, = record.iter(META + "InForce")
                row = (target, identifier(record.get("AffectingURI", "")), record.get("AffectingProvisions"),
                       stage.get("Date"), stage.get("Qualification"))
                found.add(row)
                rows.append({"target": target, "instrument": row[1], "clause": row[2],
                             "day": row[3], "qualification": row[4], "record": record.get("URI")})
    require(found == expected and len(rows) == len(expected), "The recorded definition or zero-hours appointments changed")
    return {"feed": feed, "records": rows}


def build(sources: OfficialSources) -> tuple[dict, str]:
    parent = sources.document(ACT, "enacted")
    index = provisions(parent)
    orders = []
    for item in (ORDER, SECOND):
        original = sources.document(item, "made")
        dated = sources.document(item, AS_OF.isoformat())
        preamble, references = enabling_sources(original)
        require(ACT in references and "159(3)" in preamble, f"Unexpected appointment authority in {item}")
        made = date.fromisoformat(made_day(sources, original, item))
        orders.append(Order(item, dated, parent, index, preamble, made, source_words(dated, item)))
    first, second = orders
    require("day after the day on which these Regulations are made" in first.at("regulation/2/1"),
            "The earliest definitions have an unexpected timing rule")
    january = (first.made + timedelta(days=1)).isoformat()
    april = only_day(second.at("regulation/4/1"))
    scoped, early_terms, all_terms = definition_appointments(first, second, january, april)
    laws = specified_laws(second)
    amendment = sources.document(AMENDMENT, "made")
    amendment_words = source_words(amendment, AMENDMENT)
    instruction, = amendment_words["regulation/5"]
    reference = re.fullmatch(r"In regulation 7\(2\) of the (.+), in the opening words, for “paragraph” substitute “regulation”\.",
                             instruction)
    require(reference is not None and second.at("regulation/7/2") == "Where this regulation applies—",
            "The amendment to the zero-hours transition needs review")
    named_title = reference[1]
    actual_title = second.at("regulation/1/1").removeprefix("These Regulations may be cited as the ").removesuffix(".")
    roots = [n for n in amendment.root.iter(LEG + "P1") if identifier(n.get("IdURI", "")) == f"{AMENDMENT}/regulation/5"]
    amendment_clause, = roots
    names = {node.get("Ref") for node in amendment_clause.iter(LEG + "FootnoteRef")}
    notes = [n for n in amendment.root.iter(LEG + "Footnote") if n.get("id") in names]
    cited_ids = {identifier(r.get("URI", "")).removesuffix("/contents") for n in notes for r in n.iter(LEG + "Citation")}
    require(cited_ids == {SECOND} and named_title != actual_title
            and named_title.replace("Transitional and Savings Provisions", "Transitional and Saving Provisions") == actual_title,
            "The reviewed title or citation has changed")
    correction, = matching_effects(sources, SECOND, AMENDMENT, {("reg. 7(2)", "word substituted")},
                                   affecting_clause="reg. 5")["effects"]
    require(second.at("regulation/7/1") == "This regulation applies before section 6(1) of the 2025 Act comes fully into force."
            and "until the coming into force of any regulations made under section 26CA of the 2002 Act" in second.at("regulation/8/1")
            and only_day(second.at("regulation/8/1")) == april, "A transition uses a different end condition")
    previous = sources.document("ukpga/2002/30/section/26CA", AS_OF.isoformat())
    zero_hours = sources.document(f"{ACT}/section/6", AS_OF.isoformat())
    sec151 = sources.document(f"{ACT}/section/151", AS_OF.isoformat())
    data = {"as_of": AS_OF.isoformat(), "parent": receipt(parent), "instruments": scoped,
            "january_definitions": early_terms, "section_151_definitions": all_terms, "specified_legislation": laws,
            "scope_wording": {p: second.at(p) for p in ("regulation/4/1", "regulation/4/2", "regulation/4/52")},
            "transitions": {p: full_clause(second.capture, p) for p in ("regulation/7", "regulation/8")},
            "transition_correction": {**receipt(amendment), "effect": correction, "instruction": instruction,
                                      "named_title": named_title, "actual_title": actual_title,
                                      "citation_target": SECOND, "footnote": " ".join(map(text, notes))},
            "dated_zero_hours": receipt(zero_hours), "dated_definitions": receipt(sec151),
            "dated_police_reform_power": receipt(previous), "effects": supporting_effects(sources, january, april)}
    return data, f"""-- Generated by python -m audit.employment_enforcement --write.
import UKLaw.Core

namespace UKLaw.EmploymentEnforcementSources

open Std.Time

def earlierDefinitionsDay : PlainDate := {day_term(january)}
def enforcementDay : PlainDate := {day_term(april)}
def earlierDefinitions : List String := {lean_list(map(lean_string, early_terms))}
def definitionNames : List String := {lean_list(map(lean_string, all_terms))}
def specifiedLegislation : List String := {lean_list(map(lean_string, laws))}
def titleInAmendingClause : String := {lean_string(named_title)}
def titleInCitationClause : String := {lean_string(actual_title)}

end UKLaw.EmploymentEnforcementSources
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    result, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean facts differ from their checked passages")
    result["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(EMPLOYMENT_ENFORCEMENT, result)
    else:
        require(json.loads(EMPLOYMENT_ENFORCEMENT.read_bytes()) == json.loads(json.dumps(result)), "The enforcement evidence has changed")
    print(f"Verified the labour-market definitions, {len(result['specified_legislation'])} specified provisions and transition wording.")


if __name__ == "__main__":
    main()
