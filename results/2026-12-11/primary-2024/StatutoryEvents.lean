import UKLaw.Legislation.Primary2024Events
import UKLaw.Legislation.ScottishUNCRC

open Std.Time UKLaw UKLaw.Primary2024Events

example : HospitalParking.originalAssent = ⟨2022, 5, 12, by decide +kernel⟩ ∧
    HospitalParking.originalBanDay = ⟨2024, 5, 12, by decide +kernel⟩ ∧
    HospitalParking.firstAssent = ⟨2024, 5, 16, by decide +kernel⟩ ∧
    HospitalParking.firstPostponementDay = ⟨2024, 5, 17, by decide +kernel⟩ ∧
    HospitalParking.originalBanDay.addDays 5 = HospitalParking.firstPostponementDay ∧
    HospitalParking.secondAssent = ⟨2026, 5, 6, by decide +kernel⟩ ∧
    HospitalParking.secondPostponementDay = ⟨2026, 5, 7, by decide +kernel⟩ ∧
    HospitalParking.firstCostReportPreparationLastDay = ⟨2026, 11, 6, by decide +kernel⟩ ∧
    compare HospitalParking.firstCostReportPreparationLastDay ⟨2026, 11, 10, by decide +kernel⟩ = .lt := by decide +kernel

example : SafetyOfRwanda.treatyEntry = ⟨2024, 4, 25, by decide +kernel⟩ ∧
    SafetyOfRwanda.repealDay = ⟨2025, 12, 2, by decide +kernel⟩ ∧
    (41 : Nat) ≠ 40 ∧
    (40 : Nat) ≠ 41 := by decide +kernel

example : TradeAccession.tradeActAssent = ⟨2024, 3, 20, by decide +kernel⟩ ∧
    TradeAccession.ukEntryDay = ⟨2024, 12, 15, by decide +kernel⟩ ∧
    TradeAccession.entryAfterSixNotifications TradeAccession.signingDay ⟨2024, 5, 16, by decide +kernel⟩
      ⟨2024, 8, 28, by decide +kernel⟩ = TradeAccession.ukEntryDay ∧
    TradeAccession.laterPartyEntry ⟨2026, 4, 23, by decide +kernel⟩ = TradeAccession.ukPublishedPartyEntry .mexico ∧
    TradeAccession.laterPartyEntry ⟨2026, 7, 3, by decide +kernel⟩ = TradeAccession.ukPublishedPartyEntry .canada := by decide +kernel

example : (⟨2024, 3, 11, by decide +kernel⟩ : PlainDate).addDays 1 = TradeAccession.procurementSchedule9Day ∧
    TradeAccession.procurementSchedule9Day = ⟨2024, 3, 12, by decide +kernel⟩ ∧
    TradeAccession.procurementSchedule2PartialDay = ⟨2024, 3, 12, by decide +kernel⟩ ∧
    TradeAccession.procurementSchedule2RemainderDay = ⟨2025, 2, 24, by decide +kernel⟩ ∧
    TradeAccession.procurementSchedule9Day ≠ ⟨2024, 3, 11, by decide +kernel⟩ ∧
    TradeAccession.procurementSchedule9Day ≠ ⟨2024, 3, 11, by decide +kernel⟩ := by decide +kernel

open UKLaw.ScottishUNCRC

example : assent2024 = ⟨2024, 1, 16, by decide +kernel⟩ ∧ definitionsDay = ⟨2024, 1, 31, by decide +kernel⟩ ∧
    ordinaryDay = ⟨2024, 7, 16, by decide +kernel⟩ := by decide +kernel

example : sectionSixUnlawfulness ⟨2025, 1, 17, by decide +kernel⟩
      .originalException .otherPublicAuthority .established .unverified .ruledOut .unverified = .established .unverified ∧
    sectionSixUnlawfulness ⟨2026, 4, 2, by decide +kernel⟩ .originalException .courtOrTribunal
      (relevantFunction .established (conferralByInsertedWords .unitedKingdomParliament .scottishParliament))
      .unverified .unverified .unverified = .established .ruledOut ∧
    relevantFunction .established .nonStatutoryRule = .established ∧
    compare ordinaryDay ⟨2026, 3, 5, by decide +kernel⟩ = .lt := by decide +kernel
