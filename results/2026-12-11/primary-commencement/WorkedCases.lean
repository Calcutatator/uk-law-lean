import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.PurposeCommencement
open Std.Time
open UKLaw.Interpretation.PrimaryCommencement

private def greyhoundLimits : AppointmentLimits := ⟨some ⟨2027, 4, 1, by decide +kernel⟩, some ⟨2030, 4, 1, by decide +kernel⟩⟩

theorem greyhoundAppointmentWindow :
    greyhoundLimits.permits ⟨2027, 4, 1, by decide +kernel⟩ = true ∧
    greyhoundLimits.permits ⟨2030, 4, 1, by decide +kernel⟩ = true ∧
    greyhoundLimits.permits ((⟨2027, 4, 1, by decide +kernel⟩ : PlainDate).addDays (-1)) = false ∧
    greyhoundLimits.permits ((⟨2030, 4, 1, by decide +kernel⟩ : PlainDate).addDays 1) = false := by decide +kernel

theorem environmentalFallbackNeedsEarlierCommencementEvidence :
    fallbackDay ⟨2028, 4, 27, by decide +kernel⟩ .unverified = .needsEvidence .earlierCommencement ∧
    fallbackDay ⟨2028, 4, 27, by decide +kernel⟩ .ruledOut = .established ⟨2028, 4, 27, by decide +kernel⟩ := by decide +kernel

theorem visitorAccommodationFallbacksAndExtension :
    compare (⟨2029, 3, 5, by decide +kernel⟩ : PlainDate) ⟨2030, 3, 4, by decide +kernel⟩ = .lt ∧
    (⟨2030, 3, 4, by decide +kernel⟩ : PlainDate).addYearsClip 2 = ⟨2032, 3, 4, by decide +kernel⟩ := by decide +kernel

theorem outdoorEducationInstrumentDeadlineDoesNotSetAStart :
    (Reading.dated .deadlineToMakeInstrument ⟨2027, 9, 30, by decide +kernel⟩).isDueBy ⟨2027, 9, 30, by decide +kernel⟩ = none := by decide +kernel

theorem aRemainderAppointmentDoesNotResetVisitorLevySection2 :
    UKLaw.Interpretation.PurposeCommencement.firstApplicableDay
      [(⟨2026, 7, 21, by decide +kernel⟩, .established), (⟨2026, 7, 22, by decide +kernel⟩, .ruledOut)] =
      .established ⟨2026, 7, 21, by decide +kernel⟩ := by decide +kernel

theorem earlierDeemedDatesTakeEffectThroughTheLaterEnactment :
    deemedApplies ⟨2026, 4, 29, by decide +kernel⟩ ⟨2026, 4, 1, by decide +kernel⟩ ⟨2026, 4, 1, by decide +kernel⟩
        ⟨2026, 4, 1, by decide +kernel⟩ = false ∧
    deemedApplies ⟨2026, 4, 29, by decide +kernel⟩ ⟨2007, 4, 1, by decide +kernel⟩ ⟨2026, 4, 29, by decide +kernel⟩
        ⟨2007, 4, 1, by decide +kernel⟩ = true := by decide +kernel

theorem hereditaryPeersEventIsTheEndOfTheSession :
    (Reading.dated .commencement ⟨2026, 4, 29, by decide +kernel⟩).isDueBy
      ((⟨2026, 4, 29, by decide +kernel⟩ : PlainDate).addDays (-1)) = some false := by decide +kernel
