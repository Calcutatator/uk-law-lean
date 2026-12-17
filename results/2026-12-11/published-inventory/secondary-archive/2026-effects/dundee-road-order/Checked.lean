import UKLaw.Legislation.DundeeSpeedRestrictions

open Std.Time UKLaw UKLaw.Legislation.DundeeSpeedRestrictions

private def period : WrittenPeriod := ⟨⟨2026, 11, 19, by decide +kernel⟩, ⟨2028, 5, 19, by decide +kernel⟩⟩

theorem printedOrderAndFeedTargetDiffer :
    (339 : Nat) ≠ 3369 ∧
    period.ends = ⟨2028, 5, 19, by decide +kernel⟩ := by decide +kernel

theorem statedLimitsNeedLocationSignAndExemptionEvidence :
    limitUnderOrder period ⟨2026, 12, 11, by decide +kernel⟩ (some .greendykesAndKingsway) .established .ruledOut = .established 30 ∧
    limitUnderOrder period ⟨2026, 12, 11, by decide +kernel⟩ (some .kingswayEastToPitkerro) .established .ruledOut = .established 40 ∧
    limitUnderOrder period ⟨2026, 12, 11, by decide +kernel⟩ (some .kingswayEastToPitkerro) .ruledOut .ruledOut = .outsideRule ∧
    limitUnderOrder period ⟨2026, 12, 11, by decide +kernel⟩ (some .kingswayEastToPitkerro) .established .established = .outsideRule ∧
    limitUnderOrder period ⟨2026, 12, 11, by decide +kernel⟩ none .established .ruledOut = .needsEvidence .subjectMatter := by decide +kernel
