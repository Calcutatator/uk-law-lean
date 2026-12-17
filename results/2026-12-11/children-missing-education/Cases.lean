import UKLaw.Legislation.ChildrenMissingEducation
import UKLaw.Interpretation.Wales

open Std.Time UKLaw
open UKLaw.Legislation.ChildrenMissingEducation

private def auditDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

example : pilotApplies .database (pilotStart.addDays (-1)) = .ruledOut ∧
    pilotApplies .database pilotStart = .established ∧
    pilotApplies .database databaseCessation = .unverified ∧
    pilotApplies .database auditDay = .ruledOut ∧
    pilotApplies .independentSchools auditDay = .ruledOut := by decide +kernel

example : includeInDatabase pilotStart .cardiff .established .established .ruledOut .established
      [.nameAndFormerName, .educationProviders, .additionalNeedsAndProvision] =
    .established [.nameAndFormerName, .educationProviders, .additionalNeedsAndProvision] ∧
    includeInDatabase pilotStart .otherWales .established .established .ruledOut .established
      [.nameAndFormerName] = .outsideRule ∧
    includeInDatabase pilotStart .cardiff .established .established .established .established
      [.nameAndFormerName] = .outsideRule := by decide +kernel

example : healthDisclosure pilotStart .gwynedd .established .established .ruledOut .established
      [.nameAndFormerName, .parentContacts, .dateOfBirth] =
    .established ⟨[.nameAndFormerName, .dateOfBirth], healthDisclosureDay⟩ ∧
    schoolDisclosure pilotStart .powys .established .established .established .established
      [.addressAndPostcode] = .established ⟨[.addressAndPostcode], schoolsCessation⟩ ∧
    schoolDisclosure schoolsCessation .powys .established .established .established .established
      [.addressAndPostcode] = .needsEvidence .subjectMatter := by decide +kernel

private def moving : RemovalFacts :=
  ⟨.established, .established, some .england, .ruledOut, .ruledOut, .ruledOut,
   .ruledOut, .ruledOut, .ruledOut⟩

example : moveNotificationDays pilotStart .cardiff moving = .established 28 ∧
    removeRecord pilotStart .cardiff moving = .ruledOut ∧
    removeRecord pilotStart .cardiff { moving with leftFormerArea := .established } = .established ∧
    moveNotificationDays pilotStart .cardiff { moving with receivingArea := some .elsewhere } = .outsideRule :=
  by decide +kernel

example : dutyToCorrect pilotStart .cardiff .established .established = .established ∧
    accessAllowedUnderReg12 pilotStart .cardiff .established .established .educationAct2002Section175 =
      .established ∧
    accessAllowedUnderReg12 pilotStart .cardiff .established .established .other = .ruledOut := by decide +kernel

example : databaseDuty auditDay .cardiff = .ruledOut ∧
    identifyUnder436A .wales .established .established .ruledOut .ruledOut = .established ∧
    identifyUnder436A .wales .established .established .ruledOut .established = .ruledOut :=
  by decide +kernel

example : continuesUnderConsolidation .established .established .ruledOut = .established ∧
    section437Form .wales auditDay .established = .established .orderForm1995 ∧
    section437Form .wales attendanceFormChange .established = .established .welshOrderForm2026 ∧
    section437Form .england attendanceFormChange .established = .established .orderForm1995 ∧
    section437Form .scotland attendanceFormChange .established = .outsideRule := by decide +kernel

private def served : PlainDate := ⟨2026, 11, 29, by decide +kernel⟩

example : noticeLastDay served 14 = none ∧
    noticeLastDay served 15 = some (attendanceFormChange.addDays (-1)) ∧
    section437OrderDuty (attendanceFormChange.addDays (-1)) served 15
      .established .established .established = .ruledOut ∧
    section437OrderDuty attendanceFormChange served 15 .established .established .established = .established :=
  by decide +kernel

example : existingAttendanceOrderContinues .established .ruledOut .ruledOut = .established ∧
    existingAttendanceOrderContinues .established .established .ruledOut = .ruledOut ∧
    registersProvisionAvailable .wales auditDay .established none = .established ∧
    registersProvisionAvailable .wales auditDay .ruledOut none = .unverified := by decide +kernel

example : Interpretation.Wales.savings .established .ruledOut .ruledOut .expiryOfTemporaryWelshLegislation
    (.beginningOfDay databaseCessation) (.beginningOfDay auditDay)
    (.previousOperation (some (.beginningOfDay pilotStart))) =
    .established .previousEffectUnaffected := by decide +kernel
