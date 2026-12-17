import UKLaw.Legislation.ControlledForeignCompanies
import UKLaw.Legislation.HybridMismatches
import UKLaw.Legislation.PatentBox

open UKLaw Std.Time
open UKLaw.Legislation

section
open PatentBox

private def smallStart : PlainDate := ⟨2023, 4, 1, by decide⟩
private def prev : PlainDate := ⟨2023, 3, 31, by decide⟩

example : applicableRate prev .established (1/4) (19/100) = some (1/4) := by decide +kernel
example : applicableRate smallStart .unverified (1/4) (19/100) = none := by decide +kernel
example : deduction .established 19000 (applicableRate smallStart .established (1/4) (19/100)) =
    some 9000 := by decide +kernel
example : deduction .established 19000 (applicableRate prev .established (1/4) (19/100)) =
    some 11400 := by decide +kernel
example : deduction .established 19000 (some 0) = none := by decide +kernel
example : deduction .unverified 19000 (some (1/4)) = none := by decide +kernel
example : fraction 2013 = 3/5 ∧ fraction 2014 = 7/10 ∧ fraction 2015 = 4/5 ∧
    fraction 2016 = 9/10 ∧ fraction 2017 = 1 := by decide +kernel
example : effectiveNotice .established .established prev prev = .established ∧
    effectiveNotice .established .established smallStart prev = .ruledOut := by decide +kernel
example : application ⟨2013,3,31,by decide⟩ initial = .split ∧
    atBoundary reform juneEnd reform = .split ∧
    atBoundary finalSwitch ⟨2021,6,30,by decide⟩ finalSwitch = .split := by decide +kernel
example : newEntrant reform .ruledOut = .established ∧
    chapter2A finalSwitch .ruledOut = .established := by decide +kernel
example : reelect ⟨2015,6,30,by decide⟩ ⟨2015,7,1,by decide⟩ juneEnd
    ⟨2015,7,1,by decide⟩ juneEnd = true := by decide +kernel
example : reelect juneEnd reform ⟨2017,6,30,by decide⟩ reform ⟨2017,6,30,by decide⟩ = false ∧
    reelect juneEnd finalSwitch ⟨2022,6,30,by decide⟩ finalSwitch ⟨2022,6,30,by decide⟩ = true := by decide +kernel

-- Inclusive five-year period with no corresponding 29 February in year five.
example : eligibleAgain ⟨2020,2,28,by decide⟩ = ⟨2025,3,1,by decide⟩ ∧
    eligibleAgain ⟨2020,2,29,by decide⟩ = ⟨2025,3,1,by decide⟩ := by decide +kernel

private def groupRight : Development :=
  ⟨.ruledOut, .unverified, .unverified, .unverified, .established, .established, .established, .ruledOut⟩

example : qualifyingRight .established groupRight = .established ∧
    activelyManaged .ruledOut groupRight = .ruledOut := by decide +kernel
example : exclusive ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .established, .established⟩ =
    .established := by decide +kernel
example : conditionB .established .established .unverified .established = .unverified := by decide +kernel
end

section
open ControlledForeignCompanies

private def half : Scale := ⟨1/2, by decide +kernel, by decide +kernel⟩
example : firstPeriod .established .established .established .ruledOut = .boundary ∧
    firstPeriod .established .ruledOut .established .established = .afterOldPeriod := by decide +kernel
example : low half ⟨25000, none⟩ = .established ∧ low half ⟨25001, none⟩ = .unverified ∧
    low half ⟨250000, some 25000⟩ = .established ∧ low half ⟨250001, some 0⟩ = .ruledOut ∧
    low half ⟨250000, some 25001⟩ = .ruledOut := by decide +kernel
example : lowProfits .established .ruledOut .ruledOut .ruledOut .established = .ruledOut ∧
    lowProfits .ruledOut .established .ruledOut .ruledOut .established = .established := by decide +kernel

private def orders : List Cost :=
  [⟨1000, by decide +kernel, true, true, false⟩, ⟨250, by decide +kernel, true, false, true⟩,
   ⟨500, by decide +kernel, false, false, true⟩, ⟨200, by decide +kernel, true, false, false⟩]

example : lowMargin 100 orders .ruledOut = .established ∧
    lowMargin (100 + 1/100) orders .ruledOut = .ruledOut ∧
    lowMargin 100 orders .unverified = .unverified := by decide +kernel
example : taxExemption .established .ruledOut (some 75) (some 100) = .established ∧
    taxExemption .established .ruledOut (some (75 - 1/100)) (some 100) = .ruledOut ∧
    taxExemption .unverified .ruledOut (some 100) (some 100) = .unverified := by decide +kernel
example : chargeable .established .ruledOut (1/5) (1/20) = .established ∧
    chargeable .established .ruledOut (1/5) (49/1000) = .ruledOut := by decide +kernel
example : offshoreException .established .established .established .ruledOut .ruledOut
    250000 half = .established := by decide +kernel
example : stepFive .established .established .ruledOut 100000 12000 (1/4) (1/5) (1/10) =
    some 3800 := by decide +kernel
end

section
open HybridMismatches
example : period ⟨2016,12,31,by decide⟩ ⟨2017,1,2,by decide⟩ = .split 1 2 ∧
    payment ⟨2016,12,31,by decide⟩ = .before ∧ payment boundary = .after := by decide +kernel
example : laterShare 1 2 120 .ruledOut (some 90) = some 80 ∧
    laterShare 1 2 120 .established (some 90) = some 90 := by decide +kernel
private def loan : Instrument :=
  ⟨.established, .established, .ruledOut, .established, .ruledOut, .ruledOut, .ruledOut, .established⟩
example : remainingDeduction loan 900 600 = some 300 ∧
    remainingDeduction { loan with benefitSharedOrReflected := .unverified } 900 600 = none := by decide +kernel
example : payeePool .established .established 600 (.foreign 400 300) = some 200 ∧
    payeePool .established .established 600 (.foreign 400 100) = some 100 ∧
    payeePool .established .established 600 (.foreign 400 0) = some 0 ∧
    payeePool .established .established 600 .uncertain = none := by decide +kernel
end
