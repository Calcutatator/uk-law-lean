import UKLaw.Legislation.EnvironmentActCommencement
import UKLaw.Legislation.NorthernIrelandEnvironmentalPrinciples

open Std.Time UKLaw UKLaw.EnvironmentActCommencement UKLaw.NorthernIrelandEnvironmentalPrinciples

example : statutoryStart (.section 51) .scotland = some generalTwoMonthStart ∧
    statutoryStart (.section 51) .northernIreland = none ∧
    northernIrelandOrdinaryAppointment (.section 51) = some firstNorthernIrelandAppointments ∧
    statutoryStart (.scheduleParagraph 8 1) .wales = some generalTwoMonthStart ∧
    statutoryStart (.schedule 8) .scotland = none ∧
    statutoryStart (.section 89) .england = none := by decide +kernel

example : waterQualityPowerStart .otherLegislation = ⟨2022, 1, 9, by decide +kernel⟩ ∧
    waterQualityPowerStart .northernIrelandGroundwater2009 = ⟨2022, 2, 28, by decide +kernel⟩ ∧
    waterQualityPowerStart .northernIrelandClassificationPrioritySubstancesAndShellfishWaters2015 =
      firstNorthernIrelandAppointments ∧
    waterQualityPowerStart .northernIrelandWaterFrameworkDirective2017 = firstNorthernIrelandAppointments ∧
    waterQualityPowerStart .modifiesListedLegislationUnderEuropeanUnionWithdrawalAct =
      firstNorthernIrelandAppointments := by decide +kernel

example : statutoryStart (.section 140) .northernIreland = none ∧
    reachPowerStart .ruledOut = some royalAssent ∧
    reachPowerStart .established = some firstNorthernIrelandAppointments ∧
    reachPowerStart .unverified = none := by decide +kernel

example : northernIrelandAppointmentProcedure .established .established .established = .established ∧
    northernIrelandAppointmentProcedure .established .established .ruledOut = .ruledOut ∧
    northernIrelandAppointmentProcedure .ruledOut .established .ruledOut = .established ∧
    northernIrelandAppointmentProcedure .ruledOut .unverified .established = .unverified := by decide +kernel

example : northernIrelandOrdinaryAppointment (.scheduleParagraph 2 7) = some northernIrelandPlansStart ∧
    northernIrelandOrdinaryAppointment (.scheduleParagraph 2 8) = none ∧
    northernIrelandOrdinaryAppointment (.schedule 2) = none ∧
    northernIrelandOrdinaryAppointment (.schedule 3) = some firstNorthernIrelandAppointments := by decide +kernel

example : dutyStart .onlyDepartmentalImplementationDate = .reportedByDepartments ⟨2026, 9, 2, by decide +kernel⟩ ∧
    reportedDueRegardStart ≠ legislationFeedDay ∧
    startFromFinalLaying finalStatementPrintedDay = reportedDueRegardStart ∧
    startFromFinalLaying reportedDraftLaying ≠ reportedDueRegardStart ∧
    dutyStart .missing = .unresolved := by decide +kernel

private def hypotheticalDraft : PlainDate := ⟨2025, 1, 1, by decide +kernel⟩
private def hypotheticalSittings := (List.range 21).map (fun n => hypotheticalDraft.addDays (Day.Offset.ofNat (n + 1)))

example : lastScrutinyDay hypotheticalDraft (hypotheticalDraft :: hypotheticalSittings.reverse) =
      some (hypotheticalDraft.addDays 21) ∧
    lastScrutinyDay hypotheticalDraft (hypotheticalSittings.take 20 ++ [hypotheticalDraft.addDays 2]) = none ∧
    earliestFinalLayingDay (.noResolution (hypotheticalDraft.addDays 21)) = some (hypotheticalDraft.addDays 22) ∧
    earliestFinalLayingDay (.responseToResolutionLaid (hypotheticalDraft.addDays 10)) =
      some (hypotheticalDraft.addDays 10) := by decide +kernel

private def policy : PolicyCase := ⟨.northernIrelandDepartment, .established, .established,
                                    .ruledOut, .established, .established⟩
private def operationalStart := dutyStart .onlyDepartmentalImplementationDate

example : dueRegardRequired reportedDueRegardStart operationalStart policy = .established ∧
    dueRegardRequired (reportedDueRegardStart.addDays (-1)) operationalStart policy = .ruledOut ∧
    dueRegardRequired reportedDueRegardStart operationalStart { policy with maker := .ministerOfTheCrown } = .ruledOut ∧
    dueRegardRequired reportedDueRegardStart operationalStart
      { policy with maker := .ministerOfTheCrown, relatesToArmedForcesDefenceOrNationalSecurity := .ruledOut } = .established ∧
    dueRegardRequired reportedDueRegardStart operationalStart
      { policy with relatesToTaxationSpendingOrGovernmentResourceAllocation := .established } = .ruledOut ∧
    dueRegardRequired reportedDueRegardStart .unresolved policy = .unverified := by decide +kernel

example : measureRequiredUnderDuty .established .established .ruledOut = .ruledOut ∧
    measureRequiredUnderDuty .established .ruledOut .established = .ruledOut ∧
    measureRequiredUnderDuty .established .ruledOut .ruledOut = .established := by decide +kernel

example : smokeProvisionStart .tiedToSchedulePartsOneAndThree = ⟨2022, 5, 1, by decide +kernel⟩ ∧
    smokeProvisionStart .welshSection73dAndSchedulePartTwo = ⟨2025, 4, 16, by decide +kernel⟩ ∧
    welshOldSmokeAmendmentsOperating welshSmokeProvisionsStart = true ∧
    welshOldSmokeAmendmentsOperating welshSmokeReplacementStart = false ∧
    welshSmokeAppointmentPowerAvailable (welshSmokeReplacementStart.addDays (-1)) = true ∧
    welshSmokeAppointmentPowerAvailable welshSmokeReplacementStart = false := by decide +kernel
