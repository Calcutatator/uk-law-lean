import UKLaw.Legislation.BakingWages1963

open UKLaw Std.Time UKLaw.Legislation.BakingWages1963

private def ordinary : PlainDate := ⟨1963, 8, 8, by decide +kernel⟩

example : specifiedDay ordinary .established .established none = .established ordinary ∧
    precedingCessationDay (specifiedDay ordinary .ruledOut .unverified none) =
      .established ⟨1963, 8, 7, by decide +kernel⟩ ∧
    precedingCessationDay (specifiedDay ordinary .established .ruledOut (some (ordinary.addDays 3))) =
      .established ⟨1963, 8, 10, by decide +kernel⟩ := by decide +kernel

example : (["nisro/1961/25", "nisro/1962/142", "nisro/1963/72", "nisro/1963/73"] : List String).contains "nisro/1963/73" = true ∧
    (["nisro/1961/10", "nisro/1962/145", "nisro/1963/74"] : List String).contains "nisro/1963/73" = false := by decide +kernel
