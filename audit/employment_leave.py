"""Verify employment leave appointments, savings and the bereaved partner regime."""

import argparse
import json
import re
from datetime import date, timedelta
from pathlib import Path

from .appointment_amendments import made_day, receipt
from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed, effects_in_entry
from .commencement_catalogue import EMPLOYMENT_LEAVE, source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import require, text
from .sources import ATOM, CACHE, LEG, META, OfficialSources, identifier

ACT = "ukpga/2025/36"
ORDER = "uksi/2026/3"
CONSEQUENTIAL = "uksi/2026/15"
BEREAVEMENT = "uksi/2026/237"
BEREAVEMENT_ACT = "ukpga/2024/17"
BEREAVEMENT_POWER = "uksi/2025/1342"
LEAN = Path("UKLaw/Legislation/EmploymentLeaveSources.lean")
REVIEWED = {
    CONSEQUENTIAL: "4b2240879dfee414a45ddc168466021b85c6cf3a37208323674a6d59591f027f",
    BEREAVEMENT: "8a2d3df803d54e13aa3a2a8ee22eb9a45c40d477f78abba0d91fbea9305be717",
}


def only_day(wording: str) -> str:
    days = printed_date(wording)
    require(len(days) == 1, f"The expected single date differs in {wording!r}")
    return days[0]


def clauses(words: dict, paths) -> dict[str, str]:
    return {path: " ".join(words[path]) for path in paths}


def effects(sources: OfficialSources, expected: set[tuple], *, order: str = ORDER) -> dict:
    feed = collect_feed(sources, f"/changes/affected/{ACT}/data.feed")
    require(feed["complete"], "The Employment Rights Act effects feed is incomplete")
    wanted = {label for label, _, _, _ in expected}
    found, rows = set(), []
    for page in feed["pages"]:
        for entry in sources.read(page["url"]).root.findall(ATOM + "entry"):
            for record in effects_in_entry(entry):
                label = record.get("AffectedProvisions", "")
                if label not in wanted:
                    continue
                actor = identifier(record.get("AffectingURI", ""))
                clause = record.get("AffectingProvisions", "")
                if actor == ACT and clause == "s. 159(3)":
                    continue
                stage, = record.iter(META + "InForce")
                require(actor == order and record.get("Type") == "coming into force",
                        f"Unexpected effect for {label}")
                day = stage.get("Date")
                qualification = stage.get("Qualification")
                found.add((label, clause, day, qualification))
                rows.append({"provision": label, "clause": clause, "day": day, "scope": qualification,
                             "effect": record.get("URI"), "feed_page": page["url"], "sha256": page["sha256"]})
    require(found == expected and len(rows) == len(expected), f"The recorded appointments differ from the operative clauses of {order}")
    return {"feed": feed, "records": rows}


def build(sources: OfficialSources) -> tuple[dict, str]:
    original = sources.document(ORDER, "made")
    current = sources.document(ORDER, AS_OF.isoformat())
    base = source_words(original, ORDER)
    selected = ("regulation/2/1", "regulation/2/7", "regulation/3/1", "regulation/3/2",
                "regulation/3/3/a", "regulation/3/3/b", "regulation/3/4", "regulation/4/1",
                "regulation/4/2", "regulation/4/3", "regulation/4/4", "regulation/5",
                "schedule/1/paragraph/1", "schedule/1/paragraph/1/a", "schedule/1/paragraph/1/b",
                "schedule/1/paragraph/1/c", "schedule/1/paragraph/1/d", "schedule/1/paragraph/2",
                "schedule/1/paragraph/3", "schedule/1/paragraph/4", "schedule/1/paragraph/5")
    operative = clauses(base, selected)
    require(operative == clauses(source_words(current, ORDER), selected), "An amendment changes a reviewed leave clause")
    require(operative["regulation/2/1"] ==
            "The provisions of the 2025 Act specified in the following paragraphs come into force on the day after the day on which these Regulations are made."
            and operative["regulation/2/7"].startswith("Section 16 (paternity leave: removal of qualifying period of employment), for the purposes of making regulations under section 80A")
            and "or section 80B" in operative["regulation/2/7"], "The earlier regulation-making scope differs")
    made = date.fromisoformat(made_day(sources, original, ORDER))
    january = (made + timedelta(days=1)).isoformat()
    february = only_day(operative["regulation/3/1"])
    april = only_day(operative["regulation/4/1"])
    require(january < february < april <= AS_OF.isoformat() and "in so far as they are not already in force" in operative["regulation/4/1"],
            "The staged dates or April remainder differ")
    require([operative[f"regulation/4/{i}"] for i in range(2, 5)] == [f"Section {i}." for i in range(15, 18)],
            "The April appointments have different subjects")
    require(only_day(operative["regulation/3/2"]) == april and "regulation 4(2)" in operative["regulation/3/2"]
            and only_day(operative["regulation/3/3/b"]) == april and "regulation 4(3)" in operative["regulation/3/3/b"]
            and "giving of any notices and evidence" in operative["regulation/3/2"]
            and "giving of any notices and evidence" in operative["regulation/3/3/b"],
            "The earlier notice purposes do not match the later leave appointments")
    for path in ("regulation/3/3/a", "regulation/3/4"):
        require("where a child’s mother dies or where a person with whom a child is placed or expected to be placed for adoption dies"
                in operative[path], "The February bereavement scope differs")
    for letter, event in (("a", "born before"), ("b", "placed for adoption before"),
                          ("c", "enter Great Britain before"), ("d", "in a parental order case, born before")):
        wording = operative[f"schedule/1/paragraph/1/{letter}"]
        require(event in wording and only_day(wording) == april, f"The saving for Schedule 1 paragraph 1({letter}) differs")
    expected_week = only_day(operative["schedule/1/paragraph/2"])
    require(operative["schedule/1/paragraph/2"].startswith("Paragraph 1(a) of this Schedule does not apply")
            and "week, beginning with midnight between Saturday and Sunday" in operative["schedule/1/paragraph/4"]
            and (date.fromisoformat(april) - date.fromisoformat(expected_week)).days == 1
            and operative["schedule/1/paragraph/3"].startswith("Paragraphs 1 and 2 of this Schedule do not apply")
            and only_day(operative["schedule/1/paragraph/3"]) == april,
            "The expected-week or primary-carer exception differs")

    subordinate = sources.document(CONSEQUENTIAL, "made")
    bereaved = sources.document(BEREAVEMENT, "made")
    for capture, item in ((subordinate, CONSEQUENTIAL), (bereaved, BEREAVEMENT)):
        require(capture.digest == REVIEWED[item], f"The operative wording of {item} requires review")
    secondary = source_words(subordinate, CONSEQUENTIAL)
    reviewed_secondary = clauses(secondary, (
        "regulation/1/2", "regulation/1/2/a", "regulation/1/2/b", "regulation/1/2/c", "regulation/1/2/d",
        "regulation/1/2/e", "regulation/1/3", "regulation/1/4", "regulation/3/1", "regulation/3/2", "regulation/3/3",
        "regulation/3/4", "regulation/3/5", "regulation/3/6", "regulation/9/1/a", "regulation/9/1/b",
        "regulation/9/2", "regulation/9/3", "regulation/14",
    ))
    require(only_day(reviewed_secondary["regulation/1/2"]) == february
            and only_day(reviewed_secondary["regulation/1/3"]) == april, "The consequential amendments use different dates")
    require("paternity leave (parental order cases) under regulations 8 and 14" in reviewed_secondary["regulation/3/1"]
            and reviewed_secondary["regulation/3/4"].startswith("Paragraph (1) does not apply")
            and only_day(reviewed_secondary["regulation/3/4"]) == expected_week
            and only_day(reviewed_secondary["regulation/3/5"]) == april, "The consequential saving and exemptions differ")
    short_notice_start, short_notice_end = printed_date(reviewed_secondary["regulation/9/1/b"])
    require(short_notice_start == expected_week, "The shorter notice window starts in a different week")

    bereavement_words = source_words(bereaved, BEREAVEMENT)
    bereavement_review = clauses(bereavement_words, (
        "regulation/1/b", "regulation/1/c", "regulation/2/1", "regulation/2/2", "regulation/2/3/a", "regulation/2/3/b",
        "regulation/2/4/a", "regulation/2/4/b", "regulation/2/5", "regulation/4/1", "regulation/4/2/a/i",
        "regulation/4/2/a/ii", "regulation/4/2/b/i", "regulation/4/2/b/ii", "regulation/4/2/c/i", "regulation/4/2/c/ii",
        "regulation/4/2/d/i", "regulation/4/2/d/ii", "regulation/4/3", "regulation/4/4/a", "regulation/4/4/b",
        "regulation/5/1", "regulation/5/2/a", "regulation/5/2/b", "regulation/5/3/a", "regulation/5/3/b",
        "regulation/5/4", "regulation/5/5/a", "regulation/5/5/b", "regulation/5/5/c", "regulation/5/6",
        "regulation/6/3/a/i", "regulation/6/3/a/ii", "regulation/6/3/b/i", "regulation/6/3/b/ii",
        "regulation/6/5/a", "regulation/6/5/b", "regulation/6/5/c",
        "regulation/9/1", "regulation/9/1/a", "regulation/9/1/b", "regulation/9/4", "regulation/9/5/b",
    ))
    bereavement_day = only_day(bereavement_review["regulation/1/b"])
    require(bereavement_day == april and "primary carer dies on or after" in bereavement_review["regulation/2/1"],
            "The bereaved partner scheme begins on another basis")
    week_limits = [re.search(r"ends (\d+) weeks after that day", bereavement_review[f"regulation/5/5/{mode}"])
                   for mode in ("a", "b", "c")]
    require(all(v is not None for v in week_limits) and len({v[1] for v in week_limits}) == 1,
            "The eligibility periods have different maximum lengths")
    near_end, extension = (int(n) for n in re.findall(r"(\d+) days", bereavement_review["regulation/5/6"]))
    power_order = sources.document(BEREAVEMENT_POWER, "made")
    power_day = only_day(" ".join(source_words(power_order, BEREAVEMENT_POWER)["regulation/2"]))
    require(power_day < january and "Paternity Leave (Bereavement) Act 2024 comes into force" in
            " ".join(source_words(power_order, BEREAVEMENT_POWER)["regulation/2"]), "The earlier enabling power has changed")
    unchanged = {}
    for item in (CONSEQUENTIAL, BEREAVEMENT):
        changes = collect_feed(sources, f"/changes/affected/{item}/data.feed")
        require(changes["complete"] and changes["unique_entries"] == 0, f"The changes to {item} require reconciliation")
        unchanged[item] = changes
    expected_effects = {
        ("s. 16", "reg. 2(7)", january, "for specified purposes"),
    }
    for section, early in ((15, "reg. 3(2)"), (16, "reg. 3(3)"), (17, "reg. 3(4)")):
        expected_effects.add((f"s. {section}", early, february, "for specified purposes"))
        expected_effects.add((f"s. {section}", f"reg. 4({section-13})", april, "in force in so far as not already in force"))
    official = effects(sources, expected_effects)
    enacted = sources.document(ACT, "enacted")
    parent = source_words(enacted, ACT)
    require("omit paragraph (a)" in " ".join(parent["section/15"])
            and all("omit paragraph (a)" in " ".join(parent[p])
                    for p in ("section/16/1/a", "section/16/1/b", "section/16/2/a", "section/16/2/b"))
            and all("omit subsection (4A)" in " ".join(parent[p]) for p in ("section/17/1/a", "section/17/2/a")),
            "The primary amendments remove different restrictions")
    dated = {}
    for path in ("section/15", "section/16", "section/17"):
        capture = sources.document(f"{ACT}/{path}", AS_OF.isoformat())
        notes = [text(n) for n in capture.root.iter(LEG + "Commentary") if n.get("Type") == "I"]
        require(any("in force at 6.4.2026" in note and "2026/3" in note for note in notes),
                f"The dated Act does not show the April date at {path}")
        dated[path] = {**receipt(capture), "notes": notes}
    affected = {path: receipt(sources.document(path, AS_OF.isoformat())) for path in (
        "ukpga/1996/18/section/76", "ukpga/1996/18/section/80A", "ukpga/1996/18/section/80B",
        "uksi/1999/3312/schedule/2", "uksi/2002/2788",
    )}
    result = {
        "as_of": AS_OF.isoformat(), "enacted_act": receipt(enacted), "order": receipt(original), "dated_order": receipt(current),
        "primary_clauses": operative, "consequential_order": receipt(subordinate), "consequential_clauses": reviewed_secondary,
        "bereaved_partner_order": receipt(bereaved), "bereaved_partner_clauses": bereavement_review,
        "parental_appointment_effects": official, "dated_parent": dated, "underlying_provisions": affected,
        "bereavement_enabling_act": receipt(sources.document(BEREAVEMENT_ACT, "enacted")),
        "bereavement_enabling_order": receipt(power_order), "instrument_changes": unchanged,
    }
    dates = {"parentalRegulationMakingDay": january, "earlyLeavePurposesDay": february, "fullLeaveDay": april,
             "expectedWeekCutoff": expected_week, "shortNoticeLastDay": short_notice_end,
             "bereavementPowerDay": power_day, "bereavedPartnerSchemeDay": bereavement_day}
    result["dates"] = dates
    declarations = "\n".join(f"def {name} : PlainDate := {day_term(day)}" for name, day in dates.items())
    return result, f"""-- Generated by python -m audit.employment_leave --write.
import UKLaw.Core

namespace UKLaw.EmploymentLeaveSources

open Std.Time

{declarations}

def eligibilityWeeks : Nat := {week_limits[0][1]}
def nearEndDays : Nat := {near_end}
def extensionDays : Nat := {extension}

end UKLaw.EmploymentLeaveSources
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    data, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean leave facts differ from their checked passages")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(EMPLOYMENT_LEAVE, data)
    else:
        require(json.loads(EMPLOYMENT_LEAVE.read_bytes()) == json.loads(json.dumps(data)), "The employment leave evidence has changed")
    print("Verified the employment leave appointments, different transitional scopes and the bereavement scheme's statutory dates.")


if __name__ == "__main__":
    main()
