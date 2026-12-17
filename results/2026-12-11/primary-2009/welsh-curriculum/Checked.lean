import UKLaw.Legislation.WelshCurriculum2009

open UKLaw UKLaw.Legislation.WelshCurriculum2009

example : phase ⟨2022, 8, 31, by decide +kernel⟩ .nursery = .ruledOut := by decide +kernel
example : phase ⟨2022, 9, 1, by decide +kernel⟩ .nursery = .established := by decide +kernel
example : phase ⟨2022, 8, 31, by decide +kernel⟩ .reception = .ruledOut := by decide +kernel
example : phase ⟨2022, 9, 1, by decide +kernel⟩ .reception = .established := by decide +kernel
example : phase ⟨2022, 8, 31, by decide +kernel⟩ .oneToSix = .ruledOut := by decide +kernel
example : phase ⟨2022, 9, 1, by decide +kernel⟩ .oneToSix = .established := by decide +kernel
example : phase ⟨2022, 8, 31, by decide +kernel⟩ (.seven .established) = .ruledOut := by decide +kernel
example : phase ⟨2022, 9, 1, by decide +kernel⟩ (.seven .established) = .established := by decide +kernel
example : phase ⟨2023, 8, 31, by decide +kernel⟩ (.seven .ruledOut) = .ruledOut := by decide +kernel
example : phase ⟨2023, 9, 1, by decide +kernel⟩ (.seven .ruledOut) = .established := by decide +kernel
example : phase ⟨2023, 8, 31, by decide +kernel⟩ .eight = .ruledOut := by decide +kernel
example : phase ⟨2023, 9, 1, by decide +kernel⟩ .eight = .established := by decide +kernel
example : phase ⟨2024, 8, 31, by decide +kernel⟩ .nine = .ruledOut := by decide +kernel
example : phase ⟨2024, 9, 1, by decide +kernel⟩ .nine = .established := by decide +kernel
example : phase ⟨2025, 8, 31, by decide +kernel⟩ .ten = .ruledOut := by decide +kernel
example : phase ⟨2025, 9, 1, by decide +kernel⟩ .ten = .established := by decide +kernel
example : phase ⟨2026, 8, 31, by decide +kernel⟩ .elevenToThirteen = .ruledOut := by decide +kernel
example : phase ⟨2026, 9, 1, by decide +kernel⟩ .elevenToThirteen = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ .nursery = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ .reception = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ .oneToSix = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ (.seven .established) = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ (.seven .ruledOut) = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ .eight = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ .nine = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ .ten = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ .elevenToThirteen = .established := by decide +kernel
example : phase ⟨2026, 12, 11, by decide +kernel⟩ (.seven .unverified) = .established := by decide +kernel
example : phase ⟨2022, 9, 1, by decide +kernel⟩ .unspecified = .unverified := by decide +kernel
example : phase ⟨2023, 9, 1, by decide +kernel⟩ .unspecified = .unverified := by decide +kernel
example : phase ⟨2024, 9, 1, by decide +kernel⟩ .unspecified = .unverified := by decide +kernel
example : phase ⟨2025, 9, 1, by decide +kernel⟩ .unspecified = .unverified := by decide +kernel
example : phase ⟨2026, 9, 1, by decide +kernel⟩ .unspecified = .unverified := by decide +kernel
example : separateDay = ⟨2025, 9, 10, by decide +kernel⟩ := by decide +kernel
example : 1 + 3 + 24 = 28 := by decide +kernel
