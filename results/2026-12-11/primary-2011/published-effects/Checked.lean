import UKLaw.Legislation.PropertyFactors2011

-- The reader checks the roster, paths, feed identity and both order schedules.
-- The sums below concern feed entries, which can have multiple legal targets.
example : ([739, 104, 36, 70, 56, 65, 28, 117, 167, 42, 80, 68, 0, 44, 37, 54, 660, 17, 33, 522, 230, 18, 71, 46, 0, 5, 8, 12, 53, 27, 0, 25, 87, 78, 6, 28, 1, 72, 138, 44, 30, 52, 42, 23, 27, 148, 218, 910, 0, 7, 4, 1, 120, 14, 398, 19, 0, 0, 167, 546, 44, 3, 6, 0, 2, 417, 28, 1284, 6, 28, 164, 0, 102, 94, 1423, 423, 8, 105, 60, 493] : List Nat).sum = 11304 := by decide +kernel
example : ([518, 511, 69, 794, 164, 132, 9, 1, 1, 1, 141, 1, 235, 1, 1, 1, 57, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 7391, 1, 1, 1, 1, 5, 1, 2, 1, 1, 19, 1, 4, 1, 1, 1, 1, 94, 367, 1, 1, 1, 1, 1, 112, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 71, 1, 1, 39, 21, 1, 21, 3, 1, 1, 1, 1, 1, 50, 1, 33, 2, 2, 1, 1, 15, 1, 6, 1, 1, 6, 1, 1, 1, 5, 5, 6, 1, 7, 1, 1, 1, 1, 1, 1, 1, 18, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 4, 16, 1, 2, 1, 1, 1, 21, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 10, 1, 1, 1, 9, 2, 1, 1, 1, 1, 11, 1, 4, 2, 1, 3, 30, 1, 1, 1, 1, 1, 1, 1, 3, 2, 1, 1, 1, 2, 1, 3, 1, 1, 1, 1, 1, 3, 1, 1, 1, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 1, 6, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 2, 1] : List Nat).sum = 11304 := by decide +kernel
example : 7391 + 3913 = 11304 := by decide +kernel
example : 168 + 4 = 172 := by decide +kernel

open UKLaw.Legislation.PropertyFactors2011
private def arrivedLater : Facts :=
  ⟨.unverified, .established, .unverified, .ruledOut, .ruledOut,
   .ruledOut, .established, .established, .established⟩
example : transition arrivedLater = .established ∧
    exceptionApplies arrivedLater = .established ∧
    transition { arrivedLater with operatingJuly1 := .established } = .ruledOut ∧
    transition { arrivedLater with applicationPendingUnderOrder := .unverified } = .unverified := by decide +kernel
