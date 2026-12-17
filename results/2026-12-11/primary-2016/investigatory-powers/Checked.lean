import UKLaw.Interpretation.ProvisionLifecycle

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

namespace InvestigatoryPowers2016Check

/-- Days are counted from Royal Assent on 29 November 2016. `touch` lists
    every day on which any part of an address was appointed. `leaves` gives
    the first day on which each smallest part was appointed for all
    purposes. A single shared day is an exact start, otherwise the last
    leaf supplies a bound. A leaf with no such day leaves the address open. -/
def assess (touch : List Nat) (leaves : List (Option Nat)) : Option (Bool × Nat) :=
  if leaves.any Option.isNone || leaves.isEmpty || touch.isEmpty then none else
  let hi := leaves.foldl (fun m x => max m (x.getD 0)) 0
  let lo := touch.foldl min hi
  some (lo == hi, hi)

example : assess [0] [some 0, none] = none := by decide
example : assess [10, 20] [some 20, some 20] = some (false, 20) := by decide
example : assess [20] [some 20] = some (true, 20) := by decide
private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

example : assess [0, 31, 603, 639, 798] [some 0, some 798] = some (false, 798) := by decide
example : assess [31] [some 31] = some (true, 31) := by decide
example : assess [31, 468, 575] [some 575] = some (false, 575) := by decide
example : assess [76] [some 76] = some (true, 76) := by decide
example : assess [76, 276] [some 276] = some (false, 276) := by decide
example : assess [76, 276, 575] [some 76, some 276, some 575] = some (false, 575) := by decide
example : assess [76, 468] [some 76] = some (true, 76) := by decide
example : assess [76, 468] [some 76, some 468] = some (false, 468) := by decide
example : assess [76, 548] [some 548] = some (false, 548) := by decide
example : assess [76, 575] [some 76] = some (true, 76) := by decide
example : assess [276, 548] [some 548] = some (false, 548) := by decide
example : assess [468] [some 468] = some (true, 468) := by decide
example : assess [548] [some 548] = some (true, 548) := by decide
example : assess [548, 575] [some 548] = some (true, 548) := by decide
example : assess [548, 575] [some 548, some 575] = some (false, 575) := by decide
example : assess [548, 575] [some 575] = some (false, 575) := by decide
example : assess [575] [some 575] = some (true, 575) := by decide
example : assess [575, 798] [some 575] = some (true, 575) := by decide
example : assess [603] [some 603] = some (true, 603) := by decide
example : assess [617] [some 617] = some (true, 617) := by decide
example : assess [639] [some 639] = some (true, 639) := by decide

-- 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 9, 1, by decide +kernel⟩] = .fullyStartedBy ⟨2017, 9, 1, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2017, 9, 1, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 3, 12, by decide +kernel⟩] = .fullyStartedBy ⟨2018, 3, 12, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2018, 3, 12, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 52 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 5, 31, by decide +kernel⟩] = .fullyStartedBy ⟨2018, 5, 31, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2018, 5, 31, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 396 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 6, 27, by decide +kernel⟩] = .fullyStartedBy ⟨2018, 6, 27, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2018, 6, 27, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [] [⟨2019, 2, 5, by decide +kernel⟩] = .fullyStartedBy ⟨2019, 2, 5, by decide +kernel⟩ ∧
    readOrdinary snapshot (.fullyStartedBy ⟨2019, 2, 5, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 60 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 12, 30, by decide +kernel⟩] [] = .wholeStarted ⟨2016, 12, 30, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2016, 12, 30, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 696 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 2, 13, by decide +kernel⟩] [] = .wholeStarted ⟨2017, 2, 13, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2017, 2, 13, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 544 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 3, 12, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 3, 12, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 3, 12, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 2532 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 5, 31, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 5, 31, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 5, 31, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 5724 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 6, 27, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 6, 27, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 6, 27, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 8 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 7, 25, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 7, 25, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 7, 25, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 60 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 8, 8, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 8, 8, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 8, 8, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel
-- 4 pairs
example : readStart snapshot .insidePublishedExtent [] [] = .noWholeAuthorityLocated ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 8, 30, by decide +kernel⟩] [] = .wholeStarted ⟨2018, 8, 30, by decide +kernel⟩ ∧
    readOrdinary snapshot (.wholeStarted ⟨2018, 8, 30, by decide +kernel⟩) none true = .laterEffectNeedsReview := by decide +kernel

example : 60 + 696 + 4 + 544 + 4 + 2532 + 52 + 5724 + 396 + 8 + 60 + 4 + 4 = 10088 := by decide
example : 9628 + 460 = 10088 := by decide
example : 10088 + 4892 = 14980 := by decide

end InvestigatoryPowers2016Check
