import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (List PlainDate × EditionReading × Bool × ProvisionReading × Nat) := [
  ([⟨2011, 11, 1, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 30),
  ([⟨2011, 8, 1, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 2),
  ([⟨2011, 1, 25, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 24),
  ([⟨2012, 3, 31, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 39),
  ([⟨2012, 3, 31, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 13),
  ([⟨2014, 8, 1, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 24),
  ([⟨2014, 4, 6, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 3),
  ([⟨2013, 12, 1, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 72)
]

example : cases.all (fun (d, v, c, r, _) => compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ d v c == r) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 207 := by decide +kernel
