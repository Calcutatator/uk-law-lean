import UKLaw.Legislation.EnterpriseAppointments2013

open Std.Time UKLaw UKLaw.Legislation.EnterpriseAppointments2013

example : assent = ⟨2013, 4, 25, by decide +kernel⟩ ∧ months = 2 ∧
    remainderDay = ⟨2013, 6, 25, by decide +kernel⟩ ∧ orderMade = ⟨2013, 7, 4, by decide +kernel⟩ ∧
    orderDay = ⟨2013, 7, 29, by decide +kernel⟩ := by decide +kernel

example : twoMonthList = [12, 13, 15, 17, 18, 20, 21, 22] ∧
    [.a, .b, .c].map sectionNumber = [14, 15, 23] ∧
    subsection .b = some 10 ∧
    compare remainderDay orderMade = .lt ∧ compare orderMade orderDay = .lt := by decide +kernel

example : withinResidualPower .a .ruledOut = .established ∧
    withinResidualPower .b .unverified = .ruledOut ∧
    withinResidualPower .c .ruledOut = .established ∧
    withinResidualPower .a .unverified = .unverified := by decide +kernel

example : started15 (assent.addDays (-1)) (some .england) .established = .ruledOut ∧
    started15 assent (some .england) .established = .established ∧
    started15 assent (some .england) .unverified = .unverified ∧
    started15 (remainderDay.addDays (-1)) (some .wales) .ruledOut = .ruledOut ∧
    started15 remainderDay (some .scotland) .unverified = .established ∧
    started15 orderDay (some .northernIreland) .established = .ruledOut ∧
    started15 orderDay none .established = .unverified := by decide +kernel

example : variationProcedure .appointDay .established .established = .ruledOut ∧
    variationProcedure .varyLimit .established .unverified = .unverified ∧
    indexation (some .weeklyPayMultiple) .established = .excludedFromSum ∧
    indexation (some .specifiedAmount) .established = .dutyDisapplied ∧
    indexation (some .specifiedAmount) .unverified = .unresolved := by decide +kernel

example : numericalConditions (some 100) (.amount 99) = .ruledOut ∧
    numericalConditions (some 100) (.amount 100) = .established ∧
    numericalConditions (some 100) (.lowerOf 300 52) = .established ∧
    numericalConditions (some 100) (.lowerOf 301 52) = .ruledOut ∧
    numericalConditions none (.lowerOf 300 51) = .ruledOut ∧
    numericalConditions none (.lowerOf 300 52) = .unverified := by decide +kernel
