import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (List PlainDate × EditionReading × Bool × ProvisionReading × Nat) := [
  ([⟨2014, 7, 24, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 36),
  ([⟨2012, 6, 30, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 16),
  ([⟨2013, 10, 1, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 222)
]

example : cases.all (fun (d, v, c, r, _) => compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ d v c == r) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 274 := by decide +kernel
