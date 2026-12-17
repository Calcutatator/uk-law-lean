import UKLaw.Legislation.Procurement

open Std.Time UKLaw UKLaw.Procurement

example : mainCommencementDay = ⟨2025, 2, 24, by decide +kernel⟩ ∧
    compare (⟨2026, 7, 1, by decide +kernel⟩ : PlainDate) ⟨2026, 10, 1, by decide +kernel⟩ = .lt := by decide +kernel

example : originalPublicationPlatformChangeDay = ⟨2026, 10, 1, by decide +kernel⟩ ∧
    publicationDeferralDay = ⟨2026, 7, 1, by decide +kernel⟩ ∧
    publicationPlatformChangeDay = ⟨2027, 5, 1, by decide +kernel⟩ ∧
    savedPublicationDestination ⟨2026, 12, 11, by decide +kernel⟩ .aboutFrameworkAward = .contractsFinder ∧
    savedPublicationDestination ⟨2027, 5, 1, by decide +kernel⟩ .aboutFrameworkAward = .centralDigitalPlatform := by decide +kernel

example : generalPaymentsComplianceStart = ⟨2026, 1, 1, by decide +kernel⟩ ∧
    welshPaymentsComplianceStart = ⟨2026, 4, 1, by decide +kernel⟩ ∧
    generalPaymentInformationStart = ⟨2026, 4, 1, by decide +kernel⟩ ∧
    paymentInformationSavedByStep .invitedBelowThresholdTenders
      (some (generalPaymentInformationStart.addDays (-1))) .established = .established := by decide +kernel
