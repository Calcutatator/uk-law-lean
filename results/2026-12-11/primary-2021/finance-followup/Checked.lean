import UKLaw.Legislation.FinanceFollowup2021
open Std.Time UKLaw.Legislation.FinanceFollowup2021 UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def check (rows : List (Subject × StartReading × Nat))
    (rule : Rule) (expected : Option StartReading) (weight : Nat) : Bool :=
  rows.all (fun (s,p,w) => w > 0 && decide (select s = rule ∧ evaluate p s = expected)) &&
    decide ((rows.map (fun x => x.2.2)).sum = weight)
example : check [
  (.schedule 26 16 2, .noWholeAuthorityLocated, 4)
] .assessmentPower (some (.fullyStartedBy ⟨2024, 11, 12, by decide +kernel⟩)) 4 = true := by decide +kernel
example : ([4] : List Nat).sum = 4 := by decide +kernel
example : check [
  (.schedule 5 0 0, .noWholeAuthorityLocated, 4),
  (.schedule 5 1 0, .noWholeAuthorityLocated, 4),
  (.schedule 5 10 0, .noWholeAuthorityLocated, 20),
  (.schedule 5 11 0, .noWholeAuthorityLocated, 20),
  (.schedule 5 12 0, .noWholeAuthorityLocated, 20),
  (.schedule 5 13 0, .noWholeAuthorityLocated, 44),
  (.schedule 5 14 0, .noWholeAuthorityLocated, 12),
  (.schedule 5 15 0, .noWholeAuthorityLocated, 20),
  (.schedule 5 16 0, .noWholeAuthorityLocated, 12),
  (.schedule 5 17 0, .noWholeAuthorityLocated, 16),
  (.schedule 5 18 0, .noWholeAuthorityLocated, 20),
  (.schedule 5 19 0, .noWholeAuthorityLocated, 4),
  (.schedule 5 2 0, .noWholeAuthorityLocated, 60),
  (.schedule 5 20 0, .noWholeAuthorityLocated, 16),
  (.schedule 5 21 0, .noWholeAuthorityLocated, 64),
  (.schedule 5 22 0, .noWholeAuthorityLocated, 56),
  (.schedule 5 23 0, .noWholeAuthorityLocated, 24),
  (.schedule 5 24 0, .noWholeAuthorityLocated, 12),
  (.schedule 5 3 0, .noWholeAuthorityLocated, 16),
  (.schedule 5 4 0, .noWholeAuthorityLocated, 16),
  (.schedule 5 5 0, .noWholeAuthorityLocated, 20),
  (.schedule 5 6 0, .noWholeAuthorityLocated, 20),
  (.schedule 5 7 0, .noWholeAuthorityLocated, 12),
  (.schedule 5 8 0, .noWholeAuthorityLocated, 24),
  (.schedule 5 9 0, .noWholeAuthorityLocated, 24)
] .collective (some (.fullyStartedBy ⟨2022, 8, 1, by decide +kernel⟩)) 560 = true := by decide +kernel
example : ([560] : List Nat).sum = 560 := by decide +kernel
example : check [
  (.schedule 1 0 0, .noWholeAuthorityLocated, 384),
  (.schedule 17 0 0, .noWholeAuthorityLocated, 180),
  (.schedule 2 0 0, .noWholeAuthorityLocated, 552),
  (.schedule 22 0 0, .noWholeAuthorityLocated, 140),
  (.schedule 23 0 0, .noWholeAuthorityLocated, 68),
  (.schedule 28 0 0, .noWholeAuthorityLocated, 176),
  (.schedule 3 0 0, .noWholeAuthorityLocated, 44),
  (.schedule 30 0 0, .noWholeAuthorityLocated, 692),
  (.schedule 32 0 0, .noWholeAuthorityLocated, 280),
  (.schedule 33 0 0, .noWholeAuthorityLocated, 464),
  (.schedule 34 0 0, .noWholeAuthorityLocated, 100),
  (.schedule 4 0 0, .noWholeAuthorityLocated, 28),
  (.schedule 5 25 0, .noWholeAuthorityLocated, 16),
  (.schedule 6 0 0, .noWholeAuthorityLocated, 84),
  (.sectionOfAct 1 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 10 0 false, .noWholeAuthorityLocated, 36),
  (.sectionOfAct 100 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 101 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 102 0 false, .noWholeAuthorityLocated, 48),
  (.sectionOfAct 103 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 104 0 false, .noWholeAuthorityLocated, 88),
  (.sectionOfAct 105 0 false, .noWholeAuthorityLocated, 20),
  (.sectionOfAct 106 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 107 0 false, .noWholeAuthorityLocated, 20),
  (.sectionOfAct 108 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 109 0 false, .noWholeAuthorityLocated, 24),
  (.sectionOfAct 11 0 false, .noWholeAuthorityLocated, 44),
  (.sectionOfAct 110 0 false, .noWholeAuthorityLocated, 24),
  (.sectionOfAct 111 0 false, .noWholeAuthorityLocated, 28),
  (.sectionOfAct 112 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 113 0 false, .noWholeAuthorityLocated, 48),
  (.sectionOfAct 114 0 false, .noWholeAuthorityLocated, 24),
  (.sectionOfAct 115 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 116 0 false, .noWholeAuthorityLocated, 32),
  (.sectionOfAct 117 0 false, .noWholeAuthorityLocated, 28),
  (.sectionOfAct 118 0 false, .noWholeAuthorityLocated, 52),
  (.sectionOfAct 119 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 12 0 false, .noWholeAuthorityLocated, 64),
  (.sectionOfAct 120 0 false, .noWholeAuthorityLocated, 52),
  (.sectionOfAct 121 0 false, .noWholeAuthorityLocated, 44),
  (.sectionOfAct 122 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 123 0 false, .noWholeAuthorityLocated, 152),
  (.sectionOfAct 124 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 125 0 false, .noWholeAuthorityLocated, 20),
  (.sectionOfAct 126 0 false, .noWholeAuthorityLocated, 64),
  (.sectionOfAct 127 0 false, .noWholeAuthorityLocated, 44),
  (.sectionOfAct 128 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 129 0 false, .extentUnresolved, 40)
] .defaultDay (some (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩)) 4292 = true := by decide +kernel
example : check [
  (.sectionOfAct 129 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 13 0 false, .noWholeAuthorityLocated, 44),
  (.sectionOfAct 130 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 132 0 false, .noWholeAuthorityLocated, 52),
  (.sectionOfAct 133 0 false, .noWholeAuthorityLocated, 96),
  (.sectionOfAct 134 0 false, .noWholeAuthorityLocated, 72),
  (.sectionOfAct 135 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 136 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 14 0 false, .noWholeAuthorityLocated, 56),
  (.sectionOfAct 15 0 false, .noWholeAuthorityLocated, 28),
  (.sectionOfAct 16 0 false, .noWholeAuthorityLocated, 76),
  (.sectionOfAct 17 0 false, .noWholeAuthorityLocated, 20),
  (.sectionOfAct 18 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 19 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 2 0 false, .noWholeAuthorityLocated, 16),
  (.sectionOfAct 20 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 21 0 false, .noWholeAuthorityLocated, 96),
  (.sectionOfAct 22 0 false, .noWholeAuthorityLocated, 72),
  (.sectionOfAct 23 0 false, .noWholeAuthorityLocated, 44),
  (.sectionOfAct 24 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 25 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 26 0 false, .noWholeAuthorityLocated, 32),
  (.sectionOfAct 28 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 29 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 3 0 false, .noWholeAuthorityLocated, 36),
  (.sectionOfAct 30 0 false, .noWholeAuthorityLocated, 28),
  (.sectionOfAct 31 0 false, .noWholeAuthorityLocated, 24),
  (.sectionOfAct 32 0 false, .noWholeAuthorityLocated, 48),
  (.sectionOfAct 33 0 false, .noWholeAuthorityLocated, 60),
  (.sectionOfAct 34 0 false, .noWholeAuthorityLocated, 112),
  (.sectionOfAct 35 0 false, .noWholeAuthorityLocated, 44),
  (.sectionOfAct 36 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 37 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 39 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 4 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 40 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 41 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 5 0 false, .noWholeAuthorityLocated, 24),
  (.sectionOfAct 6 0 false, .noWholeAuthorityLocated, 20),
  (.sectionOfAct 7 0 false, .noWholeAuthorityLocated, 36),
  (.sectionOfAct 8 0 false, .noWholeAuthorityLocated, 40),
  (.sectionOfAct 86 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 87 0 false, .noWholeAuthorityLocated, 28),
  (.sectionOfAct 88 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 89 0 false, .noWholeAuthorityLocated, 20),
  (.sectionOfAct 9 0 false, .noWholeAuthorityLocated, 128),
  (.sectionOfAct 90 0 false, .noWholeAuthorityLocated, 44),
  (.sectionOfAct 91 0 false, .noWholeAuthorityLocated, 44)
] .defaultDay (some (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩)) 1580 = true := by decide +kernel
example : check [
  (.sectionOfAct 92 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 93 0 false, .noWholeAuthorityLocated, 88),
  (.sectionOfAct 94 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 97 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 99 2 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 99 3 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 99 4 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 99 5 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 99 6 false, .noWholeAuthorityLocated, 4)
] .defaultDay (some (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩)) 136 = true := by decide +kernel
example : ([4292, 1580, 136] : List Nat).sum = 6008 := by decide +kernel
example : check [
  (.schedule 21 1 0, .noWholeAuthorityLocated, 4),
  (.schedule 21 10 0, .noWholeAuthorityLocated, 32),
  (.schedule 21 11 0, .noWholeAuthorityLocated, 44),
  (.schedule 21 12 0, .noWholeAuthorityLocated, 52),
  (.schedule 21 13 0, .noWholeAuthorityLocated, 28),
  (.schedule 21 16 0, .noWholeAuthorityLocated, 16),
  (.schedule 21 17 0, .noWholeAuthorityLocated, 12),
  (.schedule 21 19 0, .noWholeAuthorityLocated, 20),
  (.schedule 21 2 0, .noWholeAuthorityLocated, 12),
  (.schedule 21 20 0, .noWholeAuthorityLocated, 104),
  (.schedule 21 21 0, .noWholeAuthorityLocated, 4),
  (.schedule 21 22 0, .noWholeAuthorityLocated, 4),
  (.schedule 21 23 0, .noWholeAuthorityLocated, 52),
  (.schedule 21 24 0, .noWholeAuthorityLocated, 12),
  (.schedule 21 3 0, .noWholeAuthorityLocated, 12),
  (.schedule 21 4 0, .noWholeAuthorityLocated, 12),
  (.schedule 21 7 0, .noWholeAuthorityLocated, 12),
  (.schedule 21 8 0, .noWholeAuthorityLocated, 16),
  (.schedule 21 9 0, .noWholeAuthorityLocated, 4)
] .diesel (some (.wholeStarted ⟨2022, 4, 1, by decide +kernel⟩)) 452 = true := by decide +kernel
example : ([452] : List Nat).sum = 452 := by decide +kernel
example : check [
  (.schedule 31 0 0, .noWholeAuthorityLocated, 772),
  (.sectionOfAct 95 2 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 95 3 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 95 4 false, .noWholeAuthorityLocated, 16),
  (.sectionOfAct 95 5 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 95 6 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 95 7 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 95 8 false, .noWholeAuthorityLocated, 4)
] .direct (some (.wholeStarted ⟨2021, 6, 10, by decide +kernel⟩)) 828 = true := by decide +kernel
example : ([828] : List Nat).sum = 828 := by decide +kernel
example : check [
  (.schedule 18 0 0, .noWholeAuthorityLocated, 136),
  (.sectionOfAct 95 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 95 1 false, .noWholeAuthorityLocated, 28)
] .distance (some (.fullyStartedBy ⟨2026, 3, 31, by decide +kernel⟩)) 168 = true := by decide +kernel
example : ([168] : List Nat).sum = 168 := by decide +kernel
example : check [
  (.schedule 16 0 0, .noWholeAuthorityLocated, 72),
  (.schedule 20 0 0, .noWholeAuthorityLocated, 160),
  (.schedule 7 0 0, .noWholeAuthorityLocated, 452),
  (.schedule 8 0 0, .noWholeAuthorityLocated, 244),
  (.sectionOfAct 27 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 38 0 false, .noWholeAuthorityLocated, 24),
  (.sectionOfAct 98 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 99 0 false, .noWholeAuthorityLocated, 4)
] .earlierInstruction (some (.fullyStartedBy ⟨2021, 6, 10, by decide +kernel⟩)) 980 = true := by decide +kernel
example : ([980] : List Nat).sum = 980 := by decide +kernel
example : check [
  (.schedule 26 11 0, .noWholeAuthorityLocated, 24),
  (.schedule 26 22 4, .noWholeAuthorityLocated, 4)
] .figurePower (some (.fullyStartedBy ⟨2025, 3, 28, by decide +kernel⟩)) 28 = true := by decide +kernel
example : ([28] : List Nat).sum = 28 := by decide +kernel
example : check [
  (.sectionOfAct 131 0 false, .noWholeAuthorityLocated, 16)
] .july (some (.fullyStartedBy ⟨2021, 7, 6, by decide +kernel⟩)) 16 = true := by decide +kernel
example : ([16] : List Nat).sum = 16 := by decide +kernel
example : check [
  (.schedule 19 0 0, .noWholeAuthorityLocated, 176),
  (.sectionOfAct 99 1 false, .noWholeAuthorityLocated, 16)
] .march (some (.wholeStarted ⟨2021, 3, 9, by decide +kernel⟩)) 192 = true := by decide +kernel
example : ([192] : List Nat).sum = 192 := by decide +kernel
example : check [
  (.insertedPackaging, .noWholeAuthorityLocated, 96),
  (.schedule 10 0 0, .noWholeAuthorityLocated, 444),
  (.schedule 11 0 0, .noWholeAuthorityLocated, 504),
  (.schedule 12 0 0, .noWholeAuthorityLocated, 168),
  (.schedule 13 0 0, .noWholeAuthorityLocated, 268),
  (.schedule 14 0 0, .noWholeAuthorityLocated, 152),
  (.schedule 15 0 0, .noWholeAuthorityLocated, 140),
  (.schedule 9 0 0, .noWholeAuthorityLocated, 604),
  (.sectionOfAct 42 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 43 0 false, .noWholeAuthorityLocated, 24),
  (.sectionOfAct 44 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 45 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 46 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 47 0 false, .noWholeAuthorityLocated, 48),
  (.sectionOfAct 48 0 false, .noWholeAuthorityLocated, 48),
  (.sectionOfAct 49 0 false, .noWholeAuthorityLocated, 68),
  (.sectionOfAct 50 0 false, .noWholeAuthorityLocated, 20),
  (.sectionOfAct 51 0 false, .noWholeAuthorityLocated, 76),
  (.sectionOfAct 52 0 false, .noWholeAuthorityLocated, 48),
  (.sectionOfAct 53 0 false, .noWholeAuthorityLocated, 88),
  (.sectionOfAct 54 0 false, .noWholeAuthorityLocated, 68),
  (.sectionOfAct 55 0 false, .noWholeAuthorityLocated, 36),
  (.sectionOfAct 56 0 false, .noWholeAuthorityLocated, 40),
  (.sectionOfAct 57 0 false, .noWholeAuthorityLocated, 88),
  (.sectionOfAct 58 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 59 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 60 0 false, .noWholeAuthorityLocated, 40),
  (.sectionOfAct 61 0 false, .noWholeAuthorityLocated, 68),
  (.sectionOfAct 62 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 63 0 false, .noWholeAuthorityLocated, 60),
  (.sectionOfAct 64 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 65 0 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 66 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 67 0 false, .noWholeAuthorityLocated, 36),
  (.sectionOfAct 69 0 false, .noWholeAuthorityLocated, 124),
  (.sectionOfAct 70 0 false, .noWholeAuthorityLocated, 52),
  (.sectionOfAct 71 0 false, .noWholeAuthorityLocated, 40),
  (.sectionOfAct 72 0 false, .noWholeAuthorityLocated, 60),
  (.sectionOfAct 73 0 false, .noWholeAuthorityLocated, 72),
  (.sectionOfAct 74 0 false, .noWholeAuthorityLocated, 32),
  (.sectionOfAct 75 0 false, .noWholeAuthorityLocated, 36),
  (.sectionOfAct 76 0 false, .noWholeAuthorityLocated, 36),
  (.sectionOfAct 77 0 false, .noWholeAuthorityLocated, 108),
  (.sectionOfAct 78 0 false, .noWholeAuthorityLocated, 132),
  (.sectionOfAct 79 0 false, .noWholeAuthorityLocated, 100),
  (.sectionOfAct 80 1 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 80 10 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 80 2 false, .noWholeAuthorityLocated, 4)
] .plastics (some (.fullyStartedBy ⟨2022, 4, 1, by decide +kernel⟩)) 4140 = true := by decide +kernel
example : check [
  (.sectionOfAct 80 3 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 80 4 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 80 5 false, .noWholeAuthorityLocated, 16),
  (.sectionOfAct 80 6 false, .noWholeAuthorityLocated, 12),
  (.sectionOfAct 80 7 false, .noWholeAuthorityLocated, 36),
  (.sectionOfAct 80 8 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 80 9 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 81 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 82 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 83 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 84 0 false, .noWholeAuthorityLocated, 96),
  (.sectionOfAct 85 0 false, .noWholeAuthorityLocated, 20)
] .plastics (some (.fullyStartedBy ⟨2022, 4, 1, by decide +kernel⟩)) 216 = true := by decide +kernel
example : ([4140, 216] : List Nat).sum = 4356 := by decide +kernel
example : check [
  (.possibleFuture, .noWholeAuthorityLocated, 148),
  (.schedule 21 0 0, .noWholeAuthorityLocated, 4),
  (.schedule 21 14 0, .noWholeAuthorityLocated, 4),
  (.schedule 21 15 0, .noWholeAuthorityLocated, 4),
  (.schedule 21 18 0, .extentUnresolved, 8),
  (.schedule 21 18 0, .noWholeAuthorityLocated, 4),
  (.schedule 21 5 0, .noWholeAuthorityLocated, 32),
  (.schedule 21 6 0, .extentUnresolved, 16),
  (.schedule 21 6 0, .noWholeAuthorityLocated, 72),
  (.schedule 24 0 0, .noWholeAuthorityLocated, 1020),
  (.schedule 25 0 0, .noWholeAuthorityLocated, 816),
  (.schedule 26 0 0, .noWholeAuthorityLocated, 4),
  (.schedule 26 1 0, .noWholeAuthorityLocated, 4),
  (.schedule 26 10 0, .noWholeAuthorityLocated, 36),
  (.schedule 26 12 0, .noWholeAuthorityLocated, 28),
  (.schedule 26 13 0, .noWholeAuthorityLocated, 32),
  (.schedule 26 14 0, .noWholeAuthorityLocated, 4),
  (.schedule 26 15 0, .noWholeAuthorityLocated, 16),
  (.schedule 26 16 0, .noWholeAuthorityLocated, 4),
  (.schedule 26 16 1, .noWholeAuthorityLocated, 4),
  (.schedule 26 16 3, .noWholeAuthorityLocated, 16),
  (.schedule 26 16 4, .noWholeAuthorityLocated, 4),
  (.schedule 26 16 5, .noWholeAuthorityLocated, 16),
  (.schedule 26 17 0, .noWholeAuthorityLocated, 24),
  (.schedule 26 18 0, .noWholeAuthorityLocated, 36),
  (.schedule 26 19 0, .noWholeAuthorityLocated, 12),
  (.schedule 26 2 0, .noWholeAuthorityLocated, 4),
  (.schedule 26 20 0, .noWholeAuthorityLocated, 20),
  (.schedule 26 21 0, .noWholeAuthorityLocated, 40),
  (.schedule 26 22 0, .noWholeAuthorityLocated, 4),
  (.schedule 26 22 1, .noWholeAuthorityLocated, 4),
  (.schedule 26 22 2, .noWholeAuthorityLocated, 4),
  (.schedule 26 22 3, .noWholeAuthorityLocated, 4),
  (.schedule 26 3 0, .noWholeAuthorityLocated, 36),
  (.schedule 26 4 0, .noWholeAuthorityLocated, 12),
  (.schedule 26 5 0, .noWholeAuthorityLocated, 40),
  (.schedule 26 6 0, .noWholeAuthorityLocated, 12),
  (.schedule 26 7 0, .noWholeAuthorityLocated, 20),
  (.schedule 26 8 0, .noWholeAuthorityLocated, 44),
  (.schedule 26 9 0, .noWholeAuthorityLocated, 20),
  (.schedule 27 0 0, .noWholeAuthorityLocated, 788),
  (.schedule 29 0 0, .noWholeAuthorityLocated, 4),
  (.schedule 29 3 0, .noWholeAuthorityLocated, 4),
  (.schedule 29 3 3, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 68 0 false, .noWholeAuthorityLocated, 28),
  (.sectionOfAct 80 0 false, .noWholeAuthorityLocated, 4),
  (.sectionOfAct 80 7 true, .noWholeAuthorityLocated, 8),
  (.unidentified, .noWholeAuthorityLocated, 136)
] .unresolved none 3608 = true := by decide +kernel
example : ([3608] : List Nat).sum = 3608 := by decide +kernel
example : check [
  (.schedule 29 1 0, .noWholeAuthorityLocated, 4),
  (.schedule 29 2 0, .noWholeAuthorityLocated, 12),
  (.schedule 29 3 1, .noWholeAuthorityLocated, 4),
  (.schedule 29 3 2, .noWholeAuthorityLocated, 4),
  (.schedule 29 4 0, .noWholeAuthorityLocated, 16)
] .vatInterest (some (.fullyStartedBy ⟨2023, 1, 1, by decide +kernel⟩)) 40 = true := by decide +kernel
example : ([40] : List Nat).sum = 40 := by decide +kernel
example : ([6008, 452, 828, 192] : List Nat).sum = 7480 := by decide +kernel
example : ([4, 560, 168, 980, 28, 16, 4356, 40] : List Nat).sum = 6152 := by decide +kernel
example : ([3608] : List Nat).sum = 3608 := by decide +kernel
example : ([7480, 6152, 3608] : List Nat).sum = 17240 := by decide +kernel
open Packaging
example : rate ⟨2022, 4, 1, by decide +kernel⟩ = some 20000 := by decide +kernel
example : rate ⟨2023, 4, 1, by decide +kernel⟩ = some 21082 := by decide +kernel
example : rate ⟨2024, 4, 1, by decide +kernel⟩ = some 21785 := by decide +kernel
example : rate ⟨2025, 4, 1, by decide +kernel⟩ = some 22369 := by decide +kernel
example : rate ⟨2026, 4, 1, by decide +kernel⟩ = some 22882 := by decide +kernel
example : rate ⟨2022,3,31,by decide⟩ = none := by decide +kernel
example : rate ⟨2026,3,31,by decide⟩ = some 22369 := by decide +kernel
example : initialDeadline = ⟨2023,1,31,by decide⟩ := by decide +kernel
example : compare (chemicalChange true) review = .lt ∧
    compare (chemicalChange false) review = .gt := by decide +kernel
example : returnsRoute .established .ruledOut .ruledOut .established 2027 =
    .established := by decide +kernel
example : returnsRoute .established .established .ruledOut .established 2027 =
    .ruledOut := by decide +kernel
private def batch : Facts :=
  ⟨⟨2026,4,1,by decide⟩,.producedInUK,.established,.established,.established,
    .ruledOut,.ruledOut,.established,500000,400000,.measured 119999⟩
example : charge batch = .charged .producer 11441000000 := by decide +kernel
example : charge {batch with event := .importedIntoUK} =
    .charged .personRepresented 11441000000 := by decide +kernel
example : charge {batch with evidence := .measured 120000} = .noCharge := by decide +kernel
example : charge {batch with evidence := .contraryNotShown} =
    .charged .producer 11441000000 := by decide +kernel
example : charge {batch with evidence := .unverified} = .notDetermined := by decide +kernel
example : charge {batch with registered := .ruledOut} = .noCharge := by decide +kernel
example : charge {batch with exempt := .established} = .noCharge := by decide +kernel
example : charge {batch with finished := .ruledOut} = .noCharge := by decide +kernel
example : charge {batch with evidence := .measured 450000} =
    .notDetermined := by decide +kernel
