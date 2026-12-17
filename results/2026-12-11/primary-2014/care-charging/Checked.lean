import UKLaw.Legislation.CareCharging

open Std.Time UKLaw UKLaw.Legislation.CareCharging

private def asOf : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def charging : ChargingDates := ⟨⟨2014, 10, 1, by decide +kernel⟩, ⟨2015, 4, 1, by decide +kernel⟩, none, asOf⟩
private def emergency : EmergencyDates := ⟨⟨2020, 3, 31, by decide +kernel⟩, (⟨2021, 7, 15, by decide +kernel⟩ : PlainDate).addDays 2, asOf⟩
private def amounts : PersonalExpensesAllowance := ⟨⟨2025, 4, 6, by decide +kernel⟩, 3065, ⟨2026, 4, 6, by decide +kernel⟩, 3180, ⟨2026, 12, 11, by decide +kernel⟩⟩

theorem chargingAppointmentsHaveDifferentScopes :
    reviewedStart charging .regulationsForOrdinaryRegime charging.regulationMaking = .wholeStarted charging.regulationMaking ∧
    reviewedStart charging .ordinaryCharging charging.regulationMaking = .wholeStartScheduled charging.ordinaryCharging ∧
    reviewedStart charging .ordinaryCharging asOf = .wholeStarted charging.ordinaryCharging ∧
    reviewedStart charging .capOnCareCosts asOf = .noWholeAuthorityLocated ∧
    contributionScope charging asOf .unverified = .established .careAndSupportCosts := by decide +kernel

theorem emergencyAssessmentDutiesAndSavings :
    emergency.expiryDay = ⟨2021, 7, 17, by decide +kernel⟩ ∧
    generalDispensation emergency emergency.starts .established = .established ∧
    generalDispensation emergency asOf .established = .ruledOut ∧
    savedAssessmentGate emergency emergency.starts asOf .established .ruledOut =
      .established .chargePrecludedWithoutAssessment ∧
    savedAssessmentGate emergency emergency.starts asOf .established .established =
      .established .assessmentConditionSatisfied ∧
    savedAssessmentGate emergency asOf asOf .established .ruledOut = .outsideRule ∧
    mayAssessLater emergency emergency.starts asOf .established .established .established = .established () := by decide +kernel

theorem allowancesAndReablementBoundaries :
    weeklyAllowance amounts (amounts.changeDay.addDays (-1)) = .established 3065 ∧
    weeklyAllowance amounts amounts.changeDay = .established 3180 ∧
    retainsIncomeFloor 10000 (10000 - 3180) 3180 = true ∧
    retainsIncomeFloor 10000 (10001 - 3180) 3180 = false ∧
    reablementMustBeFree 56 41 = true ∧ reablementMustBeFree 56 42 = false ∧
    reablementMustBeFree 21 21 = false := by decide +kernel
