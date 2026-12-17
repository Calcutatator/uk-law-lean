import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (List PlainDate × EditionReading × Bool × ProvisionReading × Nat) := [
  ([⟨2023, 10, 26, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 1974),
  ([⟨2024, 10, 1, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 33),
  ([⟨2023, 12, 26, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 4583),
  ([⟨2024, 9, 10, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 727),
  ([⟨2024, 1, 31, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 426),
  ([⟨2023, 10, 26, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 23),
  ([⟨2024, 1, 11, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 1684),
  ([⟨2023, 10, 26, by decide +kernel⟩], .other, false, .dateAndWordingDiffer, 5),
  ([⟨2024, 5, 23, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 52),
  ([⟨2026, 4, 14, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 276),
  ([⟨2024, 12, 2, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 522),
  ([⟨2024, 3, 31, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 338),
  ([⟨2024, 4, 25, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 164),
  ([⟨2024, 4, 25, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 48),
  ([⟨2024, 7, 25, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 12),
  ([⟨2024, 7, 25, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 20),
  ([⟨2024, 2, 12, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 28),
  ([⟨2023, 12, 26, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 564),
  ([⟨2023, 12, 26, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 396)
]

example : cases.all (fun (d, v, c, r, _) => compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ d v c == r) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 11875 := by decide +kernel
