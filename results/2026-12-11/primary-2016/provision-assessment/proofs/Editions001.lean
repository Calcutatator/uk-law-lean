import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (List PlainDate × EditionReading × Bool × ProvisionReading × Nat) := [
  ([⟨2018, 3, 19, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 10),
  ([⟨2016, 5, 26, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 30),
  ([⟨2018, 4, 6, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 6),
  ([⟨2017, 11, 3, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 22),
  ([⟨2017, 11, 3, by decide +kernel⟩], .outsideExtent, true, .outsidePublishedExtent, 22),
  ([⟨2017, 3, 10, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 2),
  ([⟨2016, 11, 28, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 320),
  ([⟨2018, 12, 27, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 76),
  ([⟨2020, 7, 22, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 168),
  ([⟨2019, 2, 5, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 392),
  ([⟨2018, 12, 5, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 264),
  ([⟨2020, 7, 22, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 28),
  ([⟨2018, 11, 28, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 252),
  ([⟨2018, 9, 26, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 48),
  ([⟨2019, 1, 16, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 12),
  ([⟨2018, 7, 25, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 560),
  ([⟨2016, 12, 30, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 124),
  ([⟨2019, 2, 5, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 92),
  ([⟨2016, 12, 30, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 4)
]

example : cases.all (fun (d, v, c, r, _) => compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ d v c == r) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 2432 := by decide +kernel
