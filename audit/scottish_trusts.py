"""Verify Scottish trust appointments, textual exceptions and the interim savings."""

import argparse
import json
import re
import subprocess
from datetime import date
from pathlib import Path

from .appointment_amendments import full_clause, made_day, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import SCOTTISH_TRUSTS, chapter_column, enabling_sources, parent_title, read_appointments, source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import Order, Timing, lean_list, lean_string, provisions, require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier

ACT = "asp/2024/2"
EARLIER = "ssi/2024/164"
ORDER = "ssi/2026/323"
OLDER_TRUSTS = "ukpga/Geo5/11-12/58"
OLDER_COHABITATION = "asp/2006/2"
COHABITATION_START = "ssi/2006/212"
LEAN = Path("UKLaw/Legislation/ScottishTrustsSources.lean")
CHAPTER_EIGHT = "schedule/table/row/41"

PRINTS = {
    "ssi323.pdf": ("8c242653f9bd7eb3eb81a15abd5a6c50a17e0d2c40fef33b48e20eae360f5b42",
                   "https://www.legislation.gov.uk/ssi/2026/323/pdfs/ssi_20260323_en.pdf", 4,
                   "the words “or supervisor” in sections 68(7)(b)(ii) and 69(1)"),
    "trusts-act.pdf": ("08e04eea80be017ab48bc546e7bd1d69716702c42eb7c87281759baa4c6966b9",
                       "https://www.legislation.gov.uk/asp/2024/2/pdfs/asp_20240002_en.pdf", 51,
                       "Trustees, protectors or supervisors under a trust deed"),
}


def checked_prints() -> dict:
    results = {}
    for file, (fingerprint, url, page, words) in PRINTS.items():
        path = CACHE / "scottish-trusts-2026" / file
        require(digest(path) == fingerprint, f"The official print requires review at {url}")
        raw = subprocess.run(["pdftotext", "-f", str(page), "-l", str(page), "-layout", str(path), "-"],
                             capture_output=True, check=True, text=True).stdout
        require(words in " ".join(raw.split()), f"The checked passage differs at {url} page {page}")
        results[file] = {"url": url, "sha256": fingerprint, "page": page, "words": words}
    return results


def effect_records(sources: OfficialSources) -> tuple[dict, list[dict]]:
    feed = collect_feed(sources, f"/changes/affected/{ACT}/data.feed")
    require(feed["complete"], "The Scottish trust effects feed is incomplete")
    rows = []
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for record in effects_in_entry(entry):
                if record.get("Type") != "coming into force":
                    continue
                stage, = record.iter(META + "InForce")
                rows.append({"actor": identifier(record.get("AffectingURI", "")), "target": record.get("AffectedProvisions"),
                             "clause": record.get("AffectingProvisions"), "day": stage.get("Date"), "scope": stage.get("Qualification"),
                             "comment": record.get("Comments"), "effect": record.get("URI"), "page": page["url"], "sha256": page["sha256"]})
    return feed, rows


def read_order(sources: OfficialSources, capture, parent) -> Order:
    item = identifier(capture.root.get("IdURI", ""))
    preamble, enabling = enabling_sources(capture)
    require(enabling == [ACT] and re.search(r"\bsection 88\s*\(3\) and \(4\)", preamble), f"The enabling power differs in {item}")
    made = date.fromisoformat(made_day(sources, capture, item))
    return Order(item, capture, parent, provisions(parent), preamble, made, source_words(capture, item))


def chapter_eight(order: Order, flagged: dict, day: str) -> tuple[dict, list[dict]]:
    source, heading, purpose = flagged["wording"]
    cite, limits = chapter_column(source, order.index)
    require(heading == "Powers of the Court" and not purpose, "The chapter row has an additional purpose limitation")
    structure = re.fullmatch(
        r"except: \(a\) the words “(?P<phrase>[^”]+)” where they occur in (?P<purposes>sections [^;]+); "
        r"\(b\) (?P<whole>[^;]+); \(c\) the words “(?P<supervisor>[^”]+)” in (?P<references>sections [^;]+); "
        r"and \(d\) the definition of “(?P<term>[^”]+)” in (?P<definition>section .+)", limits)
    require(structure is not None, "The four-part textual exception requires review")
    words = source_words(order.parent, ACT)
    recorded = []
    for key, expression in (("purposes", "phrase"), ("references", "supervisor")):
        literal = structure[expression]
        for path in order.index.resolve(structure[key]):
            excerpt = " ".join(words[path])
            matches = list(re.finditer(r"(?<!\w)" + re.escape(literal) + r"(?!\w)", excerpt))
            if matches:
                require(len(matches) == 1, f"More than one complete phrase in {path}")
            else:
                require(path == "section/69/1" and literal == "or supervisor" and "or supervisors" in excerpt,
                        f"Cannot find the complete quoted words in {path}")
            recorded.append({"path": path, "kind": "words", "quoted": literal, "source_text": excerpt,
                             "literal_match": bool(matches)})
    definition, = order.index.resolve(structure["definition"])
    term = structure["term"]
    entries = [part for part in words[definition] if part.startswith(f"“{term}”")]
    require(len(entries) == 1 and "section 49(1)" in entries[0], "The excluded definition is ambiguous")
    recorded.append({"path": definition, "kind": "definition", "quoted": term, "source_text": entries[0], "literal_match": True})
    exclusions = list(order.index.resolve("section " + structure["whole"]))
    require(exclusions == ["section/65/9/h/ii"], "The excluded whole subdivision differs")
    stage = order.appointment(CHAPTER_EIGHT, Timing(day, "namedDay", "regulation/2/1"), [cite], exclusions=exclusions)
    limited = [row["path"] for row in recorded]
    require(len(limited) == len(set(limited)) and all(any(path.startswith(section + "/") for section in stage["included"]) for path in limited),
            "A textual exception is repeated or outside the appointed chapter")
    stage.update(textually_limited_provisions=limited, text_exclusions=recorded, table_cells=flagged["wording"],
                 wording={path: order.at(path) for path in ("regulation/2/1", "regulation/2/3", "regulation/3/3")})
    return stage, recorded


def build(sources: OfficialSources) -> tuple[dict, str]:
    snapshot = AS_OF.isoformat()
    prints = checked_prints()
    parent = sources.document(ACT, "enacted")
    first = sources.document(EARLIER, "made")
    second = sources.document(ORDER, "made")
    changes = {item: collect_feed(sources, f"/changes/affected/{item}/data.feed") for item in (EARLIER, ORDER)}
    require(all(feed["complete"] and feed["unique_entries"] == 0 for feed in changes.values()), "Changes to a commencement instrument require reconciliation")
    earlier = read_order(sources, first, parent)
    later = read_order(sources, second, parent)
    first_day, = printed_date(earlier.at("regulation/2/1"))
    appointed_day, = printed_date(later.at("regulation/2/1"))
    require(first_day < snapshot < appointed_day and printed_date(later.at("regulation/1/1")) == (appointed_day,),
            "The two stages or the saving's start have changed")
    require(later.at("regulation/2/3") == "This regulation is subject to regulation 3."
            and "until section 46(1)" in later.at("regulation/3/1") and "in force for all purposes" in later.at("regulation/3/1"),
            "The saving's ending event differs")
    require("Any enactment or rule of the Scots law of trusts repealed by this Act may continue to be applied by any court" in later.at("regulation/3/2")
            and "as if that subsection was in force for the purpose of this regulation only" in later.at("regulation/3/2"),
            "The saved application has changed")
    substitutions = re.findall(r"“([^”]+)”", later.at("regulation/3/3"))
    require(len(substitutions) == 2 and later.at("regulation/3/3").startswith("Section 69(1) of the Act"),
            "The temporary textual substitution differs")
    earlier_stages, earlier_flags = read_appointments(earlier, parent_title(parent))
    later_stages, flags = read_appointments(later, parent_title(parent))
    require(len(earlier_stages) == 12 and not earlier_flags, "The first commencement order's table needs review")
    require(len(later_stages) == 44 and [flag["clause"] for flag in flags] == [CHAPTER_EIGHT], "The remaining mixed-scope row differs")
    stage, text_exclusions = chapter_eight(later, flags[0], appointed_day)
    mismatch, = [r for r in text_exclusions if not r["literal_match"]]
    require(mismatch["path"] == "section/69/1" and mismatch["quoted"] in prints["ssi323.pdf"]["words"],
            "The unresolved quotation differs from the printed instrument")

    feed, rows = effect_records(sources)
    require(not any(re.match(r"^s\. (?:46|47|48|49|50|51|52)(?:\b|\()", row["target"]) and row["actor"] != ACT for row in rows),
            "Another private-purpose commencement needs to be considered")
    scope_by_section = {"10": "s. 10(1)-(3)(4)(a)", "16": "s. 16(1)-(3)(4)(b)-(d)(5)-(7)", "29": "s. 29(1)-(6)(7)(a)",
                        "30": "s. 30(1)-(11)(12)(a)-(g)(h)(i)(13)(14)(a)(15)(16)", "65": "s. 65(1)-(8)(9)(a)-(g)(h)(i)(10)-(15)"}
    excluded_paths = {"section/10/4/b", "section/16/4/a", "section/29/7/b", "section/30/12/h/ii", "section/30/14/b", "section/65/9/h/ii"}
    reviewed_rows = {"schedule/table/row/10", "schedule/table/row/16", "schedule/table/row/29", "schedule/table/row/30",
                     "schedule/table/row/38", "schedule/table/row/40"}
    expected = {}
    scope_readings = [s for s in later_stages if s["clause"] in reviewed_rows] + [stage]
    require({path for reading in scope_readings for path in reading["excluded"]} == excluded_paths,
            "The structural exceptions differ from the official provision designations")
    for reading in scope_readings:
        require(reading["day"] == appointed_day and not reading["requirements"], "A recovered row has a different stage or purpose gate")
        limited = {path.split("/")[1] for path in reading.get("textually_limited_provisions", [])}
        for target in reading["included"]:
            section = target.split("/")[1]
            label = scope_by_section.get(section, f"s. {section}")
            expected[label] = "for specified purposes" if section in limited else "wholly in force"
    matching = [r for r in rows if r["actor"] == ORDER and r["target"] in expected]
    require(len(matching) == len(expected) and all(row["day"] == appointed_day and row["scope"] == expected[row["target"]]
                                                  and row["clause"] == "reg. 2 sch." for row in matching),
            "The earlier source or effect qualification differs in the recovered rows")
    for exclusion in text_exclusions:
        section = exclusion["path"].split("/")[1]
        official, = [row for row in matching if row["target"] == f"s. {section}"]
        require(exclusion["quoted"] in (official["comment"] or ""), "An effects comment names different words or a different definition")

    early_repeal, = [r for r in rows if r["actor"] == EARLIER and r["target"] == "s. 87"]
    require(early_repeal["day"] == first_day and "section 3(c) of the Trusts (Scotland) Act 1921" in early_repeal["comment"]
            and "section 9(2), (3), (4), (7) and (8)(a)" in early_repeal["comment"], "The earlier repeal scope differs")
    later_repeal = [r for r in rows if r["actor"] == ORDER and r["target"] in {"s. 87", "Sch. 2"}]
    require(len(later_repeal) == 2 and all(r["day"] == appointed_day and r["scope"] == "in force in so far as not already in force" for r in later_repeal),
            "The remainder of the repeal is recorded on another basis")
    require(re.search(r"Trusts \(Scotland\) Act 1921\s*The whole Act", full_clause(parent, "schedule/2")) is not None,
            "The repeal schedule no longer covers the 1921 Act")
    dated_old_trusts = sources.document(f"{OLDER_TRUSTS}/section/3", snapshot)
    require(any("26.6.2024 for specified purposes" in text(n) and "2024/164" in text(n) for n in dated_old_trusts.root.iter(LEG + "Commentary")),
            "The old Act's repeal annotation differs from the earlier appointed scope")
    definition = full_clause(parent, "section/46/1")
    require("for the furtherance of a specific purpose which is not a charitable or other public purpose" in definition
            and "not constituted solely for the benefit of a specific beneficiary (or potential beneficiary)" in definition,
            "The definition used for the saving differs")
    cohabit = sources.document(f"{OLDER_COHABITATION}/section/29", snapshot)
    old_period = text_at(cohabit, "section/29/6")
    former_period = re.search(r"period of (\d+) months beginning with the day on which the deceased died", old_period)
    amendment = text_at(parent, "section/78")
    substituted_period = re.search(r"^In section 29\(6\) of the Family Law \(Scotland\) Act 2006.+, for “(\d+)” substitute “(\d+)”\.$", amendment)
    require(former_period is not None and substituted_period is not None and former_period[1] == substituted_period[1]
            and any(s["included"] == ["section/78"] and s["day"] == appointed_day for s in later_stages),
            "The succession application period differs")
    cohabit_scope = {
        "section/29/1/a": "a cohabitant (the “deceased”) dies intestate; and",
        "section/29/1/b": "immediately before the death the deceased was—",
        "section/29/1/b/i": "domiciled in Scotland; and",
        "section/29/1/b/ii": "cohabiting with another cohabitant (the “survivor”).",
    }
    require(all(text_at(cohabit, path) == wording for path, wording in cohabit_scope.items()),
            "The cohabitant eligibility facts differ")
    cohabit_start = sources.document(COHABITATION_START, "made")
    start_clause = text_at(cohabit_start, "article/2")
    case_cutoff = text_at(cohabit_start, "article/7")
    require("the provisions of the Act shall come into force on " in start_clause
            and case_cutoff.startswith("The provisions of section 29 shall not apply where a cohabitant dies before ")
            and len(cohabit_dates := printed_date(start_clause)) == 1 and printed_date(case_cutoff) == cohabit_dates,
            "The original start or case cutoff differs")
    current_snapshot = sources.document(ACT, snapshot)
    dated69 = sources.document(f"{ACT}/section/69", snapshot)
    dated46 = sources.document(f"{ACT}/section/46", snapshot)
    require("or supervisors" in text_at(dated69, "section/69/1"), "The dated section has different wording")
    require(any("not in force at Royal Assent" in text(n) for n in dated46.root.iter(LEG + "Commentary")), "The dated section 46 notes have changed")
    data = {"as_of": snapshot, "order": receipt(second), "parent": receipt(parent), "earlier_order": receipt(first), "changes": changes,
            "dated_act": receipt(current_snapshot), "dated_section46": receipt(dated46), "dated_section69": receipt(dated69), "printed": prints,
            "earlier_day": first_day, "appointed_day": appointed_day, "earlier_appointments": earlier_stages,
            "reviewed_transitional_clauses": [{"clause": CHAPTER_EIGHT, "wording": flags[0]["wording"]}], "checked_appointments": [stage],
            "remaining_flags": [{"clause": f"{CHAPTER_EIGHT}/section/69/1", "reason": "Quoted exclusion does not match the complete words in the enacted provision",
                                 "wording": mismatch["quoted"], "enacted_wording": mismatch["source_text"]}],
            "recovered_scope": scope_readings, "scope_effects": matching,
            "effects_feed": feed, "earlier_repeal": early_repeal, "remainder_of_repeal": later_repeal, "dated_1921_act": receipt(dated_old_trusts),
            "saving_clauses": full_clause(second, "regulation/3"), "cohabitant_old_law": receipt(cohabit),
            "cohabitant_application": {"start_order": receipt(cohabit_start), "start_day": cohabit_dates[0],
                                       "appointment": start_clause, "death_cutoff": case_cutoff,
                                       "qualification": cohabit_scope, "former_period": old_period, "substitution": amendment}}
    structural = lean_list(map(lean_string, stage["excluded"]))
    text_limits = lean_list(map(lean_string, stage["textually_limited_provisions"]))
    court_sections = lean_list(map(lean_string, stage["included"]))
    lean = f"""-- Generated by python -m audit.scottish_trusts --write.
import UKLaw.Core

namespace UKLaw.ScottishTrustsSources

open Std.Time

def firstTrustAppointment : PlainDate := {day_term(first_day)}
def secondTrustAppointment : PlainDate := {day_term(appointed_day)}
def trustAuditDay : PlainDate := {day_term(snapshot)}
def cohabitantFirstDay : PlainDate := {day_term(cohabit_dates[0])}
def formerCohabitantMonths : Nat := {former_period[1]}
def appointedCohabitantMonths : Nat := {substituted_period[2]}

def courtSections : List String := {court_sections}
def courtExcludedProvisionPaths : List String := {structural}
def courtTextuallyLimitedPaths : List String := {text_limits}

def quotedSection69Exclusion : String := {lean_string(mismatch['quoted'])}
def enactedSection69Opening : String := {lean_string(mismatch['source_text'])}
def temporaryWordsReplaced : String := {lean_string(substitutions[0])}
def temporaryReplacement : String := {lean_string(substitutions[1])}

end UKLaw.ScottishTrustsSources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    data, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean trust facts differ from their checked passages")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(SCOTTISH_TRUSTS, data)
    else:
        require(json.loads(SCOTTISH_TRUSTS.read_bytes()) == json.loads(json.dumps(data)), "The trust evidence has changed")
    print(f"Verified seven scoped rows against {len(data['scope_effects'])} official effect records, including the unresolved section 69 quotation.")


if __name__ == "__main__":
    main()
