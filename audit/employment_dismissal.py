"""Verify dismissal transition dates, limits and individually reviewed judgments."""

import argparse
import json
import re

from pathlib import Path

from .appointment_amendments import full_clause, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .clml import HTML
from .collect_effects import collect_feed
from .commencement_catalogue import EMPLOYMENT_DISMISSAL
from .employment_leave import effects
from .judgment_sources import verify_judgment_capture
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import lean_string, provisions, require, text
from .sources import CACHE, OfficialSources

ORDER = "uksi/2026/559"
ACT = "ukpga/2025/36"
ERA = "ukpga/1996/18"
NI = "nisi/1996/1919"
LEAN = Path("UKLaw/Legislation/EmploymentDismissalSources.lean")
JUDGMENT_CACHE = CACHE / "employment-dismissal-2026"

JUDGMENTS = (
    {"file": "gisda.pdf", "citation": "[2010] UKSC 41", "printed_date": "13 October 2010",
     "url": "https://supremecourt.uk/uploads/uksc_2009_0157_judgment_7970ccd4ea.pdf",
     "sha256": "cec752bf3e47dae6ae764ef8dfceb1e1980d96d0e647f0c4294a5c1dde8eb89d",
     "pins": [
         {"page": 3, "location": "paragraph 5, dispatch", "phrase": "Thursday, 30 November"},
         {"page": 7, "location": "paragraph 12, reviewed fact", "phrase": "until 4 December 2006"},
         {"page": 16, "location": "paragraph 41", "phrase": "the reasonable chance of finding out that he has been dismissed"},
     ]},
    {"file": "haywood.pdf", "citation": "[2018] UKSC 22", "printed_date": "25 April 2018",
     "url": "https://supremecourt.uk/uploads/uksc_2017_0074_judgment_4a88e72688.pdf",
     "sha256": "41dc5c186f0b1afd1d0badf845a85cca6918bfd25970b9fdf2d4dc7f3d073533",
     "pins": [
         {"page": 16, "location": "paragraph 39(5)", "phrase": "make express provision in the contract"},
         {"page": 16, "location": "paragraph 40", "phrase": "only on 27 April 2011 that the letter came to the attention"},
     ]},
    {"file": "wileman.pdf", "citation": "UKEAT/0256/17/LA", "printed_date": "4 July 2018",
     "url": "https://assets.publishing.service.gov.uk/media/5b3cb062e5274a37893e3853/Lancaster_and_Duke_Ltd_v_Ms_V_Wileman_UKEAT_0256_17_LA.pdf",
     "sha256": "24d628e2d6eaabdab0077d370feed102758d4faa76a0284e2fc6071f3c699707",
     "pins": [
         {"page": 21, "location": "paragraph 34", "phrase": "subject to the employer’s right to give no notice"},
         {"page": 24, "location": "paragraph 39, remittal", "phrase": "so clear that I can be sure there is only one answer"},
     ]},
)


def amount_row(capture) -> tuple[int, int]:
    for row in capture.root.iter(HTML + "tr"):
        cells = [text(cell) for cell in row.findall(HTML + "td")]
        if len(cells) == 4 and cells[0].startswith("Section 124(1ZA)(a) of the 1996 Act"):
            amounts = re.findall(r"£([\d,]+)", " ".join(cells[2:]))
            require(len(amounts) == 2, f"Unexpected award-limit row in {capture.url}")
            return tuple(int(amount.replace(",", "")) for amount in amounts)
    raise ValueError(f"Award-limit row missing in {capture.url}")


def build(sources: OfficialSources) -> tuple[dict, str]:
    snapshot = AS_OF.isoformat()
    for judgment in JUDGMENTS:
        verify_judgment_capture(judgment, JUDGMENT_CACHE)
    order = sources.document(ORDER, "made")
    require(order.digest == "ea8734a88232cf76a76e119e2004c139f782fdda047f192be1aeef87cf50a7c7",
            "The reviewed dismissal order has changed")
    changes = collect_feed(sources, f"/changes/affected/{ORDER}/data.feed")
    require(changes["complete"] and changes["unique_entries"] == 0, "The dismissal order has recorded changes to reconcile")
    parent = sources.document(ACT, "enacted")
    early, = printed_date(text_at(order, "regulation/2"))
    general, = printed_date(text_at(order, "regulation/3"))
    require(early <= snapshot < general, "Reconcile the current commencement stages before publishing an updated receipt")
    clauses = {f"regulation/{n}": full_clause(order, f"regulation/{n}") for n in range(2, 5)}
    require("section 25(5)" in clauses["regulation/2"] and "to the extent that it relates to the provision specified in paragraph (b)" in clauses["regulation/2"]
            and "paragraph 5 of Schedule 3" in clauses["regulation/2"], "The first appointment has a different scope")
    require("section 25, to the extent not already in force" in clauses["regulation/3"]
            and "subject to the transitional and saving provisions in regulation 4" in clauses["regulation/3"],
            "The January remainder has another scope")
    guard = text_at(order, "regulation/4/1")
    require(guard == "The amendments made by section 25(2) and (3) of, and paragraphs 1(2), 1(3)(a), 1(4) to (7), 1(9), 2(3) and 4 of Schedule 3 to, the 2025 Act—",
            "The list of case-specific savings has changed")
    guarded = ["section/25/2", "section/25/3", "schedule/3/paragraph/1/2", "schedule/3/paragraph/1/3/a"]
    guarded.extend(f"schedule/3/paragraph/1/{n}" for n in (4, 5, 6, 7, 9))
    guarded.extend(["schedule/3/paragraph/2/3", "schedule/3/paragraph/4"])
    parent_index = provisions(parent)
    require(all(path in parent_index.paths for path in guarded), "Some guarded amendments were not found in the enacted Act")
    require(printed_date(text_at(order, "regulation/4/1/a")) == (general,)
            and printed_date(text_at(order, "regulation/4/1/b")) == (general,)
            and "sections 95 and 97" in text_at(order, "regulation/4/2"), "The case boundary or definition cross-reference has changed")
    require("amendment made by section 25(4)" in text_at(order, "regulation/4/3")
            and "does not affect any regulations made under subsection (5) of section 209" in text_at(order, "regulation/4/3"),
            "The saving for existing regulations differs")
    appointments = effects(sources, {
        ("s. 25(1)-(4)", "reg. 3(a)", general, "wholly in force"),
        ("s. 25(5)", "reg. 2(a)", early, "for specified purposes"),
        ("s. 25(5)", "reg. 3(a)", general, "in force in so far as not already in force"),
        ("Sch. 3 para. 5", "reg. 2(b)", early, "wholly in force"),
        *((f"Sch. 3 para. {n}", "reg. 3(b)", general, "wholly in force") for n in range(1, 5)),
    }, order=ORDER)

    sections = {str(n): sources.document(f"{ERA}/section/{n}", snapshot)
                for n in (86, 92, 95, 97, 108, 111, 119, 124, "205A", 209, 211, 212, 227)}
    ni = {str(n): sources.document(f"{NI}/article/{n}", snapshot) for n in (23, 118, 127, 129, 140, 153)}
    for path in ("section/97/2", "section/97/4"):
        require("for the purposes of sections 108(1), 119(1) and 227(3)" in full_clause(sections["97"], path),
                "A notice extension has a different purpose in the 1996 Act")
    for path in ("article/129/2", "article/129/4"):
        require("for the purposes of Articles 23(3), 140(1) and 153(1)" in full_clause(ni["129"], path),
                "A notice extension has a different purpose in the Northern Ireland order")
    require("Subject to subsection (7)" in text_at(sections["92"], "section/92/6")
            and "the notice required by section 86" in full_clause(sections["92"], "section/92/7"),
            "Written reasons have a different date rule")
    require("one month or more" in text_at(sections["86"], "section/86/1")
            and "twelve weeks’ notice" in text_at(sections["86"], "section/86/1/c")
            and "by reason of the conduct of the other party" in text_at(sections["86"], "section/86/6"),
            "The notice minimum or conduct exception differs")
    require("one month or more" in text_at(ni["118"], "article/118/1")
            and "twelve weeks' notice" in text_at(ni["118"], "article/118/1/c")
            and "by reason of the conduct of the other party" in text_at(ni["118"], "article/118/6"),
            "The parallel Northern Ireland notice rule differs")
    require("two years ending with the effective date" in text_at(sections["108"], "section/108/1")
            and "one year ending with the effective date" in text_at(ni["140"], "article/140/1")
            and "substitute “six months”" in text_at(parent, "section/25/2/a"), "A service threshold differs")
    require("section 4(3)(b) of the Rehabilitation of Offenders Act 1974" in full_clause(parent, "schedule/3/paragraph/1/3/a")
            and "omit paragraphs (k) and (o)" in text_at(parent, "schedule/3/paragraph/1/3/b"),
            "The qualifying-service exceptions have changed")
    require("omit section 124" in text_at(parent, "section/25/3").lower()
            and "108(1)" in text_at(parent, "section/25/4")
            and "92(3)" in text_at(parent, "schedule/3/paragraph/1/8/b"), "The repeal or delegation changes differ")
    consequences = full_clause(parent, "schedule/3/paragraph/5")
    require("any other provision that limits the amount of compensation" in consequences and "including power to make provision amending section 49(7A) or (7B)" in consequences,
            "The early consequential power has altered scope")
    listed_compensation_clauses = {letter: text_at(parent, f"schedule/3/paragraph/5/3/{letter}") for letter in "abcdefghi"}

    cap_2025 = sources.document("uksi/2025/348", "made")
    cap_2026 = sources.document("uksi/2026/310", "made")
    cap_2025_day, = printed_date(text_at(cap_2025, "article/1/2"))
    cap_2026_day, = printed_date(text_at(cap_2026, "article/1/2"))
    _, old_cap = amount_row(cap_2025)
    previous_cap, new_cap = amount_row(cap_2026)
    require(old_cap == previous_cap and f"£{new_cap:,}" in text_at(sections["124"], "section/124/1ZA/a")
            and "52 multiplied" in text_at(sections["124"], "section/124/1ZA/b"), "The cap in the revised Act differs from the annual orders")
    require("the effective date of termination as defined by section 97" in text_at(cap_2026, "article/4/2/m")
            and "the date by which the order for reinstatement" in text_at(cap_2026, "article/4/2/n"), "The relevant dates for the cap differ")
    month = sources.document("ukpga/1978/30/schedule/1", snapshot)
    require(any("“Month” means calendar month" in text(node) for node in month.root.iter() if node.tag.endswith("}Text")),
            "The general definition of month differs")
    service_source = " ".join(full_clause(sections["211"], "section/211").split())
    require("begins with the day on which the employee starts work" in service_source
            and "treated as postponed by the number of days" in service_source, "The service period endpoints differ")

    dates = {"consequentialAuthorityDay": early, "dismissalChangeDay": general, "cap2025Day": cap_2025_day,
             "cap2026Day": cap_2026_day, "dismissalAuditDay": snapshot,
             "gisdaDeliveryDay": "2006-11-30", "gisdaOpportunityDay": "2006-12-04", "haywoodOpportunityDay": "2011-04-27"}
    figures = {"oldQualifyingMonths": 24, "newQualifyingMonths": 6, "niQualifyingMonths": 12,
               "oldCapPence": old_cap * 100, "newCapPence": new_cap * 100, "weeksPayLimit": 52}
    group = ",\n  ".join(lean_string(path) for path in guarded)
    declarations = "\n".join([f"def {name} : PlainDate := {day_term(day)}" for name, day in dates.items()] +
                             [f"def {name} : Nat := {value}" for name, value in figures.items()])
    data = {"as_of": snapshot, "order": receipt(order), "parent": receipt(parent), "changes_to_order": changes, "clauses": clauses,
            "appointment_effects": appointments, "reviewed_transitional_clauses": [], "case_sensitive_amendments": guarded,
            "gb_provisions": {n: receipt(cap) for n, cap in sections.items()}, "ni_provisions": {n: receipt(cap) for n, cap in ni.items()},
            "consequential_authority": {"wording": consequences, "listed_provisions": listed_compensation_clauses},
            "annual_caps": [receipt(cap_2025), receipt(cap_2026)], "month_definition": receipt(month), "judgments": list(JUDGMENTS),
            "dates": dates, "figures": figures}
    lean = f"""-- Generated by python -m audit.employment_dismissal --write.
import UKLaw.Core

namespace UKLaw.EmploymentDismissalSources

open Std.Time

{declarations}

def caseSensitiveAmendments : List String := [
  {group}
]

end UKLaw.EmploymentDismissalSources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    data, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean dismissal facts differ from their checked passages")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(EMPLOYMENT_DISMISSAL, data)
    else:
        require(json.loads(EMPLOYMENT_DISMISSAL.read_bytes()) == data, "The dismissal evidence has changed")
    print("Verified the dismissal stages, eleven case-sensitive amendments, annual caps and three judgments.")


if __name__ == "__main__":
    main()
