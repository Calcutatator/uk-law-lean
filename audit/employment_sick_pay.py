"""Reconcile the 2026 sick-pay appointments, transitional clauses and upratings."""

import argparse
import json
import re
from datetime import date, timedelta
from decimal import Decimal
from pathlib import Path

from .appointment_amendments import full_clause, matching_effects, receipt, text_at
from .bulk import json_file
from .bulk_inputs import digest
from .collect_effects import collect_feed
from .commencement_catalogue import EMPLOYMENT_SICK_PAY, source_words
from .primary_scope import printed_date
from .provision_commencement import day_term
from .published_inventory import AS_OF
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ACT = "ukpga/2025/36"
ORDER = "uksi/2026/373"
CONSEQUENTIAL = "uksi/2026/210"
CONTRIBUTIONS = "uksi/2001/1004"
LEAN = Path("UKLaw/Legislation/EmploymentSickPaySources.lean")
REVIEWED_ORDER = "456c9187d703df06cf3ecab39ab8e6c420fd10dd58f4edf83a4a0876f84ef3fb"


def pence(wording: str) -> list[int]:
    return [int(Decimal(amount) * 100) for amount in re.findall(r"£(\d+(?:\.\d{2})?)\b", wording)]


def single_count(wording: str, pattern: str) -> int:
    match = re.search(pattern, wording)
    require(match is not None, f"The expected count differs in {wording!r}")
    return int(match[1])


def build(sources: OfficialSources) -> tuple[dict, str]:
    order = sources.document(ORDER, "made")
    require(order.digest == REVIEWED_ORDER, "The sick-pay transitional wording needs review")
    changes = collect_feed(sources, f"/changes/affected/{ORDER}/data.feed")
    require(changes["complete"] and changes["unique_entries"] == 0, "Changes to the sick-pay order need reconciliation")
    act = sources.document(ACT, "enacted")
    clauses = {f"regulation/{n}": full_clause(order, f"regulation/{n}") for n in range(1, 7)}
    day, = printed_date(text_at(order, "regulation/2"))
    previous_day = (date.fromisoformat(day) - timedelta(days=1)).isoformat()
    snapshot = AS_OF.isoformat()

    waiting = text_at(order, "regulation/3/2/b/iii")
    require(waiting == "would have been a waiting day had sections 10 or 12 of the 2025 Act (as the case may be) not come into force.",
            "The counterfactual has changed")
    require(printed_date(text_at(order, "regulation/3/2/a")) == (previous_day,)
            and printed_date(text_at(order, "regulation/3/2/b/i")) == (day,), "The waiting-day boundary differs")
    require("at least two consecutive days" in clauses["regulation/3"]
            and "not more than two days of incapacity" in clauses["regulation/3"], "The qualifying period length or scope differs")
    require("the critical date” means the first day of the qualifying period" in clauses["regulation/3"],
            "The waiting-day critical date differs")
    long_absence_cutoff, _ = printed_date(text_at(order, "regulation/5/5/b"))
    for regulation in (5, 6):
        require(printed_date(text_at(order, f"regulation/{regulation}/5/a")) == (long_absence_cutoff,)
                and printed_date(text_at(order, f"regulation/{regulation}/5/b")) == (long_absence_cutoff, previous_day),
                "The continuous-incapacity exclusion has different dates")
        require("the critical date” means the first day of the employee’s period of incapacity for work" in clauses[f"regulation/{regulation}"],
                "The deemed entitlement has a different critical date")

    lower_band, upper_band, protected_rate = pence(clauses["regulation/4"])
    historic_contributions = sources.document(f"{CONTRIBUTIONS}/regulation/10", previous_day)
    lower_limit, = pence(text_at(historic_contributions, "regulation/10/a"))
    require(lower_band == lower_limit, "The quoted minimum differs from the preceding Class 1 limit")
    consequential = sources.document(CONSEQUENTIAL, "made")
    require(printed_date(text_at(consequential, "regulation/1/2")) == (day,), "The consequential amendments start on another day")
    appointments = {}
    for number, letter in enumerate("abcd", start=10):
        readings = matching_effects(sources, ACT, ORDER, {(f"s. {number}", "coming into force")}, affecting_clause=f"reg. 2({letter})")
        require(readings["effects"][0]["day"] == day, f"The effects feed gives another date for section {number}")
        appointments[f"section/{number}"] = readings["effects"][0]
    territory_evidence = {}
    rate_facts = {}
    for (territory, previous_act, minimum, limit, weekly, up, timing_clause, amendment, consequential_clause) in (
        ("greatBritain", "ukpga/1992/4", 152, 155, 157, "uksi/2026/148", "article/1/3/d", 11, "regulation/2/3"),
        ("northernIreland", "ukpga/1992/7", 148, 151, 153, "nisr/2026/59", "article/1/1/d", 13, "regulation/3/3"),
    ):
        old = sources.document(f"{previous_act}/part/XI", previous_day)
        revised = sources.document(f"{previous_act}/part/XI", snapshot)
        old_minimum = full_clause(old, f"section/{minimum}")
        new_minimum = full_clause(revised, f"section/{minimum}")
        before_limitation = full_clause(old, f"section/{limit}")
        after_limitation = full_clause(revised, f"section/{limit}")
        require("four or more consecutive days" in old_minimum and "one day which is, or of two or more consecutive days" in new_minimum,
                f"The incapacity minimum differs in {territory}")
        require("first three qualifying days" in before_limitation and "first three qualifying days" not in after_limitation,
                f"The waiting limitation differs in {territory}")
        link_weeks = single_count(old_minimum, r"separated by a period of not more than (\d+) weeks")
        require(link_weeks == single_count(new_minimum, r"separated by a period of not more than (\d+) weeks"),
                f"The statutory linking interval changed in {territory}")
        old_disqualifiers = sources.document(f"{previous_act}/schedule/11", previous_day)
        new_disqualifiers = sources.document(f"{previous_act}/schedule/11", snapshot)
        require("less than the lower earnings limit" in text_at(old_disqualifiers, "schedule/11/paragraph/2/c")
                and "schedule/11/paragraph/2/c" not in source_words(new_disqualifiers, previous_act),
                f"The lower earnings exclusion differs in {territory}")

        inserted = full_clause(act, f"section/{amendment}/2")
        earlier_cap, = pence(inserted)
        order_up = sources.document(up, "made")
        from_cap, to_cap = pence(text_at(order_up, "article/8"))
        timing = text_at(order_up, timing_clause)
        require(printed_date(timing) == (day,) and "5 and 8" in timing, f"The uprating timing differs in {territory}")
        clock = re.search(r"at (\d\d)\.(\d\d) on", timing)
        require(clock is not None and int(clock[1]) < 24 and int(clock[2]) < 60, f"Unsupported clock time in {timing!r}")
        old_rate = full_clause(old, f"section/{weekly}")
        new_rate = full_clause(revised, f"section/{weekly}")
        percentage = single_count(inserted, r"(\d+)%")
        require(pence(old_rate) == [earlier_cap] and from_cap == earlier_cap and to_cap == protected_rate
                and pence(new_rate) == [to_cap] and percentage == single_count(new_rate, r"(\d+)%"),
                f"The three sources disagree on the sick-pay rate in {territory}")
        require("in the week (beginning with Sunday)" in old_rate and "in the week (beginning with Sunday)" in new_rate,
                f"The daily divisor changed in {territory}")
        earnings_amendment = text_at(consequential, consequential_clause)
        require("the definition of “the critical date”, omit the words from “, or” to the end" in earnings_amendment,
                f"The ordinary critical-date amendment differs in {territory}")
        rate_facts[territory] = (earlier_cap, to_cap, percentage, int(clock[1]), int(clock[2]), link_weeks)
        territory_evidence[territory] = {
            "pre_change_act": receipt(old), "revised_act": receipt(revised),
            "pre_change_disqualifiers": receipt(old_disqualifiers), "revised_disqualifiers": receipt(new_disqualifiers),
            "uprating": receipt(order_up), "rate_clause": text_at(order_up, "article/8"), "timing_clause": timing,
            "earnings_amendment": earnings_amendment,
        }

    require(rate_facts["greatBritain"] == rate_facts["northernIreland"], "One common rate table no longer describes both provisions")
    old_rate, new_cap, percentage, hour, minute, link_weeks = rate_facts["greatBritain"]
    dates = {"sickPayChangeDay": day, "lastOldSickPayDay": previous_day, "continuousAbsenceCutoff": long_absence_cutoff}
    numeric = {"priorWeeklyRatePence": old_rate, "upratedWeeklyCapPence": new_cap, "earningsPercentage": percentage,
               "protectedWeeklyRatePence": protected_rate, "priorLowerEarningsLimitPence": lower_limit,
               "protectedMaximumEarningsPence": upper_band, "upratingHour": hour, "upratingMinute": minute,
               "statutoryLinkWeeks": link_weeks}
    facts = [f"def {name} : PlainDate := {day_term(value)}" for name, value in dates.items()]
    facts.extend(f"def {name} : Nat := {value}" for name, value in numeric.items())
    data = {
        "as_of": snapshot, "order": receipt(order), "parent": receipt(act), "changes_to_order": changes,
        "clauses": clauses, "reviewed_transitional_clauses": [{"clause": "regulation/3/2/b/iii", "wording": waiting}],
        "appointment_effects_feed": readings["feed"], "appointment_effects": appointments,
        "consequential": receipt(consequential), "historic_contributions": receipt(historic_contributions),
        "territories": territory_evidence, "dates": dates, "numeric_facts": numeric,
    }
    declarations = "\n".join(facts)
    lean = f"""-- Generated by python -m audit.employment_sick_pay --write.
import UKLaw.Core

namespace UKLaw.EmploymentSickPaySources

open Std.Time

{declarations}

end UKLaw.EmploymentSickPaySources
"""
    return data, lean


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the receipts and Lean facts")
    args = parser.parse_args()
    data, lean = build(OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN.write_text(lean, encoding="utf-8")
    require(LEAN.read_text(encoding="utf-8") == lean, "The Lean sick-pay facts differ from their checked passages")
    data["lean_facts_sha256"] = digest(LEAN)
    if args.write:
        json_file(EMPLOYMENT_SICK_PAY, data)
    else:
        require(json.loads(EMPLOYMENT_SICK_PAY.read_bytes()) == json.loads(json.dumps(data)), "The sick-pay evidence has changed")
    print("Verified four sick-pay appointments, three kinds of transition and both uprating clauses.")


if __name__ == "__main__":
    main()
