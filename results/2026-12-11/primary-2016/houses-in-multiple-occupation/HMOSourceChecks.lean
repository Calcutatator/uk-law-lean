import UKLaw.Legislation.NorthernIrelandHMOs

open Std.Time UKLaw UKLaw.Legislation.NorthernIrelandHMOs
open UKLaw.Legislation.NorthernIrelandFireServices (PremisesFacts)

set_option maxRecDepth 8192

private def threeHouseholds : ClassificationFacts :=
  ⟨.established, some 3, some 3, .established, .ruledOut⟩

private def dwelling : PremisesFacts :=
  ⟨.established, .established, .unverified, .ruledOut, .ruledOut, .ruledOut,
   .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩

theorem threeResidentsStillNeedThreeHouseholds :
    sectionOneClassification threeHouseholds .statutoryDefault = .established ∧
    sectionOneClassification { threeHouseholds with householdsAmongMainResidents := some 2 }
      .statutoryDefault = .ruledOut ∧
    sectionOneClassification { threeHouseholds with excludedByScheduleOne := .established }
      .statutoryDefault = .ruledOut := by decide +kernel

theorem fireSafetyCrossReferenceAtAppointment :
    commencement = ⟨2019, 4, 1, by decide +kernel⟩ ∧
    fireSafetyPremises ⟨2019, 4, 1, by decide +kernel⟩ .northernIreland dwelling threeHouseholds .statutoryDefault = .established ∧
    fireSafetyPremises ⟨2019, 4, 1, by decide +kernel⟩ .northernIreland dwelling
      { threeHouseholds with mainResidents := some 2 } .statutoryDefault = .ruledOut := by decide +kernel

theorem deemedLicencePreservesPreviousExpiryAndConditions :
    licenceFromRegistration ⟨⟨2020, 6, 30, by decide +kernel⟩, ["existing condition"]⟩ =
      ⟨⟨2019, 4, 1, by decide +kernel⟩, ⟨2020, 6, 30, by decide +kernel⟩, ["existing condition"]⟩ := by decide +kernel

theorem noticeDeadlinesAndRestrictedPurpose :
    lastDayToSupplyEvidence ⟨2019, 4, 1, by decide +kernel⟩ = ⟨2019, 4, 28, by decide +kernel⟩ ∧
    continuationNoticeTreatment 7 ⟨2019, 7, 31, by decide +kernel⟩ ⟨2019, 4, 1, by decide +kernel⟩
      .established .established .established = .established ∧
    continuationNoticeTreatment 44 ⟨2019, 7, 31, by decide +kernel⟩ ⟨2019, 4, 1, by decide +kernel⟩
      .established .established .established = .ruledOut ∧
    continuationNoticeTreatment 7 ⟨2019, 8, 1, by decide +kernel⟩ ⟨2019, 4, 1, by decide +kernel⟩
      .established .established .established = .ruledOut := by decide +kernel
