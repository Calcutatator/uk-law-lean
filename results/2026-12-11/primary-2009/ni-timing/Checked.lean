import UKLaw.Legislation.NorthernIrelandTiming2009

open Std.Time UKLaw.Legislation.NorthernIrelandTiming2009
open UKLaw.Interpretation.ProvisionLifecycle

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

private def check (chapter : Nat) (passed : PlainDate)
    (entries : List (Subject × StartReading × Nat)) (count : Nat) : Bool :=
  entries.all (fun (s, r, n) => n > 0 &&
      decide (UKLaw.Legislation.NorthernIrelandTiming2009.read snapshot passed (route chapter s) = r)) &&
    decide ((entries.map (fun x => x.2.2)).sum = count)

example : check 1 ⟨2009, 1, 21, by decide +kernel⟩ [
  (.body 1 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 23),
  (.body 2 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 20),
  (.body 3 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 5),
  (.body 4 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 6),
  (.body 5 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 22),
  (.body 6 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 14),
  (.body 7 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 8 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 20),
  (.body 9 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 21),
  (.body 10 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 16),
  (.body 11 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 12 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 13 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 23),
  (.body 14 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 15 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 18),
  (.body 16 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 17 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 29),
  (.body 18 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 12),
  (.body 19 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 14),
  (.body 20 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 15),
  (.body 21 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 1),
  (.body 22 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 15),
  (.body 23 "", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 18),
  (.body 24 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 1),
  (.body 24 "1", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 24 "2", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 1),
  (.body 24 "3", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 24 "4", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 1),
  (.body 24 "5", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 3),
  (.body 24 "6", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 1),
  (.body 24 "7", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 1),
  (.body 25 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 26 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 1),
  (.body 26 "1", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 1),
  (.body 26 "2", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 3),
  (.body 26 "3", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 1),
  (.body 26 "4", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 3),
  (.body 26 "5", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 1),
  (.body 26 "6", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 1),
  (.body 27 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 11),
  (.body 28 "", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 3),
  (.body 29 "", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 7),
  (.body 30 "", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 9),
  (.body 31 "", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 3),
  (.body 32 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 1),
  (.body 33 "", .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 1),
  (.body 34 "", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 17),
  (.body 35 "", .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 1),
  (.schedule 1 0, .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 128),
  (.schedule 2 0, .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 129),
  (.schedule 3 0, .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 76),
  (.schedule 4 0, .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 68),
  (.schedule 5 0, .wholeStarted ⟨2009, 1, 21, by decide +kernel⟩, 63),
  (.schedule 6 0, .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 198),
  (.schedule 7 0, .fullyStartedBy ⟨2009, 4, 1, by decide +kernel⟩, 1)
] 1051 = true := by decide +kernel

example : check 2 ⟨2009, 2, 4, by decide +kernel⟩ [
  (.body 1 "", .wholeStarted ⟨2009, 2, 5, by decide +kernel⟩, 13),
  (.body 2 "", .wholeStarted ⟨2009, 2, 5, by decide +kernel⟩, 13),
  (.body 3 "", .wholeStarted ⟨2009, 2, 5, by decide +kernel⟩, 15),
  (.body 4 "", .wholeStarted ⟨2009, 2, 5, by decide +kernel⟩, 8),
  (.body 5 "", .wholeStarted ⟨2009, 2, 5, by decide +kernel⟩, 1),
  (.body 6 "", .wholeStarted ⟨2009, 2, 5, by decide +kernel⟩, 3)
] 53 = true := by decide +kernel

example : check 3 ⟨2009, 2, 16, by decide +kernel⟩ [
  (.body 1 "", .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 7),
  (.body 2 "", .wholeStarted ⟨2015, 5, 1, by decide +kernel⟩, 5),
  (.body 3 "", .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 8),
  (.body 4 "", .wholeStarted ⟨2015, 5, 1, by decide +kernel⟩, 9),
  (.body 5 "", .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 8),
  (.body 6 "", .fullyStartedBy ⟨2015, 5, 1, by decide +kernel⟩, 1),
  (.body 7 "", .wholeStarted ⟨2009, 2, 16, by decide +kernel⟩, 3),
  (.body 8 "", .wholeStarted ⟨2009, 2, 16, by decide +kernel⟩, 1),
  (.schedule 1 0, .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 133),
  (.schedule 2 0, .wholeStarted ⟨2015, 5, 1, by decide +kernel⟩, 9),
  (.schedule 3 0, .fullyStartedBy ⟨2015, 5, 1, by decide +kernel⟩, 1)
] 185 = true := by decide +kernel

example : check 4 ⟨2009, 3, 2, by decide +kernel⟩ [
  (.body 1 "", .wholeStarted ⟨2009, 8, 31, by decide +kernel⟩, 6),
  (.body 2 "", .wholeStarted ⟨2009, 8, 31, by decide +kernel⟩, 1),
  (.body 3 "", .wholeStarted ⟨2009, 8, 31, by decide +kernel⟩, 1),
  (.body 4 "", .fullyStartedBy ⟨2012, 10, 31, by decide +kernel⟩, 1),
  (.body 4 "a", .wholeStarted ⟨2012, 10, 31, by decide +kernel⟩, 1),
  (.body 4 "b", .wholeStarted ⟨2012, 5, 15, by decide +kernel⟩, 3),
  (.body 4 "c", .wholeStarted ⟨2009, 8, 31, by decide +kernel⟩, 1),
  (.body 5 "", .wholeStarted ⟨2012, 5, 15, by decide +kernel⟩, 3),
  (.body 6 "", .wholeStarted ⟨2012, 5, 15, by decide +kernel⟩, 20),
  (.body 7 "", .wholeStarted ⟨2012, 5, 15, by decide +kernel⟩, 7),
  (.body 8 "", .wholeStarted ⟨2012, 5, 15, by decide +kernel⟩, 3),
  (.body 9 "", .noWholeAuthorityLocated, 1),
  (.body 10 "", .wholeStarted ⟨2009, 8, 31, by decide +kernel⟩, 1),
  (.body 11 "", .wholeStarted ⟨2012, 10, 31, by decide +kernel⟩, 5),
  (.body 12 "", .wholeStarted ⟨2009, 3, 2, by decide +kernel⟩, 1),
  (.body 13 "", .wholeStarted ⟨2012, 5, 15, by decide +kernel⟩, 1),
  (.body 14 "", .wholeStarted ⟨2012, 10, 31, by decide +kernel⟩, 1),
  (.body 15 "", .wholeStarted ⟨2009, 3, 2, by decide +kernel⟩, 6),
  (.body 16 "", .wholeStarted ⟨2009, 3, 2, by decide +kernel⟩, 1),
  (.schedule 0 0, .noWholeAuthorityLocated, 1)
] 65 = true := by decide +kernel

example : check 5 ⟨2009, 3, 6, by decide +kernel⟩ [
  (.body 1 "", .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 4),
  (.body 2 "", .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 12),
  (.body 3 "", .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 4),
  (.body 4 "", .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 3),
  (.body 5 "", .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 3),
  (.body 6 "", .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 11),
  (.body 7 "", .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 1),
  (.schedule 1 0, .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 1),
  (.schedule 2 0, .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 1),
  (.schedule 3 0, .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 1),
  (.schedule 4 0, .wholeStarted ⟨2009, 3, 6, by decide +kernel⟩, 1)
] 42 = true := by decide +kernel

example : check 6 ⟨2009, 7, 2, by decide +kernel⟩ [
  (.body 1 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 16),
  (.body 2 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 7),
  (.body 3 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 3),
  (.body 4 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 6),
  (.body 5 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 8),
  (.body 6 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 12),
  (.body 7 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 4),
  (.body 8 "", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 21),
  (.body 9 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1),
  (.body 9 "1", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 4),
  (.body 9 "2", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1),
  (.body 9 "3", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 3),
  (.body 10 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 14),
  (.body 11 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1),
  (.body 11 "1", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1),
  (.body 11 "2", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 4),
  (.body 11 "3", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1),
  (.body 11 "4", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1),
  (.body 11 "5", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 1),
  (.body 11 "6", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1),
  (.body 12 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 7),
  (.body 13 "", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 4),
  (.body 14 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 6),
  (.body 15 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 4),
  (.body 16 "", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 5),
  (.body 17 "", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 1),
  (.body 18 "", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 5),
  (.body 19 "", .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 3),
  (.body 20 "", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 12),
  (.body 21 "", .wholeStarted ⟨2009, 8, 3, by decide +kernel⟩, 1),
  (.schedule 1 0, .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 42),
  (.schedule 2 0, .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1),
  (.schedule 3 0, .fullyStartedBy ⟨2009, 11, 9, by decide +kernel⟩, 1)
] 202 = true := by decide +kernel

example : check 7 ⟨2009, 7, 8, by decide +kernel⟩ [
  (.body 1 "", .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 3),
  (.body 2 "", .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 3),
  (.body 3 "", .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 10),
  (.body 4 "", .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 3),
  (.body 5 "", .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 1),
  (.body 6 "", .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 1),
  (.body 7 "", .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 1),
  (.schedule 1 0, .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 1),
  (.schedule 2 0, .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 1),
  (.schedule 3 0, .wholeStarted ⟨2009, 7, 8, by decide +kernel⟩, 1)
] 25 = true := by decide +kernel

example : check 8 ⟨2009, 11, 3, by decide +kernel⟩ [
  (.body 1 "", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 1),
  (.body 2 "", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 1),
  (.body 3 "", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 1),
  (.body 4 "", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 11),
  (.body 5 "", .wholeStarted ⟨2009, 11, 23, by decide +kernel⟩, 1),
  (.body 6 "", .fullyStartedBy ⟨2011, 10, 1, by decide +kernel⟩, 1),
  (.body 6 "1", .wholeStarted ⟨2011, 2, 10, by decide +kernel⟩, 1),
  (.body 6 "2", .wholeStarted ⟨2011, 2, 10, by decide +kernel⟩, 1),
  (.body 6 "3", .wholeStarted ⟨2011, 2, 10, by decide +kernel⟩, 4),
  (.body 6 "4", .wholeStarted ⟨2011, 10, 1, by decide +kernel⟩, 1),
  (.body 6 "5", .wholeStarted ⟨2009, 11, 3, by decide +kernel⟩, 1),
  (.body 6 "6", .wholeStarted ⟨2009, 11, 3, by decide +kernel⟩, 1),
  (.body 7 "", .wholeStarted ⟨2011, 2, 10, by decide +kernel⟩, 3),
  (.body 8 "", .fullyStartedBy ⟨2015, 4, 1, by decide +kernel⟩, 1),
  (.body 8 "1", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 1),
  (.body 8 "2", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 1),
  (.body 8 "3", .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩, 6),
  (.body 9 "", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 8),
  (.body 10 "", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 22),
  (.body 11 "", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 12),
  (.body 12 "", .wholeStarted ⟨2009, 11, 3, by decide +kernel⟩, 4),
  (.body 13 "", .wholeStarted ⟨2009, 11, 3, by decide +kernel⟩, 4),
  (.body 14 "", .wholeStarted ⟨2011, 10, 1, by decide +kernel⟩, 1),
  (.body 15 "", .wholeStarted ⟨2009, 12, 14, by decide +kernel⟩, 6),
  (.body 16 "", .wholeStarted ⟨2009, 11, 3, by decide +kernel⟩, 1),
  (.body 17 "", .noWholeAuthorityLocated, 1),
  (.body 18 "", .noWholeAuthorityLocated, 1),
  (.body 19 "", .wholeStarted ⟨2009, 11, 3, by decide +kernel⟩, 3),
  (.body 20 "", .wholeStarted ⟨2009, 11, 3, by decide +kernel⟩, 1),
  (.schedule 1 0, .noWholeAuthorityLocated, 1),
  (.schedule 1 1, .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 2, .wholeStarted ⟨2009, 11, 23, by decide +kernel⟩, 1),
  (.schedule 1 3, .noWholeAuthorityLocated, 1),
  (.schedule 1 4, .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 5, .wholeStarted ⟨2011, 2, 10, by decide +kernel⟩, 1),
  (.schedule 1 6, .wholeStarted ⟨2015, 4, 1, by decide +kernel⟩, 1),
  (.schedule 1 7, .wholeStarted ⟨2011, 2, 10, by decide +kernel⟩, 1),
  (.schedule 1 8, .wholeStarted ⟨2011, 10, 1, by decide +kernel⟩, 1),
  (.schedule 1 9, .noWholeAuthorityLocated, 1),
  (.schedule 1 10, .wholeStarted ⟨2011, 10, 1, by decide +kernel⟩, 1),
  (.schedule 2 0, .noWholeAuthorityLocated, 1)
] 113 = true := by decide +kernel

example : check 9 ⟨2009, 12, 15, by decide +kernel⟩ [
  (.body 1 "", .wholeStarted ⟨2009, 12, 15, by decide +kernel⟩, 3),
  (.body 2 "", .wholeStarted ⟨2009, 12, 15, by decide +kernel⟩, 9),
  (.body 3 "", .wholeStarted ⟨2009, 12, 15, by decide +kernel⟩, 9),
  (.body 4 "", .wholeStarted ⟨2009, 12, 15, by decide +kernel⟩, 4),
  (.body 5 "", .wholeStarted ⟨2009, 12, 15, by decide +kernel⟩, 4),
  (.body 6 "", .wholeStarted ⟨2009, 12, 15, by decide +kernel⟩, 3),
  (.body 7 "", .wholeStarted ⟨2009, 12, 15, by decide +kernel⟩, 1),
  (.schedule 0 0, .wholeStarted ⟨2009, 12, 15, by decide +kernel⟩, 1)
] 34 = true := by decide +kernel

example : 1051 + 53 + 185 + 65 + 42 + 202 + 25 + 113 + 34 = 1770 := by decide +kernel
