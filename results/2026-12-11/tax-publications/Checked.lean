import UKLaw.Legislation.PatentBox

open UKLaw.Legislation.PatentBox

private def displayed : Formula := ⟨.MR, .MR, .AR⟩
example : consistent displayed = false := by decide +kernel
example (d : Std.Time.PlainDate) : displayed ≠ required d := by
  intro eq
  have h := amended_is_consistent d
  rw [← eq] at h
  exact Bool.false_ne_true h

private def rate : Rat := 25/100
example : deduction .established 55220 (some rate) = some 33132 ∧
    (66000 : Rat) - 33132 = 32868 ∧
    32868 * rate = 8217 ∧
    66000 * rate - 8217 = 8283 := by decide +kernel
