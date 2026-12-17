import UKLaw.Interpretation.WelshAddresses2009
open Std.Time UKLaw.Interpretation.WelshAddresses2009
open UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def check (act : Nat) (assent : PlainDate)
    (entries : List (Subject × Rule × StartReading × Nat)) (count : Nat) : Bool :=
  entries.all (fun (s, r, result, n) => n > 0 && decide (select act s = r) &&
      decide (evaluate snapshot assent r = result)) &&
    decide ((entries.map (fun x => x.2.2.2)).sum = count)

example : check 1 ⟨2009, 5, 13, by decide +kernel⟩ [
  (.body 1 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 6),
  (.body 2 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 4),
  (.body 3 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 4),
  (.body 4 0 0, .byDay ⟨2010, 1, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 5 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 6 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 7 0 0, .byDay ⟨2010, 1, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 8 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 9 0 0, .byDay ⟨2010, 1, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 10 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 11 0 0, .byDay ⟨2010, 1, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 12 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.body 13 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.body 14 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.body 15 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 16 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 17 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 18 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.body 19 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 4),
  (.body 20 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 7),
  (.body 21 0 0, .exactDay ⟨2011, 2, 14, by decide +kernel⟩, .wholeStarted ⟨2011, 2, 14, by decide +kernel⟩, 6),
  (.body 22 0 0, .exactDay ⟨2011, 2, 14, by decide +kernel⟩, .wholeStarted ⟨2011, 2, 14, by decide +kernel⟩, 1),
  (.body 23 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 24 0 0, .exactDay ⟨2011, 2, 14, by decide +kernel⟩, .wholeStarted ⟨2011, 2, 14, by decide +kernel⟩, 1),
  (.body 25 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 26 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 27 0 0, .exactDay ⟨2011, 2, 14, by decide +kernel⟩, .wholeStarted ⟨2011, 2, 14, by decide +kernel⟩, 1),
  (.body 28 0 0, .byDay ⟨2011, 2, 14, by decide +kernel⟩, .fullyStartedBy ⟨2011, 2, 14, by decide +kernel⟩, 1),
  (.body 29 0 0, .exactDay ⟨2011, 2, 14, by decide +kernel⟩, .wholeStarted ⟨2011, 2, 14, by decide +kernel⟩, 1),
  (.body 30 0 0, .byDay ⟨2011, 2, 14, by decide +kernel⟩, .fullyStartedBy ⟨2011, 2, 14, by decide +kernel⟩, 1),
  (.body 31 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 32 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 33 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 34 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 35 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1)
] 60 = true := by decide +kernel

example : check 1 ⟨2009, 5, 13, by decide +kernel⟩ [
  (.body 36 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 37 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 38 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 39 0 0, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 40 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 29),
  (.body 41 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 3),
  (.body 42 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 4),
  (.body 43 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 17),
  (.body 44 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.body 45 0 0, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 3),
  (.body 46 0 0, .twoMonths, .wholeStarted ⟨2009, 7, 13, by decide +kernel⟩, 27),
  (.body 47 0 0, .byDay ⟨2011, 1, 19, by decide +kernel⟩, .fullyStartedBy ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.body 48 0 0, .twoMonths, .wholeStarted ⟨2009, 7, 13, by decide +kernel⟩, 7),
  (.body 49 0 0, .twoMonths, .wholeStarted ⟨2009, 7, 13, by decide +kernel⟩, 3),
  (.body 50 0 0, .twoMonths, .wholeStarted ⟨2009, 7, 13, by decide +kernel⟩, 1),
  (.schedule 0 0, .byDay ⟨2011, 1, 19, by decide +kernel⟩, .fullyStartedBy ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.schedule 0 1, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.schedule 0 2, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.schedule 0 3, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.schedule 0 4, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 5),
  (.schedule 0 5, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 4),
  (.schedule 0 6, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 3),
  (.schedule 0 7, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 8),
  (.schedule 0 8, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 3),
  (.schedule 0 9, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 1),
  (.schedule 0 10, .exactDay ⟨2011, 1, 19, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 19, by decide +kernel⟩, 7),
  (.schedule 0 11, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 12, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 13, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 14, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 15, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 16, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 17, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 18, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 19, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 4)
] 147 = true := by decide +kernel

example : check 1 ⟨2009, 5, 13, by decide +kernel⟩ [
  (.schedule 0 20, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 3),
  (.schedule 0 21, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 1),
  (.schedule 0 22, .exactDay ⟨2009, 12, 7, by decide +kernel⟩, .wholeStarted ⟨2009, 12, 7, by decide +kernel⟩, 4)
] 8 = true := by decide +kernel

example : check 2 ⟨2009, 6, 10, by decide +kernel⟩ [
  (.body 1 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 4),
  (.body 2 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 2 1 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 2 2 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 8),
  (.body 2 3 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 1),
  (.body 3 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 12),
  (.body 4 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 33),
  (.body 5 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 7),
  (.body 6 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 4),
  (.body 7 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 9),
  (.body 8 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 8 1 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 3),
  (.body 8 2 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 4),
  (.body 8 3 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 4),
  (.body 8 4 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 1),
  (.body 8 5 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 8),
  (.body 8 6 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 1),
  (.body 8 7 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 9 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 9),
  (.body 10 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.body 11 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 11),
  (.body 12 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.body 13 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 12),
  (.body 14 0 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 8),
  (.body 15 0 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 1),
  (.body 15 1 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 15 2 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 11),
  (.body 15 3 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 3),
  (.body 15 4 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 1),
  (.body 15 5 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 3),
  (.body 15 6 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 15 7 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.body 15 8 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 1),
  (.body 15 9 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 3),
  (.body 16 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 21)
] 198 = true := by decide +kernel

example : check 2 ⟨2009, 6, 10, by decide +kernel⟩ [
  (.body 17 0 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 3),
  (.body 18 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.body 19 0 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 1),
  (.body 19 1 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 1),
  (.body 19 1 1, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 1),
  (.body 19 1 2, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 3),
  (.body 19 1 3, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 19 1 4, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 19 1 5, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 19 1 6, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 19 1 7, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.body 19 1 8, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 19 2 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 19 3 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.body 19 4 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.body 20 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 18),
  (.body 21 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 18),
  (.body 22 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 15),
  (.body 23 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 12),
  (.body 24 0 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 1),
  (.body 24 1 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 24 2 0, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 1),
  (.body 24 2 1, .byDay ⟨2011, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩, 1),
  (.body 24 2 2, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 24 3 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 8),
  (.body 25 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 20),
  (.body 26 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 22),
  (.body 27 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 14),
  (.body 28 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 11),
  (.body 29 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 32),
  (.body 30 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 4),
  (.body 31 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 14),
  (.body 32 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 12),
  (.body 33 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 9),
  (.body 34 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1)
] 242 = true := by decide +kernel

example : check 2 ⟨2009, 6, 10, by decide +kernel⟩ [
  (.body 35 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 3),
  (.body 36 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 5),
  (.body 37 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 15),
  (.body 38 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 20),
  (.body 39 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 11),
  (.body 40 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 7),
  (.body 41 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 19),
  (.body 42 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 10),
  (.body 43 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 5),
  (.body 44 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 15),
  (.body 45 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 6),
  (.body 46 0 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 47 0 0, .exactDay ⟨2009, 7, 17, by decide +kernel⟩, .wholeStarted ⟨2009, 7, 17, by decide +kernel⟩, 5),
  (.body 48 0 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 8),
  (.body 49 0 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 3),
  (.body 50 0 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 17),
  (.body 51 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 51 1 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 51 2 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 51 3 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 51 4 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 1),
  (.body 51 5 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 5),
  (.body 51 6 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 1),
  (.body 51 7 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 1),
  (.body 52 0 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.body 53 0 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 4),
  (.body 54 0 0, .approval, .wholeStarted ⟨2009, 6, 10, by decide +kernel⟩, 1),
  (.schedule 1 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 1, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 2, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 3, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 4, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 5, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 6, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 7, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1)
] 176 = true := by decide +kernel

example : check 2 ⟨2009, 6, 10, by decide +kernel⟩ [
  (.schedule 1 8, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 9, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 10, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 11, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 12, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 13, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 14, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 15, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 16, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 17, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 18, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 19, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 20, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 21, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 22, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.schedule 1 23, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 24, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 25, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 5),
  (.schedule 1 26, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 4),
  (.schedule 1 27, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 28, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 29, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 30, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 3),
  (.schedule 1 31, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 32, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 33, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 34, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 35, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 36, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 6),
  (.schedule 2 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 2 1, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 2 2, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 3),
  (.schedule 2 3, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 3),
  (.schedule 2 4, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 2 5, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1)
] 55 = true := by decide +kernel

example : check 2 ⟨2009, 6, 10, by decide +kernel⟩ [
  (.schedule 2 6, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 0, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 1, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 2, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 3, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 4, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 5, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 6, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 7, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 8, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 3 9, .exactDay ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 4 0, .byDay ⟨2010, 4, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩, 1)
] 12 = true := by decide +kernel

example : check 3 ⟨2009, 10, 15, by decide +kernel⟩ [
  (.body 1 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 7),
  (.body 2 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 1),
  (.body 3 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 4),
  (.body 4 0 0, .exactDay ⟨2013, 8, 8, by decide +kernel⟩, .wholeStarted ⟨2013, 8, 8, by decide +kernel⟩, 31),
  (.body 5 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 3),
  (.body 6 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 4),
  (.body 7 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 1),
  (.body 8 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 7),
  (.body 9 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 1),
  (.body 10 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 9),
  (.body 11 0 0, .exactDay ⟨2013, 9, 2, by decide +kernel⟩, .wholeStarted ⟨2013, 9, 2, by decide +kernel⟩, 1),
  (.body 12 0 0, .approval, .wholeStarted ⟨2009, 10, 15, by decide +kernel⟩, 5)
] 74 = true := by decide +kernel

example : check 4 ⟨2009, 12, 9, by decide +kernel⟩ [
  (.body 1 0 0, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 22),
  (.body 2 0 0, .noticeMissing, .noWholeAuthorityLocated, 1),
  (.body 3 0 0, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 1),
  (.body 4 0 0, .noticeMissing, .noWholeAuthorityLocated, 10),
  (.body 5 0 0, .noticeMissing, .noWholeAuthorityLocated, 1),
  (.body 6 0 0, .noticeMissing, .noWholeAuthorityLocated, 18),
  (.body 7 0 0, .noticeMissing, .noWholeAuthorityLocated, 4),
  (.body 8 0 0, .noticeMissing, .noWholeAuthorityLocated, 13),
  (.body 9 0 0, .noticeMissing, .noWholeAuthorityLocated, 3),
  (.body 10 0 0, .noticeMissing, .noWholeAuthorityLocated, 10),
  (.body 11 0 0, .noticeMissing, .noWholeAuthorityLocated, 9),
  (.body 12 0 0, .noticeMissing, .noWholeAuthorityLocated, 10),
  (.body 13 0 0, .noticeMissing, .noWholeAuthorityLocated, 3),
  (.body 14 0 0, .noticeMissing, .noWholeAuthorityLocated, 4),
  (.body 15 0 0, .noticeMissing, .noWholeAuthorityLocated, 17),
  (.body 16 0 0, .noticeMissing, .noWholeAuthorityLocated, 6),
  (.body 17 0 0, .noticeMissing, .noWholeAuthorityLocated, 5),
  (.body 18 0 0, .noticeMissing, .noWholeAuthorityLocated, 4),
  (.body 19 0 0, .noticeMissing, .noWholeAuthorityLocated, 10),
  (.body 20 0 0, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 5),
  (.body 21 0 0, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 8),
  (.schedule 0 0, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 1),
  (.schedule 0 1, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 3),
  (.schedule 0 2, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 1),
  (.schedule 0 3, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 1),
  (.schedule 0 4, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 5),
  (.schedule 0 5, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 12),
  (.schedule 0 6, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 11),
  (.schedule 0 7, .next, .wholeStarted ⟨2009, 12, 10, by decide +kernel⟩, 1)
] 199 = true := by decide +kernel

example : check 5 ⟨2009, 12, 9, by decide +kernel⟩ [
  (.body 1 0 0, .exactDay ⟨2012, 3, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 3, 6, by decide +kernel⟩, 3),
  (.body 2 0 0, .exactDay ⟨2012, 3, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 3, 6, by decide +kernel⟩, 3),
  (.body 3 0 0, .exactDay ⟨2012, 2, 10, by decide +kernel⟩, .wholeStarted ⟨2012, 2, 10, by decide +kernel⟩, 3),
  (.body 4 0 0, .exactDay ⟨2012, 3, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 3, 6, by decide +kernel⟩, 8),
  (.body 5 0 0, .exactDay ⟨2012, 3, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 3, 6, by decide +kernel⟩, 8),
  (.body 6 0 0, .exactDay ⟨2012, 3, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 3, 6, by decide +kernel⟩, 3),
  (.body 7 0 0, .exactDay ⟨2012, 2, 10, by decide +kernel⟩, .wholeStarted ⟨2012, 2, 10, by decide +kernel⟩, 4),
  (.body 8 0 0, .exactDay ⟨2012, 2, 10, by decide +kernel⟩, .wholeStarted ⟨2012, 2, 10, by decide +kernel⟩, 6),
  (.body 9 0 0, .replaced, .noWholeAuthorityLocated, 3),
  (.body 10 0 0, .replaced, .noWholeAuthorityLocated, 1),
  (.body 11 0 0, .replaced, .noWholeAuthorityLocated, 1),
  (.body 12 0 0, .replaced, .noWholeAuthorityLocated, 1),
  (.body 13 0 0, .replaced, .noWholeAuthorityLocated, 1),
  (.body 14 0 0, .replaced, .noWholeAuthorityLocated, 10),
  (.body 15 0 0, .replaced, .noWholeAuthorityLocated, 7),
  (.body 16 0 0, .replaced, .noWholeAuthorityLocated, 1),
  (.body 17 0 0, .exactDay ⟨2012, 2, 10, by decide +kernel⟩, .wholeStarted ⟨2012, 2, 10, by decide +kernel⟩, 13),
  (.body 18 0 0, .exactDay ⟨2012, 2, 10, by decide +kernel⟩, .wholeStarted ⟨2012, 2, 10, by decide +kernel⟩, 20),
  (.body 19 0 0, .exactDay ⟨2012, 2, 10, by decide +kernel⟩, .wholeStarted ⟨2012, 2, 10, by decide +kernel⟩, 8),
  (.body 20 0 0, .exactDay ⟨2011, 6, 11, by decide +kernel⟩, .wholeStarted ⟨2011, 6, 11, by decide +kernel⟩, 8),
  (.body 21 0 0, .exactDay ⟨2011, 9, 1, by decide +kernel⟩, .wholeStarted ⟨2011, 9, 1, by decide +kernel⟩, 14),
  (.body 22 0 0, .exactDay ⟨2011, 9, 1, by decide +kernel⟩, .wholeStarted ⟨2011, 9, 1, by decide +kernel⟩, 4),
  (.body 23 0 0, .unresolvedDescription, .noWholeAuthorityLocated, 1),
  (.body 24 0 0, .twoMonths, .wholeStarted ⟨2010, 2, 9, by decide +kernel⟩, 8),
  (.body 25 0 0, .twoMonths, .wholeStarted ⟨2010, 2, 9, by decide +kernel⟩, 14),
  (.body 26 0 0, .twoMonths, .wholeStarted ⟨2010, 2, 9, by decide +kernel⟩, 4),
  (.body 27 0 0, .twoMonths, .wholeStarted ⟨2010, 2, 9, by decide +kernel⟩, 1),
  (.schedule 0 0, .unresolvedDescription, .noWholeAuthorityLocated, 1),
  (.schedule 0 1, .unresolvedDescription, .noWholeAuthorityLocated, 1),
  (.schedule 0 2, .unresolvedDescription, .noWholeAuthorityLocated, 3),
  (.schedule 0 3, .unresolvedDescription, .noWholeAuthorityLocated, 1),
  (.schedule 0 4, .unresolvedDescription, .noWholeAuthorityLocated, 1),
  (.schedule 0 5, .unresolvedDescription, .noWholeAuthorityLocated, 4),
  (.schedule 0 6, .omitted, .noWholeAuthorityLocated, 1),
  (.schedule 0 7, .omitted, .noWholeAuthorityLocated, 1)
] 171 = true := by decide +kernel

example : check 5 ⟨2009, 12, 9, by decide +kernel⟩ [
  (.schedule 0 8, .omitted, .noWholeAuthorityLocated, 1),
  (.schedule 0 9, .omitted, .noWholeAuthorityLocated, 8),
  (.schedule 0 10, .approval, .wholeStarted ⟨2009, 12, 9, by decide +kernel⟩, 1),
  (.schedule 0 11, .approval, .wholeStarted ⟨2009, 12, 9, by decide +kernel⟩, 1),
  (.schedule 0 12, .approval, .wholeStarted ⟨2009, 12, 9, by decide +kernel⟩, 1)
] 12 = true := by decide +kernel

example : ([6, 4, 4, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 7, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 29, 3, 4, 17, 1, 3, 27, 7, 3, 1, 1, 1, 1, 5, 4, 3, 8, 3, 1, 7, 1, 1, 1, 1, 1, 1, 1, 1, 4, 3, 1, 4, 4, 8, 1, 33, 7, 4, 9, 3, 4, 4, 1, 8, 1, 1, 3, 21, 20, 14, 12, 3, 5, 15, 20, 11, 7, 19, 10, 5, 15, 6, 1, 5, 8, 3, 17, 1, 1, 1, 5, 1, 1, 4, 1, 1, 1, 3, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 7, 1, 4, 31, 3, 4, 1, 7, 1, 9, 1, 5, 22, 1, 5, 8, 1, 3, 1, 1, 5, 12, 11, 1, 3, 3, 3, 8, 8, 3, 4, 6, 13, 20, 8, 8, 14, 4, 8, 14, 4, 1, 1, 1, 1] : List Nat).sum = 831 := by decide +kernel
example : ([1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 12, 1, 1, 9, 3, 11, 3, 12, 8, 1, 1, 11, 3, 1, 3, 1, 3, 3, 3, 1, 1, 1, 3, 1, 1, 1, 1, 3, 1, 1, 3, 3, 18, 18, 15, 12, 1, 1, 1, 1, 1, 8, 22, 14, 11, 32, 4, 9, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3, 1, 1, 5, 4, 1, 1, 1, 3, 1, 1, 1, 1, 1, 6, 1] : List Nat).sum = 347 := by decide +kernel
example : ([1, 10, 1, 18, 4, 13, 3, 10, 9, 10, 3, 4, 17, 6, 5, 4, 10, 3, 1, 1, 1, 1, 10, 7, 1, 1, 1, 1, 3, 1, 1, 4, 1, 1, 1, 8] : List Nat).sum = 176 := by decide +kernel
example : ([347, 831, 176] : List Nat).sum = 1354 := by decide +kernel
example : educationAppointment 9 = .exactDay ⟨2012, 3, 6, by decide +kernel⟩ := by decide +kernel
example : educationAppointment 10 = .exactDay ⟨2012, 3, 6, by decide +kernel⟩ := by decide +kernel
example : educationAppointment 11 = .exactDay ⟨2012, 2, 10, by decide +kernel⟩ := by decide +kernel
example : educationAppointment 12 = .exactDay ⟨2012, 2, 10, by decide +kernel⟩ := by decide +kernel
example : educationAppointment 13 = .exactDay ⟨2012, 3, 6, by decide +kernel⟩ := by decide +kernel
example : educationAppointment 14 = .exactDay ⟨2012, 3, 6, by decide +kernel⟩ := by decide +kernel
example : educationAppointment 15 = .exactDay ⟨2012, 3, 6, by decide +kernel⟩ := by decide +kernel
example : educationAppointment 16 = .exactDay ⟨2012, 3, 6, by decide +kernel⟩ := by decide +kernel
example : pilotOn ⟨2012, 3, 5, by decide +kernel⟩ = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .wrexham (pilotOn ⟨2012, 3, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .wrexham (pilotOn ⟨2012, 3, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .carmarthenshire (pilotOn ⟨2012, 3, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .carmarthenshire (pilotOn ⟨2012, 3, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .otherWelsh (pilotOn ⟨2012, 3, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .otherWelsh (pilotOn ⟨2012, 3, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .unknown (pilotOn ⟨2012, 3, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .unknown (pilotOn ⟨2012, 3, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : pilotOn ⟨2012, 3, 6, by decide +kernel⟩ = .established := by decide +kernel
example : savedTreatment 4 2 .wrexham (pilotOn ⟨2012, 3, 6, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .wrexham (pilotOn ⟨2012, 3, 6, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .carmarthenshire (pilotOn ⟨2012, 3, 6, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .carmarthenshire (pilotOn ⟨2012, 3, 6, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .otherWelsh (pilotOn ⟨2012, 3, 6, by decide +kernel⟩) = .established := by decide +kernel
example : savedTreatment 5 2 .otherWelsh (pilotOn ⟨2012, 3, 6, by decide +kernel⟩) = .established := by decide +kernel
example : savedTreatment 4 2 .unknown (pilotOn ⟨2012, 3, 6, by decide +kernel⟩) = .unverified := by decide +kernel
example : savedTreatment 5 2 .unknown (pilotOn ⟨2012, 3, 6, by decide +kernel⟩) = .unverified := by decide +kernel
example : pilotOn ⟨2015, 1, 4, by decide +kernel⟩ = .established := by decide +kernel
example : savedTreatment 4 2 .wrexham (pilotOn ⟨2015, 1, 4, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .wrexham (pilotOn ⟨2015, 1, 4, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .carmarthenshire (pilotOn ⟨2015, 1, 4, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .carmarthenshire (pilotOn ⟨2015, 1, 4, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .otherWelsh (pilotOn ⟨2015, 1, 4, by decide +kernel⟩) = .established := by decide +kernel
example : savedTreatment 5 2 .otherWelsh (pilotOn ⟨2015, 1, 4, by decide +kernel⟩) = .established := by decide +kernel
example : savedTreatment 4 2 .unknown (pilotOn ⟨2015, 1, 4, by decide +kernel⟩) = .unverified := by decide +kernel
example : savedTreatment 5 2 .unknown (pilotOn ⟨2015, 1, 4, by decide +kernel⟩) = .unverified := by decide +kernel
example : pilotOn ⟨2015, 1, 5, by decide +kernel⟩ = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .wrexham (pilotOn ⟨2015, 1, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .wrexham (pilotOn ⟨2015, 1, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .carmarthenshire (pilotOn ⟨2015, 1, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .carmarthenshire (pilotOn ⟨2015, 1, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .otherWelsh (pilotOn ⟨2015, 1, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .otherWelsh (pilotOn ⟨2015, 1, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .unknown (pilotOn ⟨2015, 1, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .unknown (pilotOn ⟨2015, 1, 5, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : pilotOn ⟨2015, 6, 30, by decide +kernel⟩ = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .wrexham (pilotOn ⟨2015, 6, 30, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .wrexham (pilotOn ⟨2015, 6, 30, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .carmarthenshire (pilotOn ⟨2015, 6, 30, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .carmarthenshire (pilotOn ⟨2015, 6, 30, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .otherWelsh (pilotOn ⟨2015, 6, 30, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .otherWelsh (pilotOn ⟨2015, 6, 30, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .unknown (pilotOn ⟨2015, 6, 30, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 5 2 .unknown (pilotOn ⟨2015, 6, 30, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : savedTreatment 4 1 .otherWelsh .established = .ruledOut := by decide +kernel
example : savedTreatment 4 2 .otherWelsh .unverified = .unverified := by decide +kernel
