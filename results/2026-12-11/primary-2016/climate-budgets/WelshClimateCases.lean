import UKLaw.Legislation.WelshClimateBudgets

open Std.Time UKLaw.Legislation.WelshClimateBudgets

theorem sourceDatesAndTargets :
    part2Commencement ⟨2016, 3, 21, by decide +kernel⟩ = ⟨2016, 5, 21, by decide +kernel⟩ ∧
    targetReduction ⟨2016, 5, 21, by decide +kernel⟩ 2050 = some 80 ∧
    targetReduction ⟨2018, 12, 6, by decide +kernel⟩ 2020 = some 27 ∧
    targetReduction ⟨2018, 12, 6, by decide +kernel⟩ 2030 = some 45 ∧
    targetReduction ⟨2018, 12, 6, by decide +kernel⟩ 2040 = some 67 ∧
    targetReduction ⟨2021, 3, 19, by decide +kernel⟩ 2030 = some 63 ∧
    targetReduction ⟨2021, 3, 19, by decide +kernel⟩ 2040 = some 89 ∧
    targetReduction ⟨2021, 3, 19, by decide +kernel⟩ 2050 = some 100 := by decide +kernel

theorem sourceBudgetsAndCreditLimits :
    budgetReduction ⟨2018, 12, 6, by decide +kernel⟩ .first = some 23 ∧
    budgetReduction ⟨2018, 12, 6, by decide +kernel⟩ .second = some 33 ∧
    budgetReduction ((⟨2021, 3, 19, by decide +kernel⟩ : PlainDate).addDays (-1)) .third = none ∧
    budgetReduction ⟨2021, 3, 19, by decide +kernel⟩ .second = some 37 ∧
    budgetReduction ⟨2021, 3, 19, by decide +kernel⟩ .third = some 58 ∧
    budgetReduction ⟨2025, 12, 5, by decide +kernel⟩ .fourth = some 73 ∧
    creditLimitPercent ⟨2018, 12, 6, by decide +kernel⟩ .first = some 10 ∧
    creditLimitPercent ⟨2021, 3, 19, by decide +kernel⟩ .second = some 0 ∧
    creditLimitPercent ⟨2025, 12, 5, by decide +kernel⟩ .third = some 0 ∧
    unitKindOn ((⟨2025, 12, 5, by decide +kernel⟩ : PlainDate).addDays (-1)) = some .kyotoCertifiedEmissionReduction ∧
    unitKindOn ⟨2025, 12, 5, by decide +kernel⟩ = some .parisArticle64EmissionsReduction := by decide +kernel

theorem sourceSettingAndPublicationDates :
    interimTargetsSetInTime ⟨2018, 12, 5, by decide +kernel⟩ = true ∧
    budgetSettingTimeliness .first ⟨2018, 12, 5, by decide +kernel⟩ = .established ∧
    budgetSettingTimeliness .second ⟨2018, 12, 5, by decide +kernel⟩ = .established ∧
    budgetSettingTimeliness .third ⟨2021, 3, 17, by decide +kernel⟩ = .ruledOut ∧
    budgetSettingTimeliness .third ⟨2021, 3, 19, by decide +kernel⟩ = .ruledOut ∧
    budgetSettingTimeliness .third ⟨2021, 1, 1, by decide +kernel⟩ = .unverified ∧
    budgetSettingTimeliness .fourth ⟨2025, 12, 3, by decide +kernel⟩ = .established ∧
    budgetSettingTimeliness .fourth ⟨2025, 12, 5, by decide +kernel⟩ = .established ∧
    planDeadline .third ⟨2021, 3, 17, by decide +kernel⟩ = .before ⟨2027, 1, 1, by decide +kernel⟩ ∧
    statementCutoff BudgetPeriod.first.lastYear = ⟨2023, 1, 1, by decide +kernel⟩ ∧
    mayCombineStatements .first 2020 = true := by decide +kernel

private def annual_account : Rat := 3361234 / 100
private def budget_account : Rat := 19971770 / 100
private def annual_cap : Rat := 4037436 / 100
private def baseline : Rat := 5530734 / 100
private def budget_cap : Rat := 21293325 / 100
private def unused_budget : Rat := 1321555 / 100
private def next_budget : Rat := 17421811 / 100

theorem firstStatementResults :
    netWelshEmissionsAccount annual_account ⟨0, 0⟩ = annual_account ∧
    netWelshEmissionsAccount budget_account ⟨0, 0⟩ = budget_account ∧
    statementShowsLimitMet annual_account annual_cap = true ∧
    statementShowsLimitMet budget_account budget_cap = true ∧
    budget_cap - budget_account = unused_budget ∧
    targetLimit baseline 27 ≤ annual_cap + 1 / 100 ∧
    annual_cap ≤ targetLimit baseline 27 + 1 / 100 ∧
    carbonBudgetLimit baseline 23 ≤ budget_cap + 1 / 100 ∧
    budget_cap ≤ carbonBudgetLimit baseline 23 + 1 / 100 := by decide +kernel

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
    budgetReduction ⟨2026, 12, 11, by decide +kernel⟩ .fifth = none := by decide +kernel

theorem registryConditions :
    carbonUnitCredited ⟨2025, 12, 5, by decide +kernel⟩ 2026 ⟨.parisArticle64EmissionsReduction, true, some 2026, true, false⟩ = true ∧
    carbonUnitCredited ⟨2025, 12, 5, by decide +kernel⟩ 2026 ⟨.kyotoCertifiedEmissionReduction, true, some 2026, true, false⟩ = false ∧
    carbonUnitCredited ⟨2025, 12, 5, by decide +kernel⟩ 2026 ⟨.parisArticle64EmissionsReduction, true, some 2026, false, false⟩ = false ∧
    carbonUnitCredited ⟨2025, 12, 5, by decide +kernel⟩ 2026 ⟨.parisArticle64EmissionsReduction, true, some 2026, true, true⟩ = false ∧
    mayReturnCreditUnit true true = false ∧
    mayReturnCreditUnit true false = true := by decide +kernel
