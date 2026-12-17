import UKLaw.Legislation.NorthernIrelandRecordkeeping

open UKLaw Std.Time UKLaw.Legislation.NorthernIrelandRecordkeeping

example : start .sr1990 .established = .established (.beginningOfDay ⟨1991, 4, 11, by decide +kernel⟩) ∧
    editionOn ⟨1991, 4, 11, by decide +kernel⟩ = .established .sr1990 := by decide +kernel
example : start .sr1995 .established = .established (.beginningOfDay ⟨1995, 3, 30, by decide +kernel⟩) ∧
    editionOn ⟨1995, 3, 30, by decide +kernel⟩ = .established .sr1995 := by decide +kernel
example : start .sr2000 .established = .established (.beginningOfDay ⟨2000, 6, 1, by decide +kernel⟩) ∧
    editionOn ⟨2000, 6, 1, by decide +kernel⟩ = .established .sr2000 := by decide +kernel
example : start .sr2003 .established = .established (.beginningOfDay ⟨2003, 2, 28, by decide +kernel⟩) ∧
    editionOn ⟨2003, 2, 28, by decide +kernel⟩ = .established .sr2003 := by decide +kernel

example : extensionFrom = ⟨1993, 3, 15, by decide +kernel⟩ ∧
    executiveFrom = ⟨1999, 4, 1, by decide +kernel⟩ ∧
    checkedTo = ⟨2026, 12, 11, by decide +kernel⟩ := by decide +kernel

example : terms .sr1990 .examinationsTestsAndRepairs false = .established ⟨5, .made, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr1990 (.monitoring .established) false = .established ⟨30, .noExpressStart, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr1990 (.monitoring .ruledOut) false = .established ⟨5, .noExpressStart, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr1990 .healthSurveillance false = .established ⟨30, .lastEntry, .recordOrCopyInSuitableForm, true⟩ := by decide +kernel
example : terms .sr1995 .examinationsTestsAndRepairs false = .established ⟨5, .made, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr1995 (.monitoring .established) false = .established ⟨40, .noExpressStart, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr1995 (.monitoring .ruledOut) false = .established ⟨5, .noExpressStart, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr1995 .healthSurveillance false = .established ⟨40, .lastEntry, .recordOrCopyInSuitableForm, true⟩ := by decide +kernel
example : terms .sr1995 (.employeeList .ruledOut) false = .established ⟨10, .lastKnownExposure, .list, true⟩ := by decide +kernel
example : terms .sr1995 (.employeeList .established) false = .established ⟨40, .lastKnownExposure, .list, false⟩ := by decide +kernel
example : terms .sr2000 .examinationsTestsAndRepairs false = .established ⟨5, .made, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr2000 (.monitoring .established) false = .established ⟨40, .noExpressStart, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr2000 (.monitoring .ruledOut) false = .established ⟨5, .noExpressStart, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr2000 .healthSurveillance false = .established ⟨40, .lastEntry, .recordOrCopyInSuitableForm, true⟩ := by decide +kernel
example : terms .sr2000 (.employeeList .ruledOut) false = .established ⟨10, .lastKnownExposure, .list, true⟩ := by decide +kernel
example : terms .sr2000 (.employeeList .established) false = .established ⟨40, .lastKnownExposure, .list, false⟩ := by decide +kernel
example : terms .sr2003 .examinationsTestsAndRepairs false = .established ⟨5, .made, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr2003 (.monitoring .established) false = .established ⟨40, .lastEntry, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr2003 (.monitoring .ruledOut) false = .established ⟨5, .lastEntry, .recordOrSuitableSummary, true⟩ := by decide +kernel
example : terms .sr2003 .healthSurveillance false = .established ⟨40, .lastEntry, .recordOrCopyInSuitableForm, true⟩ := by decide +kernel
example : terms .sr2003 (.employeeList .unverified) false = .established ⟨40, .lastEntry, .recordOrCopyInSuitableForm, true⟩ := by decide +kernel

private def health (day : PlainDate) : Record :=
  { firstRequired := day, kind := .healthSurveillance, requiredUnderOriginal := .established,
    displaced := .ruledOut, lastEntry := some day }

private def beforeExtension := health (extensionFrom.addDays (-1))
private def earliestAmended := health extensionFrom
private def first2000 := health Edition.sr2000.firstDay
private def last2000 := health (Edition.sr2003.firstDay.addDays (-1))
private def held (r : Record) (d : PlainDate) := ordinaryPeriodCovers r d .established
private def yearsAt (r : Record) (d : PlainDate) := (governingRule r d).map (·.originalTerms.years)

example : yearsAt beforeExtension beforeExtension.firstRequired = .established 30 ∧
    yearsAt beforeExtension checkedTo = .needsEvidence .transitionalRegulations ∧
    yearsAt { beforeExtension with amendmentAppliesToExistingDuty := .established } checkedTo = .established 40 ∧
    yearsAt earliestAmended checkedTo = .established 40 ∧
    yearsAt { earliestAmended with kind := .monitoring .established } checkedTo = .established 40 ∧
    yearsAt { earliestAmended with kind := .monitoring .ruledOut } checkedTo = .established 5 :=
  by decide +kernel

example : (governingRule earliestAmended checkedTo).map (·.via) =
      .established [.regulation17of1995, .regulation18of2000, .regulation18of2003] ∧
    held earliestAmended checkedTo = .established true ∧
    held (health Edition.sr1995.firstDay) checkedTo = .established true ∧
    held first2000 checkedTo = .established true ∧
    held last2000 checkedTo = .established true ∧
    held { last2000 with lastEntry := some Edition.sr2003.firstDay } checkedTo =
      .needsEvidence .transitionalRegulations := by decide +kernel

example : (governingRule first2000 first2000.firstRequired).map (·.via) = .established [] ∧
    (governingRule first2000 Edition.sr2003.firstDay).map (·.via) = .established [.regulation18of2003] ∧
    (governingRule first2000 checkedTo).andThen (fun o => ordinaryLastDay o .established) =
      .established ⟨2040, 6, 1, by decide +kernel⟩ ∧
    (governingRule (health Edition.sr2003.firstDay) checkedTo).map (·.via) = .established [] :=
  by decide +kernel

private def five : Record :=
  { first2000 with kind := .examinationsTestsAndRepairs, made := some first2000.firstRequired }
private def fifth : PlainDate := ⟨2005, 6, 1, by decide +kernel⟩
private def leap : PlainDate := ⟨2004, 2, 29, by decide +kernel⟩

example : held five fifth = .established true ∧
    held five (fifth.addDays 1) = .established false ∧
    held { five with firstRequired := leap, made := some leap } checkedTo = .needsEvidence .anniversaryDate ∧
    held { five with made := none } checkedTo = .needsEvidence .documentDate ∧
    held { first2000 with kind := .monitoring .established } checkedTo = .needsEvidence .referenceContext ∧
    held { first2000 with kind := .monitoring .unverified } checkedTo = .needsEvidence .subjectMatter ∧
    held { health Edition.sr2003.firstDay with kind := .monitoring .established } checkedTo = .established true :=
  by decide +kernel

private def formerList (special : Finding) : Record :=
  { first2000 with
    kind := .employeeList special
    lastKnownExposure := some first2000.firstRequired
    employeeListCountsAsRecordOrRegister := .established }

example : held (formerList .established) checkedTo = .established true ∧
    held (formerList .ruledOut) checkedTo = .established false ∧
    held (formerList .unverified) checkedTo = .needsEvidence .subjectMatter ∧
    held { first2000 with requiredUnderOriginal := .unverified } checkedTo = .needsEvidence .accruedMatter ∧
    held { formerList .ruledOut with employeeListCountsAsRecordOrRegister := .unverified } checkedTo =
      .needsEvidence .transitionalRegulations ∧
    held { first2000 with displaced := .established } checkedTo = .displaced ∧
    held first2000 (checkedTo.addDays 1) = .needsEvidence .subsequentMatter := by decide +kernel

private def approver (d : PlainDate) :=
  (governingRule earliestAmended d).map (fun o => variationAuthority o d)
private def moveOnly : Storage := ⟨.ruledOut, .established, .established, .ruledOut, .established⟩

example : approver (executiveFrom.addDays (-1)) = .established (some .department) ∧
    approver executiveFrom = .established (some .executive) ∧
    approvalAtTransfer .established .established = .established ∧
    approvalAtTransfer .established .unverified = .unverified ∧
    storageUnderSaving first2000 first2000.firstRequired moveOnly = .outsideRule ∧
    storageUnderSaving first2000 checkedTo moveOnly = .established .established ∧
    storageUnderSaving first2000 checkedTo { moveOnly with originalForm := .ruledOut } =
      .established .ruledOut ∧
    storageUnderSaving first2000 checkedTo { moveOnly with placeApproved := .unverified } =
      .established .unverified := by decide +kernel
