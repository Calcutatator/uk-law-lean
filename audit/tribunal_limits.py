"""Read and replay the October 2026 tribunal transition tables in S.I. 2026/954."""

import argparse
import json
from pathlib import Path

from .holiday_pay import XHTML, xml_words
from .sources import CACHE, OfficialSources

RESULT = Path("results/2026-12-11/tribunal-time-limits")
WORKING_TIME_DATE = "the exercise of the right should have been permitted"
WORKING_TIME_EVENTS = "exerciseOfRightDue multiDayRestOrLeaveDueToBegin paymentDue"
TIME_OFF_DATE = "the time off was taken"
TIME_OFF_EVENTS = "timeOffTaken timeOffDue"

# Each entry pins the enactment heading and the relevant-date wording before
# encoding its reviewed event choices. A + marks a last-of-several event.
TABLES = (
    (
        ("section 66 (1)", "making of the relevant determination", "unionDetermination"),
        ("section 68a (1)", "last of the deductions", "wagesPaid +wagesPaid"),
        ("section 87 (1)", "last of the payments", "emolumentsPaid +emolumentsPaid"),
        ("section 145c (1)", "when the last offer was made", "offerMade +offerMade"),
        ("section 189 (1)", "last of the dismissals to which the complaint relates has taken effect", "+dismissalTookEffect"),
        ("section 192 (1)", "last of the days", "remunerationDueDay +remunerationDueDay"),
        ("section 126 (1)", "decision of the secretary of state on the application was communicated", "governmentDecisionCommunicated"),
        ("section 23 (1)", "the last deduction or payment in the series", "wagesPaid employerReceivedPayment +wagesPaid +employerReceivedPayment"),
        ("section 34 (1)", "entitled to the guarantee payment", "remunerationDueDay"),
        ("section 54 (1)", "time off should have been permitted, or that the payment should have been made", "timeOffDue paymentDue"),
        ("section 57(1), 57zc(1)", "date of the appointment in question", "appointment"),
        ("section 57b", "date when the refusal occurred", "refusal"),
        ("section 63 (1) or 63c (1)", TIME_OFF_DATE, TIME_OFF_EVENTS),
        ("section 63i (1)", "under section 63i (6)", "studyApplicationDateUnderSection63I"),
        ("section 70 (1)", "day in respect of which the employee is entitled to remuneration", "remunerationDueDay"),
        ("section 70 (4)", "first day of the suspension", "suspensionBegan"),
        ("section 70a (1) or (4)", "supply of the agency worker to a hirer was ended on maternity grounds", "supplyEndedOnMaternityGrounds"),
        ("section 80h (1)", "under section 80h (6)", "flexibleWorkingDateUnderSection80H"),
        ("section 111 (1)", "effective date of termination", "employmentTerminated"),
        ("section 188 (1)", "decision of the secretary of state on the application was communicated", "governmentDecisionCommunicated"),
        ("section 11 (1) of the national minimum wage act", "period of fourteen days following the date of receipt", "minimumWageRecordsNotice"),
        ("section 11 (1) of the employment relations act", "date of the failure or threat", "failureOrThreat"),
        ("section 120 of the equality act", "the end of the period", "discriminatoryAct continuingConductEnded failureDecidedOrDeemed"),
    ),
    (
        ("regulation 30 (1)", WORKING_TIME_DATE, WORKING_TIME_EVENTS),
        ("regulation 27 (1)", TIME_OFF_DATE, TIME_OFF_EVENTS),
        ("regulation 18 (1) of the merchant shipping", WORKING_TIME_DATE, WORKING_TIME_EVENTS),
        ("regulation 18 (1) of the civil aviation", WORKING_TIME_DATE, WORKING_TIME_EVENTS),
        ("regulation 19 (1)", WORKING_TIME_DATE, WORKING_TIME_EVENTS),
        ("regulation 12 (1) of the 2006 regulations", "date of the relevant transfer", "transferOccurred"),
        ("regulation 15 (1) of the 2006 regulations", "relevant transfer is completed", "transferCompleted"),
        ("regulation 15 (10) of the 2006 regulations", "date of the tribunal's order", "tribunalOrderMade"),
        ("paragraph 4 (1) of the schedule", TIME_OFF_DATE, TIME_OFF_EVENTS),
        ("regulation 17 (1)", WORKING_TIME_DATE, WORKING_TIME_EVENTS),
        ("regulation 28 (1)", TIME_OFF_DATE, TIME_OFF_EVENTS),
        ("regulation 18 (2) of the agency workers", "series of similar acts or failures", "agencyInfringementDetrimentOrBreach +agencyInfringementDetrimentOrBreach"),
        ("regulation 18 (2) of the agency workers", "last date, on which other individuals were informed", "otherPersonInformedOfVacancy +otherPersonInformedOfVacancy"),
        ("regulation 26 (1)", WORKING_TIME_DATE, WORKING_TIME_EVENTS),
    ),
)


def read_tables(source) -> list[dict]:
    rows = []
    tables = list(source.root.iter(f"{XHTML}table"))[:2]
    for table_number, (table, rules) in enumerate(zip(tables, TABLES, strict=True), 1):
        headings, contents, *entries = table.iter(f"{XHTML}tr")
        if [xml_words(cell) for cell in headings] != ["column 1", "column 2"] or [
            xml_words(cell) for cell in contents
        ] != ["enactment", "relevant date"]:
            raise ValueError(f"Unexpected heading in transitional table {table_number}")
        for row_number, (entry, (heading_pin, rule_pin, events)) in enumerate(zip(entries, rules, strict=True), 1):
            heading, date_rule = entry
            if not xml_words(heading).startswith(heading_pin) or rule_pin not in xml_words(date_rule):
                raise ValueError(f"Unexpected clause in table {table_number}, row {row_number}")
            references = sorted({node.get("URI") for node in heading.iter() if node.get("URI")})
            rows.append({
                "table": table_number,
                "row": row_number,
                "enactment": " ".join(" ".join(heading.itertext()).split()),
                "rule": " ".join(" ".join(date_rule.itertext()).split()),
                "events": events.split(),
                "references": references,
            })
    return rows


def lean_trigger(event: str) -> str:
    if event == "minimumWageRecordsNotice":
        return ".minimumWageRecordsNotice"
    if event.startswith("+"):
        return ".lastDayOf ." + event[1:]
    return ".onDay ." + event


def certificate(rows: list[dict]) -> str:
    entries = ",\n".join(f"  ⟨{r['table']}, {r['row']}, [{', '.join(map(lean_trigger, r['events']))}]⟩" for r in rows)
    return """-- Generated by python -m audit.tribunal_limits --write.
import UKLaw.Legislation.TribunalTimeLimits

namespace UKLaw.TribunalTimeLimits.December2026

open Std.Time

def rows : List TableRow := [
""" + entries + """
]

theorem bothStatutoryTablesAreCovered :
    ((rows.filter (·.table == 1)).map (·.row)) = List.range' 1 23 ∧
    ((rows.filter (·.table == 2)).map (·.row)) = List.range' 1 14 ∧
    rows.length = 37 ∧ rows.all (fun r => !r.admitted.isEmpty) = true := by decide +kernel

private def beforeChange : PlainDate := ⟨2026, 9, 30, by decide +kernel⟩
private def onChange : PlainDate := ⟨2026, 10, 1, by decide +kernel⟩
private def lookup (table entry : Nat) : TableRow :=
  (rows.find? (fun row => row.table == table && row.row == entry)).getD ⟨0, 0, []⟩

private def eventsFor (trigger : Trigger) (day : PlainDate) : Dates :=
  match trigger with
  | .onDay event => .forOne event day
  | .lastDayOf event => .forLastOf event [day.addDays (-1), day] .established
  | .minimumWageRecordsNotice => .minimumWageNotice (day.addDays (-14)) .ordinaryPeriod

theorem everyListedTriggerUsesTheSameOctoberCutoff :
    rows.all (fun row => row.admitted.all fun trigger =>
      decide (versionFor row (eventsFor trigger beforeChange) = .established .earlierEnactment ∧
              versionFor row (eventsFor trigger onChange) = .established .schedule12)) = true := by
  decide +kernel

theorem examplesUsingDistinctTriggers :
    versionFor (lookup 1 8) (.forLastOf .wagesPaid [onChange, beforeChange] .established) = .established .schedule12 ∧
    versionFor (lookup 2 1) (.forOne .multiDayRestOrLeaveDueToBegin beforeChange) = .established .earlierEnactment ∧
    versionFor (lookup 1 23) (.forOne .continuingConductEnded onChange) = .established .schedule12 ∧
    versionFor (lookup 2 7) (.forOne .transferCompleted beforeChange) = .established .earlierEnactment ∧
    versionFor (lookup 2 8) (.forOne .tribunalOrderMade onChange) = .established .schedule12 ∧
    versionFor (lookup 2 13) (.forLastOf .otherPersonInformedOfVacancy [beforeChange, onChange] .established) =
      .established .schedule12 ∧
    versionFor (lookup 2 13) (.forOne .agencyInfringementDetrimentOrBreach onChange) = .outsideRule ∧
    versionFor (lookup 1 21) (.minimumWageNotice ⟨2026, 9, 17, by decide +kernel⟩ .ordinaryPeriod) = .established .schedule12 ∧
    otherwiseRelevantDay true (.forOne .cessationOfEmploymentUnderSection11 beforeChange) =
      .established beforeChange := by decide +kernel

end UKLaw.TribunalTimeLimits.December2026
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the table evidence and Lean certificate")
    args = parser.parse_args()
    capture = OfficialSources(CACHE / "official", offline=True).document("uksi/2026/954", "made")
    rows = read_tables(capture)
    record = {"url": capture.url, "sha256": capture.digest, "rows": rows}
    artifacts = {"rows.json": json.dumps(record, ensure_ascii=False, indent=2) + "\n", "Transitions.lean": certificate(rows)}
    for filename, value in artifacts.items():
        path = RESULT / filename
        if args.write:
            RESULT.mkdir(parents=True, exist_ok=True)
            path.write_text(value, encoding="utf-8")
        elif path.read_text(encoding="utf-8") != value:
            raise ValueError(f"Source or model has changed at {path}")
    print(f"Replayed {len(rows)} relevant-date rows in the two official tables")


if __name__ == "__main__":
    main()
