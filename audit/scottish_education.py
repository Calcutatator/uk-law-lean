"""Reconcile Scottish education commencement, handovers and published references."""

import argparse
import json
import re
import subprocess
from datetime import date
from pathlib import Path

from .appointment_amendments import full_clause, made_day, note_rows, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import SCOTTISH_EDUCATION, enabling_sources, parent_title, read_appointments, source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import Order, Timing, lean_string, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier

ACT = "asp/2025/11"
EARLIER = "ssi/2025/351"
ORDER = "ssi/2026/2"
DISSOLUTION = "ssi/2026/83"
COUNCIL = "ssi/2026/36"
CROSS_BORDER = "uksi/2025/1350"
LEAN = Path("UKLaw/Legislation/ScottishEducationSources.lean")
PRINTED = {
    2: ("c3867c750e6ce7f2180e15798a850c845958201e9676e0d7d8b206c60768c5c9", "Section 16(3)(iv)(B)"),
    83: ("451f758eeefb50066f5bc6019ed030dba01d2e12ae0ef144055959419d0dc0f1", "Regulation 2(3) provides"),
}


def checked_print() -> dict:
    printed = {}
    for number, (fingerprint, phrase) in PRINTED.items():
        path = CACHE / "scottish-education-2026" / f"ssi{number}.pdf"
        require(digest(path) == fingerprint, f"The printed instrument S.S.I. 2026/{number} needs review")
        converted = subprocess.run(["pdftotext", "-layout", str(path), "-"], check=True, capture_output=True, text=True).stdout
        require(phrase in " ".join(converted.split()), f"The printed reference differs in S.S.I. 2026/{number}")
        printed[str(number)] = {"url": f"https://www.legislation.gov.uk/ssi/2026/{number}/pdfs/ssi_2026{number:04d}_en.pdf",
                                "sha256": fingerprint, "phrase": phrase}
    return printed


def effect_records(sources: OfficialSources) -> tuple[dict, list[dict]]:
    feed = collect_feed(sources, f"/changes/affected/{ACT}/data.feed")
    require(feed["complete"], "The Education (Scotland) Act 2025 effect records are incomplete")
    rows = []
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for record in effects_in_entry(entry):
                actor = identifier(record.get("AffectingURI", ""))
                if actor not in {EARLIER, ORDER, DISSOLUTION, CROSS_BORDER}:
                    continue
                stage, = record.iter(META + "InForce")
                rows.append({"actor": actor, "target": record.get("AffectedProvisions"), "clause": record.get("AffectingProvisions"),
                             "effect": record.get("Type"), "day": stage.get("Date"), "scope": stage.get("Qualification"),
                             "uri": record.get("URI"), "page": page["url"], "sha256": page["sha256"]})
    return feed, rows


def expected_schedule_labels(targets: list[str]) -> set[str]:
    labels = set()
    grouped = {("1", "11"): (set(range(1, 8)) | {9, 10, 11}, "(1)-(7)(9)-(11)"),
               ("1", "12"): (set(range(1, 8)) | {9, 10}, "(1)-(7)(9)(10)")}
    children = {key: set() for key in grouped}
    for path in targets:
        if "/part/" in path:
            continue
        schedule, number, *suffix = re.fullmatch(r"schedule/(\d+)/paragraph/(\d+)(.*)", path).groups()
        components = suffix[0].strip("/").split("/") if suffix[0] else []
        if (schedule, number) in children:
            require(len(components) == 1 and components[0].isdigit(), f"Unexpected grouped paragraph {path}")
            children[(schedule, number)].add(int(components[0]))
        else:
            labels.add(f"sch. {schedule} para. {number}" + "".join(f"({component})" for component in components))
    for key, selected in children.items():
        if selected:
            expected, suffix = grouped[key]
            require(selected == expected, f"The scope of schedule {key[0]} paragraph {key[1]} disagrees with the recorded effect")
            labels.add(f"sch. {key[0]} para. {key[1]}{suffix}")
    return labels


def build(sources: OfficialSources) -> tuple[dict, str]:
    printed = checked_print()
    as_of = AS_OF.isoformat()
    parent = sources.document(ACT, "enacted")
    index = provisions(parent)
    revised_index = provisions(sources.document(ACT, as_of))
    first = sources.document(EARLIER, "made")
    original = sources.document(ORDER, "made")
    final = sources.document(DISSOLUTION, "made")
    council = sources.document(COUNCIL, "made")
    uk = sources.document(CROSS_BORDER, "made")
    changes = {item: collect_feed(sources, f"/changes/affected/{item}/data.feed") for item in (ORDER, DISSOLUTION, COUNCIL, CROSS_BORDER)}
    require(all(feed["complete"] and feed["unique_entries"] == 0 for feed in changes.values()),
            "Later effects on the reviewed instruments require reconciliation")
    preamble, enabling = enabling_sources(original)
    require(ACT in enabling, "The second commencement order has a different authority")
    order = Order(ORDER, original, parent, index, preamble, date.fromisoformat(made_day(sources, original, ORDER)), source_words(original, ORDER))
    staged, flags = read_appointments(order, parent_title(parent))
    resolved = {stage["clause"]: stage for stage in staged}
    reviewed = ("regulation/1/2", "regulation/1/3", "regulation/1/4", "regulation/2/8", "regulation/10/1", "regulation/10/2")
    require({flag["clause"] for flag in flags} == set(reviewed), "The outstanding Scottish education clauses have changed")
    own_rules = {"regulation/1/2": "Regulations 3 and 10", "regulation/1/3": "Regulations 7, 8 and 9",
                 "regulation/1/4": "Regulations 4, 5 and 6"}
    own_dates = {}
    for path, target in own_rules.items():
        wording = order.at(path)
        require(wording.startswith(target + " come into force on "), f"The internal appointment at {path} has changed")
        own_dates[path], = printed_date(wording)
    february, march, april = own_dates.values()
    january = resolved["regulation/2/1"]["day"]
    require(resolved["regulation/2/1"]["included"] == ["section/9"], "January appoints a different enabling provision")
    require(ACT in enabling_sources(council)[1] and "powers conferred by section 9 of" in enabling_sources(council)[0]
            and "The Strategic Advisory Council is established" in text_at(council, "regulation/3"), "The statutory trigger has different authority")
    march_trigger, = printed_date(text_at(council, "regulation/1"))
    require(january <= made_day(sources, council, COUNCIL) < march_trigger, "The council regulations precede their enabling power or follow commencement")
    require(order.at("regulation/2/8").startswith("The day on which regulations made under section 9 of the Act come into force")
            and "section 8(1) and (2)" in order.at("regulation/2/8") and order.at("regulation/2/8").endswith("for all remaining purposes."),
            "The Council trigger has a different scope")
    trigger_stage = order.appointment("regulation/2/8", Timing(march_trigger, "namedDay", "regulation/2/8"),
                                      ["section 8(1) and (2)"], remainder=True)
    trigger_stage["wording"] = {"regulation/2/8": order.at("regulation/2/8")}
    trigger_stage["trigger_source"] = receipt(council)

    final_order = Order(DISSOLUTION, final, parent, index, enabling_sources(final)[0],
                        date.fromisoformat(made_day(sources, final, DISSOLUTION)), source_words(final, DISSOLUTION))
    final_stages, final_flags = read_appointments(final_order, parent_title(parent))
    require(len(final_stages) == 3 and not final_flags, "One of the dissolution order's three table rows needs review")
    dissolution, = {stage["day"] for stage in final_stages if stage["included"] == ["section/60"]}
    first_day, = printed_date(text_at(first, "regulation/2/1"))
    require(first_day < january < february < dissolution < march < march_trigger < april <= as_of, "The order of starts has changed")
    require(printed_date(order.at("regulation/10/1")) == (february,) and printed_date(order.at("regulation/10/2")) == (february,)
            and "ending immediately before section 60 of the Act comes into force" in order.at("regulation/10/2"),
            "The temporary definition uses a different boundary")
    require("the day on which section 60 comes into force" in full_clause(parent, "section/61/5")
            and "despite subsection (4)" in text_at(uk, "article/3") and "otherwise than in or as regards Scotland" in text_at(uk, "article/3")
            and "the same day as section 61" in text_at(uk, "article/1/6"), "The cross-border handover has a different scope")
    require("the date on which this paragraph comes into force" in text_at(parent, "schedule/3/paragraph/1")
            and "the day before the transfer date" in text_at(parent, "schedule/3/paragraph/2/4/b")
            and "not to be treated for any purpose as being dismissed" in text_at(parent, "schedule/3/paragraph/2/5"),
            "The statutory staff transfer or its exceptions have changed")
    scope_paths = ("schedule/part/1/table/row/29", "schedule/part/1/table/row/30", "schedule/part/1/table/row/31", "schedule/part/2/table/row/28")
    feed, rows = effect_records(sources)
    scoped_rows = []
    for path in scope_paths:
        stage = resolved[path]
        expected = expected_schedule_labels(stage["included"])
        schedule_id, = {label.split()[1] for label in expected}
        clause = "reg. 2(4)(5) sch. Pt. 2" if path.startswith("schedule/part/2/") else "reg. 2(2)(3) sch. Pt. 1"
        matched = [row for row in rows if row["actor"] == ORDER and row["clause"] == clause and row["target"].startswith(f"sch. {schedule_id} para. ")]
        require(len(matched) == len(expected) and {(r["target"], r["day"], r["scope"]) for r in matched} ==
                {(label, stage["day"], "wholly in force") for label in expected}, f"Official effects differ for {path}")
        scoped_rows.extend(matched)
    expected_context = {(ORDER, "s. 9", "wholly in force", january), (ORDER, "s. 61", "wholly in force", february),
                        (DISSOLUTION, "s. 60", "wholly in force", dissolution), (CROSS_BORDER, "s. 61(4)", "wholly in force", february),
                        (EARLIER, "sch. 3 para. 5", "wholly in force", first_day)}
    require(expected_context <= {(r["actor"], r["target"], r["scope"], r["day"]) for r in rows}, "Supporting commencement or application dates differ")
    council_effect, = [r for r in rows if r["actor"] == ORDER and r["clause"] == "reg. 2(8)" and r["target"] == "s. 8(1)(2)"]
    require(council_effect["day"] == february and council_effect["scope"] == "coming into force in accordance with",
            "The recorded date for the qualified section 8 effect has changed")
    current8 = sources.document(f"{ACT}/section/8", as_of)
    annotation = [text(node) for node in current8.root.iter(LEG + "Commentary") if node.get("Type") == "I" and "reg. 2(8)" in text(node)]
    require(len(annotation) == 1 and "in force at 1.2.2026" in annotation[0], "The dated section 8 annotation uses a different date")
    council_note_rows = [r for r in note_rows(final) if r[0] in ("Section 8(1)", "Section 8(2) (for all remaining purposes)")]
    require(len(council_note_rows) == 2 and all(printed_date(r[1]) == (march_trigger,) and r[2] == "S.S.I. 2026/2" for r in council_note_rows),
            "The published earlier-order note has a different authority or date")

    cited = "section/16/3/iv/B"
    charter = "section/16/3/a/iv/B"
    require("Section 16(3)(iv)(B)" in order.at("regulation/3") and "first corporate plan" in order.at("regulation/3")
            and cited not in index.paths and cited not in revised_index.paths and charter in index.paths and charter in revised_index.paths
            and "the expectations set out in its charters" in text_at(parent, charter), "The corporate plan reference now resolves or changed its wording")
    note = " ".join(text(n) for n in final.root.iter(LEG + "ExplanatoryNotes"))
    require("Regulation 2(3) provides" in note and "regulation/2/3" not in final_order.words
            and "column 3 of that table" in final_order.at("regulation/2/2"), "The explanatory citation has changed")

    transitions = {f"regulation/{n}": full_clause(original, f"regulation/{n}") for n in range(3, 11)}
    for number, old in ((7, ("66B(2)", "66C(1)", "66D(1)", "66D(10)")), (8, ("10A", "10B(1)", "10C(1)", "10C(10)"))):
        wording = transitions[f"regulation/{number}"]
        require(all(f"section {clause}" in wording for clause in (*old, "55(2)", "38(1)", "56(1)", "57(1)", "57(8)"))
                and "have not yet served a preliminary notice" in wording, f"The enforcement handover changed in regulation {number}")
    require("paragraphs 21, 22 and 27" in transitions["regulation/9"] and "immediately before 1 March 2026" in transitions["regulation/9"],
            "The Chief Inspector reference savings have changed")
    require(all(printed_date(transitions[f"regulation/{n}"]) == (april,) for n in (5, 6)), "The report start boundary differs")
    report_end, = printed_date(transitions["regulation/4"])
    require("Section 17(3)(b) and (4)" in transitions["regulation/4"], "The first annual report excludes different content")
    dates = {"memberAppointmentDay": first_day, "councilPowerDay": january, "qualificationsTransferDay": february,
             "authorityDissolutionDay": dissolution, "inspectionHandoverDay": march, "councilEstablishedDay": march_trigger,
             "reportingDay": april, "firstAnnualReportYearEnd": report_end, "recordedCouncilRemainderDay": council_effect["day"]}
    candidates = [path for path in revised_index.paths if path.startswith("section/16/3/")]
    declarations = "\n".join(f"def {name} : PlainDate := {day_term(value)}" for name, value in dates.items())
    paths = ", ".join(lean_string(path) for path in candidates)
    data = {"as_of": as_of, "order": receipt(original), "parent": receipt(parent), "earlier_order": receipt(first), "final_order": receipt(final),
            "council_order": receipt(council), "cross_border_order": receipt(uk), "changes": changes, "printed": printed,
            "checked_appointments": [trigger_stage], "reviewed_transitional_clauses": [{"clause": p, "wording": order.at(p)} for p in reviewed],
            "transitions": transitions, "effects_feed": feed, "verified_scope_records": scoped_rows, "council_effect_date": council_effect,
            "section8": receipt(current8), "section8_annotation": annotation[0], "council_earlier_order_note": council_note_rows,
            "explanatory_citation": {"printed": "regulation/2/3", "operative": "regulation/2/2"},
            "corporate_plan_citation": {"printed": cited, "matching_provision": charter, "dated": receipt(sources.document(f"{ACT}/section/16", as_of))},
            "dates": dates}
    lean = f"""-- Generated by python -m audit.scottish_education --write.
import UKLaw.Core

namespace UKLaw.ScottishEducationSources

open Std.Time

{declarations}

def citedCharterPath : String := {lean_string(cited)}
def matchingCharterPath : String := {lean_string(charter)}
def corporatePlanSubparagraphs : List String := [{paths}]

end UKLaw.ScottishEducationSources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    data, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean Scottish education facts differ from their checked passages")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(SCOTTISH_EDUCATION, data)
    else:
        require(json.loads(SCOTTISH_EDUCATION.read_bytes()) == json.loads(json.dumps(data)), "The Scottish education evidence has changed")
    print(f"Verified {len(data['verified_scope_records'])} schedule effects, the Council trigger, the handovers and the published references.")


if __name__ == "__main__":
    main()
