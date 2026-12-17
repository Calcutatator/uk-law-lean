"""Verify parliamentary scrutiny dates against instruments, effects and resolutions."""

import argparse
import json
import re
import subprocess
from datetime import date, time, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .financial_repeal import made_day
from .judgment_sources import VisibleHTML
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, META, TNA, OfficialSources

STATUTORY_INSTRUMENTS_ACT = "ukpga/Geo6/9-10/36"
ELECTION_POWER = "ukpga/1983/2"
HEALTH_POWER = "ukpga/1984/22"
ELECTION_RULES, REPLACEMENT = "uksi/2000/208", "uksi/2000/427"
COVID_RESTRICTIONS = "uksi/2020/350"
OUTPUT = Path("results/2026-12-11/parliamentary-scrutiny")
INPUTS = CACHE / "parliamentary-scrutiny"
MODEL = Path("UKLaw/Interpretation/ParliamentaryScrutiny.lean")
HEALTH_MODEL = Path("UKLaw/Legislation/HealthProtectionMeasures.lean")

STATUTORY_TERMS = {
    "section/4/1": ("each House of Parliament", "if it is essential", "notification shall forthwith be sent"),
    "section/5/1": ("period of forty days beginning with the day", "laid before it",
                    "no further proceedings shall be taken thereunder after the date of the resolution",
                    "without prejudice to the validity of anything previously done"),
    "section/6/1": ("until after the expiration of a period of forty days",
                    "with the later of the two days", "no further proceedings shall be taken thereon"),
    "section/7/1": ("Parliament is dissolved or prorogued", "both Houses are adjourned for more than four days"),
    "section/7/2": ("House of Commons only", "references to that House"),
    "section/7/3": ("subject to special Parliamentary procedure", "for any period before it comes into operation"),
}
HEALTH_TERMS = {
    "section/45R/2": ("declaration", "by reason of urgency"),
    "section/45R/3/a": ("before each House of Parliament",),
    "section/45R/4": ("cease to have effect at the end of the period of 28 days", "the day on which the instrument is made"),
    "section/45R/4/a": ("by a resolution of each House of Parliament",),
    "section/45R/5": ("rejecting the instrument", "cease to have effect at the end of that day instead"),
    "section/45R/6/a": ("Parliament is prorogued or dissolved", "both Houses are adjourned for more than 4 days"),
    "section/45R/7/a": ("anything done in reliance on the regulations",),
}
RESTRICTION_TERMS = {
    "section/45C/1": ("public health response", "England and Wales"),
    "section/45C/3/c": ("persons, things or premises", "in response to, a threat to public health"),
    "section/45C/4/d": ("a special restriction or requirement",),
    "section/45C/6/a": ("can be imposed by a justice of the peace", "section 45G(2), 45H(2) or 45I(2)"),
    "section/45D/1": ("appropriate Minister considers, when making the regulations", "proportionate"),
    "section/45D/2": ("person taking it considers, when taking the decision", "proportionate"),
    "section/45D/3": ("section 45G(2)(a), (b), (c) or (d)",),
    "section/45D/4/a": ("serious and imminent threat to public health",),
    "section/45D/4/b": ("contingent on there being such a threat",),
    "section/45D/5/a": ("by virtue of a decision taken under the regulations",),
    "section/45D/5/b": ("without any such decision",),
    "section/45G/2/j": ("where P goes or with whom P has contact",),
}


def trusted_file(directory, name, url, expected):
    path = directory / name
    require(digest(path) == expected, f"The captured bytes differ from the review at {url}")
    return path, {"url": url, "sha256": expected, "file": name}


def pdf_page(directory, name, url, expected, page=1):
    path, source = trusted_file(directory, name, url, expected)
    extracted = subprocess.run(["pdftotext", "-layout", "-f", str(page), "-l", str(page), str(path), "-"],
                               capture_output=True, check=True).stdout.decode()
    return " ".join(extracted.split()), {**source, "page": page}


def election(sources, directory, feed):
    rules = sources.document(ELECTION_RULES, "made")
    replacement = sources.document(REPLACEMENT, "made")
    power = sources.document(f"{ELECTION_POWER}/section/36", "2000-02-22")
    powers = checked(power, ELECTION_POWER, {
        "section/36/2A": ("Greater London Authority", "rules made under this subsection"),
        "section/36/7/b": ("subject to annulment in pursuance of a resolution of either House",),
    })
    original_words = checked(rules, ELECTION_RULES, {"article/1/2": ("come into force on 29th February 2000",)})
    new_words = checked(replacement, REPLACEMENT, {
        "article/1/1": ("come into force on 15th March 2000",),
        "article/1/2": ("The Greater London Authority Election Rules 2000 are hereby revoked",),
    })
    start, = printed_date(original_words["article/1/2"])
    replacement_start, = printed_date(new_words["article/1/1"])
    laid, = [node.get("Date") for node in rules.root.iter(META + "Laid")]
    debate, division = trusted_file(
        directory, "london-election-division.html",
        "https://api.parliament.uk/historic-hansard/lords/2000/feb/22/greater-london-authority-elections-rules",
        "ec03d0f84d11dcf3f7eade094390ebd53bcbed8be4b3480e96cf7a86e316469d",
    )
    visible = VisibleHTML()
    visible.feed(debate.read_text(encoding="utf-8"))
    debate_text = " ".join("".join(visible.content).split())
    require(all(pin in debate_text for pin in (
        "22 February 2000", "the rules laid before the House on 8th February be annulled (S.I.2000/208)",
        "Contents, 206; Not-Contents 143", "Resolved in the affirmative, and Motion agreed to accordingly",
    )), "The historical Hansard division reading differs")
    paper, printed = pdf_page(
        directory, "london-election-replacement.pdf", f"{TNA}/uksi/2000/427/pdfs/uksi_20000427_en.pdf",
        "f58f6efd6327b38eb66ba9523757e5e0abf8093917bb7368597057dcd1b85347", page=2,
    )
    require(re.search(r"Authority Election Rules 2000(?:\([a-z]\))? are hereby revoked", paper) is not None,
            "The original revocation wording differs")
    require(feed["path"] == f"/changes/affected/{ELECTION_RULES}/data.feed", "Wrong effects-feed identity")
    recorded = complete_changes(sources, feed)
    effect, = recorded
    require((effect["type"], effect["affecting_act"], effect["affecting_label"]) ==
            ("revoked", REPLACEMENT, "rule 1(2)")
            and any(s["day"] == replacement_start and s["qualification"] == "whole" for s in effect["stages"]),
            "The later revocation in the changes feed differs")
    return {
        "original": {**reference(rules), "made": made_day(rules).isoformat(), "laid": laid, "stated_start": start},
        "power": {**reference(power), "clauses": powers},
        "agreed_lords_address": {**division, "date": "2000-02-22", "contents": 206, "not_contents": 143},
        "replacement": {**reference(replacement), "made": made_day(replacement).isoformat(),
                        "effective": replacement_start, "clauses": new_words, "print": printed},
        "official_effects": recorded,
    }


def health(sources, directory, reviewed):
    instrument = sources.document(COVID_RESTRICTIONS, "made")
    power = sources.document(f"{HEALTH_POWER}/section/45R", "2020-03-26")
    words = checked(power, HEALTH_POWER, HEALTH_TERMS)
    authority = checked(instrument, COVID_RESTRICTIONS, {
        "regulation/1/1": ("1:00 p.m. on 26th March 2020",),
        "regulation/6/1": ("leave the place where they are living without reasonable excuse",),
    })
    preamble, = instrument.root.iter(LEG + "SecondaryPreamble")
    recital = " ".join(" ".join(preamble.itertext()).split())
    require("the restrictions and requirements imposed by these Regulations are proportionate" in recital
            and "by reason of urgency, it is necessary to make this instrument" in recital,
            "The original public-health recitals differ")
    made, = [node.attrib for node in instrument.root.iter(META + "Made")]
    laid, = [node.attrib for node in instrument.root.iter(META + "Laid")]
    operation_day, = printed_date(authority["regulation/1/1"])
    require(made["Date"] == laid["Date"] == operation_day and made["Time"] == "13:00:00"
            and laid["Time"] == "14:30:00", "The original timing for S.I. 2020/350 differs")
    memorandum, pdf = pdf_page(
        directory, "covid-restrictions-em.pdf", f"{TNA}/uksi/2020/350/pdfs/uksiem_20200350_en.pdf",
        "6886ad2d9920017725f1fc8d988845aaa21c5063a88f9f4fa08364badfad7f3a",
    )
    require("came into force at [12.00pm on 26 March 2020]" in memorandum,
            "The explanatory memorandum's stated time differs")
    require(reviewed["instrument"] == COVID_RESTRICTIONS, "The reviewed resolutions identify a different instrument")
    editions = (sources.document(HEALTH_POWER, version) for version in (operation_day, str(AS_OF)))
    restriction_sources = [{**reference(act), "clauses": checked(act, HEALTH_POWER, RESTRICTION_TERMS)}
                           for act in editions]
    require(restriction_sources[0]["clauses"] == restriction_sources[1]["clauses"],
            "The quoted powers or conditions have changed since 2020")
    case_url = "https://www.judiciary.uk/wp-content/uploads/2020/12/Dolan-v-SSHSC-judgment-011220-.pdf"
    case_sha256 = "8cf5e3516b4ffb852909cd6e733fd1925c887b5b7dad00f6c57d6d3b95413871"
    first, court = pdf_page(directory, "dolan-2020-ewca-civ-1605.pdf", case_url, case_sha256)
    facts, _ = pdf_page(directory, "dolan-2020-ewca-civ-1605.pdf", case_url, case_sha256, 2)
    holding, _ = pdf_page(directory, "dolan-2020-ewca-civ-1605.pdf", case_url, case_sha256, 14)
    require("Neutral Citation Number: [2020] EWCA Civ 1605" in first
            and "At 13.00 on that date" in facts
            and "of the type which could be imposed by a justice of the peace" in holding
            and "The breadth of those provisions is not to be cut down" in holding,
            "The court's source or interpretation differs")
    court = {**court, "citation": "[2020] EWCA Civ 1605", "checked_pages": [1, 2, 14], "reasoning_paragraphs": [59, 63]}
    return {"instrument": reference(instrument), "power": {**reference(power), "clauses": words},
            "made": made, "laid": laid, "coming_into_force_clause": authority["regulation/1/1"],
            "movement_clause": authority["regulation/6/1"], "preamble": recital,
            "restriction_authorities": restriction_sources, "judgment": court,
            "memorandum": {**pdf, "reported_start": "2020-03-26T12:00:00"},
            "reviewed_proceedings": reviewed}


def cases(result):
    election_case, health_case = result["elections"], result["health"]
    reviewed = health_case["reviewed_proceedings"]

    def day(day_string):
        return f"({day_term(day_string)} : PlainDate)"

    def instant(record):
        clock = time.fromisoformat(record["Time"])
        seconds = clock.hour * 3600 + clock.minute * 60 + clock.second
        return f"⟨{day_term(record['Date'])}, {seconds}⟩"

    def following(day_string):
        return (date.fromisoformat(day_string) + timedelta(days=1)).isoformat()

    laid = day(election_case["original"]["laid"])
    original_start = day(election_case["original"]["stated_start"])
    division = day(election_case["agreed_lords_address"]["date"])
    replacement_start = day(election_case["replacement"]["effective"])
    made = day(health_case["made"]["Date"])
    last_approval = reviewed["timeline"]["approval_period_ends"]
    calendar = reviewed["calendar"]

    def recess(entry):
        return f"⟨{day(following(entry['both_houses_rose']))}, {day(entry['both_houses_returned'])}, .bothHousesAdjourned⟩"

    return f"""import UKLaw.Interpretation.ParliamentaryScrutiny
import UKLaw.Legislation.HealthProtectionMeasures

open Std.Time UKLaw UKLaw.Interpretation.ParliamentaryScrutiny
open UKLaw.Legislation.HealthProtectionMeasures

private def londonLaying : LayingDays := ⟨none, some {laid}⟩
private def limitedCalendar : CalendarEvidence := ⟨[], none⟩

theorem londonElectionRules :
    madeNegativeResolutionInTime .bothHouses londonLaying .lords {division} limitedCalendar = .established ∧
    madeNegativeBarOn .bothHouses londonLaying .lords {division} {division} limitedCalendar = .ruledOut ∧
    madeNegativeBarOn .bothHouses londonLaying .lords {division} {original_start} limitedCalendar = .established ∧
    compare {division} {original_start} = .lt ∧
    compare {original_start} {replacement_start} = .lt := by decide +kernel

private def approvalCalendar : CalendarEvidence :=
  ⟨[{recess(calendar['easter'])}, {recess(calendar['may_break'])}],
    some ({made}, {day(last_approval)})⟩
private def madeInstant : CivilInstant := {instant(health_case['made'])}
private def layingInstant : CivilInstant := {instant(health_case['laid'])}

theorem urgentRestrictionsApproval :
    urgentEnglishHealthApprovalsInTime {made} {day(reviewed['commons']['date'])}
      {day(reviewed['lords']['date'])} approvalCalendar = .established ∧
    periodExpiredBefore approvalCalendar 28 {made} {day(last_approval)} = .ruledOut ∧
    periodExpiredBefore approvalCalendar 28 {made} {day(following(last_approval))} = .established ∧
    madeLayingBeforeOperation .bothHouses (some layingInstant) (some layingInstant) madeInstant = .ruledOut ∧
    section4LayingRequirementMet .ruledOut .unverified .unverified = .unverified :=
  by decide +kernel

theorem domesticHealthRestrictionConditions :
    restrictionConditions45CAndD .established .established .placesOrContacts
      (.direct .established) = .established ∧
    restrictionConditions45D .isolationOrQuarantine (.direct .established) = .ruledOut ∧
    restrictionConditions45D .isolationOrQuarantine (.enables .established .ruledOut .established) = .established ∧
    restrictionConditions45D .placesOrContacts (.enables .established .ruledOut .unverified) = .unverified ∧
    restrictionConditions45D .ordinary (.enables .ruledOut .established .established) = .ruledOut :=
  by decide +kernel

private def draftExample : LayingDays := ⟨some ⟨2020, 1, 1, by decide +kernel⟩, some ⟨2020, 1, 3, by decide +kernel⟩⟩
private def draftCalendar : CalendarEvidence :=
  ⟨[], some (⟨2020, 1, 1, by decide +kernel⟩, ⟨2020, 2, 14, by decide +kernel⟩)⟩

theorem scrutinyBoundaryExamples :
    draftNegativeWaitingPeriodElapsed .bothHouses draftExample ⟨2020, 2, 11, by decide +kernel⟩
      draftCalendar = .ruledOut ∧
    draftNegativeWaitingPeriodElapsed .bothHouses draftExample ⟨2020, 2, 12, by decide +kernel⟩
      draftCalendar = .established ∧
    draftNegativeResolutionInTime .bothHouses draftExample .lords ⟨2020, 2, 12, by decide +kernel⟩
      limitedCalendar = .unverified ∧
    draftNegativeResolutionInTime .commonsOnly draftExample .lords ⟨2020, 2, 1, by decide +kernel⟩
      draftCalendar = .ruledOut ∧
    section7DisplacesMadeProcedure true false = true := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--files", type=Path, default=INPUTS)
    parser.add_argument("--reviewed", type=Path, default=OUTPUT / "reviewed-proceedings.json")
    parser.add_argument("--effects", type=Path, default=OUTPUT / "election-effects.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    historical, dated = (sources.document(STATUTORY_INSTRUMENTS_ACT, version)
                         for version in ("2000-02-22", str(AS_OF)))
    result = {
        "as_of": str(AS_OF),
        "1946_act": [{**reference(c), "clauses": checked(c, STATUTORY_INSTRUMENTS_ACT, STATUTORY_TERMS)}
                     for c in (historical, dated)],
        "elections": election(sources, args.files, json.loads(args.effects.read_bytes())),
        "health": health(sources, args.files, json.loads(args.reviewed.read_bytes())),
        "effects_sha256": digest(args.effects), "reviewed_sha256": digest(args.reviewed),
        "model_sha256": digest(MODEL), "health_model_sha256": digest(HEALTH_MODEL), "script_sha256": digest(Path(__file__)),
    }
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "ParliamentaryScrutinyCases.lean"
    proof.write_text(cases(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof"] = {"file": proof.name, "sha256": digest(proof)}
    result = json.loads(json.dumps(result))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The parliamentary receipt differs")
    json_file(args.output / "sources.json", result)
    print("Lean checked parliamentary scrutiny and the public-health restrictions in the reviewed sources")


if __name__ == "__main__":
    main()
