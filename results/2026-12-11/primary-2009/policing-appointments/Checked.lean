import UKLaw.Legislation.PolicingAppointments2009

open Std.Time UKLaw.Legislation.PolicingAppointments2009
open UKLaw.Interpretation.ProvisionLifecycle

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def check (tag : Stage) (whole : Option StartReading)
    (entries : List (Subject × Nat)) (total : Nat) : Bool :=
  entries.all (fun (s,n) => n > 0 && decide (stage s = tag)) &&
    decide (reading tag = whole) && decide ((entries.map Prod.snd).sum = total)

example : check .apr1 (some (.wholeStarted ⟨2010, 4, 1, by decide +kernel⟩)) [
  (.body 14 0, 1),
  (.body 15 0, 1),
  (.body 16 0, 8),
  (.body 17 0, 5),
  (.body 18 0, 4),
  (.body 19 0, 1),
  (.body 20 0, 1),
  (.body 22 0, 5),
  (.body 23 0, 5),
  (.body 24 0, 3),
  (.body 25 0, 5),
  (.body 103 0, 7),
  (.body 104 0, 10),
  (.body 105 0, 9),
  (.body 106 0, 10),
  (.body 107 0, 3),
  (.body 108 1, 1),
  (.body 108 2, 1),
  (.body 108 3, 1),
  (.body 108 6, 1),
  (.schedule 1 0 0, 1),
  (.schedule 7 18 0, 11),
  (.schedule 7 19 0, 1),
  (.schedule 7 20 0, 3),
  (.schedule 7 21 0, 1),
  (.schedule 7 22 0, 1),
  (.schedule 7 24 0, 5),
  (.schedule 7 26 0, 4),
  (.schedule 7 121 0, 1)
] 110 = true := by decide +kernel

example : 110 = 110 := by decide +kernel
example : check .apr19 (some (.wholeStarted ⟨2010, 4, 19, by decide +kernel⟩)) [
  (.body 3 0, 1),
  (.body 4 0, 5)
] 6 = true := by decide +kernel

example : 6 = 6 := by decide +kernel
example : check .jan25 (some (.wholeStarted ⟨2010, 1, 25, by decide +kernel⟩)) [
  (.body 6 0, 9),
  (.body 7 0, 5),
  (.body 8 0, 7),
  (.body 9 0, 7),
  (.body 26 0, 5),
  (.body 51 0, 4),
  (.body 61 0, 10),
  (.body 62 0, 8),
  (.body 64 0, 3),
  (.body 67 0, 1),
  (.body 68 0, 4),
  (.body 69 0, 1),
  (.body 70 0, 1),
  (.body 71 0, 17),
  (.body 72 0, 1),
  (.body 73 0, 1),
  (.body 74 0, 6),
  (.body 75 0, 6),
  (.body 76 0, 4),
  (.body 77 0, 7),
  (.body 78 0, 1),
  (.body 98 0, 3),
  (.body 99 0, 10),
  (.body 101 0, 9),
  (.schedule 7 12 0, 1),
  (.schedule 7 13 0, 1),
  (.schedule 7 14 0, 1),
  (.schedule 7 15 0, 1),
  (.schedule 7 16 0, 1),
  (.schedule 7 17 0, 1),
  (.schedule 7 25 0, 5),
  (.schedule 7 117 0, 1)
] 142 = true := by decide +kernel

example : 142 = 142 := by decide +kernel
example : check .jan29 (some (.wholeStarted ⟨2010, 1, 29, by decide +kernel⟩)) [
  (.body 10 0, 6),
  (.body 11 0, 7),
  (.body 12 0, 4),
  (.body 13 0, 1),
  (.body 28 0, 1),
  (.body 29 0, 8),
  (.body 30 0, 19),
  (.body 31 0, 4),
  (.body 32 0, 1),
  (.body 33 0, 3),
  (.body 83 0, 3),
  (.body 97 0, 4),
  (.body 110 0, 1),
  (.schedule 4 0 0, 1),
  (.schedule 4 1 0, 1),
  (.schedule 4 2 0, 1),
  (.schedule 4 3 0, 1),
  (.schedule 4 4 0, 1),
  (.schedule 7 27 0, 3),
  (.schedule 7 28 0, 6),
  (.schedule 7 29 0, 1),
  (.schedule 7 30 0, 1),
  (.schedule 7 31 0, 1),
  (.schedule 7 32 0, 1),
  (.schedule 7 33 0, 1),
  (.schedule 7 34 0, 1),
  (.schedule 7 35 0, 1),
  (.schedule 7 36 0, 1),
  (.schedule 7 37 0, 9),
  (.schedule 7 38 0, 1),
  (.schedule 7 39 0, 1),
  (.schedule 7 40 0, 3),
  (.schedule 7 41 0, 3),
  (.schedule 7 42 0, 7),
  (.schedule 7 43 0, 1),
  (.schedule 7 44 0, 4)
] 113 = true := by decide +kernel

example : 113 = 113 := by decide +kernel
example : check .jan31 (some (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)) [
  (.body 34 0, 13),
  (.body 35 0, 19),
  (.body 36 0, 10),
  (.body 37 0, 8),
  (.body 38 0, 5),
  (.body 39 0, 9),
  (.body 40 0, 6),
  (.body 41 0, 7),
  (.body 42 0, 13),
  (.body 43 0, 10),
  (.body 44 0, 5),
  (.body 45 0, 6),
  (.body 46 0, 1),
  (.body 47 0, 10),
  (.body 48 0, 4),
  (.body 49 0, 3),
  (.body 50 0, 6),
  (.schedule 5 0 0, 1),
  (.schedule 5 1 0, 5),
  (.schedule 5 2 0, 8),
  (.schedule 5 3 0, 6),
  (.schedule 5 4 0, 5),
  (.schedule 5 5 0, 6),
  (.schedule 5 6 0, 1),
  (.schedule 5 7 0, 1)
] 168 = true := by decide +kernel

example : 168 = 168 := by decide +kernel
example : check .mar12 (some (.wholeStarted ⟨2010, 3, 12, by decide +kernel⟩)) [
  (.body 5 0, 1),
  (.schedule 7 1 0, 1),
  (.schedule 7 2 0, 1),
  (.schedule 7 3 0, 1),
  (.schedule 7 4 0, 1),
  (.schedule 7 5 0, 1),
  (.schedule 7 6 0, 1),
  (.schedule 7 7 0, 3),
  (.schedule 7 8 0, 1),
  (.schedule 7 9 0, 1),
  (.schedule 7 10 0, 1),
  (.schedule 7 11 0, 1)
] 14 = true := by decide +kernel

example : 14 = 14 := by decide +kernel
example : check .mar15 (some (.wholeStarted ⟨2010, 3, 15, by decide +kernel⟩)) [
  (.body 1 0, 3)
] 3 = true := by decide +kernel

example : 3 = 3 := by decide +kernel
example : check .nov (some (.wholeStarted ⟨2009, 11, 30, by decide +kernel⟩)) [
  (.body 88 0, 1),
  (.body 91 0, 1)
] 2 = true := by decide +kernel

example : 2 = 2 := by decide +kernel
example : check .nov6 (some (.wholeStarted ⟨2010, 11, 6, by decide +kernel⟩)) [
  (.body 109 0, 3)
] 3 = true := by decide +kernel

example : 3 = 3 := by decide +kernel
example : check .priorDate (none) [
  (.body 81 0, 38),
  (.body 100 0, 3),
  (.body 111 0, 4),
  (.body 112 3, 1),
  (.body 112 4, 3),
  (.body 112 5, 1),
  (.body 112 6, 1),
  (.body 112 7, 1),
  (.body 112 8, 1),
  (.body 112 9, 1),
  (.body 113 0, 1),
  (.body 114 0, 3),
  (.body 115 0, 19),
  (.body 116 0, 22),
  (.body 117 0, 1),
  (.schedule 7 122 0, 7),
  (.schedule 7 123 0, 19),
  (.schedule 7 124 0, 13),
  (.schedule 7 125 0, 9),
  (.schedule 7 126 0, 7),
  (.schedule 7 127 0, 4),
  (.schedule 7 128 0, 4),
  (.schedule 7 129 0, 1),
  (.schedule 7 130 0, 1),
  (.schedule 7 131 0, 1),
  (.schedule 7 132 0, 1),
  (.schedule 7 133 0, 1),
  (.schedule 7 134 0, 4)
] 172 = true := by decide +kernel

example : 172 = 172 := by decide +kernel
example : check .sep1 (some (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)) [
  (.body 2 2, 1)
] 1 = true := by decide +kernel

example : 1 = 1 := by decide +kernel
example : check .split (some (.fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩)) [
  (.body 79 0, 1),
  (.body 80 0, 1),
  (.body 108 0, 1),
  (.body 108 4, 1),
  (.body 108 5, 1),
  (.schedule 6 0 0, 1),
  (.schedule 6 1 0, 1),
  (.schedule 6 2 0, 1),
  (.schedule 6 3 0, 1),
  (.schedule 6 4 0, 1),
  (.schedule 6 5 0, 1),
  (.schedule 6 6 0, 12),
  (.schedule 6 7 0, 4),
  (.schedule 6 8 0, 5),
  (.schedule 6 9 0, 5),
  (.schedule 6 10 0, 1),
  (.schedule 6 11 0, 1),
  (.schedule 6 12 0, 13),
  (.schedule 6 13 0, 1),
  (.schedule 6 14 0, 13),
  (.schedule 6 15 0, 6)
] 72 = true := by decide +kernel

example : 72 = 72 := by decide +kernel
example : check .unresolved (none) [
  (.body 2 0, 1),
  (.body 2 1, 1),
  (.body 2 3, 1),
  (.body 2 4, 1),
  (.body 21 0, 3),
  (.body 27 0, 15),
  (.body 52 0, 4),
  (.body 53 0, 4),
  (.body 54 0, 4),
  (.body 55 0, 7),
  (.body 56 0, 7),
  (.body 57 0, 7),
  (.body 58 0, 9),
  (.body 59 0, 7),
  (.body 60 0, 9),
  (.body 63 0, 5),
  (.body 65 0, 5),
  (.body 66 0, 18),
  (.body 82 0, 8),
  (.body 84 0, 12),
  (.body 85 0, 9),
  (.body 86 0, 8),
  (.body 87 0, 6),
  (.body 89 0, 7),
  (.body 90 0, 6),
  (.body 92 0, 7),
  (.body 93 0, 1),
  (.body 94 0, 1),
  (.body 95 0, 1),
  (.body 96 0, 5),
  (.body 102 0, 15),
  (.body 112 0, 1),
  (.body 112 1, 1),
  (.body 112 2, 1),
  (.schedule 2 0 0, 1),
  (.schedule 2 1 0, 1),
  (.schedule 2 2 0, 1),
  (.schedule 2 3 0, 1),
  (.schedule 3 0 0, 1),
  (.schedule 3 1 0, 1),
  (.schedule 3 2 0, 5),
  (.schedule 3 3 0, 7),
  (.schedule 3 4 0, 4),
  (.schedule 3 5 0, 1),
  (.schedule 7 0 0, 1),
  (.schedule 7 23 0, 1),
  (.schedule 7 45 0, 6),
  (.schedule 7 46 0, 1),
  (.schedule 7 47 0, 3),
  (.schedule 7 48 0, 7)
] 239 = true := by decide +kernel

example : check .unresolved (none) [
  (.schedule 7 49 0, 1),
  (.schedule 7 50 0, 1),
  (.schedule 7 51 0, 1),
  (.schedule 7 52 0, 4),
  (.schedule 7 53 0, 1),
  (.schedule 7 54 0, 7),
  (.schedule 7 55 0, 1),
  (.schedule 7 56 0, 1),
  (.schedule 7 57 0, 1),
  (.schedule 7 58 0, 4),
  (.schedule 7 59 0, 1),
  (.schedule 7 60 0, 7),
  (.schedule 7 61 0, 1),
  (.schedule 7 62 0, 1),
  (.schedule 7 63 0, 1),
  (.schedule 7 64 0, 4),
  (.schedule 7 65 0, 8),
  (.schedule 7 66 0, 1),
  (.schedule 7 67 0, 1),
  (.schedule 7 68 0, 1),
  (.schedule 7 69 0, 1),
  (.schedule 7 70 0, 1),
  (.schedule 7 71 0, 1),
  (.schedule 7 72 0, 1),
  (.schedule 7 73 0, 1),
  (.schedule 7 74 0, 1),
  (.schedule 7 75 0, 1),
  (.schedule 7 76 0, 1),
  (.schedule 7 77 0, 1),
  (.schedule 7 78 0, 1),
  (.schedule 7 79 0, 1),
  (.schedule 7 80 0, 7),
  (.schedule 7 81 0, 6),
  (.schedule 7 82 0, 1),
  (.schedule 7 83 0, 7),
  (.schedule 7 84 0, 6),
  (.schedule 7 85 0, 1),
  (.schedule 7 86 0, 7),
  (.schedule 7 87 0, 6),
  (.schedule 7 88 0, 7),
  (.schedule 7 89 0, 6),
  (.schedule 7 90 0, 7),
  (.schedule 7 91 0, 6),
  (.schedule 7 92 0, 7),
  (.schedule 7 93 0, 4),
  (.schedule 7 94 0, 1),
  (.schedule 7 95 0, 8),
  (.schedule 7 96 0, 6),
  (.schedule 7 97 0, 1),
  (.schedule 7 98 0, 1)
] 154 = true := by decide +kernel

example : check .unresolved (none) [
  (.schedule 7 99 0, 1),
  (.schedule 7 100 0, 1),
  (.schedule 7 101 0, 6),
  (.schedule 7 102 0, 1),
  (.schedule 7 103 0, 6),
  (.schedule 7 104 0, 1),
  (.schedule 7 105 0, 6),
  (.schedule 7 106 0, 1),
  (.schedule 7 107 0, 1),
  (.schedule 7 108 0, 4),
  (.schedule 7 109 0, 4),
  (.schedule 7 110 0, 1),
  (.schedule 7 111 0, 1),
  (.schedule 7 112 0, 1),
  (.schedule 7 113 0, 1),
  (.schedule 7 114 0, 5),
  (.schedule 7 115 0, 1),
  (.schedule 7 116 0, 1),
  (.schedule 7 118 0, 1),
  (.schedule 7 119 0, 14),
  (.schedule 7 120 0, 1),
  (.schedule 8 0 0, 1)
] 60 = true := by decide +kernel

example : 239 + 154 + 60 = 453 := by decide +kernel
example : 2 + 142 + 113 + 14 + 3 + 110 + 6 + 1 + 3 + 168 = 562 := by decide +kernel
example : 72 = 72 := by decide +kernel
example : 562 + 72 = 634 := by decide +kernel
example : 634 + 453 = 1087 := by decide +kernel
example : 172 + 1087 = 1259 := by decide +kernel
