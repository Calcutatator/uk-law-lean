import UKLaw.Legislation.WelshSchoolFunding

open UKLaw UKLaw.Legislation.WelshSchoolFunding

example : planned = ⟨2027, 2, 1, by decide +kernel⟩ := by decide +kernel
example : early = ⟨2026, 4, 1, by decide +kernel⟩ := by decide +kernel
example : replacement = ⟨2027, 1, 31, by decide +kernel⟩ := by decide +kernel
example : firstYear = ⟨2027, 4, 1, by decide +kernel⟩ := by decide +kernel
example : startHistory .oldRegulationTwoTwo ⟨2026, 12, 11, by decide +kernel⟩ = .commencedByDay := by decide +kernel
example : startHistory .oldRemainder ⟨2026, 12, 11, by decide +kernel⟩ = .scheduled := by decide +kernel
example : startHistory .newRegulations ⟨2026, 12, 11, by decide +kernel⟩ = .scheduled := by decide +kernel
example : financialYearCondition .oldRegulationTwoTwo .established early = .unverified := by decide +kernel
example : financialYearCondition .newRegulations .established early = .ruledOut := by decide +kernel
example : deadlines firstYear .unverified = none := by decide +kernel
example : deadlines firstYear .ruledOut = none := by decide +kernel
example : deadlines early .established = none := by decide +kernel
example : deadlines (firstYear.addDays 1) .established = none := by decide +kernel
example : deadlines ⟨2027, 4, 1, by decide +kernel⟩ .established = some (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) := by decide +kernel
example : initialBudget (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2027, 2, 14, by decide +kernel⟩) (some ⟨2027, 2, 14, by decide +kernel⟩) (some ⟨2027, 2, 14, by decide +kernel⟩) = .established := by decide +kernel
example : initialBudget (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2027, 2, 14, by decide +kernel⟩) (some ⟨2027, 2, 14, by decide +kernel⟩) none = .unverified := by decide +kernel
example : initialBudget (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2027, 2, 14, by decide +kernel⟩) (some ⟨2027, 2, 14, by decide +kernel⟩) (some ⟨2027, 2, 15, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : initialShares (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2027, 3, 31, by decide +kernel⟩) (some ⟨2027, 3, 31, by decide +kernel⟩) .established .established .established = .established := by decide +kernel
example : initialShares (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2027, 3, 31, by decide +kernel⟩) (some ⟨2027, 4, 1, by decide +kernel⟩) .established .established .established = .ruledOut := by decide +kernel
example : initialShares (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2027, 3, 31, by decide +kernel⟩) (some ⟨2027, 3, 31, by decide +kernel⟩) .established .established .ruledOut = .ruledOut := by decide +kernel
example : outturn (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 7, 30, by decide +kernel⟩) (some ⟨2028, 7, 30, by decide +kernel⟩) .established .established = .established := by decide +kernel
example : outturn (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 7, 30, by decide +kernel⟩) (some ⟨2028, 7, 31, by decide +kernel⟩) .established .established = .ruledOut := by decide +kernel
example : outturn (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 7, 31, by decide +kernel⟩) (some ⟨2028, 7, 30, by decide +kernel⟩) .established .established = .ruledOut := by decide +kernel
example : outturn (⟨⟨2027, 2, 14, by decide +kernel⟩, ⟨2027, 3, 31, by decide +kernel⟩, ⟨2028, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 7, 30, by decide +kernel⟩) none .established .established = .unverified := by decide +kernel
example : deadlines ⟨2028, 4, 1, by decide +kernel⟩ .established = some (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) := by decide +kernel
example : initialBudget (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 2, 14, by decide +kernel⟩) (some ⟨2028, 2, 14, by decide +kernel⟩) (some ⟨2028, 2, 14, by decide +kernel⟩) = .established := by decide +kernel
example : initialBudget (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 2, 14, by decide +kernel⟩) (some ⟨2028, 2, 14, by decide +kernel⟩) none = .unverified := by decide +kernel
example : initialBudget (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 2, 14, by decide +kernel⟩) (some ⟨2028, 2, 14, by decide +kernel⟩) (some ⟨2028, 2, 15, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : initialShares (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 3, 31, by decide +kernel⟩) (some ⟨2028, 3, 31, by decide +kernel⟩) .established .established .established = .established := by decide +kernel
example : initialShares (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 3, 31, by decide +kernel⟩) (some ⟨2028, 4, 1, by decide +kernel⟩) .established .established .established = .ruledOut := by decide +kernel
example : initialShares (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2028, 3, 31, by decide +kernel⟩) (some ⟨2028, 3, 31, by decide +kernel⟩) .established .established .ruledOut = .ruledOut := by decide +kernel
example : outturn (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2029, 7, 30, by decide +kernel⟩) (some ⟨2029, 7, 30, by decide +kernel⟩) .established .established = .established := by decide +kernel
example : outturn (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2029, 7, 30, by decide +kernel⟩) (some ⟨2029, 7, 31, by decide +kernel⟩) .established .established = .ruledOut := by decide +kernel
example : outturn (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2029, 7, 31, by decide +kernel⟩) (some ⟨2029, 7, 30, by decide +kernel⟩) .established .established = .ruledOut := by decide +kernel
example : outturn (⟨⟨2028, 2, 14, by decide +kernel⟩, ⟨2028, 3, 31, by decide +kernel⟩, ⟨2029, 7, 31, by decide +kernel⟩⟩ : Deadlines) (some ⟨2029, 7, 30, by decide +kernel⟩) none .established .established = .unverified := by decide +kernel
