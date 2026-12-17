import UKLaw.Legislation.EdinburghBakersFund
import UKLaw.Legislation.WelshRightToBuy
import UKLaw.Legislation.WelshEUContinuity
import UKLaw.Legislation.ScottishPrescription
import UKLaw.Legislation.ExitDayCommencement

open Std.Time UKLaw

section Edinburgh
open EdinburghBakersFund
example : assentDay = ⟨2018, 1, 12, by decide +kernel⟩ ∧
    firstPaymentDay = ⟨2018, 1, 13, by decide +kernel⟩ ∧ lastPaymentDay = ⟨2018, 2, 12, by decide +kernel⟩ ∧
    sectionStart 2 = some ⟨2018, 2, 14, by decide +kernel⟩ ∧ sectionStart 3 = some ⟨2018, 2, 15, by decide +kernel⟩ :=
  by decide +kernel
example : mayPayCapital ⟨2018, 2, 12, by decide +kernel⟩ .established .established .ruledOut = .established ∧
    mayPayCapital ⟨2018, 2, 13, by decide +kernel⟩ .established .established .ruledOut = .ruledOut ∧
    mayPayCapital ⟨2018, 2, 12, by decide +kernel⟩ .established .established .established = .ruledOut ∧
    mayPayCapital ⟨2018, 2, 12, by decide +kernel⟩ .unverified .established .ruledOut = .unverified :=
  by decide +kernel
example : futureAnnuityLost .established = .established ∧
    vestingOccurredBy ⟨2018, 2, 14, by decide +kernel⟩ = true ∧ dissolvedAndRepealedBy ⟨2018, 2, 14, by decide +kernel⟩ = false ∧
    dissolvedAndRepealedBy ⟨2018, 2, 15, by decide +kernel⟩ = true := by decide +kernel
end Edinburgh

section Housing
open WelshRightToBuy
example : assentDay = ⟨2018, 1, 24, by decide +kernel⟩ ∧
    restrictionDay = ⟨2018, 3, 24, by decide +kernel⟩ ∧ earliestPermittedAppointment = ⟨2019, 1, 24, by decide +kernel⟩ ∧
    abolitionDay = ⟨2019, 1, 26, by decide +kernel⟩ ∧
    restrictionsInOrdinaryForce savedEditionDay = true ∧ restrictionsInOrdinaryForce abolitionDay = false :=
  by decide +kernel
example : editionForSavedMatter (noticeMeetsSaving ⟨2019, 1, 25, by decide +kernel⟩ .established) =
      .established ⟨2019, 1, 25, by decide +kernel⟩ ∧
    editionForSavedMatter (noticeMeetsSaving abolitionDay .established) = .outsideRule ∧
    editionForSavedMatter (noticeMeetsSaving ⟨2019, 1, 25, by decide +kernel⟩ .unverified) = .needsEvidence .accruedMatter ∧
    grantMeetsSaving ⟨2019, 1, 25, by decide +kernel⟩ .established .ruledOut = .ruledOut ∧
    purchaseGrantProvisionSurvives ⟨2019, 1, 25, by decide +kernel⟩ .established = .established :=
  by decide +kernel
example : (2017 : Nat) ≠ 2018
    := by decide +kernel
end Housing

section Continuity
open WelshEUContinuity
example : assentDay = ⟨2018, 6, 6, by decide +kernel⟩ ∧
    startDay = ⟨2018, 6, 7, by decide +kernel⟩ ∧ repealDay = ⟨2018, 11, 22, by decide +kernel⟩ ∧
    inOrdinaryForce ⟨2018, 11, 21, by decide +kernel⟩ = true ∧ inOrdinaryForce repealDay = false ∧
    section6OrdinarilyApplicable ExitDayCommencement.exitDay ExitDayCommencement.exitDay = false :=
  by decide +kernel
example : urgentProcedureAvailableForRepeal = false ∧
    mayMakeInTermsOfDraft 59 .established .established .established .ruledOut .unverified = .ruledOut ∧
    mayMakeInTermsOfDraft 60 .established .established .established .ruledOut .unverified = .established ∧
    mayMakeInTermsOfDraft 60 .established .established .established .established .ruledOut = .ruledOut :=
  by decide +kernel
end Continuity

section Prescription
open ScottishPrescription
example : assentDay = ⟨2018, 12, 18, by decide +kernel⟩ ∧
    sectionStart 5 = some ⟨2022, 6, 1, by decide +kernel⟩ ∧
    sectionStart 13 = some ⟨2022, 6, 1, by decide +kernel⟩ ∧
    sectionStart 8 = some ⟨2025, 2, 28, by decide +kernel⟩ ∧
    sectionStart 15 = some ⟨2018, 12, 19, by decide +kernel⟩ := by decide +kernel
example : newDiscoveryRuleApplies ⟨2022, 5, 31, by decide +kernel⟩ .ruledOut = .ruledOut ∧
    newDiscoveryRuleApplies discoveryAndAgreementDay .established = .ruledOut ∧
    newDiscoveryRuleApplies discoveryAndAgreementDay .unverified = .unverified ∧
    newDiscoveryRuleApplies discoveryAndAgreementDay .ruledOut = .established := by decide +kernel
-- Reviewed facts at Morrison paragraphs 1 and 3, and Gordon paragraph 24.
example : oldDiscoveryStart ⟨2004, 5, 11, by decide +kernel⟩ ⟨2004, 5, 11, by decide +kernel⟩ = ⟨2004, 5, 11, by decide +kernel⟩ ∧
    oldDiscoveryStart ⟨2005, 11, 10, by decide +kernel⟩ ⟨2005, 11, 10, by decide +kernel⟩ = ⟨2005, 11, 10, by decide +kernel⟩ :=
  by decide +kernel
-- A boundary case where the three facts were discoverable on different days.
example : newDiscoveryStart ⟨2022, 6, 10, by decide +kernel⟩
    ⟨⟨2022, 6, 10, by decide +kernel⟩, ⟨2023, 2, 1, by decide +kernel⟩, ⟨2022, 12, 31, by decide +kernel⟩⟩ =
    ⟨2023, 2, 1, by decide +kernel⟩ ∧ longStopStart (.continuing ⟨2023, 2, 1, by decide +kernel⟩) = ⟨2023, 2, 1, by decide +kernel⟩ :=
  by decide +kernel
example : applyRemainingExpiryReform remainingReformsDay ⟨2025, 1, 1, by decide +kernel⟩ .ruledOut =
      .established ⟨2025, 2, 27, by decide +kernel⟩ ∧
    applyRemainingExpiryReform remainingReformsDay ⟨2025, 1, 1, by decide +kernel⟩ .established = .outsideRule ∧
    applyRemainingExpiryReform remainingReformsDay ⟨2025, 3, 1, by decide +kernel⟩ .ruledOut =
      .established ⟨2025, 3, 1, by decide +kernel⟩ := by decide +kernel
private def agreementDay := CivilInstant.beginningOfDay ⟨2022, 6, 10, by decide +kernel⟩
private def started := CivilInstant.beginningOfDay ⟨2018, 9, 10, by decide +kernel⟩
private def expires := CivilInstant.beginningOfDay ⟨2023, 9, 10, by decide +kernel⟩
example : agreementMayExtend .section6 agreementDay started expires .established .ruledOut .established =
      .established ∧
    agreementMayExtend .section6 agreementDay started expires .established .established .established = .ruledOut ∧
    agreementMayExtend .section8A agreementDay started expires .established .ruledOut .established = .ruledOut ∧
    agreementMayExtend .section6 expires started expires .established .ruledOut .established = .ruledOut :=
  by decide +kernel
end Prescription
