import UKLaw.Interpretation.TerritoryProfiles
open UKLaw.Interpretation.TerritoryProfiles

/-! A start not yet appointed is no past start, is not pending and lies ahead of the review date. -/
example : Reading.unappointed.pastDay = none := by decide +kernel
example : Reading.unappointed.pending = false := by decide +kernel
example : Reading.unappointed.ahead = true := by decide +kernel
example : (classify ⟨.unappointed, .unappointed, .outside, .outside⟩).unresolved = 0 := by decide +kernel
example : 1631 + 1373 + 3926 + 2231 = 9161 := by decide +kernel
def acts0 : Nat := 71 + 8 + 9 + 202 + 65 + 21 + 69 + 1 + 1 + 67 + 12 + 3 + 502 + 36 + 134 + 6 + 47 + 70 + 143 + 15 + 241 + 660 + 39 + 268 + 17 + 1 + 47 + 7 + 4 + 1491 + 167 + 87 + 6 + 258 + 2 + 6 + 132 + 44 + 4 + 22
def acts1 : Nat := 30 + 8 + 62 + 364 + 12 + 4 + 2506 + 134 + 176 + 880
example : acts0 + acts1 = 9161 := by decide +kernel
