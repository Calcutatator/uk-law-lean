import UKLaw.Legislation.SpecialAdvisers2013

open Std.Time UKLaw UKLaw.Legislation.SpecialAdvisers2013 UKLaw.Interpretation.NorthernIrelandPeriods

example : assent = ⟨2013, 7, 8, by decide +kernel⟩ := by decide +kernel
example : laterAssent = ⟨2021, 3, 22, by decide +kernel⟩ := by decide +kernel
example : group 1 = some .immediate := by decide +kernel
example : group 3 = some .immediate := by decide +kernel
example : group 4 = some .immediate := by decide +kernel
example : group 5 = some .immediate := by decide +kernel
example : group 6 = some .remainder := by decide +kernel
example : group 7 = some .immediate := by decide +kernel
example : group 8 = some .immediate := by decide +kernel
example : group 9 = some .immediate := by decide +kernel
example : group 10 = some .immediate := by decide +kernel
example : group 11 = some .remainder := by decide +kernel
example : group 12 = some .immediate := by decide +kernel
example : group 13 = some .immediate := by decide +kernel
example : group 2 (some 1) = some .remainder := by decide +kernel
example : group 2 (some 2) = some .remainder := by decide +kernel
example : group 2 (some 3) = some .remainder := by decide +kernel
example : group 2 (some 4) = some .remainder := by decide +kernel
example : group 2 (some 5) = some .immediate := by decide +kernel
example : group 2 (some 6) = some .ministerialDisclosure := by decide +kernel

-- section/12/2, alternatives preserved in the 2013 timing receipt.
example : calendarMonths assent 1 .ruledOut = some ⟨assent.addDays 1, ⟨2013, 8, 8, by decide +kernel⟩⟩ ∧
    starts .publisher .ministerialDisclosure = some ⟨2013, 8, 8, by decide +kernel⟩ ∧
    starts .followingDay .ministerialDisclosure = some ⟨2013, 8, 9, by decide +kernel⟩ ∧
    commonFinding (fun r => operative r .ministerialDisclosure ⟨2013, 8, 8, by decide +kernel⟩) = .unverified ∧
    commonFinding (fun r => operative r .ministerialDisclosure ⟨2013, 8, 9, by decide +kernel⟩) = .established ∧
    commonFinding (fun r => operative r .ministerialDisclosure ((⟨2013, 8, 8, by decide +kernel⟩ : PlainDate).addDays (-1))) =
      .ruledOut := by decide +kernel

-- section/12/3, alternatives preserved in the 2013 timing receipt.
example : calendarMonths assent 2 .ruledOut = some ⟨assent.addDays 1, ⟨2013, 9, 8, by decide +kernel⟩⟩ ∧
    starts .publisher .remainder = some ⟨2013, 9, 8, by decide +kernel⟩ ∧
    starts .followingDay .remainder = some ⟨2013, 9, 9, by decide +kernel⟩ ∧
    commonFinding (fun r => operative r .remainder ⟨2013, 9, 8, by decide +kernel⟩) = .unverified ∧
    commonFinding (fun r => operative r .remainder ⟨2013, 9, 9, by decide +kernel⟩) = .established ∧
    commonFinding (fun r => operative r .remainder ((⟨2013, 9, 8, by decide +kernel⟩ : PlainDate).addDays (-1))) =
      .ruledOut := by decide +kernel

private def sunday : PlainDate := ⟨2013, 9, 8, by decide +kernel⟩
private def monday : PlainDate := ⟨2013, 9, 9, by decide +kernel⟩
private def noHoliday : PlainDate → Finding := fun _ => .ruledOut
private def undecided : PlainDate → Finding := fun _ => .unverified

example : defaultsApply .established .ruledOut = .established ∧
    defaultsApply .established .unverified = .unverified ∧
    included .beginsOn .established false = .ruledOut ∧
    included .reckonedFrom .established true = .ruledOut ∧
    included .endsOn .established false = .established ∧
    included .reckonedTo .established true = .established ∧
    included .reckonedFrom .ruledOut false = .unverified ∧
    (onParticularDay monday).secondOfDay.val = 0 := by decide +kernel

example : sunday.weekday.toOrdinal.val = 7 ∧
    applyExtension .automatic .established sunday noHoliday 5 = some sunday ∧
    applyExtension .deadlineForAct .established sunday noHoliday 5 = some monday ∧
    firstPermitted undecided sunday 5 = none ∧ firstPermitted noHoliday sunday 1 = none ∧
    firstPermitted noHoliday (sunday.addDays (-1)) 3 = some (sunday.addDays (-1)) ∧
    firstPermitted (fun d => if d == monday then .established else .ruledOut) sunday 5 =
      some (monday.addDays 1) := by decide +kernel

-- O'Donnell [2008] NICA 9 [6] treats 7 May as a public holiday.
example : firstPermitted (fun d => if d == ⟨2007, 5, 7, by decide⟩ then .established else .ruledOut)
    ⟨2007, 5, 7, by decide⟩ 2 = some ⟨2007, 5, 8, by decide⟩ := by decide +kernel

-- An excluded trigger at month end cannot always be shifted first and then counted.
example : calendarMonths ⟨2024, 4, 30, by decide⟩ 1 .ruledOut =
      some ⟨⟨2024, 5, 1, by decide⟩, ⟨2024, 5, 30, by decide⟩⟩ ∧
    calendarMonths ⟨2024, 5, 1, by decide⟩ 1 .established =
      some ⟨⟨2024, 5, 1, by decide⟩, ⟨2024, 5, 31, by decide⟩⟩ ∧
    calendarMonths ⟨2024, 1, 31, by decide⟩ 1 .ruledOut =
      some ⟨⟨2024, 2, 1, by decide⟩, ⟨2024, 2, 29, by decide⟩⟩ ∧
    calendarMonths ⟨2024, 1, 31, by decide⟩ 1 .established =
      some ⟨⟨2024, 1, 31, by decide⟩, ⟨2024, 2, 29, by decide⟩⟩ ∧
    calendarMonths assent 1 .unverified = none ∧
    calendarMonths assent 0 .ruledOut = none := by decide +kernel

example : disclosureDuty ⟨2013, 8, 8, by decide⟩ .established = .unverified ∧
    disclosureDuty ⟨2013, 8, 9, by decide⟩ .established = .established ∧
    serious (.immediateImprisonment 4) = .ruledOut ∧ serious (.immediateImprisonment 5) = .established ∧
    serious (.indeterminate .unverified) = .unverified ∧
    serious (.detention .established .established) = .established ∧
    specialAdviser .established .ruledOut .established = .ruledOut := by decide +kernel

-- Same conviction and continuous service, different statutory routes on 8 September.
example : preExisting .publisher sunday .lifeImprisonment .established = .ruledOut ∧
    incurredInOffice .publisher sunday .lifeImprisonment .established = .established ∧
    preExisting .followingDay sunday .lifeImprisonment .established = .established ∧
    incurredInOffice .followingDay sunday .lifeImprisonment .established = .ruledOut ∧
    terminationAmount .unverified 300 600 (some 900) = none ∧
    terminationAmount .established 300 600 (some 900) = some 600 ∧
    terminationAmount .established 300 600 none = some 300 := by decide +kernel

example : referralWindow .unverified = none ∧
    referralWindow .ruledOut = some ⟨assent.addDays 1, ⟨2013, 7, 29, by decide⟩⟩ ∧
    panelWindow assent .ruledOut = some ⟨assent.addDays 1, ⟨2013, 7, 22, by decide⟩⟩ ∧
    panelConditions .established .established true .ruledOut = .ruledOut ∧
    panelConditions .established .established false .ruledOut = .established ∧
    appealLastDay ⟨2013, 8, 18, by decide⟩ .established noHoliday 3 = some monday := by decide +kernel

example : managementException (laterAssent.addDays (-1)) .ruledOut .established = .established ∧
    managementException laterAssent .ruledOut .established = .ruledOut ∧
    terminatedByNotice laterAssent .established .established .established .ruledOut = .ruledOut ∧
    terminatedByNotice laterAssent .established .established .established .established = .established ∧
    preservedByRepealDefault .established .established .unverified = .unverified := by decide +kernel

example : transitionalPost .order2007 .established .ruledOut .established = .ruledOut ∧
    transitionalPost .order2016 .established .ruledOut .established = .established ∧
    transitionFollowing .established = some ⟨2021, 6, 22, by decide⟩ ∧
    transitionFollowing .ruledOut = some ⟨2021, 6, 23, by decide⟩ ∧
    laterEntitlement .established .established .ruledOut = .ruledOut ∧
    laterAmount .established 300 (some 900) = some 900 := by decide +kernel
