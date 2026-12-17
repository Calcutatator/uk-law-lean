import UKLaw.Legislation.WestminsterTiming2009

open Std.Time UKLaw.Legislation.WestminsterTiming2009
open UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def poll : PlainDate := ⟨2010, 5, 6, by decide +kernel⟩

private def check (chapter : Nat) (passed : PlainDate)
    (entries : List (Subject × Route × StartReading × Nat)) (count : Nat) : Bool :=
  entries.all (fun (s, r, a, n) => n > 0 && decide (route chapter s = r) &&
    decide (UKLaw.Legislation.WestminsterTiming2009.read snapshot passed (some poll) r = a)) &&
    decide ((entries.map (fun x => x.2.2.2)).sum = count)

example : underSecondOrder ⟨2010, 6, 22, by decide +kernel⟩ ⟨2010, 7, 1, by decide +kernel⟩ = .unresolved :=
  by decide +kernel

example : underSecondOrder ⟨2010, 6, 22, by decide +kernel⟩ ⟨2011, 3, 1, by decide +kernel⟩ = .unresolved :=
  by decide +kernel

-- ukla/2009/1
example : check 0 ⟨2009, 7, 2, by decide +kernel⟩ [
  (.body 1 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 3),
  (.body 2 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 9),
  (.body 3 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 6),
  (.body 4 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 21),
  (.body 5 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1),
  (.body 6 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 26),
  (.body 7 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 3),
  (.body 8 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 17),
  (.body 9 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1),
  (.body 10 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 10),
  (.body 11 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 29),
  (.body 12 "", .unresolved, .noWholeAuthorityLocated, 19),
  (.body 13 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 10),
  (.body 14 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 4),
  (.body 15 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 5),
  (.body 16 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 12),
  (.body 17 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 20),
  (.body 18 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 3),
  (.body 19 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 7),
  (.body 20 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 29),
  (.body 21 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 12),
  (.body 22 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 16),
  (.body 23 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 13),
  (.body 24 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 15),
  (.body 25 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1),
  (.body 26 "", .unresolved, .noWholeAuthorityLocated, 14),
  (.body 27 "", .unresolved, .noWholeAuthorityLocated, 20),
  (.body 28 "", .unresolved, .noWholeAuthorityLocated, 7),
  (.body 29 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.body 30 "", .unresolved, .noWholeAuthorityLocated, 5),
  (.body 31 "", .unresolved, .noWholeAuthorityLocated, 10),
  (.body 32 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 33 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 7),
  (.body 34 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 3),
  (.body 35 "", .unresolved, .noWholeAuthorityLocated, 10),
  (.body 36 "", .unresolved, .noWholeAuthorityLocated, 12),
  (.body 37 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 10),
  (.body 38 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 17),
  (.body 39 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 10),
  (.body 40 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 41 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 6),
  (.body 42 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 5),
  (.body 43 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.schedule 1 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 20),
  (.schedule 2 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 14),
  (.schedule 3 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 13),
  (.schedule 4 0 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 5 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1)
] 495 = true := by decide +kernel

example : check 0 ⟨2009, 7, 2, by decide +kernel⟩ [
  (.schedule 6 0 "", .unresolved, .noWholeAuthorityLocated, 24),
  (.schedule 7 0 "", .unresolved, .noWholeAuthorityLocated, 48),
  (.schedule 8 0 "", .unresolved, .noWholeAuthorityLocated, 1)
] 73 = true := by decide +kernel

example : 495 + 73 = 568 := by decide +kernel

-- ukpga/2009/1
example : check 1 ⟨2009, 2, 12, by decide +kernel⟩ [
  (.body 1 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 18),
  (.body 2 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 3 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 4 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 17),
  (.body 5 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 20),
  (.body 6 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 7 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 8 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 14),
  (.body 9 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 10 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 17),
  (.body 11 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 12 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 20),
  (.body 13 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6),
  (.body 14 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 15 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 16 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 17 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 18 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 19 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 3),
  (.body 20 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 21 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 22 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 32),
  (.body 23 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 24 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 25 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 26 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 27 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 28 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 14),
  (.body 29 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 18),
  (.body 30 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 31 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 14),
  (.body 32 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 33 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 34 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 17),
  (.body 35 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 36 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 16),
  (.body 37 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 38 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 32),
  (.body 39 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 15),
  (.body 40 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 41 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 42 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 43 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 44 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 16),
  (.body 45 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 15),
  (.body 46 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 18),
  (.body 47 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 14),
  (.body 48 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 25)
] 597 = true := by decide +kernel

example : check 1 ⟨2009, 2, 12, by decide +kernel⟩ [
  (.body 49 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 50 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 51 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 52 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 53 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 54 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 55 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 21),
  (.body 56 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 16),
  (.body 57 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 14),
  (.body 58 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 26),
  (.body 59 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 60 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 23),
  (.body 61 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 62 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 63 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 15),
  (.body 64 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 15),
  (.body 65 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 28),
  (.body 66 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 17),
  (.body 67 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 68 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 21),
  (.body 69 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 70 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 71 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 18),
  (.body 72 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 73 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 74 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 32),
  (.body 75 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 25),
  (.body 76 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 77 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 78 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 79 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 4),
  (.body 80 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 81 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 82 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 83 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 29),
  (.body 84 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 85 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 26),
  (.body 86 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 87 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 88 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6),
  (.body 89 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 90 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 91 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 92 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 4),
  (.body 93 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 94 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 95 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 96 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 20)
] 621 = true := by decide +kernel

example : check 1 ⟨2009, 2, 12, by decide +kernel⟩ [
  (.body 97 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 98 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 99 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 100 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 26),
  (.body 101 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 32),
  (.body 102 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 103 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 20),
  (.body 104 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 105 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 106 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 107 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 4),
  (.body 108 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 109 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 110 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 111 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 112 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 113 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 20),
  (.body 114 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6),
  (.body 115 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 23),
  (.body 116 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 117 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 118 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 119 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 120 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 22),
  (.body 121 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 122 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 123 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 14),
  (.body 124 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 125 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 126 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 127 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 128 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 129 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 3),
  (.body 130 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 131 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 132 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 4),
  (.body 133 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 134 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 135 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6),
  (.body 136 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 137 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 138 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 16),
  (.body 139 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 140 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 141 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 142 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 4),
  (.body 143 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6),
  (.body 144 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6)
] 425 = true := by decide +kernel

example : check 1 ⟨2009, 2, 12, by decide +kernel⟩ [
  (.body 145 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 18),
  (.body 146 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 147 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 148 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 17),
  (.body 149 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 150 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 151 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 19),
  (.body 152 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 153 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 154 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 155 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 156 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 157 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 158 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 159 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 160 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 161 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 162 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 163 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 4),
  (.body 164 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 165 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 3),
  (.body 166 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 167 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 168 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6),
  (.body 169 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 170 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.body 171 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 3),
  (.body 172 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 173 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 174 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 3),
  (.body 175 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 176 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 177 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 178 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 179 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 3),
  (.body 180 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 181 "", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 1),
  (.body 182 "", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 8),
  (.body 183 "", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 6),
  (.body 184 "", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 4),
  (.body 185 "", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 10),
  (.body 186 "", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 10),
  (.body 187 "", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 12),
  (.body 188 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 3),
  (.body 189 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 190 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 7),
  (.body 191 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 13),
  (.body 192 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 6)
] 323 = true := by decide +kernel

example : check 1 ⟨2009, 2, 12, by decide +kernel⟩ [
  (.body 193 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 5),
  (.body 194 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 25),
  (.body 195 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 11),
  (.body 196 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 5),
  (.body 197 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 3),
  (.body 198 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 13),
  (.body 199 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 15),
  (.body 200 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 13),
  (.body 201 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 14),
  (.body 202 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 7),
  (.body 203 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 7),
  (.body 204 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 204 "1", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 204 "1/a", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 1),
  (.body 204 "1/b", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 204 "10", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 3),
  (.body 204 "11", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 3),
  (.body 204 "2", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 1),
  (.body 204 "3", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 4),
  (.body 204 "4", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 204 "4/a", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 1),
  (.body 204 "4/b", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 1),
  (.body 204 "4/c", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 204 "4/d", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 204 "4/e", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 204 "5", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 3),
  (.body 204 "6", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 1),
  (.body 204 "7", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 1),
  (.body 204 "8", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 1),
  (.body 204 "9", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 3),
  (.body 205 "", .appointed 2009 2038 2 ⟨2009, 8, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 8, 4, by decide +kernel⟩, 7),
  (.body 206 "", .bound 2009 3000 4 ⟨2009, 12, 31, by decide +kernel⟩, .fullyStartedBy ⟨2009, 12, 31, by decide +kernel⟩, 3),
  (.body 207 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 3),
  (.body 208 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 4),
  (.body 209 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 8),
  (.body 210 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 1),
  (.body 211 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 1),
  (.body 212 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 3),
  (.body 213 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 3),
  (.body 214 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 19),
  (.body 215 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 5),
  (.body 216 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 6),
  (.body 217 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 33),
  (.body 218 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 10),
  (.body 219 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 5),
  (.body 220 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 13),
  (.body 221 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 19),
  (.body 222 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 6)
] 297 = true := by decide +kernel

example : check 1 ⟨2009, 2, 12, by decide +kernel⟩ [
  (.body 223 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 10),
  (.body 224 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 3),
  (.body 225 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 1),
  (.body 226 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 6),
  (.body 227 "", .bound 2009 3000 3 ⟨2009, 11, 23, by decide +kernel⟩, .fullyStartedBy ⟨2009, 11, 23, by decide +kernel⟩, 1),
  (.body 228 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 15),
  (.body 229 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 230 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 231 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 10),
  (.body 232 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 14),
  (.body 233 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 18),
  (.body 234 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 39),
  (.body 235 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 8),
  (.body 236 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 237 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 238 "", .appointed 2009 1296 2 ⟨2009, 6, 1, by decide +kernel⟩, .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 3),
  (.body 239 "", .appointed 2009 1296 2 ⟨2009, 6, 1, by decide +kernel⟩, .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 5),
  (.body 240 "", .appointed 2009 1296 2 ⟨2009, 6, 1, by decide +kernel⟩, .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 4),
  (.body 241 "", .appointed 2009 1296 2 ⟨2009, 6, 1, by decide +kernel⟩, .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 3),
  (.body 242 "", .appointed 2009 1296 2 ⟨2009, 6, 1, by decide +kernel⟩, .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 10),
  (.body 243 "", .appointed 2009 1296 2 ⟨2009, 6, 1, by decide +kernel⟩, .wholeStarted ⟨2009, 6, 1, by decide +kernel⟩, 5),
  (.body 244 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 11),
  (.body 245 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 246 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 13),
  (.body 247 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 248 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 249 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 7),
  (.body 250 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 5),
  (.body 251 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 28),
  (.body 252 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 9),
  (.body 253 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 12),
  (.body 254 "", .twoMonths, .wholeStarted ⟨2009, 4, 12, by decide +kernel⟩, 10),
  (.body 255 "", .appointed 2016 598 2 ⟨2016, 5, 25, by decide +kernel⟩, .wholeStarted ⟨2016, 5, 25, by decide +kernel⟩, 29),
  (.body 256 "", .appointed 2016 598 2 ⟨2016, 5, 25, by decide +kernel⟩, .wholeStarted ⟨2016, 5, 25, by decide +kernel⟩, 7),
  (.body 257 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6),
  (.body 258 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 4),
  (.body 259 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 30),
  (.body 260 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 261 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 1),
  (.body 262 "", .bound 2009 296 3 ⟨2009, 2, 21, by decide +kernel⟩, .fullyStartedBy ⟨2009, 2, 21, by decide +kernel⟩, 6),
  (.body 263 "", .defaultDay, .wholeStarted ⟨2009, 2, 12, by decide +kernel⟩, 9),
  (.body 264 "", .defaultDay, .wholeStarted ⟨2009, 2, 12, by decide +kernel⟩, 8),
  (.body 265 "", .defaultDay, .wholeStarted ⟨2009, 2, 12, by decide +kernel⟩, 1)
] 383 = true := by decide +kernel

example : 597 + 621 + 425 + 323 + 297 + 383 = 2646 := by decide +kernel

-- ukpga/2009/2
example : check 2 ⟨2009, 3, 12, by decide +kernel⟩ [
  (.body 1 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.body 2 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.body 3 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.body 4 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.body 5 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 15),
  (.body 6 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.schedule 1 0 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.schedule 2 0 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 134),
  (.schedule 101 0 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.schedule 102 0 "", .defaultDay, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1)
] 157 = true := by decide +kernel

example : 157 = 157 := by decide +kernel

-- ukpga/2009/3
example : check 3 ⟨2009, 3, 12, by decide +kernel⟩ [
  (.body 1 "", .assent, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.body 2 "", .bound 2010 812 2 ⟨2010, 4, 12, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 12, by decide +kernel⟩, 6),
  (.body 3 "", .bound 2010 812 2 ⟨2010, 4, 12, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 12, by decide +kernel⟩, 1),
  (.body 3 "1", .bound 2010 812 2 ⟨2010, 4, 12, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 12, by decide +kernel⟩, 3),
  (.body 3 "2", .assent, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 1),
  (.body 4 "", .assent, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 4),
  (.body 5 "", .assent, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 13),
  (.schedule 1 0 "", .assent, .wholeStarted ⟨2009, 3, 12, by decide +kernel⟩, 43),
  (.schedule 2 0 "", .bound 2010 812 2 ⟨2010, 4, 12, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 12, by decide +kernel⟩, 72),
  (.schedule 3 0 "", .bound 2010 812 2 ⟨2010, 4, 12, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 12, by decide +kernel⟩, 35),
  (.schedule 4 0 "", .bound 2010 812 2 ⟨2010, 4, 12, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 12, by decide +kernel⟩, 170),
  (.schedule 5 0 "", .bound 2010 812 2 ⟨2010, 4, 12, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 12, by decide +kernel⟩, 61),
  (.schedule 6 0 "", .bound 2010 812 2 ⟨2010, 4, 12, by decide +kernel⟩, .fullyStartedBy ⟨2010, 4, 12, by decide +kernel⟩, 9)
] 419 = true := by decide +kernel

example : 419 = 419 := by decide +kernel

-- ukpga/2009/5
example : check 5 ⟨2009, 5, 21, by decide +kernel⟩ [
  (.body 1 "", .assent, .wholeStarted ⟨2009, 5, 21, by decide +kernel⟩, 3),
  (.body 2 "", .assent, .wholeStarted ⟨2009, 5, 21, by decide +kernel⟩, 3),
  (.body 3 "", .assent, .wholeStarted ⟨2009, 5, 21, by decide +kernel⟩, 4)
] 10 = true := by decide +kernel

example : 10 = 10 := by decide +kernel

-- ukpga/2009/6
example : check 6 ⟨2009, 7, 2, by decide +kernel⟩ [
  (.body 1 "", .appointed 2009 2892 2 ⟨2010, 4, 5, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 5, by decide +kernel⟩, 9),
  (.body 2 "", .appointed 2010 1779 2 ⟨2010, 7, 28, by decide +kernel⟩, .wholeStarted ⟨2010, 7, 28, by decide +kernel⟩, 8),
  (.body 3 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 8),
  (.schedule 0 0 "", .unresolved, .noWholeAuthorityLocated, 1)
] 26 = true := by decide +kernel

example : 26 = 26 := by decide +kernel

-- ukpga/2009/7
example : check 7 ⟨2009, 7, 2, by decide +kernel⟩ [
  (.body 1 "", .unresolved, .noWholeAuthorityLocated, 7),
  (.body 2 "", .unresolved, .noWholeAuthorityLocated, 8),
  (.body 3 "", .unresolved, .noWholeAuthorityLocated, 28),
  (.body 4 "", .unresolved, .noWholeAuthorityLocated, 5),
  (.body 5 "", .unresolved, .noWholeAuthorityLocated, 10),
  (.body 6 "", .unresolved, .noWholeAuthorityLocated, 14),
  (.body 7 "", .unresolved, .noWholeAuthorityLocated, 8),
  (.body 8 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.body 9 "", .unresolved, .noWholeAuthorityLocated, 15),
  (.body 10 "", .unresolved, .noWholeAuthorityLocated, 26),
  (.body 11 "", .unresolved, .noWholeAuthorityLocated, 20),
  (.body 12 "", .unresolved, .noWholeAuthorityLocated, 19),
  (.body 13 "", .unresolved, .noWholeAuthorityLocated, 13),
  (.body 14 "", .unresolved, .noWholeAuthorityLocated, 17),
  (.body 15 "", .unresolved, .noWholeAuthorityLocated, 9),
  (.body 16 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 16 "1", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 16 "2", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 16 "3", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 16 "4", .unresolved, .noWholeAuthorityLocated, 4),
  (.body 16 "5", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 17 "", .unresolved, .noWholeAuthorityLocated, 9),
  (.body 18 "", .unresolved, .noWholeAuthorityLocated, 12),
  (.body 19 "", .unresolved, .noWholeAuthorityLocated, 12),
  (.body 20 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.body 21 "", .unresolved, .noWholeAuthorityLocated, 11),
  (.body 22 "", .unresolved, .noWholeAuthorityLocated, 10),
  (.body 23 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 24 "", .unresolved, .noWholeAuthorityLocated, 20),
  (.body 25 "", .unresolved, .noWholeAuthorityLocated, 12),
  (.body 26 "", .unresolved, .noWholeAuthorityLocated, 9),
  (.body 27 "", .unresolved, .noWholeAuthorityLocated, 18),
  (.body 28 "", .assent, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 10),
  (.body 29 "", .assent, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 23),
  (.body 30 "", .assent, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 6),
  (.body 31 "", .assent, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1),
  (.body 32 "", .assent, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 5),
  (.schedule 1 0 "", .unresolved, .noWholeAuthorityLocated, 51),
  (.schedule 2 0 "", .unresolved, .noWholeAuthorityLocated, 110),
  (.schedule 3 0 "", .unresolved, .noWholeAuthorityLocated, 34)
] 576 = true := by decide +kernel

example : 576 = 576 := by decide +kernel

-- ukpga/2009/8
example : check 8 ⟨2009, 7, 2, by decide +kernel⟩ [
  (.body 1 "", .unresolved, .noWholeAuthorityLocated, 10),
  (.body 2 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 2 "1", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 2 "2", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 2 "3", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 3 "", .unresolved, .noWholeAuthorityLocated, 24),
  (.body 4 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 4 "1", .appointed 2009 3332 2 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 4 "2", .unresolved, .noWholeAuthorityLocated, 4),
  (.body 4 "3", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 4 "4", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 4 "5", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 5 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 5 "1", .appointed 2009 3332 2 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 3),
  (.body 5 "2", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 6 "", .unresolved, .noWholeAuthorityLocated, 12),
  (.body 7 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 8 "", .unresolved, .noWholeAuthorityLocated, 8),
  (.body 9 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.body 10 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 11 "", .unresolved, .noWholeAuthorityLocated, 12),
  (.body 12 "", .unresolved, .noWholeAuthorityLocated, 4),
  (.body 13 "", .unresolved, .noWholeAuthorityLocated, 7),
  (.body 14 "", .unresolved, .noWholeAuthorityLocated, 8),
  (.body 15 "", .unresolved, .noWholeAuthorityLocated, 4),
  (.body 16 "", .unresolved, .noWholeAuthorityLocated, 11),
  (.body 17 "", .unresolved, .noWholeAuthorityLocated, 11),
  (.body 18 "", .appointed 2009 3332 2 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 3),
  (.body 19 "", .unresolved, .noWholeAuthorityLocated, 9),
  (.body 20 "", .unresolved, .noWholeAuthorityLocated, 15),
  (.body 21 "", .unresolved, .noWholeAuthorityLocated, 15),
  (.body 22 "", .unresolved, .noWholeAuthorityLocated, 19),
  (.body 23 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 23 "1", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 23 "1/a", .appointed 2009 3332 2 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 23 "1/b", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 23 "1/c", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 23 "1/d", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 23 "1/e", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 23 "2", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 23 "3", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 23 "4", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 24 "", .unresolved, .noWholeAuthorityLocated, 15),
  (.body 25 "", .unresolved, .noWholeAuthorityLocated, 19),
  (.body 26 "", .unresolved, .noWholeAuthorityLocated, 11),
  (.body 27 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 28 "", .unresolved, .noWholeAuthorityLocated, 13),
  (.body 29 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1)
] 274 = true := by decide +kernel

example : check 8 ⟨2009, 7, 2, by decide +kernel⟩ [
  (.body 30 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 31 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1),
  (.body 32 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1),
  (.body 33 "", .defaultDay, .wholeStarted ⟨2009, 7, 2, by decide +kernel⟩, 1)
] 4 = true := by decide +kernel

example : 274 + 4 = 278 := by decide +kernel

-- ukpga/2009/9
example : check 9 ⟨2009, 7, 21, by decide +kernel⟩ [
  (.body 1 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 2 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 3 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 9),
  (.body 4 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 5 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 1 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 2 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 4),
  (.schedule 3 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 101 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 102 0 "", .defaultDay, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1)
] 21 = true := by decide +kernel

example : 21 = 21 := by decide +kernel

-- ukpga/2009/11
example : check 11 ⟨2009, 7, 21, by decide +kernel⟩ [
  (.body 1 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 32),
  (.body 2 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 13),
  (.body 3 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 27),
  (.body 4 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 14),
  (.body 5 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 6 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 7 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 42),
  (.body 8 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 5),
  (.body 9 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 8),
  (.body 10 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 11),
  (.body 11 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 27),
  (.body 12 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 14),
  (.body 13 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 14 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 26),
  (.body 15 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 24),
  (.body 16 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 20),
  (.body 17 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 11),
  (.body 18 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 16),
  (.body 19 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 7),
  (.body 20 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 21 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 4),
  (.body 22 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 49),
  (.body 23 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 14),
  (.body 24 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 25 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 26 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 23),
  (.body 27 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 28 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 17),
  (.body 29 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 24),
  (.body 30 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 6),
  (.body 31 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 26),
  (.body 32 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 12),
  (.body 33 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 7),
  (.body 34 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 10),
  (.body 35 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 16),
  (.body 36 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 7),
  (.body 37 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 24),
  (.body 38 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 39 "", .unresolved, .noWholeAuthorityLocated, 14),
  (.body 40 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.body 41 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.body 42 "", .appointed 2009 2731 4 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 7),
  (.body 43 "", .appointed 2009 2731 4 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 4),
  (.body 44 "", .appointed 2009 2731 4 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 7),
  (.body 45 "", .appointed 2009 2731 4 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 5),
  (.body 46 "", .appointed 2009 2731 4 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 1),
  (.body 47 "", .appointed 2009 2731 4 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 8),
  (.body 48 "", .appointed 2009 2731 4 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 11)
] 623 = true := by decide +kernel

example : check 11 ⟨2009, 7, 21, by decide +kernel⟩ [
  (.body 49 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 49 "1", .appointed 2009 2731 4 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 1),
  (.body 49 "2", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 49 "3", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 50 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 51 "", .appointed 2009 2731 3 ⟨2009, 11, 10, by decide +kernel⟩, .wholeStarted ⟨2009, 11, 10, by decide +kernel⟩, 7),
  (.body 52 "", .appointed 2014 2634 2 ⟨2014, 10, 27, by decide +kernel⟩, .wholeStarted ⟨2014, 10, 27, by decide +kernel⟩, 4),
  (.body 53 "", .appointed 2011 1741 2 ⟨2011, 8, 8, by decide +kernel⟩, .wholeStarted ⟨2011, 8, 8, by decide +kernel⟩, 10),
  (.body 54 "", .appointed 2009 2731 3 ⟨2009, 11, 10, by decide +kernel⟩, .wholeStarted ⟨2009, 11, 10, by decide +kernel⟩, 1),
  (.body 55 "", .appointed 2009 2731 2 ⟨2009, 11, 2, by decide +kernel⟩, .wholeStarted ⟨2009, 11, 2, by decide +kernel⟩, 17),
  (.body 56 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 57 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 12),
  (.body 58 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 29),
  (.body 59 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 0 0 "", .unresolved, .noWholeAuthorityLocated, 1)
] 90 = true := by decide +kernel

example : 623 + 90 = 713 := by decide +kernel

-- ukpga/2009/12
example : check 12 ⟨2009, 7, 21, by decide +kernel⟩ [
  (.body 1 "", .bound 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .fullyStartedBy ⟨2010, 12, 1, by decide +kernel⟩, 1),
  (.body 1 "1", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 1 "2", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 1),
  (.body 1 "3", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 2 "", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 4),
  (.body 3 "", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 5),
  (.body 4 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 4),
  (.body 5 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 4),
  (.body 6 "", .appointed 2010 2409 2 ⟨2010, 10, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 10, 1, by decide +kernel⟩, 1),
  (.body 7 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 7),
  (.body 8 "", .appointed 2010 2866 4 ⟨2011, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 1, by decide +kernel⟩, 1),
  (.body 9 "", .unresolved, .noWholeAuthorityLocated, 23),
  (.body 10 "", .unresolved, .noWholeAuthorityLocated, 13),
  (.body 11 "", .unresolved, .noWholeAuthorityLocated, 10),
  (.body 12 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 13 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 20),
  (.body 14 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 6),
  (.body 15 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 3),
  (.body 16 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 6),
  (.body 17 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.body 18 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 7),
  (.body 19 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 13),
  (.body 20 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 6),
  (.body 21 "", .appointed 2009 3084 3 ⟨2009, 11, 25, by decide +kernel⟩, .wholeStarted ⟨2009, 11, 25, by decide +kernel⟩, 5),
  (.body 22 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 23 "", .appointed 2009 2395 2 ⟨2009, 9, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 9, 4, by decide +kernel⟩, 3),
  (.body 24 "", .appointed 2009 2395 2 ⟨2009, 9, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 9, 4, by decide +kernel⟩, 14),
  (.body 25 "", .appointed 2010 969 2 ⟨2010, 3, 26, by decide +kernel⟩, .wholeStarted ⟨2010, 3, 26, by decide +kernel⟩, 3),
  (.body 26 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 27 "", .bound 2013 99 3 ⟨2014, 1, 1, by decide +kernel⟩, .fullyStartedBy ⟨2014, 1, 1, by decide +kernel⟩, 1),
  (.body 27 "1", .appointed 2013 99 2 ⟨2013, 1, 22, by decide +kernel⟩, .wholeStarted ⟨2013, 1, 22, by decide +kernel⟩, 1),
  (.body 27 "2", .appointed 2013 99 2 ⟨2013, 1, 22, by decide +kernel⟩, .wholeStarted ⟨2013, 1, 22, by decide +kernel⟩, 1),
  (.body 27 "3", .appointed 2013 99 3 ⟨2014, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2014, 1, 1, by decide +kernel⟩, 1),
  (.body 27 "4", .appointed 2013 99 2 ⟨2013, 1, 22, by decide +kernel⟩, .wholeStarted ⟨2013, 1, 22, by decide +kernel⟩, 1),
  (.body 28 "", .unresolved, .noWholeAuthorityLocated, 7),
  (.body 29 "", .unresolved, .noWholeAuthorityLocated, 13),
  (.body 30 "", .unresolved, .noWholeAuthorityLocated, 15),
  (.body 31 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 31 "1", .unresolved, .noWholeAuthorityLocated, 4),
  (.body 31 "10", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 31 "11", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 31 "2", .unresolved, .noWholeAuthorityLocated, 10),
  (.body 31 "3", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 31 "4", .unresolved, .noWholeAuthorityLocated, 4),
  (.body 31 "5", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 31 "6", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 31 "7", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 31 "8", .appointed 2010 2866 4 ⟨2011, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 1, by decide +kernel⟩, 4)
] 241 = true := by decide +kernel

example : check 12 ⟨2009, 7, 21, by decide +kernel⟩ [
  (.body 31 "9", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 32 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 32 "1", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 32 "10", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 32 "11", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 32 "2", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 32 "3", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 32 "4", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 32 "5", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 32 "6", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 32 "7", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 32 "8", .unresolved, .noWholeAuthorityLocated, 3),
  (.body 32 "9", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 33 "", .unresolved, .noWholeAuthorityLocated, 41),
  (.body 34 "", .unresolved, .noWholeAuthorityLocated, 16),
  (.body 35 "", .appointed 2010 2866 4 ⟨2011, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 1, by decide +kernel⟩, 21),
  (.body 36 "", .appointed 2010 2866 4 ⟨2011, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 1, by decide +kernel⟩, 24),
  (.body 37 "", .appointed 2010 2866 4 ⟨2011, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2011, 1, 1, by decide +kernel⟩, 1),
  (.body 38 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 39 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 40 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.body 41 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 4),
  (.body 42 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 3),
  (.body 43 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 19),
  (.body 44 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 1 0 "", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 1),
  (.schedule 2 0 "", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 1),
  (.schedule 3 0 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 3 1 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 3 2 "", .unresolved, .noWholeAuthorityLocated, 8),
  (.schedule 3 3 "", .unresolved, .noWholeAuthorityLocated, 8),
  (.schedule 3 4 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 3 5 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 3 6 "", .unresolved, .noWholeAuthorityLocated, 7),
  (.schedule 3 7 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 3 8 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 3 9 "", .unresolved, .noWholeAuthorityLocated, 7),
  (.schedule 3 10 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 4 0 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 4 1 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 4 2 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 4 3 "", .unresolved, .noWholeAuthorityLocated, 4),
  (.schedule 4 4 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 4 5 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 4 6 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 4 7 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 4 8 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 4 9 "", .unresolved, .noWholeAuthorityLocated, 3)
] 232 = true := by decide +kernel

example : check 12 ⟨2009, 7, 21, by decide +kernel⟩ [
  (.schedule 4 10 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 5 0 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 6 0 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 1 "", .appointed 2009 2395 2 ⟨2009, 9, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 9, 4, by decide +kernel⟩, 4),
  (.schedule 6 2 "", .appointed 2009 2395 2 ⟨2009, 9, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 9, 4, by decide +kernel⟩, 1),
  (.schedule 6 3 "", .appointed 2009 2395 2 ⟨2009, 9, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 9, 4, by decide +kernel⟩, 1),
  (.schedule 6 4 "", .appointed 2009 2395 2 ⟨2009, 9, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 9, 4, by decide +kernel⟩, 1),
  (.schedule 6 5 "", .appointed 2009 2395 2 ⟨2009, 9, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 9, 4, by decide +kernel⟩, 4),
  (.schedule 6 6 "", .appointed 2009 3084 3 ⟨2009, 11, 25, by decide +kernel⟩, .wholeStarted ⟨2009, 11, 25, by decide +kernel⟩, 1),
  (.schedule 6 7 "", .appointed 2009 3084 3 ⟨2009, 11, 25, by decide +kernel⟩, .wholeStarted ⟨2009, 11, 25, by decide +kernel⟩, 1),
  (.schedule 6 8 "", .appointed 2009 2395 2 ⟨2009, 9, 4, by decide +kernel⟩, .wholeStarted ⟨2009, 9, 4, by decide +kernel⟩, 12),
  (.schedule 6 9 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 6 10 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 6 11 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 1),
  (.schedule 6 12 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 13 "", .unresolved, .noWholeAuthorityLocated, 5),
  (.schedule 6 14 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 6 15 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 16 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 17 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 18 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 19 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 20 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 21 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 6 22 "", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 1),
  (.schedule 6 23 "", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 1),
  (.schedule 6 24 "", .appointed 2009 3084 4 ⟨2010, 1, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 1, by decide +kernel⟩, 1),
  (.schedule 6 25 "", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 1),
  (.schedule 6 26 "", .appointed 2010 2866 3 ⟨2010, 12, 1, by decide +kernel⟩, .wholeStarted ⟨2010, 12, 1, by decide +kernel⟩, 1),
  (.schedule 6 27 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 9),
  (.schedule 6 28 "", .unresolved, .noWholeAuthorityLocated, 4),
  (.schedule 6 29 "", .unresolved, .noWholeAuthorityLocated, 5),
  (.schedule 6 30 "", .unresolved, .noWholeAuthorityLocated, 7),
  (.schedule 6 31 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 7 0 "", .unresolved, .noWholeAuthorityLocated, 1)
] 79 = true := by decide +kernel

example : 241 + 232 + 79 = 552 := by decide +kernel

-- ukpga/2009/13
example : check 13 ⟨2009, 7, 21, by decide +kernel⟩ [
  (.body 1 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 1),
  (.body 2 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 6),
  (.body 3 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 3 "1", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 1),
  (.body 3 "2", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 1),
  (.body 3 "3", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 3 "4", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 3 "5", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 1),
  (.body 3 "6", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 1),
  (.body 4 "", .afterPoll, .wholeStarted ⟨2010, 5, 7, by decide +kernel⟩, 3),
  (.body 5 "", .appointed 2010 1033 2 ⟨2010, 3, 29, by decide +kernel⟩, .wholeStarted ⟨2010, 3, 29, by decide +kernel⟩, 25),
  (.body 6 "", .appointed 2010 1033 2 ⟨2010, 3, 29, by decide +kernel⟩, .wholeStarted ⟨2010, 3, 29, by decide +kernel⟩, 16),
  (.body 7 "", .appointed 2010 1278 2 ⟨2010, 5, 7, by decide +kernel⟩, .wholeStarted ⟨2010, 5, 7, by decide +kernel⟩, 8),
  (.body 8 "", .unresolved, .noWholeAuthorityLocated, 23),
  (.body 9 "", .unresolved, .noWholeAuthorityLocated, 36),
  (.body 10 "", .afterPoll, .wholeStarted ⟨2010, 5, 7, by decide +kernel⟩, 10),
  (.body 11 "", .unresolved, .noWholeAuthorityLocated, 15),
  (.body 12 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 9),
  (.body 13 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 17),
  (.body 14 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 8),
  (.body 15 "", .assent, .wholeStarted ⟨2009, 7, 21, by decide +kernel⟩, 9),
  (.schedule 1 0 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 1 1 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 8),
  (.schedule 1 2 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 6),
  (.schedule 1 3 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 3),
  (.schedule 1 4 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 4),
  (.schedule 1 5 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 6),
  (.schedule 1 6 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 5),
  (.schedule 1 7 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 6),
  (.schedule 1 8 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 3),
  (.schedule 1 9 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 5),
  (.schedule 1 10 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 1),
  (.schedule 1 11 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 1),
  (.schedule 1 12 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 4),
  (.schedule 1 13 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 5),
  (.schedule 1 14 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 4),
  (.schedule 1 15 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 7),
  (.schedule 1 16 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 4),
  (.schedule 1 17 "", .afterPoll, .wholeStarted ⟨2010, 5, 7, by decide +kernel⟩, 4),
  (.schedule 1 18 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 1 18 "1", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 1 18 "1/a", .afterPoll, .wholeStarted ⟨2010, 5, 7, by decide +kernel⟩, 1),
  (.schedule 1 18 "1/b", .afterPoll, .wholeStarted ⟨2010, 5, 7, by decide +kernel⟩, 1),
  (.schedule 1 18 "1/c", .afterPoll, .wholeStarted ⟨2010, 5, 7, by decide +kernel⟩, 1),
  (.schedule 1 18 "2", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 1 18 "2/a", .afterPoll, .wholeStarted ⟨2010, 5, 7, by decide +kernel⟩, 1),
  (.schedule 1 18 "2/b", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 1 18 "2/c", .unresolved, .noWholeAuthorityLocated, 1)
] 279 = true := by decide +kernel

example : check 13 ⟨2009, 7, 21, by decide +kernel⟩ [
  (.schedule 1 19 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 14),
  (.schedule 1 20 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 12),
  (.schedule 1 21 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 13),
  (.schedule 1 22 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 9),
  (.schedule 1 23 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 8),
  (.schedule 1 24 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 5),
  (.schedule 1 25 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 3),
  (.schedule 1 26 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 6),
  (.schedule 1 27 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 6),
  (.schedule 1 28 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 1),
  (.schedule 1 29 "", .appointed 2009 2500 2 ⟨2009, 10, 12, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 12, by decide +kernel⟩, 5),
  (.schedule 2 0 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 2 1 "", .unresolved, .noWholeAuthorityLocated, 5),
  (.schedule 2 2 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 2 3 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 2 4 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 2 5 "", .unresolved, .noWholeAuthorityLocated, 5),
  (.schedule 2 6 "", .unresolved, .noWholeAuthorityLocated, 5),
  (.schedule 2 7 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 2 8 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.schedule 2 9 "", .unresolved, .noWholeAuthorityLocated, 3),
  (.schedule 2 10 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 2 11 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 2 12 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.schedule 3 0 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 1),
  (.schedule 3 1 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 5),
  (.schedule 3 2 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 7),
  (.schedule 3 3 "", .appointed 2009 2612 2 ⟨2009, 10, 26, by decide +kernel⟩, .wholeStarted ⟨2009, 10, 26, by decide +kernel⟩, 5)
] 140 = true := by decide +kernel

example : 279 + 140 = 419 := by decide +kernel

-- ukpga/2009/14
example : check 14 ⟨2009, 11, 12, by decide +kernel⟩ [
  (.body 1 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 1),
  (.body 2 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 1),
  (.body 3 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 3)
] 5 = true := by decide +kernel

example : 5 = 5 := by decide +kernel

-- ukpga/2009/15
example : check 15 ⟨2009, 11, 12, by decide +kernel⟩ [
  (.body 1 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 13),
  (.body 2 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 21),
  (.body 3 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 6),
  (.body 4 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 3),
  (.body 5 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 3),
  (.body 6 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 4)
] 50 = true := by decide +kernel

example : 50 = 50 := by decide +kernel

-- ukpga/2009/16
example : check 16 ⟨2009, 11, 12, by decide +kernel⟩ [
  (.body 1 "", .appointed 2010 50 2 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 1),
  (.body 2 "", .appointed 2010 50 2 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 8),
  (.body 3 "", .appointed 2010 50 2 ⟨2010, 1, 13, by decide +kernel⟩, .wholeStarted ⟨2010, 1, 13, by decide +kernel⟩, 8),
  (.body 4 "", .defaultDay, .wholeStarted ⟨2009, 11, 12, by decide +kernel⟩, 10)
] 27 = true := by decide +kernel

example : 27 = 27 := by decide +kernel

-- ukpga/2009/17
example : check 17 ⟨2009, 11, 12, by decide +kernel⟩ [
  (.body 1 "", .unresolved, .noWholeAuthorityLocated, 6),
  (.body 2 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 3 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 4 "", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 4 "1", .bound 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .fullyStartedBy ⟨2012, 7, 6, by decide +kernel⟩, 1),
  (.body 4 "2", .unresolved, .noWholeAuthorityLocated, 1),
  (.body 5 "", .assent, .wholeStarted ⟨2009, 11, 12, by decide +kernel⟩, 9),
  (.body 6 "", .assent, .wholeStarted ⟨2009, 11, 12, by decide +kernel⟩, 3),
  (.body 7 "", .assent, .wholeStarted ⟨2009, 11, 12, by decide +kernel⟩, 5),
  (.schedule 1 0 "", .bound 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .fullyStartedBy ⟨2012, 7, 6, by decide +kernel⟩, 1),
  (.schedule 1 1 "", .appointed 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 7, 6, by decide +kernel⟩, 1),
  (.schedule 1 2 "", .appointed 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 7, 6, by decide +kernel⟩, 4),
  (.schedule 1 3 "", .appointed 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 7, 6, by decide +kernel⟩, 1),
  (.schedule 1 4 "", .appointed 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 7, 6, by decide +kernel⟩, 1),
  (.schedule 1 5 "", .appointed 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 7, 6, by decide +kernel⟩, 1),
  (.schedule 1 6 "", .appointed 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .wholeStarted ⟨2012, 7, 6, by decide +kernel⟩, 1),
  (.schedule 1 7 "", .bound 2012 1356 4 ⟨2012, 7, 6, by decide +kernel⟩, .fullyStartedBy ⟨2012, 7, 6, by decide +kernel⟩, 1),
  (.schedule 2 0 "", .unresolved, .noWholeAuthorityLocated, 1)
] 40 = true := by decide +kernel

example : 40 = 40 := by decide +kernel

-- ukpga/2009/18
example : check 18 ⟨2009, 11, 12, by decide +kernel⟩ [
  (.body 1 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 14),
  (.body 2 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 8),
  (.body 3 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 9),
  (.body 4 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 4),
  (.body 5 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 3),
  (.body 6 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 7),
  (.body 7 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 14),
  (.body 8 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 9),
  (.body 9 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 3),
  (.body 10 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 3),
  (.body 11 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 11),
  (.body 12 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 11),
  (.body 13 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 3),
  (.body 14 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 12),
  (.body 15 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 11),
  (.body 16 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 1),
  (.body 17 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 3),
  (.body 18 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 1),
  (.body 19 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 1),
  (.body 20 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 17),
  (.body 21 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 1),
  (.body 22 "", .assent, .wholeStarted ⟨2009, 11, 12, by decide +kernel⟩, 3),
  (.body 23 "", .assent, .wholeStarted ⟨2009, 11, 12, by decide +kernel⟩, 1),
  (.body 24 "", .assent, .wholeStarted ⟨2009, 11, 12, by decide +kernel⟩, 1),
  (.schedule 0 0 "", .appointed 2010 37 2 ⟨2010, 4, 6, by decide +kernel⟩, .wholeStarted ⟨2010, 4, 6, by decide +kernel⟩, 1)
] 152 = true := by decide +kernel

example : 152 = 152 := by decide +kernel

-- ukpga/2009/19
example : check 19 ⟨2009, 11, 12, by decide +kernel⟩ [
  (.body 1 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 12),
  (.body 2 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 12),
  (.body 3 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 8),
  (.body 4 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 9),
  (.body 5 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 1),
  (.body 6 "", .twoMonths, .wholeStarted ⟨2010, 1, 12, by decide +kernel⟩, 4)
] 46 = true := by decide +kernel

example : 46 = 46 := by decide +kernel

-- Each deferred Business Rate Supplements Act group has an England-only bound.
-- The combined reading stays unresolved.
example : businessRates true (.body 1 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 1 "") = .unresolved := by decide +kernel
example : businessRates true (.body 2 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 2 "") = .unresolved := by decide +kernel
example : businessRates true (.body 3 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 3 "") = .unresolved := by decide +kernel
example : businessRates true (.body 4 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 4 "") = .unresolved := by decide +kernel
example : businessRates true (.body 5 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 5 "") = .unresolved := by decide +kernel
example : businessRates true (.body 6 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 6 "") = .unresolved := by decide +kernel
example : businessRates true (.body 7 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 7 "") = .unresolved := by decide +kernel
example : businessRates true (.body 8 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 8 "") = .unresolved := by decide +kernel
example : businessRates true (.body 9 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 9 "") = .unresolved := by decide +kernel
example : businessRates true (.body 10 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 10 "") = .unresolved := by decide +kernel
example : businessRates true (.body 11 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 11 "") = .unresolved := by decide +kernel
example : businessRates true (.body 12 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 12 "") = .unresolved := by decide +kernel
example : businessRates true (.body 13 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 13 "") = .unresolved := by decide +kernel
example : businessRates true (.body 14 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 14 "") = .unresolved := by decide +kernel
example : businessRates true (.body 15 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 15 "") = .unresolved := by decide +kernel
example : businessRates true (.body 16 "") = .bound 2014 3200 2 ⟨2014, 12, 2, by decide +kernel⟩ ∧
    businessRates false (.body 16 "") = .unresolved := by decide +kernel
example : businessRates true (.body 16 "1") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 16 "1") = .unresolved := by decide +kernel
example : businessRates true (.body 16 "2") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 16 "2") = .unresolved := by decide +kernel
example : businessRates true (.body 16 "3") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 16 "3") = .unresolved := by decide +kernel
example : businessRates true (.body 16 "4") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 16 "4") = .unresolved := by decide +kernel
example : businessRates true (.body 16 "5") = .bound 2014 3200 2 ⟨2014, 12, 2, by decide +kernel⟩ ∧
    businessRates false (.body 16 "5") = .unresolved := by decide +kernel
example : businessRates true (.body 17 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 17 "") = .unresolved := by decide +kernel
example : businessRates true (.body 18 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 18 "") = .unresolved := by decide +kernel
example : businessRates true (.body 19 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 19 "") = .unresolved := by decide +kernel
example : businessRates true (.body 20 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 20 "") = .unresolved := by decide +kernel
example : businessRates true (.body 21 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 21 "") = .unresolved := by decide +kernel
example : businessRates true (.body 22 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 22 "") = .unresolved := by decide +kernel
example : businessRates true (.body 23 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 23 "") = .unresolved := by decide +kernel
example : businessRates true (.body 24 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 24 "") = .unresolved := by decide +kernel
example : businessRates true (.body 25 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 25 "") = .unresolved := by decide +kernel
example : businessRates true (.body 26 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 26 "") = .unresolved := by decide +kernel
example : businessRates true (.body 27 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.body 27 "") = .unresolved := by decide +kernel
example : businessRates true (.schedule 1 0 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.schedule 1 0 "") = .unresolved := by decide +kernel
example : businessRates true (.schedule 2 0 "") = .bound 2014 3200 2 ⟨2014, 12, 2, by decide +kernel⟩ ∧
    businessRates false (.schedule 2 0 "") = .unresolved := by decide +kernel
example : businessRates true (.schedule 3 0 "") = .bound 2009 2202 2 ⟨2009, 8, 19, by decide +kernel⟩ ∧
    businessRates false (.schedule 3 0 "") = .unresolved := by decide +kernel
example : 568 + 2646 + 157 + 419 + 10 + 26 + 576 + 278 + 21 + 713 + 552 + 419 + 5 + 50 + 27 + 40 + 152 + 46 = 6705 := by decide +kernel
