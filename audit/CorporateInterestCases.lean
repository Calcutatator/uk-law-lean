import UKLaw.Legislation.CorporateInterest2017

open UKLaw UKLaw.Legislation.CorporateInterest2017 Std.Time
namespace CorporateInterestExamples

set_option maxHeartbeats 3000000

-- HMRC CFM98250. The four examples use pounds and a year fraction of one.
-- Net expense is supplied as the difference from zero. The group EBITDA
-- denominator in scenario 3 is reconstructed from the given percentage.
private def base : Figures := ⟨310000000, 0, 1000000000, 320000000, 35000000,
  0, 0, 0, false, false⟩
private def opening := assess base (ordinaryCapacity base 1)
private def one : Figures :=
  { base with
    expenses := 273000000, taxEBITDASum := 900000000,
    adjusted := 265000000, downward414 := 24000000,
    previousExcess := opening.nextExcess, memberCanReactivate := true }
private def two : Figures := { one with expenses := 259000000 }
private def three : Figures :=
  { one with
    expenses := 300000000, taxEBITDASum := 700000000, groupElection := true,
    adjusted := 285000000, downward414 := 1000000, groupEBITDA := 710000000 }

theorem openingPeriod :
    evaluate .beginsOnOrAfter 1 (.ordinary base) =
      some (.ordinary, ⟨300000000, true, 10000000, 0, false, 10000000⟩) := by decide +kernel

theorem exampleOne :
    evaluate .beginsOnOrAfter 1 (.ordinary one) =
      some (.ordinary, ⟨270000000, true, 3000000, 0, false, 5000000⟩) := by decide +kernel

theorem exampleTwo :
    evaluate .beginsOnOrAfter 1 (.ordinary two) =
      some (.ordinary, ⟨270000000, false, 0, 11000000, true, 5000000⟩) ∧
    unusedAtOrigin two 10000000 = some 1000000 ∧ unusedAtOrigin two 11000001 = none := by decide +kernel

theorem exampleThree :
    evaluate .beginsOnOrAfter 1 (.ordinary three) =
      some (.ordinary, ⟨280000000, true, 20000000, 0, false, 14000000⟩) := by decide +kernel

-- The third table labels the multiplicand as net tax-interest expense.
theorem wrongMultiplicand :
    percentage three = 2/5 ∧ net three = 300000000 ∧
    percentage three * net three = 120000000 ∧ ratioAmount three = 280000000 ∧
    percentage three * net three ≠ ratioAmount three := by decide +kernel

private def small : Figures := ⟨2000000, 0, 0, 0, 0, 0, 0, 0, false, false⟩

example : evaluate .beginsOnOrAfter 1 (.ordinary small) =
    some (.ordinary, ⟨2000000, false, 0, 0, false, 0⟩) := by decide +kernel
example : evaluate .beginsOnOrAfter (1/2) (.ordinary small) =
    some (.ordinary, ⟨1000000, true, 1000000, 0, false, 0⟩) := by decide +kernel
example : evaluate .beginsOnOrAfter 1 (.infrastructure small small) =
    some (.disapplyChapter8, ⟨2000000, false, 0, 0, false, 0⟩) := by decide +kernel
example : (infrastructure {small with expenses := 0} small 1).1 = .chapter8 := by decide +kernel
example : evaluate .beginsOnOrAfter 0 (.ordinary small) = none ∧
    evaluate .beginsOnOrAfter 1 (.ordinary {small with previousExcess := -1}) = none := by decide +kernel
example : groupRatio 0 0 = 1 ∧ groupRatio 0 (-2) = 0 ∧ groupRatio 1 (-2) = 1 ∧
    groupRatio 3 2 = 1 ∧ groupRatio 1 2 = 1/2 := by decide +kernel
example : classifyPeriod ⟨2017, 3, 31, by decide⟩ firstPeriod .established .established =
    some (.straddles .established .established) ∧
    classifyPeriod firstPeriod firstPeriod .unverified .unverified = some .beginsOnOrAfter ∧
    classifyPeriod assent firstPeriod .unverified .unverified = none := by decide +kernel

end CorporateInterestExamples
