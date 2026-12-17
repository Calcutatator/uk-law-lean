"""Verify Northern Ireland fire service commencement, revocations and savings."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .gap_recovery import official_print_path
from .ni_chronological_tables import WORK as TABLES, page_rows
from .parliamentary_scrutiny import pdf_page
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, TNA, OfficialSources

OLD = "nisi/1984/1821"
ORDER = "nisi/2006/1254"
FIRST, SECOND = "nisr/2006/257", "nisr/2010/328"
REGULATIONS = "nisr/2010/325"
PENSION_ACT = "nia/2014/2"
PENSION_ORDER = "nisr/2014/57"
WORK = CACHE / "ni-fire-services"
OUTPUT = Path("results/2026-12-11/northern-ireland-fire-services")
MODEL = Path("UKLaw/Legislation/NorthernIrelandFireServices.lean")
VISUALLY_CHECKED_1951_NUMBERS = [(1947, 207), (1947, 208), (1947, 209), (1949, 25),
                                 (1950, 4), (1950, 5), (1950, 6)]

ORDER_TERMS = {
    "article/3/2": ("fire and rescue authority for Northern Ireland",),
    "article/3/4": ("Fire Authority for Northern Ireland is hereby dissolved",),
    "schedule/2/paragraph/2/1": ("immediately before the appointed day", "be exercisable by the Board"),
    "schedule/2/paragraph/2/2": ("only to provisions which have continuing effect",),
    "schedule/2/paragraph/5/3": ("in effect immediately before that day", "continue to have effect to the same extent"),
    "schedule/2/paragraph/5/4": ("including any legal proceedings", "may be continued by or in relation to the Board"),
    "article/25/1": ("reasonably practicable", "employees", "harm caused by fire in the workplace"),
    "article/25/2/a": ("carry out an assessment of the workplace",),
    "article/25/3/a": ("in accordance with regulations under Article 29, review the assessment",),
    "article/26/1": ("control to any extent of relevant premises", "to that extent"),
    "article/26/2/b": ("reasonable for a person in his position to take", "safety of relevant persons"),
    "article/26/3": ("other than by virtue of", "the owner of the relevant premises shall also comply"),
    "article/26/3/a": ("carrying on by the person (whether for profit or not) of an undertaking",),
    "article/26/3/b": ("owning relevant premises",),
    "article/26/4": ("by virtue of a contract or tenancy", "to the extent of the obligation"),
    "article/26/4/a": ("maintenance or repair of",),
    "article/26/4/b": ("safety in respect of harm caused by fire",),
    "article/26/5/a": ("in accordance with regulations under Article 29, review the assessment",),
    "article/50/1/a": ("domestic premises",),
    "article/50/1/b": ("normal ship-board activities", "solely by the crew under the direction of the master"),
    "article/50/1/c": ("mines and offshore installations",),
    "article/50/1/d": ("Borehole Sites and Operations Regulations (Northern Ireland) 1995",),
    "article/50/1/e": ("solely for the purposes of the armed forces of the Crown",),
    "article/50/1/f": ("solely by any visiting force or an international headquarters or defence organisation",),
    "article/50/1/g": ("situated within premises occupied solely for the purposes of the armed forces",),
    "article/50/1/h": ("agriculture or forestry", "land other than buildings", "away from the undertaking"),
    "article/50/3": ("a part of relevant premises",),
    "article/50": ("used in common by the occupants of more than one such dwelling",
                   "does not include a house in multiple occupation", "does not include any building on the surface"),
    "article/52": ("is, or may be, lawfully in the premises", "immediate vicinity of the premises",
                   "safety would be at risk in the event of fire", "engaged in the performance of an operational task",
                   "in its application to Article 26, a person such as is mentioned in paragraph (2)"),
    "article/52/2": ("assessment or a review under Article 26", "assessment or a review under Article 25",
                     "any employee of that employer"),
    "article/60/1": ("Notwithstanding the repeal", "Article 10 of that Order and any order made under it shall continue"),
    "article/60/2": ("with the approval of the Department of Finance and Personnel", "amend or repeal Article 10",
                    "amend or revoke any order made under it"),
    "article/60/3": ("a date earlier than the making of the order",),
    "article/60/4": ("pension, gratuity or allowance granted", "had accrued before the date on which the repeal takes effect"),
    "article/63/2": ("first column of Schedule 4", "repealed to the extent set out in the second column"),
}

REGULATION_TERMS = {
    "regulation/1": ("come into operation on 15th November 2010",),
    "regulation/2/3": ("to the extent that the person has duties under either of those Articles",),
    "regulation/3/1": ("assessment under Article 25 or 26", "regularly so as to keep it up to date"),
    "regulation/3/2/a": ("reason to suspect that it is no longer valid",),
    "regulation/3/2/b": ("significant change in the matters to which it relates",),
    "regulation/16/1": ("necessary in order to ensure the safety of relevant persons", "facilities, equipment and devices",
                        "including any statutory provision repealed or revoked by, under, or by virtue of the 2006 Order",
                        "suitable system of maintenance"),
    "regulation/16/5": ("under other statutory provisions", "provided in connection with fire safety measures"),
    "regulation/23/1": ("necessary in order to secure the safety of fire fighters", "for the use by or protection of fire fighters",
                        "including any statutory provision repealed or revoked", "suitable system of maintenance"),
    "regulation/24/1": ("apply to the common areas of private dwellings as if they were relevant premises",),
    "regulation/24/2/a": ("control to any extent of the common areas", "to that extent"),
    "regulation/24/2/b": ("carries on an undertaking (whether for profit or not)", "has control to any extent"),
    "regulation/24/2/c": ("owns the common areas of private dwellings",),
}


def original_page(rule: str, file: str, sha: str, number: int, work: Path) -> tuple[str, dict]:
    url = f"{TNA}/{rule}/pdfs/{file}"
    path = official_print_path(rule, url, work)
    return pdf_page(path.parent, path.name, url, sha, page=number)


def historical(work: Path) -> dict:
    text, appointed = original_page("nisro/1947/206", "nisro_19470206_en.pdf",
        "f6025686a648e113e60e49be075563c79ae203a25f4809816a6b15be077d1743", 2,
        CACHE / "secondary-catalogue" / "early-print-recovery")
    require("first day of January, 1948" in text and "sub-section (3) of section twenty-nine, and of section thirty" in text
            and "1947. No. 168" in text, "The appointment and neighbouring instrument no longer match the reviewed page")
    text, repeal = original_page("nisro/1951/63", "nisro_19510063_en.pdf",
        "2e8ca3ac81d889ba98049701542d6d9af74a30788109744a02c5ce8a82f49915", 3, work)
    require("on the date hereof" in text and "are hereby revoked" in text and "1950 NQ. 6" in text
            and re.search(r"19\.?th day of April", text), "The 1951 commencement or revocation page differs")
    text, later = original_page("nisro/1957/77", "nisro_19570077_en.pdf",
        "4fac2125f5254850527a0f8de2f55c578b8ccb067b1b2a8b92f1cf7a524cba16", 2, work)
    require("on the 1st June, 1957" in text and "are hereby revoked" in text and "1951, No. 63" in text,
            "The 1957 commencement or revocation page differs")
    tables = []
    for page, targets, affecting in [(25, (207, 208, 209), (1951, "63")), (28, (4, 5, 6), (1951, "63")),
                                     (29, (63,), (1957, "77"))]:
        source, rows = page_rows(TABLES / f"{page}.html")
        for target in targets:
            row, = [row for row in rows if row["number"] == str(target)]
            require(row["cited_revoking_rules"] == [{"year": affecting[0], "number": affecting[1]}],
                    f"Chronological table revoker differs at {source['url']} No. {target}")
        tables.append({**source, "reviewed_numbers": list(targets)})
    return {
        "appointment": {**appointed, "clause": 2, "day": "1948-01-01",
                        "provisions": ["section/29/3", "section/30"], "following_instrument": "nisro/1947/168"},
        "repeals": [
            {**repeal, "clause": 4, "timing_clause": 3, "day": "1951-04-19",
             "numbers_reviewed_in_print": [list(rule) for rule in VISUALLY_CHECKED_1951_NUMBERS]},
            {**later, "clause": 4, "timing_clause": 3, "day": "1957-06-01", "numbers_reviewed_in_print": [[1951, 63]]},
        ],
        "tables": tables,
    }


def feed(sources: OfficialSources, work: Path, act: str) -> tuple[dict, list[dict]]:
    receipt = json.loads((work / (act.replace("/", "-") + "-effects.json")).read_bytes())
    require(receipt["path"] == f"/changes/affected/{act}/data.feed", f"Wrong changes feed for {act}")
    return receipt, complete_changes(sources, receipt)


def modern(sources: OfficialSources, work: Path) -> dict:
    order = sources.document(ORDER, AS_OF.isoformat())
    regulations = sources.document(REGULATIONS, AS_OF.isoformat())
    first, second = [sources.document(act, "made") for act in (FIRST, SECOND)]
    earlier = checked(first, FIRST, {
        "article/2": ("1st July 2006",),
        "article/2/a": ("Articles 3 to 24",),
        "article/2/b": ("Articles 53 to 63",),
        "article/2/c": ("Schedules 1 and 2",),
        "article/2/e/ii": ("Articles 3 to 20 and 49A to 52", "Schedules 1, 2, 3 and 5", "Order 1984"),
    })
    remainder = checked(second, SECOND, {"article/2": ("In so far as not already in operation", "15th November 2010")})
    start, = printed_date(earlier["article/2"])
    safety, = printed_date(remainder["article/2"])
    clauses = checked(order, ORDER, ORDER_TERMS)
    regulation_clauses = checked(regulations, REGULATIONS, REGULATION_TERMS)
    checked(order, ORDER, {"article/52": ("section 1 of the Houses in Multiple Occupation Act (Northern Ireland) 2016",)})
    require(printed_date(regulation_clauses["regulation/1"]) == (safety,), "The Regulations use a different start date")
    receipts, effects = {}, {}
    for act in (ORDER, OLD, FIRST, SECOND, REGULATIONS):
        receipts[act], effects[act] = feed(sources, work, act)
    require(effects[FIRST] == effects[SECOND] == [], "An appointment order has a later recorded effect")
    for lower, upper, source, day in ((3, 24, FIRST, start), (53, 63, FIRST, start), (25, 52, SECOND, safety)):
        for number in range(lower, upper + 1):
            entry, = [e for e in effects[ORDER] if e["affected_label"] == f"art. {number}" and
                      e["type"] == "coming into force" and e["affecting_act"] == source]
            require(any(s["day"] == day and s["qualification"] == "whole" for s in entry["stages"]),
                    f"Article {number} has a different appointment record")
    regulated = {1, 3, 16, 23, 24}
    for effect in effects[REGULATIONS]:
        if match := re.match(r"^reg\. (\d+)(?:\D|$)", effect["affected_label"]):
            if int(match[1]) in regulated:
                require(effect["type"] == "coming into force" and
                        any(s["day"] == safety for s in effect["stages"]), "A reviewed regulation has a different effect")
    repealed, = [e for e in effects[OLD] if e["affected_label"] == "Order" and e["type"] == "repealed" and
                 e["affecting_act"] == ORDER and e["affecting_label"] == "Sch. 4"]
    require([(s["day"], s["qualification"]) for s in repealed["stages"] if s["day"]] ==
            [(start, "qualified"), (safety, "remainder")], "The earlier Order's repeal stages differ")
    pension_effect, = [e for e in effects[OLD] if e["affected_label"] == "art. 10(3A)" and
                       e["type"] == "inserted" and e["affecting_act"] == PENSION_ACT]
    return {
        "order": {**reference(order), "checked_clauses": list(clauses)},
        "regulations": {**reference(regulations), "checked_clauses": list(regulation_clauses)},
        "appointments": [{**reference(first), "day": start, "article_ranges": [[3, 24], [53, 63]]},
                         {**reference(second), "day": safety, "article_ranges": [[25, 52]]}],
        "changes": receipts, "former_order_repeal": repealed, "former_pension_provision_amendment": pension_effect,
    }


def pension(sources: OfficialSources, current: dict) -> dict:
    act = sources.document(PENSION_ACT, "enacted")
    terms = checked(act, PENSION_ACT, {"schedule/8/paragraph/16": (
        "Fire Services (Northern Ireland) Order 1984", "Article 10", "continued by Article 60", "after paragraph (3) insert")})
    inserted = [" ".join(" ".join(block.itertext()).split()) for block in act.root.iter(LEG + "BlockAmendment")]
    provision, = [text for text in inserted if text.startswith("3A Paragraphs (1) to (3) are subject to sections 18 and 19")]
    require("Public Service Pensions Act (Northern Ireland) 2014" in provision,
            "The continued provision refers to a different pensions Act")
    commencement = sources.document("nisr/2014/123", "made")
    appointment = checked(commencement, "nisr/2014/123", {
        "article/2/1": ("28th April 2014",),
        "article/2/1/r": ("section 27 of the Act", "Schedule 8"),
    })
    order = sources.document(PENSION_ORDER, "made")
    preamble = " ".join(" ".join(order.root.itertext()).split())
    require(all(word in preamble for word in ("powers conferred by Article 10", "Fire Services (Northern Ireland) Order 1984",
                                             "Article 10 was continued", "Article 60(1) and (2)",
                                             "Department of Finance and Personnel approves this Order")),
            "The original 2014 scheme Order no longer shows the continued authority")
    effect = current["former_pension_provision_amendment"]
    day, = [s["day"] for s in effect["stages"] if s["day"] and s["qualification"] == "whole"]
    require(printed_date(appointment["article/2/1"]) == (day,), "The 2014 amendment has a different appointment record")
    revised = sources.document(PENSION_ACT, AS_OF.isoformat())
    restrictions = checked(revised, PENSION_ACT, {
        "section/18/1": ("No benefits are to be provided under an existing scheme", "service after the closing date"),
        "section/18/3/a": ("defined contributions scheme",),
        "section/18/3/b": ("benefits excepted by Schedule 5",),
        "section/18/4": ("closing date is 31 March 2015",),
        "section/18/4A": ("does not apply, and is treated as never having applied", "section 89(4)"),
        "section/18/4A/a": ("section 2(1) of PSPJOA 2022",),
        "section/18/4A/b": ("section 42(2) of that Act",),
        "section/18/10": ("death in service",),
        "section/19/1": ("a scheme listed in Schedule 6 that is connected with it",),
        "section/19/2": ("exercisable only in relation to those benefits",),
        "section/19/3": ("may provide for exceptions",),
        "schedule/5/paragraph/6": ("An order under Article 10", "Exceptions: injury benefits and compensation benefits"),
        "schedule/6/paragraph/5": ("Article 10 of the Fire Services (Northern Ireland) Order 1984",
                                   "Specified benefits: injury benefits and compensation benefits"),
    })
    remedy = sources.document("ukpga/2022/7", AS_OF.isoformat())
    checked(remedy, "ukpga/2022/7", {"section/89/4": ("subject to the following savings and transitional provision",)})
    closing, = printed_date(restrictions["section/18/4"])
    return {"amending_act": {**reference(act), "checked_clauses": list(terms)},
            "commencement_order": {**reference(commencement), "checked_clauses": list(appointment)},
            "amending_order": reference(order), "insertion_day": day,
            "legacy_restrictions": {**reference(revised), "checked_clauses": list(restrictions),
                                    "closing_day": closing, "additional_savings": reference(remedy)}}


def proof_source(history: dict, current: dict, pensions: dict) -> str:
    early, later = [day_term(row["day"]) for row in history["repeals"]]
    start, modern_start = [day_term(row["day"]) for row in current["appointments"]]
    legacy_closing = day_term(pensions["legacy_restrictions"]["closing_day"])
    numbers = ", ".join(f"⟨{year}, {number}⟩" for year, number in history["repeals"][0]["numbers_reviewed_in_print"])
    return f"""import UKLaw.Legislation.NorthernIrelandFireServices

open Std.Time UKLaw UKLaw.Legislation.NorthernIrelandFireServices

set_option maxRecDepth 8192

theorem checkedHistoricalAppointedScope :
    appointment1948 = {day_term(history['appointment']['day'])} ∧
    appointment1948Coverage.coverage "section/29/3" = .entire ∧
    appointment1948Coverage.coverage "section/29" = .part ∧
    appointment1948Coverage.coverage "section/30" = .entire ∧
    appointment1948Coverage.coverage "section/31" = .outside := by decide +kernel

theorem checkedRevocations :
    revokedBy1951 = [{numbers}] ∧
    revokedBy1951.all (fun rule => checkedRevocationDay rule == some {early}) = true ∧
    checkedRevocationDay ⟨1951, 63⟩ = some {later} := by decide +kernel

theorem appointingOrdersAgree :
    (List.range 22).all (fun n => appointedArticleStart (n + 3) == some {start}) = true ∧
    (List.range 11).all (fun n => appointedArticleStart (n + 53) == some {start}) = true ∧
    (List.range 28).all (fun n => appointedArticleStart (n + 25) == some {modern_start}) = true := by decide +kernel

theorem savingAppliesAtLaterPensionAmendment :
    savedFrom1984Repeal {day_term(pensions['insertion_day'])} .article10 = .established ∧
    savedFrom1984Repeal {day_term(pensions['insertion_day'])} .orderUnderArticle10 = .established ∧
    savedFrom1984Repeal {day_term(pensions['insertion_day'])} .otherProvision = .ruledOut := by decide +kernel

theorem preservedSchemesStillHaveServiceRestrictions :
    let closing : PlainDate := {legacy_closing}
    existingFirefighterSchemeClosingDay = closing ∧
    section18BarsBenefit closing .established ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ = .ruledOut ∧
    section18BarsBenefit (closing.addDays 1) .established
      ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ = .established ∧
    section18BarsBenefit (closing.addDays 1) .established
      ⟨.ruledOut, .ruledOut, .established, .ruledOut⟩ = .ruledOut ∧
    withinSection19ClosurePower .established .injury = .established ∧
    withinSection19ClosurePower .established .pension = .ruledOut := by decide +kernel

theorem defunctEnablingPowerDoesNotTransfer :
    functionTransfersToBoard {start} .established .ruledOut = .ruledOut := by decide +kernel

private def sharedPrivateDwelling : PremisesFacts :=
  ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut,
   .ruledOut, .ruledOut, .ruledOut⟩

theorem differentScopeForFirefighterEquipmentInSharedDwelling :
    relevantPremises sharedPrivateDwelling = .ruledOut ∧
    sharedDwellingDutyHolder (fireSafetyRegimeOn {modern_start} .northernIreland)
      .established .ruledOut .established = .established := by decide +kernel

theorem specificMaintenanceDutyCanFollowRepeal :
    relevantPersonEquipmentMaintenance .established .established .established .established
      .provisionEndedBy2006Order = .established ∧
    relevantPersonEquipmentMaintenance .established .established .established .ruledOut
      .provisionEndedBy2006Order = .ruledOut := by decide +kernel

theorem significantChangeRequiresReview :
    (assessmentReview .established .established .ruledOut .established).reviewOnChangedCircumstances =
      .established := by decide +kernel
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sources", type=Path, default=WORK)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    history = historical(args.sources)
    current = modern(sources, args.sources)
    pensions = pension(sources, current)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "FireServicesSourceChecks.lean"
    proof.write_text(proof_source(history, current, pensions), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    payload = {"as_of": str(AS_OF), "historical": history, "modern": current, "pension_saving": pensions,
               "model_sha256": digest(MODEL), "lean_proof_sha256": digest(proof)}
    if args.expect:
        require(payload == json.loads(args.expect.read_bytes()), "The fire service source receipts differ on replay")
    json_file(args.output / "sources.json", payload)


if __name__ == "__main__":
    main()
