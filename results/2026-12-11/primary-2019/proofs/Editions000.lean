import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (List PlainDate × EditionReading × Bool × ProvisionReading × Nat) := [
  ([], .prospective, true, .noCorroboratedDate, 786),
  ([], .outsideExtent, true, .outsidePublishedExtent, 10263),
  ([], .prospective, false, .noCorroboratedDate, 460),
  ([], .outsideExtent, false, .outsidePublishedExtent, 17165),
  ([⟨2019, 1, 31, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 14),
  ([], .displayed, true, .noCorroboratedDate, 27882),
  ([⟨2019, 9, 1, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 498),
  ([], .other, true, .noCorroboratedDate, 2758),
  ([⟨2019, 9, 1, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 14),
  ([⟨2019, 5, 16, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 14),
  ([⟨2019, 7, 23, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 1267),
  ([⟨2019, 7, 23, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 1317),
  ([⟨2019, 7, 23, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 6),
  ([], .displayed, false, .noCorroboratedDate, 5037),
  ([⟨2019, 7, 23, by decide +kernel⟩], .other, false, .dateAndWordingDiffer, 4),
  ([⟨2019, 5, 22, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 65),
  ([⟨2019, 5, 22, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 65),
  ([⟨2019, 9, 11, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 154),
  ([⟨2019, 9, 11, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 28),
  ([⟨2019, 6, 1, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 55),
  ([], .other, false, .noCorroboratedDate, 234),
  ([⟨2025, 6, 27, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 1),
  ([⟨2026, 11, 9, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 2),
  ([⟨2021, 10, 11, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 1),
  ([⟨2021, 7, 17, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 3),
  ([⟨2020, 10, 1, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 97),
  ([⟨2020, 10, 1, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 2),
  ([⟨2019, 12, 21, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 4),
  ([⟨2023, 7, 3, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 3),
  ([⟨2020, 1, 15, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 61),
  ([⟨2021, 1, 14, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 46),
  ([⟨2022, 6, 24, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 6),
  ([⟨2026, 11, 27, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 1),
  ([⟨2026, 11, 27, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 3),
  ([⟨2026, 11, 27, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 1),
  ([⟨2019, 6, 1, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 916),
  ([⟨2019, 6, 1, by decide +kernel⟩], .other, true, .laterEffectNeedsReview, 62),
  ([⟨2019, 2, 14, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 36),
  ([⟨2019, 4, 15, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 68),
  ([⟨2020, 2, 6, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 3),
  ([⟨2019, 10, 1, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 9),
  ([⟨2024, 5, 20, by decide +kernel⟩], .displayed, false, .dateAndWordingAgree, 258),
  ([⟨2021, 7, 14, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 58),
  ([⟨2021, 1, 1, by decide +kernel⟩], .displayed, true, .laterEffectNeedsReview, 37)
]

example : cases.all (fun (d, v, c, r, _) => compareWithEdition ⟨2026, 12, 11, by decide +kernel⟩ d v c == r) = true ∧
    (cases.map (fun (_, _, _, _, n) => n)).sum = 69764 := by decide +kernel
