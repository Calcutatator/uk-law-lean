"""Capture the Renters' Rights Act tenancy and database commencement rules."""

import argparse
import json
import re
from datetime import date
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources, source_words
from .primary_cohort import OUTPUT
from .primary_commencement import read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, META, OfficialSources

ACT = "ukpga/2025/26"
TENANCIES = "uksi/2026/421"
DATABASE = "uksi/2026/1231"
REGULATIONS = "uksi/2026/1246"
SNAPSHOT = date(2026, 12, 11)
LEAN = Path("UKLaw/Legislation/RentersRightsSources.lean")
MODEL = Path("UKLaw/Legislation/RentersRights.lean")
REGIONS = {
    "West Midlands": "westMidlands", "East of England": "eastOfEngland", "East Midlands": "eastMidlands",
    "South East": "southEast", "Yorkshire and Humber": "yorkshireAndHumber", "North West": "northWest",
    "North East": "northEast", "London": "london", "South West": "southWest",
}
BOUNDARIES = "are the areas of those local authorities as they existed on"
LONDON = "The City of London and the London boroughs of "


def at(capture, id_value):
    node, = (element for element in capture.root.iter() if element.get("id") == id_value)
    return node


def content(node):
    return plain("".join(node.itertext()).replace("\u200b", ""))


def table(node):
    return [[content(child) for child in tr] for tr in node.iter() if tr.tag.rsplit("}", 1)[-1] == "tr"]


def regional_days(node):
    header, *rows = table(node)
    require(len(header) == 2 and len(rows) == len(REGIONS), "Unexpected number of regional date rows")
    result = {}
    for region, wording in rows:
        require(region in REGIONS and region not in result, f"Unrecognised regional date row: {region}")
        day, = printed_date(wording)
        result[region] = {"day": day, "wording": wording}
    return result


def regional_areas(capture):
    schedule = at(capture, "schedule-1")
    header, *rows = table(schedule)
    require(header == ["Name of region", "Extent"] and len(rows) == len(REGIONS), "Unexpected region table")
    boundaries, = (content(node) for node in schedule.iter(LEG + "Text") if BOUNDARIES in content(node))
    boundary_day, = printed_date(boundaries)
    regions = {}
    for region, phrase in rows:
        require(region in REGIONS and region not in regions, f"Unrecognised region: {region}")
        if region == "London":
            require(phrase.startswith(LONDON), "London's area wording changed")
            first, final = phrase.removeprefix(LONDON).rsplit(" and ", 1)
            members = ["City of London", *first.split(", "), final]
        else:
            require(phrase.startswith("The areas of "), f"Area wording changed in {region}")
            first, final = phrase.removeprefix("The areas of ").rsplit(" and ", 1)
            members = [*first.split(", "), final]
        regions[region] = {"areas": members, "wording": phrase}
    labels = [label for row in regions.values() for label in row["areas"]]
    require(len(labels) == len(set(labels)), "The statutory area labels are not unique")
    return boundary_day, boundaries, regions


def capture_sources(sources):
    act = sources.document(ACT, "enacted")
    instruments = {i: sources.document(i, "made") for i in (TENANCIES, DATABASE, REGULATIONS)}
    orders = {}
    for i, cap in instruments.items():
        require(ACT in enabling_sources(cap)[1], f"The source has a different enabling Act at {cap.url}")
        made, = (date.fromisoformat(node.attrib["Date"]) for node in cap.root.iter(META + "Made"))
        require(made <= SNAPSHOT, f"The instrument post-dates the review at {cap.url}")
        orders[i] = {"made": str(made), "url": cap.url, "sha256": cap.digest}
    documents = {ACT: act, **instruments}
    words = {i: source_words(cap, i) for i, cap in documents.items()}
    inspected = {}

    def checked(i, path, *fragments):
        text = plain(" ".join(words[i][path])).replace("\u200b", "")
        require(all(fragment in text for fragment in fragments), f"The operative terms changed at {i}/{path}")
        inspected[f"{i}/{path}"] = text
        return text

    def checked_full(i, path, *fragments):
        text = content(at(documents[i], path.replace("/", "-")))
        require(all(fragment in text for fragment in fragments), f"The quoted terms changed at {i}/{path}")
        inspected[f"{i}/{path}"] = text
        return text

    checked(ACT, "section/145/2", "for the purposes of making regulations", "on the day on which it is passed")
    checked(ACT, "section/145/8/a", "one day is appointed", "not social housing assured tenancies")
    checked(ACT, "section/145/8/b", "one or more different days are appointed", "social housing assured tenancies")
    checked(ACT, "section/146/3", "for the purposes of the tenancy to which the reference relates")
    private = checked(TENANCIES, "regulation/2", "not social housing assured tenancies only", "in so far as not already in force")
    private_day, = printed_date(private)
    checked(TENANCIES, "regulation/2/a", "Chapter 1 of Part 1", "except section 25(3)")
    checked(TENANCIES, "regulation/2/b", "Schedule 1")
    checked(TENANCIES, "regulation/2/c", "Schedule 2")
    checked(ACT, "schedule/6/paragraph/3/1/a/i", "a valid notice under section 21")
    checked(ACT, "schedule/6/paragraph/3/1/a/ii", "requested the court to issue the claim form")
    checked(ACT, "schedule/6/paragraph/3/1/b", "immediately before the commencement date", "have not begun or have not been concluded")
    checked(ACT, "schedule/6/paragraph/3/2", "remains valid until possession proceedings are concluded")
    checked(ACT, "schedule/6/paragraph/3/3", "tenancy remains an assured shorthold tenancy until then")
    checked(ACT, "schedule/6/paragraph/4/1/b", "has not requested the court to issue the claim form")
    window = checked_full(ACT, "schedule/6/paragraph/4/2", "six months beginning with the date on which the notice was given",
                          "four months beginning with the date specified in the notice", "three months beginning with the commencement date",
                          "after the end of the applicable period")
    checked(ACT, "schedule/6/paragraph/4/3/a", "until the end of the applicable period")
    checked(ACT, "schedule/6/paragraph/4/3/b", "until possession proceedings are concluded", "before the end of the applicable period")
    checked(ACT, "schedule/6/paragraph/4/4", "tenancy remains an assured shorthold tenancy until then")
    ground_dates = checked(TENANCIES, "regulation/6/1", "a landlord under an existing tenancy", "Ground 4A")
    ground_first, ground_last = printed_date(ground_dates)
    require(ground_first == private_day, "The Ground 4A window has a different initial day")
    ground_period = checked(TENANCIES, "regulation/6/2", "two months", "four months")
    checked(ACT, "schedule/6/paragraph/6/a", "at the time binding on the tenant")
    checked(TENANCIES, "regulation/7/1", "paragraph 6 of Schedule 6", "other than a relevant low-cost tenancy")
    rent_limit = checked(TENANCIES, "regulation/7/2", "the increase in rent referred to in paragraph (1) took effect")
    require(printed_date(rent_limit) == (private_day,), "The rent-increase transition uses a separate date")
    weeks, = re.findall(r"period of (\d+) weeks", rent_limit)
    commencement = instruments[DATABASE]
    regulations = instruments[REGULATIONS]
    territories = regional_areas(commencement)
    require(regional_areas(regulations) == territories, "The two statutory geographic definitions differ")
    entries = regional_days(at(commencement, "schedule-2"))
    obligations = regional_days(at(commencement, "schedule-3"))
    regulations_days = regional_days(at(regulations, "regulation-1-3"))
    require(regulations_days == entries, "The Act and regulations use different entry tables")
    checked(DATABASE, "regulation/2/1/a", "residential landlords in relation to dwellings", "table in Schedule 2")
    checked(DATABASE, "regulation/2/1/b", "entries in respect of dwellings", "table in Schedule 2")
    checked(DATABASE, "regulation/2/2", "Section 82(3)", "restriction on letting dwellings", "table in Schedule 3")
    checked(DATABASE, "regulation/2/3", "Section 85(1)(b)", "local housing authorities", "table in Schedule 3")
    checked(DATABASE, "regulation/2/4", "Section 86(2)", "relevant authorities", "table in Schedule 3")
    checked(DATABASE, "regulation/2/5", "authority listed in paragraphs (a) to (e) of section 86(2)")
    administration, = printed_date(checked(DATABASE, "regulation/3", "The following provisions of the 2025 Act come into force"))
    intended, = printed_date(checked(DATABASE, "regulation/4", "intend to become residential landlords", "dwellings intended to be let", "Section 75(1)(a) and (b)"))
    initial_regulations, = printed_date(checked(REGULATIONS, "regulation/1/2", "This regulation and regulation 3 come into force"))
    checked(REGULATIONS, "regulation/1/3/a", "persons who are residential landlords", "corresponding entry in the second column")
    checked(REGULATIONS, "regulation/1/3/b", "entries in respect of dwellings", "corresponding entry in the second column")
    other_regulations = checked(REGULATIONS, "regulation/1/3/c", "for all other purposes").split(". ", 1)[0]
    remaining_regulations, = printed_date(other_regulations)
    checked_full(REGULATIONS, "regulation/3", "after subsection (3) insert", "for the purposes of Chapter 3",
                 "any tenancy of supported exempt accommodation", "section 12 of the Supported Housing")
    calendars = {"privateTenancyStart": private_day, "ground4ALastDay": ground_last, "administrationStart": administration,
                 "intendedEntryStart": intended, "databaseRegulationsStart": initial_regulations,
                 "databaseRegulationsOtherStart": remaining_regulations}
    numeric = {"rentIncreaseWeeks": int(weeks)}
    for text, phrases in ((window, {"section21TransitionMonths": "three", "section21OrdinaryMonths": "six", "section21PeriodicMonths": "four"}),
                          (ground_period, {"ground4AShortMonths": "two"})):
        for name, number in phrases.items():
            require(f"{number} months" in text, f"Missing period for {name}")
            numeric[name] = ("two", "three", "four", "five", "six").index(number) + 2
    return {"as_of": str(SNAPSHOT), "act": {"url": act.url, "sha256": act.digest, "assent": read_assent(act)["day"]},
            "instruments": orders, "statutory_passages": inspected, "dates": calendars, "periods": numeric,
            "regional_boundaries_day": territories[0], "regional_boundaries_wording": territories[1],
            "regional_boundaries": territories[2], "entries": entries, "restrictions_and_duties": obligations,
            "parallel_regulations_entries": regulations_days}


def lean_source(receipt):
    rows = []
    for name, region in REGIONS.items():
        labels = json.dumps(receipt["regional_boundaries"][name]["areas"], ensure_ascii=False)
        entry = day_term(receipt["entries"][name]["day"])
        obligation = day_term(receipt["restrictions_and_duties"][name]["day"])
        rows.append(f"  ⟨.{region}, {entry}, {obligation}, {labels}⟩")
    region_constructors = "\n".join(f"  | {r}" for r in REGIONS.values())
    dates = "\n".join(f"def {name} : PlainDate := {day_term(day)}" for name, day in receipt["dates"].items())
    periods = "\n".join(f"def {name} : Nat := {n}" for name, n in receipt["periods"].items())
    enactment = day_term(receipt["act"]["assent"])
    map_day = day_term(receipt["regional_boundaries_day"])
    regions_data = ",\n".join(rows)
    parallel = ",\n".join(f"  (.{region}, {day_term(receipt['parallel_regulations_entries'][name]['day'])})"
                           for name, region in REGIONS.items())
    return f"""import UKLaw.Core

namespace UKLaw.RentersRightsSources

open Std.Time

inductive Region where
{region_constructors}
deriving DecidableEq, Repr

structure RegionalStart where
  region : Region
  entryDay : PlainDate
  dutyDay : PlainDate
  areas : List String
deriving Repr

def regulationMakingStart : PlainDate := {enactment}
def authorityAreaDate : PlainDate := {map_day}
{dates}
{periods}

/-- Schedules 1–3 to S.I. 2026/1231 and the matching entry and area
    tables in S.I. 2026/1246. -/
def regionalStarts : List RegionalStart := [
{regions_data}
]

def regulationsEntryDates : List (Region × PlainDate) := [
{parallel}
]

end UKLaw.RentersRightsSources
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT / "renters-rights-sources.json")
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--write-lean", action="store_true")
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    receipt = capture_sources(sources)
    lean = lean_source(receipt)
    if args.write_lean:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The rental source table diverges from the official XML")
    receipt.update(lean_sources_sha256=digest(LEAN), lean_model_sha256=digest(MODEL))
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The rental source replay differs")
    args.output.parent.mkdir(exist_ok=True, parents=True)
    json_file(args.output, receipt)


if __name__ == "__main__":
    main()
