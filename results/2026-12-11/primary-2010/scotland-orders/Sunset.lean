import UKLaw.Legislation.ScotlandOrders2010

open UKLaw.Legislation.ScotlandOrders2010

example : assent = ⟨2010, 4, 28, by decide +kernel⟩ := by decide +kernel
example : firstStart = ⟨2010, 8, 1, by decide +kernel⟩ := by decide +kernel
example : initialCheckThrough = ⟨2015, 7, 31, by decide +kernel⟩ := by decide +kernel
example : waitingPeriodPassed [.sectionNo 3] ⟨2011, 4, 27, by decide +kernel⟩ = false := by decide +kernel
example : waitingPeriodPassed [.scheduleNo 3] ⟨2011, 4, 28, by decide +kernel⟩ = true := by decide +kernel
example : waitingPeriodPassed [.sectionNo 3, .sectionNo 130, .sectionNo 131, .scheduleNo 2, .scheduleNo 3] ⟨2011, 6, 21, by decide +kernel⟩ = true := by decide +kernel
example : year2015.made = ⟨2015, 6, 3, by decide +kernel⟩ := by decide +kernel
example : year2015.effective = ⟨2015, 6, 4, by decide +kernel⟩ := by decide +kernel
example : year2015.lastIncluded = ⟨2020, 6, 2, by decide +kernel⟩ := by decide +kernel
example : year2015.lastIncluded.addDays 1 = ⟨2020, 6, 3, by decide +kernel⟩ := by decide +kernel
example : chain [year2015] = some ⟨year2015.effective, year2015.lastIncluded⟩ := by decide +kernel
example : year2020.made = ⟨2020, 5, 5, by decide +kernel⟩ := by decide +kernel
example : year2020.effective = ⟨2020, 5, 6, by decide +kernel⟩ := by decide +kernel
example : year2020.lastIncluded = ⟨2025, 5, 4, by decide +kernel⟩ := by decide +kernel
example : year2020.lastIncluded.addDays 1 = ⟨2025, 5, 5, by decide +kernel⟩ := by decide +kernel
example : chain [year2015, year2020] = some ⟨year2020.effective, year2020.lastIncluded⟩ := by decide +kernel
example : year2025.made = ⟨2025, 3, 27, by decide +kernel⟩ := by decide +kernel
example : year2025.effective = ⟨2025, 3, 28, by decide +kernel⟩ := by decide +kernel
example : year2025.lastIncluded = ⟨2030, 3, 26, by decide +kernel⟩ := by decide +kernel
example : year2025.lastIncluded.addDays 1 = ⟨2030, 3, 27, by decide +kernel⟩ := by decide +kernel
example : chain [year2015, year2020, year2025] = some ⟨year2025.effective, year2025.lastIncluded⟩ := by decide +kernel
example : chain [year2015, year2025] = none := by decide +kernel
example : chain [year2020] = none := by decide +kernel
example : chain [{year2015 with draftLaidAndApproved := .unverified}] = none := by decide +kernel
example : inspect (.sectionNo 14) (firstStart.addDays (-1)) = .beforeStart := by decide +kernel
example : inspect (.sectionNo 14) firstStart = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 14) (through.addDays 1) = .beyondReview := by decide +kernel
example : inspect (.sectionNo 13) through = .outsideClause := by decide +kernel
example : inspect (.sectionNo 31) through = .outsideClause := by decide +kernel
example : inspect (.scheduleNo 4) through = .outsideClause := by decide +kernel
example : inspect (.scheduleNo 8) through = .outsideClause := by decide +kernel
example : savedFromThisExpiry .section14 .established = .established := by decide +kernel
example : savedFromThisExpiry .section17sub1 .established = .established := by decide +kernel
example : savedFromThisExpiry .section17sub1 .unverified = .unverified := by decide +kernel
example : savedFromThisExpiry .other .established = .ruledOut := by decide +kernel
example : inspect (.sectionNo 14) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 15) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 16) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 17) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 18) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 19) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 20) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 21) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 22) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 23) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 24) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 25) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 26) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 27) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 28) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 29) through = .sunsetAverted := by decide +kernel
example : inspect (.sectionNo 30) through = .sunsetAverted := by decide +kernel
example : inspect (.scheduleNo 5) through = .sunsetAverted := by decide +kernel
example : inspect (.scheduleNo 6) through = .sunsetAverted := by decide +kernel
example : inspect (.scheduleNo 7) through = .sunsetAverted := by decide +kernel
