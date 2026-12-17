import UKLaw.Legislation.WelfareAppointments2009
open Std.Time UKLaw.Legislation.WelfareAppointments2009
open UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
example : select (.body 3 0 0) = .unresolved ∧ evaluate snapshot (select (.body 3 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 3 1 0) = .unresolved ∧ evaluate snapshot (select (.body 3 1 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 3 2 0) = .byDay ⟨2011, 10, 31, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 3 2 0)) = .fullyStartedBy ⟨2011, 10, 31, by decide +kernel⟩ := by decide +kernel
example : select (.body 3 3 0) = .exactDay ⟨2011, 10, 31, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 3 3 0)) = .wholeStarted ⟨2011, 10, 31, by decide +kernel⟩ := by decide +kernel
example : select (.body 3 4 0) = .unresolved ∧ evaluate snapshot (select (.body 3 4 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 3 5 0) = .byDay ⟨2011, 10, 31, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 3 5 0)) = .fullyStartedBy ⟨2011, 10, 31, by decide +kernel⟩ := by decide +kernel
example : select (.body 4 0 0) = .unresolved ∧ evaluate snapshot (select (.body 4 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 5 0 0) = .unresolved ∧ evaluate snapshot (select (.body 5 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 6 0 0) = .unresolved ∧ evaluate snapshot (select (.body 6 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 7 0 0) = .unresolved ∧ evaluate snapshot (select (.body 7 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 9 0 0) = .unresolved ∧ evaluate snapshot (select (.body 9 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 10 0 0) = .exactDay ⟨2010, 2, 10, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 10 0 0)) = .wholeStarted ⟨2010, 2, 10, by decide +kernel⟩ := by decide +kernel
example : select (.body 12 0 0) = .unresolved ∧ evaluate snapshot (select (.body 12 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 12 1 0) = .exactDay ⟨2010, 10, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 12 1 0)) = .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 12 2 0) = .exactDay ⟨2010, 11, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 12 2 0)) = .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 12 3 0) = .exactDay ⟨2010, 10, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 12 3 0)) = .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 12 4 0) = .exactDay ⟨2010, 11, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 12 4 0)) = .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 12 5 0) = .unresolved ∧ evaluate snapshot (select (.body 12 5 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 12 6 0) = .exactDay ⟨2010, 11, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 12 6 0)) = .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 13 0 0) = .unresolved ∧ evaluate snapshot (select (.body 13 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 13 1 0) = .exactDay ⟨2010, 10, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 13 1 0)) = .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 13 2 0) = .exactDay ⟨2010, 11, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 13 2 0)) = .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 13 3 0) = .exactDay ⟨2010, 11, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 13 3 0)) = .wholeStarted ⟨2010, 11, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 13 4 0) = .byDay ⟨2010, 11, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 13 4 0)) = .fullyStartedBy ⟨2010, 11, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 13 5 0) = .unresolved ∧ evaluate snapshot (select (.body 13 5 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 13 5 1) = .exactDay ⟨2011, 11, 29, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 13 5 1)) = .wholeStarted ⟨2011, 11, 29, by decide +kernel⟩ := by decide +kernel
example : select (.body 13 5 2) = .exactDay ⟨2011, 11, 29, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 13 5 2)) = .wholeStarted ⟨2011, 11, 29, by decide +kernel⟩ := by decide +kernel
example : select (.body 13 5 3) = .unresolved ∧ evaluate snapshot (select (.body 13 5 3)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 14 0 0) = .byDay ⟨2011, 4, 11, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 14 0 0)) = .fullyStartedBy ⟨2011, 4, 11, by decide +kernel⟩ := by decide +kernel
example : select (.body 16 0 0) = .unresolved ∧ evaluate snapshot (select (.body 16 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 17 0 0) = .unresolved ∧ evaluate snapshot (select (.body 17 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 18 0 0) = .unresolved ∧ evaluate snapshot (select (.body 18 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 19 0 0) = .unresolved ∧ evaluate snapshot (select (.body 19 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 20 0 0) = .unresolved ∧ evaluate snapshot (select (.body 20 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 21 0 0) = .unresolved ∧ evaluate snapshot (select (.body 21 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 22 0 0) = .unresolved ∧ evaluate snapshot (select (.body 22 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 24 0 0) = .byDay ⟨2010, 4, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 24 0 0)) = .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩ := by decide +kernel
example : select (.body 25 0 0) = .unresolved ∧ evaluate snapshot (select (.body 25 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 26 0 0) = .unresolved ∧ evaluate snapshot (select (.body 26 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 29 0 0) = .exactDay ⟨2012, 1, 19, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 29 0 0)) = .wholeStarted ⟨2012, 1, 19, by decide +kernel⟩ := by decide +kernel
example : select (.body 30 0 0) = .unresolved ∧ evaluate snapshot (select (.body 30 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 31 0 0) = .unresolved ∧ evaluate snapshot (select (.body 31 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 32 0 0) = .unresolved ∧ evaluate snapshot (select (.body 32 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 33 0 0) = .byDay ⟨2010, 4, 6, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 33 0 0)) = .fullyStartedBy ⟨2010, 4, 6, by decide +kernel⟩ := by decide +kernel
example : select (.body 35 0 0) = .exactDay ⟨2010, 2, 10, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 35 0 0)) = .wholeStarted ⟨2010, 2, 10, by decide +kernel⟩ := by decide +kernel
example : select (.body 36 0 0) = .unresolved ∧ evaluate snapshot (select (.body 36 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 51 0 0) = .unresolved ∧ evaluate snapshot (select (.body 51 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 52 0 0) = .unresolved ∧ evaluate snapshot (select (.body 52 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 53 0 0) = .unresolved ∧ evaluate snapshot (select (.body 53 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 54 0 0) = .byDay ⟨2012, 10, 8, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 54 0 0)) = .fullyStartedBy ⟨2012, 10, 8, by decide +kernel⟩ := by decide +kernel
example : select (.body 55 0 0) = .byDay ⟨2012, 10, 8, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 55 0 0)) = .fullyStartedBy ⟨2012, 10, 8, by decide +kernel⟩ := by decide +kernel
example : select (.body 55 1 0) = .byDay ⟨2012, 10, 8, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 55 1 0)) = .fullyStartedBy ⟨2012, 10, 8, by decide +kernel⟩ := by decide +kernel
example : select (.body 55 2 0) = .byDay ⟨2012, 10, 8, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 55 2 0)) = .fullyStartedBy ⟨2012, 10, 8, by decide +kernel⟩ := by decide +kernel
example : select (.body 55 3 0) = .exactDay ⟨2010, 1, 14, by decide +kernel⟩ ∧ evaluate snapshot (select (.body 55 3 0)) = .wholeStarted ⟨2010, 1, 14, by decide +kernel⟩ := by decide +kernel
example : select (.body 56 0 0) = .unresolved ∧ evaluate snapshot (select (.body 56 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.body 58 0 0) = .unresolved ∧ evaluate snapshot (select (.body 58 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 1 0 0) = .unresolved ∧ evaluate snapshot (select (.schedule 1 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 2 0 0) = .unresolved ∧ evaluate snapshot (select (.schedule 2 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 4 0 0) = .byDay ⟨2010, 4, 1, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 4 0 0)) = .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 5 0 0) = .unresolved ∧ evaluate snapshot (select (.schedule 5 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 0 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 0 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 1 0) = .exactDay ⟨2016, 9, 19, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 1 0)) = .wholeStarted ⟨2016, 9, 19, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 2 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 2 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 3 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 3 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 4 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 4 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 5 0) = .byDay ⟨2012, 5, 28, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 5 0)) = .fullyStartedBy ⟨2012, 5, 28, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 6 0) = .byDay ⟨2012, 5, 28, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 6 0)) = .fullyStartedBy ⟨2012, 5, 28, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 7 0) = .byDay ⟨2012, 5, 28, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 7 0)) = .fullyStartedBy ⟨2012, 5, 28, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 8 0) = .byDay ⟨2012, 5, 28, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 8 0)) = .fullyStartedBy ⟨2012, 5, 28, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 9 0) = .byDay ⟨2012, 5, 28, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 9 0)) = .fullyStartedBy ⟨2012, 5, 28, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 10 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 10 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 11 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 11 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 12 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 12 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 12 1) = .unresolved ∧ evaluate snapshot (select (.schedule 6 12 1)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 12 2) = .unresolved ∧ evaluate snapshot (select (.schedule 6 12 2)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 12 3) = .unresolved ∧ evaluate snapshot (select (.schedule 6 12 3)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 12 4) = .byDay ⟨2012, 5, 28, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 12 4)) = .fullyStartedBy ⟨2012, 5, 28, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 13 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 13 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 14 0) = .byDay ⟨2012, 5, 28, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 14 0)) = .fullyStartedBy ⟨2012, 5, 28, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 15 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 15 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 16 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 16 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 17 0) = .exactDay ⟨2016, 9, 19, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 17 0)) = .wholeStarted ⟨2016, 9, 19, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 18 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 18 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 19 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 19 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 20 0) = .byDay ⟨2012, 5, 28, by decide +kernel⟩ ∧ evaluate snapshot (select (.schedule 6 20 0)) = .fullyStartedBy ⟨2012, 5, 28, by decide +kernel⟩ := by decide +kernel
example : select (.schedule 6 21 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 21 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 22 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 22 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 23 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 23 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 24 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 24 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 25 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 25 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 6 26 0) = .unresolved ∧ evaluate snapshot (select (.schedule 6 26 0)) = .noWholeAuthorityLocated := by decide +kernel
example : select (.schedule 7 0 0) = .unresolved ∧ evaluate snapshot (select (.schedule 7 0 0)) = .noWholeAuthorityLocated := by decide +kernel
private def subjects : List (Subject × Nat) := [
  ((.body 3 0 0), 1),
  ((.body 3 1 0), 1),
  ((.body 3 2 0), 3),
  ((.body 3 3 0), 1),
  ((.body 3 4 0), 3),
  ((.body 3 5 0), 1),
  ((.body 4 0 0), 10),
  ((.body 5 0 0), 8),
  ((.body 6 0 0), 1),
  ((.body 7 0 0), 22),
  ((.body 9 0 0), 20),
  ((.body 10 0 0), 1),
  ((.body 12 0 0), 1),
  ((.body 12 1 0), 1),
  ((.body 12 2 0), 1),
  ((.body 12 3 0), 1),
  ((.body 12 4 0), 1),
  ((.body 12 5 0), 1),
  ((.body 12 6 0), 1),
  ((.body 13 0 0), 1),
  ((.body 13 1 0), 1),
  ((.body 13 2 0), 1),
  ((.body 13 3 0), 1),
  ((.body 13 4 0), 1),
  ((.body 13 5 0), 1),
  ((.body 13 5 1), 1),
  ((.body 13 5 2), 1),
  ((.body 13 5 3), 1),
  ((.body 14 0 0), 6),
  ((.body 16 0 0), 3),
  ((.body 17 0 0), 1),
  ((.body 18 0 0), 1),
  ((.body 19 0 0), 8),
  ((.body 20 0 0), 6),
  ((.body 21 0 0), 1),
  ((.body 22 0 0), 8),
  ((.body 24 0 0), 5),
  ((.body 25 0 0), 5),
  ((.body 26 0 0), 1),
  ((.body 29 0 0), 3),
  ((.body 30 0 0), 3),
  ((.body 31 0 0), 3),
  ((.body 32 0 0), 12),
  ((.body 33 0 0), 5),
  ((.body 35 0 0), 10),
  ((.body 36 0 0), 14),
  ((.body 51 0 0), 9),
  ((.body 52 0 0), 20),
  ((.body 53 0 0), 20),
  ((.body 54 0 0), 4),
  ((.body 55 0 0), 1),
  ((.body 55 1 0), 1),
  ((.body 55 2 0), 1),
  ((.body 55 3 0), 1),
  ((.body 56 0 0), 4),
  ((.body 58 0 0), 2),
  ((.schedule 1 0 0), 70),
  ((.schedule 2 0 0), 20),
  ((.schedule 4 0 0), 52),
  ((.schedule 5 0 0), 38),
  ((.schedule 6 0 0), 1),
  ((.schedule 6 1 0), 1),
  ((.schedule 6 2 0), 5),
  ((.schedule 6 3 0), 5),
  ((.schedule 6 4 0), 1),
  ((.schedule 6 5 0), 1),
  ((.schedule 6 6 0), 1),
  ((.schedule 6 7 0), 1),
  ((.schedule 6 8 0), 1),
  ((.schedule 6 9 0), 3),
  ((.schedule 6 10 0), 4),
  ((.schedule 6 11 0), 15),
  ((.schedule 6 12 0), 1),
  ((.schedule 6 12 1), 1),
  ((.schedule 6 12 2), 3),
  ((.schedule 6 12 3), 3),
  ((.schedule 6 12 4), 1),
  ((.schedule 6 13 0), 1),
  ((.schedule 6 14 0), 1),
  ((.schedule 6 15 0), 1),
  ((.schedule 6 16 0), 1),
  ((.schedule 6 17 0), 1),
  ((.schedule 6 18 0), 1),
  ((.schedule 6 19 0), 1),
  ((.schedule 6 20 0), 5),
  ((.schedule 6 21 0), 5),
  ((.schedule 6 22 0), 5),
  ((.schedule 6 23 0), 1),
  ((.schedule 6 24 0), 1),
  ((.schedule 6 25 0), 1),
  ((.schedule 6 26 0), 4),
  ((.schedule 7 0 0), 1)
]
private def weight (test : StartReading → Bool) : Nat :=
  (subjects.map (fun (s,n) => if test (evaluate snapshot (select s)) then n else 0)).sum
example : weight (fun r => r matches .fullyStartedBy _) = 94 := by decide +kernel
example : weight (fun r => r matches .wholeStarted _) = 28 := by decide +kernel
example : weight (fun r => r matches .noWholeAuthorityLocated) = 382 := by decide +kernel
example : ([94, 28, 382] : List Nat).sum = 504 := by decide +kernel
example : lossOfBenefit .established = some ⟨2010, 1, 12, by decide +kernel⟩ := by decide +kernel
example : lossOfBenefit .ruledOut = some ⟨2010, 4, 1, by decide +kernel⟩ := by decide +kernel
example : lossOfBenefit .unverified = none := by decide +kernel
example : mobility .regulations = some ⟨2010, 4, 11, by decide +kernel⟩ := by decide +kernel
example : mobility .assessmentOrEligibility = some ⟨2010, 10, 15, by decide +kernel⟩ := by decide +kernel
example : mobility .other = some ⟨2011, 4, 11, by decide +kernel⟩ := by decide +kernel
example : mobility .unresolved = none := by decide +kernel
example : repealDay .ruledOut none = some ⟨2010, 3, 22, by decide +kernel⟩ := by decide +kernel
example : repealDay .established (some ⟨2010, 3, 21, by decide +kernel⟩) = none := by decide +kernel
example : repealDay .established (some ⟨2010, 3, 24, by decide +kernel⟩) = some ⟨2010, 3, 24, by decide +kernel⟩ := by decide +kernel
