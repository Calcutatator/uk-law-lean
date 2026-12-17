import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (List PlainDate × EditionReading × Bool × ProvisionReading × Nat) := [
  ([⟨2023, 11, 1, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 1620),
  ([⟨2023, 10, 31, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 314),
  ([⟨2023, 10, 31, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 24),
  ([⟨2024, 1, 31, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 4),
  ([⟨2023, 2, 6, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 40),
  ([⟨2022, 8, 19, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 56),
  ([⟨2022, 11, 24, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 272),
  ([⟨2023, 5, 19, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 96),
  ([⟨2023, 4, 3, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 12),
  ([⟨2022, 10, 25, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 18),
  ([⟨2022, 12, 25, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 52),
  ([⟨2022, 12, 6, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 48),
  ([⟨2023, 2, 7, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 124),
  ([⟨2023, 4, 17, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 48),
  ([⟨2023, 4, 26, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 24),
  ([⟨2022, 12, 7, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 32),
  ([⟨2023, 2, 7, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 112)
]

example : cases.all (fun (d, v, c, r, _) => compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ d v c == r) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 2896 := by decide +kernel
