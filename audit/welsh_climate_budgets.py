"""Verify the Welsh carbon-budget instruments and first statutory statement."""

import argparse
import json
import re
import subprocess
from datetime import timedelta
from decimal import Decimal
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .financial_repeal import made_day
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources

ACT = "anaw/2016/3"
ACCOUNTING, TRANSPORT = "wsi/2018/1301", "wsi/2018/1302"
BUDGETS, INTERIM, FIRST_CREDIT_LIMIT = "wsi/2018/1303", "wsi/2018/1304", "wsi/2018/1305"
REVISED_BUDGETS, NET_ZERO = "wsi/2021/332", "wsi/2021/333"
SECOND_CREDIT_LIMIT, REVISED_INTERIM = "wsi/2021/334", "wsi/2021/338"
FOURTH_BUDGET, THIRD_CREDIT_LIMIT, PARIS_CREDITS = "wsi/2025/1268", "wsi/2025/1269", "wsi/2025/1270"

BASE = Path("results/2026-12-11/primary-2016")
OUTPUT = BASE / "climate-budgets"
INPUTS = CACHE / "primary-cohorts" / "2016" / "climate"
MODEL = Path("UKLaw/Legislation/WelshClimateBudgets.lean")

PDFS = {
    "section-43-print": ("https://www.legislation.gov.uk/anaw/2016/3/pdfs/anaw_20160003_mi.pdf",
                         "21e90a6d2757ce77b2f2ef73c7a7e6e62979a01fd765f7979fabf0dd42b3571d"),
    "aviation-shipping-print": ("https://www.legislation.gov.uk/wsi/2018/1302/pdfs/wsi_20181302_mi.pdf",
                                "393632387b023d251bef1383c3649831f20f4ff5bd5bb2045b7241484ff434b5"),
    "carbon-accounting-print": ("https://www.legislation.gov.uk/wsi/2018/1301/pdfs/wsi_20181301_mi.pdf",
                                "2b8dc761d47a7156e1ded75757d70a2b04533524d86fdb9a63015e9b438a60f4"),
    "final-statement-cb1": ("https://senedd.wales/media/vvylmtlu/gen-ld15549-e.pdf",
                            "f038d1c9512fffac61c6c56daf65863033de686f750c7fed6636ebe101d53ac9"),
    "explanatory-memorandum-2021": ("https://senedd.wales/media/fpvlq1yq/sub-ld14108-em-e.pdf",
                                    "b64d6b852be4a60366638b73bc4aa8572ff7a7dd38545e4217483c88d54b0460"),
}

ACT_TERMS = {
    "section/29/1": ("2050", "100% lower"),
    "section/29/3": ("a percentage greater than 80%",),
    "section/30/3": ("2020, 2030 and 2040",),
    "section/30/4": ("before the end of 2018",),
    "section/31/3/b": ("ending with 2046 to 2050",),
    "section/31/4/a": ("first two budgetary periods before the end of 2018",),
    "section/31/4/b": ("at least five years before the start",),
    "section/32/2/a/i": ("scientific knowledge about climate change",),
    "section/32/2/a/ii": ("EU or international law or policy",),
    "section/32/2/b": ("recommended by the advisory body",),
    "section/32/2/c": ("section 35(1) or 37(2)",),
    "section/33/1/b": ("subtract the amount of carbon units credited",),
    "section/33/1/c": ("add the amount of carbon units debited",),
    "section/33/4": ("limit on the net amount of carbon units",),
    "section/34/2/b": ("international aviation or international shipping",),
    "section/34/3": ("land use in Wales, land-use change in Wales or forestry",),
    "section/38/1": ("aggregate amount of net Welsh emissions",),
    **{f"section/38/2/{letter}": (gas, str(year)) for letter, gas, year in (
        ("a", "carbon dioxide", 1990), ("b", "methane", 1990), ("c", "nitrous oxide", 1990),
        ("d", "hydrofluorocarbons", 1995), ("e", "perfluorocarbons", 1995),
        ("f", "sulphur hexafluoride", 1995), ("g", "nitrogen trifluoride", 1995),
    )},
    "section/39/3/a": ("as soon as reasonably practicable",),
    "section/39/3/b": ("before the end of the first year",),
    "section/40/3": ("1% of the carbon budget for the later period",),
    "section/40/6": ("exceeds the net Welsh emissions account",),
    "section/40/7": ("must consult the advisory body",),
    "section/41/1/b": ("before the end of the second year after the period",),
    "section/41/7": ("determined by reference to the information in the statement",),
    "section/42/2": ("No later than three months after laying the statement",),
    "section/43/1/b": ("before the end of the second year after the year",),
    "section/43/5": ("information in the statement for the year",),
    "section/43/7": ("A statement A under this section", "budgetary period that includes that year"),
    "section/45/2": ("No later than six months after", "section 41"),
    "section/45/7": ("no later than six months after receiving the report",),
    "section/48/2/a": ("44(1)(b)", "do not make provision amending or repealing"),
    "section/48/2/b": ("section 52",),
    "section/48/3": ("laid before, and approved by resolution",),
    "section/51/1": ("tonnes of carbon dioxide equivalent",),
    "section/88/2": ("end of the period of two months beginning with the day",),
    "section/88/2/b": ("Part 2 (climate change)",),
}

ORDER_TERMS = {
    ACCOUNTING: {
        "regulation/3/1": ("certified emission reductions are carbon units",),
        "regulation/3/2": ("1 tonne of carbon dioxide equivalent",),
        "regulation/3/3": ("Article 12 of the Kyoto Protocol",),
        "regulation/4/4/i": ("no declaration",),
        "regulation/4/4/ii": ("transferred to the Welsh credit account in error",),
        "regulation/4/5": ("returned to the account from which it was originally transferred",),
        "regulation/5/2/a": ("in the Welsh credit account",),
        "regulation/5/2/b": ("declare that the carbon unit is credited",),
        "regulation/5/2/c": ("declaration the carbon unit is cancelled",),
        "regulation/5/3/a": ("state the year",),
        "regulation/5/3/b": ("Welsh Ministers considers appropriate",),
        "regulation/5/4": ("reasonably believe", "are not Welsh emissions"),
    },
    TRANSPORT: {
        "regulation/3/a": ("the baseline year for that gas",),
        "regulation/3/b": ("between 2016-2050",),
        "regulation/4/a": ("the baseline year for that gas",),
        "regulation/4/b": ("between 2016-2050",),
        "schedule/1": ("fuel use", "airports in Wales", "airports in the United Kingdom"),
        "schedule/2": ("all ports traffic figure for Wales", "all ports traffic figure for the United Kingdom"),
    },
    BUDGETS: {"regulation/2/1": ("2016 to 2020", "23% lower"), "regulation/2/2": ("2021 to 2025", "33% lower")},
    INTERIM: {f"regulation/2/{part}": (str(year), f"{percent}% lower")
              for part, year, percent in ((1, 2020, 27), (2, 2030, 45), (3, 2040, 67))},
    FIRST_CREDIT_LIMIT: {"regulation/2": ("2016-2020", "10% of the carbon budget")},
    REVISED_BUDGETS: {"regulation/2": ("regulation 2(2)", "“33%” substitute “37%”"),
                      "regulation/3": ("2026-2030", "58% lower")},
    NET_ZERO: {"regulation/2": ("section 29(1)", "“80%” substitute “100%”")},
    SECOND_CREDIT_LIMIT: {"regulation/2": ("2021-2025", "0% of the carbon budget")},
    REVISED_INTERIM: {"regulation/2/2": ("paragraph (2)", "“45%” substitute “63%”"),
                      "regulation/2/3": ("paragraph (3)", "“67%” substitute “89%”")},
    FOURTH_BUDGET: {"regulation/3": ("2031-2035", "73% lower")},
    THIRD_CREDIT_LIMIT: {"regulation/3": ("2026-2030", "0% of the carbon budget")},
    PARIS_CREDITS: {"regulation/2/4": ("For regulation 3, substitute",)},
}

ORDER_AMENDMENTS = {
    ACCOUNTING: {
        ("words omitted", "reg. 2(1)", PARIS_CREDITS, "reg. 2(2)"),
        ("words inserted", "reg. 2(1)", PARIS_CREDITS, "reg. 2(3)"),
        ("substituted", "reg. 3", PARIS_CREDITS, "reg. 2(4)"),
    },
    BUDGETS: {("word substituted", "reg. 2(2)", REVISED_BUDGETS, "reg. 2")},
    INTERIM: {("word substituted", part, REVISED_INTERIM, part) for part in ("reg. 2(2)", "reg. 2(3)")},
}


def printed_pages(directory, name, pages):
    url, fingerprint = PDFS[name]
    path = directory / f"{name}.pdf"
    require(digest(path) == fingerprint, f"Unexpected PDF fingerprint at {path}")
    document = subprocess.run(["pdftotext", "-layout", str(path), "-"], capture_output=True, check=True)
    extracted = document.stdout.decode().split("\f")
    return {n: extracted[n - 1] for n in pages}, {"url": url, "sha256": fingerprint, "pages": pages}


def verify_prints(directory, act, transport, accounting):
    act_pages, act_receipt = printed_pages(directory, "section-43-print", [61])
    require("A statement under this section for a year may be combined" in act_pages[61]
            and "A statement A under" not in act_pages[61], "The printed text of section 43(7) differs")
    shipping_pages, shipping_receipt = printed_pages(directory, "aviation-shipping-print", [4, 5])
    titles = [" ".join(node.itertext()).strip() for node in transport.root.iter(LEG + "Title")]
    require(sum("GREENHOSE GAS" in title for title in titles) == 1
            and "GREENHOSE GAS" in shipping_pages[5]
            and "A = B x (C/D)" in shipping_pages[4] and "F = G x (H/I)" in shipping_pages[5],
            "The original schedules give a different heading or formula")
    accounting_pages, accounting_receipt = printed_pages(directory, "carbon-accounting-print", [5])
    require("Welsh Ministers considers" in accounting_pages[5], "The printed accounting regulation differs")
    return {
        "act_xml_extra_article": {"provision": f"{ACT}/section/43/7", "wording": act["section/43/7"],
                                  "print": act_receipt},
        "shipping_heading": {"provision": f"{TRANSPORT}/schedule/2",
                             "wording": next(title for title in titles if "GREENHOSE GAS" in title),
                             "print": shipping_receipt},
        "accounting_declaration": {"provision": f"{ACCOUNTING}/regulation/5/3/b",
                                   "wording": accounting["regulation/5/3/b"], "print": accounting_receipt},
    }


def verified_statement(directory):
    pages, statement = printed_pages(directory, "final-statement-cb1", [84, 85])
    table_rows = {
        "annual_account": (84, "33,612.34 0.00 33,612.34", "33,612.34"),
        "budget_account": (84, "Carbon Budget 1 199,717.70 0.00 199,717.70", "199,717.70"),
        "annual_cap": (84, "55,307.34 27 % 40,374.36", "40,374.36"),
        "baseline": (85, "55,307.34 23 % 42,586.65 212,933.25", "55,307.34"),
        "budget_cap": (85, "212,933.25 0 13,215.55 0 212,933.25", "212,933.25"),
        "unused_budget": (85, "212,933.25 0 13,215.55 0 212,933.25", "13,215.55"),
        "next_budget": (85, "174,218.11", "174,218.11"),
    }
    for label, (page, row, _) in table_rows.items():
        require(row in " ".join(pages[page].split()), f"The statutory statement differs for {label}")
    # Store hundredths of a kilotonne so the expected figures stay exact.
    figures = {name: int(100 * Decimal(value.replace(",", ""))) for name, (_, _, value) in table_rows.items()}
    return {**statement, "hundredths_of_kt_co2e": figures, "credited": 0, "carried_back": 0, "carried_forward": 0}


def verify(sources, edition, order_feeds, directory):
    act_record = edition["acts"][ACT]
    original, dated = (pinned(sources, act_record[version]) for version in ("original", "dated"))
    require(edition["audit_date"] == str(AS_OF), "A different snapshot was supplied")
    terms = checked(dated, ACT, ACT_TERMS)
    original_terms = checked(original, ACT, {
        "section/29/1": ("2050", "80% lower"),
        "section/43/7": ("A statement A under this section",),
    })
    welsh = sources.document(ACT, f"{AS_OF}/welsh")
    welsh_terms = checked(welsh, ACT, {"section/43/7": ("Caniateir i ddatganiad o dan yr adran hon", "adran 41")})
    act_effects = complete_changes(sources, act_record["effects"])
    commence, = (r for r in act_effects if (r["affected_label"], r["affecting_label"]) == ("s. 43", "s. 88(2)(b)"))
    revision, = (r for r in act_effects if (r["affected_label"], r["affecting_act"]) == ("s. 29(1)", NET_ZERO))
    require(not any(r["affected_path"] == f"{ACT}/section/43/7" for r in act_effects),
            "The changes feed records an effect on section 43(7)")
    require(set(order_feeds) == set(ORDER_TERMS), "The instrument effects list differs")
    orders = {}
    for item, pins in ORDER_TERMS.items():
        order = sources.document(item, "made")
        require(ACT in enabling_sources(order)[1], f"{item} has a different enabling Act")
        clauses = checked(order, item, {**pins, "regulation/1/2": ("come into force",)})
        made = made_day(order)
        commencement = clauses["regulation/1/2"]
        if "the day after the day on which they are made" in commencement:
            day = (made + timedelta(days=1)).isoformat()
        else:
            day, = printed_date(commencement)
        require(order_feeds[item]["path"] == f"/changes/affected/{item}/data.feed", f"Wrong effects feed for {item}")
        effects = complete_changes(sources, order_feeds[item])
        orders[item] = {**reference(order), "made": made.isoformat(), "commences": day,
                        "clauses": clauses, "effects": effects}
    for item, order in orders.items():
        amendments = [r for r in order["effects"] if r["type"] != "coming into force"]
        keys = {(r["type"], r["affected_label"], r["affecting_act"], r["affecting_label"]) for r in amendments}
        require(keys == ORDER_AMENDMENTS.get(item, set()), f"The subsequent regulatory effects differ at {item}")
        for effect in order["effects"]:
            effective = orders[effect["affecting_act"]]["commences"]
            require(any(s["day"] == effective and s["qualification"] == "whole" for s in effect["stages"]),
                    f"The recorded regulatory effect date differs at {effect['id']}")
    require(any(s["day"] == orders[NET_ZERO]["commences"] and s["qualification"] == "whole"
                for s in revision["stages"]), "The 2050 revision date differs in the Act changes feed")
    accounting = sources.document(ACCOUNTING, str(AS_OF))
    accounting_terms = checked(accounting, ACCOUNTING, {
        "regulation/3/1": ("Article 6.4 emissions reductions are carbon units",),
        "regulation/3/2": ("1 tonne of carbon dioxide equivalent",),
        "regulation/3/3": ("issued under Article 6.4 of the Paris Agreement",),
        "regulation/5/3/b": ("Welsh Ministers considers appropriate",),
    })
    amendment = sources.document(PARIS_CREDITS, "made")
    replacements = [" ".join(n.itertext()) for n in amendment.root.iter(LEG + "BlockAmendment")]
    require(any("Article 6.4 emissions reductions are carbon units." in v for v in replacements),
            "The amending instrument has different carbon-unit language")
    transport = sources.document(TRANSPORT, "made")
    findings = verify_prints(directory, terms, transport, accounting_terms)
    memo_pages, memorandum = printed_pages(directory, "explanatory-memorandum-2021", [3, 4])
    require("to set CB3 in 2020, five years before" in memo_pages[3]
            and "delay in setting CB3" in memo_pages[4], "The memorandum's timing explanation differs")
    return {
        "as_of": str(AS_OF), "assent": read_assent(original)["day"],
        "act": {"original": reference(original), "original_clauses": original_terms,
                "dated": reference(dated), "dated_clauses": terms, "welsh": reference(welsh), "welsh_clauses": welsh_terms,
                "commencement": commence, "2050_revision": revision, "total_effects": len(act_effects)},
        "orders": orders, "dated_accounting": {**reference(accounting), "clauses": accounting_terms},
        "statement": verified_statement(directory), "2021_memorandum": memorandum, "findings": findings,
    }


def render_cases(result):
    orders = result["orders"]

    def day(item):
        return day_term(orders[item]["commences"])

    def made(item):
        return day_term(orders[item]["made"])

    def reduction(item, clause):
        return re.findall(r"(\d+)%", orders[item]["clauses"][clause])[-1]

    assent = day_term(result["assent"])
    part_day, = (stage["day"] for stage in result["act"]["commencement"]["stages"] if stage["qualification"] == "whole")
    ongoing = day_term(result["as_of"])
    current_account = result["statement"]["hundredths_of_kt_co2e"]
    percent_annual = reduction(INTERIM, "regulation/2/1")
    percent_budget = reduction(BUDGETS, "regulation/2/1")
    quantities = "\n".join(f"private def {name} : Rat := {value} / 100"
                           for name, value in current_account.items())
    return f"""import UKLaw.Legislation.WelshClimateBudgets

open Std.Time UKLaw.Legislation.WelshClimateBudgets

theorem sourceDatesAndTargets :
    part2Commencement {assent} = {day_term(part_day)} ∧
    targetReduction {day_term(part_day)} 2050 = some 80 ∧
    targetReduction {day(INTERIM)} 2020 = some {percent_annual} ∧
    targetReduction {day(INTERIM)} 2030 = some {reduction(INTERIM, 'regulation/2/2')} ∧
    targetReduction {day(INTERIM)} 2040 = some {reduction(INTERIM, 'regulation/2/3')} ∧
    targetReduction {day(REVISED_INTERIM)} 2030 = some {reduction(REVISED_INTERIM, 'regulation/2/2')} ∧
    targetReduction {day(REVISED_INTERIM)} 2040 = some {reduction(REVISED_INTERIM, 'regulation/2/3')} ∧
    targetReduction {day(NET_ZERO)} 2050 = some {reduction(NET_ZERO, 'regulation/2')} := by decide +kernel

theorem sourceBudgetsAndCreditLimits :
    budgetReduction {day(BUDGETS)} .first = some {percent_budget} ∧
    budgetReduction {day(BUDGETS)} .second = some {reduction(BUDGETS, 'regulation/2/2')} ∧
    budgetReduction (({day(REVISED_BUDGETS)} : PlainDate).addDays (-1)) .third = none ∧
    budgetReduction {day(REVISED_BUDGETS)} .second = some {reduction(REVISED_BUDGETS, 'regulation/2')} ∧
    budgetReduction {day(REVISED_BUDGETS)} .third = some {reduction(REVISED_BUDGETS, 'regulation/3')} ∧
    budgetReduction {day(FOURTH_BUDGET)} .fourth = some {reduction(FOURTH_BUDGET, 'regulation/3')} ∧
    creditLimitPercent {day(FIRST_CREDIT_LIMIT)} .first = some {reduction(FIRST_CREDIT_LIMIT, 'regulation/2')} ∧
    creditLimitPercent {day(SECOND_CREDIT_LIMIT)} .second = some {reduction(SECOND_CREDIT_LIMIT, 'regulation/2')} ∧
    creditLimitPercent {day(THIRD_CREDIT_LIMIT)} .third = some {reduction(THIRD_CREDIT_LIMIT, 'regulation/3')} ∧
    unitKindOn (({day(PARIS_CREDITS)} : PlainDate).addDays (-1)) = some .kyotoCertifiedEmissionReduction ∧
    unitKindOn {day(PARIS_CREDITS)} = some .parisArticle64EmissionsReduction := by decide +kernel

theorem sourceSettingAndPublicationDates :
    interimTargetsSetInTime {made(INTERIM)} = true ∧
    budgetSettingTimeliness .first {made(BUDGETS)} = .established ∧
    budgetSettingTimeliness .second {made(BUDGETS)} = .established ∧
    budgetSettingTimeliness .third {made(REVISED_BUDGETS)} = .ruledOut ∧
    budgetSettingTimeliness .third {day(REVISED_BUDGETS)} = .ruledOut ∧
    budgetSettingTimeliness .third ⟨2021, 1, 1, by decide +kernel⟩ = .unverified ∧
    budgetSettingTimeliness .fourth {made(FOURTH_BUDGET)} = .established ∧
    budgetSettingTimeliness .fourth {day(FOURTH_BUDGET)} = .established ∧
    planDeadline .third {made(REVISED_BUDGETS)} = .before ⟨2027, 1, 1, by decide +kernel⟩ ∧
    statementCutoff BudgetPeriod.first.lastYear = ⟨2023, 1, 1, by decide +kernel⟩ ∧
    mayCombineStatements .first 2020 = true := by decide +kernel

{quantities}

theorem firstStatementResults :
    netWelshEmissionsAccount annual_account ⟨0, 0⟩ = annual_account ∧
    netWelshEmissionsAccount budget_account ⟨0, 0⟩ = budget_account ∧
    statementShowsLimitMet annual_account annual_cap = true ∧
    statementShowsLimitMet budget_account budget_cap = true ∧
    budget_cap - budget_account = unused_budget ∧
    targetLimit baseline {percent_annual} ≤ annual_cap + 1 / 100 ∧
    annual_cap ≤ targetLimit baseline {percent_annual} + 1 / 100 ∧
    carbonBudgetLimit baseline {percent_budget} ≤ budget_cap + 1 / 100 ∧
    budget_cap ≤ carbonBudgetLimit baseline {percent_budget} + 1 / 100 := by decide +kernel

private def firstTwoBudgets : AdjacentBudgets := ⟨.first, budget_cap, .second, next_budget⟩

theorem firstBudgetTransferBounds :
    carryBack firstTwoBudgets true 1742.19 = none ∧
    carryBack firstTwoBudgets false 1 = none ∧
    carryForward firstTwoBudgets true budget_account (unused_budget + 1 / 100) = none ∧
    (carryForward firstTwoBudgets true budget_account unused_budget).map (·.earlierAmount) =
      some budget_account ∧
    withinCreditLimit budget_cap 10 0 = true ∧
    withinCreditLimit next_budget 0 1 = false := by decide +kernel

theorem attributionAndScope :
    (gases.map baselineYear) = [1990, 1990, 1990, 1995, 1995, 1995, 1995] ∧
    transportAttributionYear .methane 1990 = true ∧
    transportAttributionYear .methane 1995 = false ∧
    transportAttributionYear .perfluorocarbons 2051 = false ∧
    attributableTransportEmissions 105 3 10 = some 31.5 ∧
    attributableTransportEmissions 105 3 0 = none ∧
    budgetReduction {ongoing} .fifth = none := by decide +kernel

theorem registryConditions :
    carbonUnitCredited {day(PARIS_CREDITS)} 2026 ⟨.parisArticle64EmissionsReduction, true, some 2026, true, false⟩ = true ∧
    carbonUnitCredited {day(PARIS_CREDITS)} 2026 ⟨.kyotoCertifiedEmissionReduction, true, some 2026, true, false⟩ = false ∧
    carbonUnitCredited {day(PARIS_CREDITS)} 2026 ⟨.parisArticle64EmissionsReduction, true, some 2026, false, false⟩ = false ∧
    carbonUnitCredited {day(PARIS_CREDITS)} 2026 ⟨.parisArticle64EmissionsReduction, true, some 2026, true, true⟩ = false ∧
    mayReturnCreditUnit true true = false ∧
    mayReturnCreditUnit true false = true := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--edition", type=Path, default=BASE / "edition-capture.json")
    parser.add_argument("--order-feeds", type=Path, default=OUTPUT / "order-effects.json")
    parser.add_argument("--pdfs", type=Path, default=INPUTS)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = verify(OfficialSources(CACHE / "official", offline=True), json.loads(args.edition.read_bytes()),
                    json.loads(args.order_feeds.read_bytes()), args.pdfs)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "WelshClimateCases.lean"
    proof.write_text(render_cases(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result.update({"edition_sha256": digest(args.edition), "order_feeds_sha256": digest(args.order_feeds),
                   "model_sha256": digest(MODEL), "script_sha256": digest(Path(__file__)),
                   "proof": {"file": proof.name, "sha256": digest(proof)}})
    result = json.loads(json.dumps(result))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The climate-budget receipt differs")
    json_file(args.output / "sources.json", result)
    print("Verified 12 instruments, two statutory emissions tests, three wording findings and the budget timetable")


if __name__ == "__main__":
    main()
