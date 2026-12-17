import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (List PlainDate × EditionReading × Bool × ProvisionReading × Nat) := [
  ([], .unavailable, false, .noCorroboratedDate, 32572),
  ([⟨2014, 1, 27, by decide +kernel⟩], .unavailable, false, .datedAuthorityWithoutEdition, 38),
  ([], .unavailable, true, .noCorroboratedDate, 170286),
  ([⟨2014, 4, 1, by decide +kernel⟩], .unavailable, false, .datedAuthorityWithoutEdition, 28),
  ([⟨2014, 1, 28, by decide +kernel⟩], .unavailable, false, .datedAuthorityWithoutEdition, 142),
  ([⟨2014, 5, 12, by decide +kernel⟩], .unavailable, true, .laterEffectNeedsReview, 102),
  ([⟨2014, 9, 17, by decide +kernel⟩], .unavailable, true, .laterEffectNeedsReview, 68),
  ([], .outsideExtent, true, .outsidePublishedExtent, 1926),
  ([], .displayed, true, .noCorroboratedDate, 637),
  ([], .other, true, .noCorroboratedDate, 29)
]

example : cases.all (fun (d, v, c, r, _) => compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ d v c == r) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 205828 := by decide +kernel
