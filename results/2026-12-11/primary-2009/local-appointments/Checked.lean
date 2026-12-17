import UKLaw.Legislation.LocalAppointments2009

open Std.Time UKLaw.Legislation.LocalAppointments2009
open UKLaw.Interpretation.ProvisionLifecycle

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def check (tag : Stage) (whole england : Option StartReading)
    (entries : List (Subject × Nat)) (total : Nat) : Bool :=
  entries.all (fun (s,n) => n > 0 && decide (stage s = tag)) &&
    decide (additional tag = whole) && decide (englandOnly tag = england) &&
    decide ((entries.map Prod.snd).sum = total)

example : check .april10 (some (.wholeStarted ⟨2010, 4, 1, by decide +kernel⟩)) (none) [
  (.body 23 0 0, 32),
  (.body 24 0 0, 8),
  (.body 31 0 0, 1),
  (.body 55 0 0, 6),
  (.body 56 0 0, 27),
  (.body 57 0 0, 13),
  (.body 58 0 0, 12),
  (.body 59 0 0, 24),
  (.body 60 0 0, 9),
  (.body 61 0 0, 11),
  (.body 63 0 0, 6),
  (.body 65 0 0, 11),
  (.body 66 0 0, 3),
  (.body 67 0 0, 9),
  (.body 69 1 0, 1),
  (.body 69 2 0, 1),
  (.body 69 4 0, 1),
  (.body 69 5 0, 4),
  (.body 70 0 0, 13),
  (.body 72 0 0, 5),
  (.body 73 0 0, 3),
  (.body 74 0 0, 10),
  (.body 75 0 0, 6),
  (.body 76 0 0, 22),
  (.body 77 0 0, 17),
  (.body 78 0 0, 15),
  (.body 79 0 0, 13),
  (.body 80 0 0, 9),
  (.body 81 0 0, 7),
  (.body 82 0 0, 6),
  (.body 83 0 0, 1),
  (.body 85 0 0, 9),
  (.schedule 1 0, 1),
  (.schedule 1 1, 35),
  (.schedule 1 2, 23),
  (.schedule 1 3, 7),
  (.schedule 1 4, 1),
  (.schedule 1 5, 4),
  (.schedule 1 6, 5),
  (.schedule 1 7, 15),
  (.schedule 1 8, 13),
  (.schedule 1 9, 6),
  (.schedule 1 10, 5),
  (.schedule 1 11, 15),
  (.schedule 1 12, 16),
  (.schedule 1 13, 6),
  (.schedule 1 14, 8),
  (.schedule 1 15, 8),
  (.schedule 1 16, 11),
  (.schedule 1 17, 3)
] 497 = true := by decide +kernel

example : check .april10 (some (.wholeStarted ⟨2010, 4, 1, by decide +kernel⟩)) (none) [
  (.schedule 1 18, 3),
  (.schedule 1 19, 1),
  (.schedule 1 20, 1),
  (.schedule 1 21, 1),
  (.schedule 1 22, 1),
  (.schedule 1 23, 7),
  (.schedule 1 24, 1),
  (.schedule 2 0, 1),
  (.schedule 2 1, 14),
  (.schedule 2 2, 19),
  (.schedule 2 3, 12),
  (.schedule 2 4, 17),
  (.schedule 2 5, 1),
  (.schedule 4 0, 1),
  (.schedule 4 1, 1),
  (.schedule 4 2, 4),
  (.schedule 4 3, 1),
  (.schedule 4 4, 4),
  (.schedule 4 5, 1),
  (.schedule 4 6, 4),
  (.schedule 4 7, 5),
  (.schedule 4 8, 1),
  (.schedule 4 9, 1),
  (.schedule 4 10, 7),
  (.schedule 4 11, 1),
  (.schedule 4 12, 4),
  (.schedule 4 13, 4),
  (.schedule 4 14, 13),
  (.schedule 4 15, 7),
  (.schedule 4 16, 7),
  (.schedule 4 17, 8),
  (.schedule 4 18, 1),
  (.schedule 4 19, 1),
  (.schedule 4 20, 4),
  (.schedule 4 21, 5),
  (.schedule 4 22, 1),
  (.schedule 4 23, 4),
  (.schedule 4 24, 6),
  (.schedule 4 25, 5),
  (.schedule 4 26, 1),
  (.schedule 4 27, 4),
  (.schedule 4 28, 4),
  (.schedule 4 29, 4),
  (.schedule 4 30, 4),
  (.schedule 4 31, 5),
  (.schedule 4 32, 1),
  (.schedule 4 33, 1),
  (.schedule 4 34, 1),
  (.schedule 5 0, 1),
  (.schedule 5 1, 1)
] 207 = true := by decide +kernel

example : check .april10 (some (.wholeStarted ⟨2010, 4, 1, by decide +kernel⟩)) (none) [
  (.schedule 5 2, 4),
  (.schedule 5 3, 12),
  (.schedule 5 4, 1),
  (.schedule 5 5, 1),
  (.schedule 5 6, 1),
  (.schedule 5 7, 1),
  (.schedule 5 8, 1),
  (.schedule 5 9, 1),
  (.schedule 5 10, 1),
  (.schedule 5 11, 1),
  (.schedule 5 12, 1),
  (.schedule 5 13, 1),
  (.schedule 5 14, 1),
  (.schedule 5 15, 6),
  (.schedule 5 16, 1),
  (.schedule 5 17, 1),
  (.schedule 5 18, 7),
  (.schedule 5 19, 6)
] 48 = true := by decide +kernel

example : 497 + 207 + 48 = 752 := by decide +kernel
example : check .completed (some (.fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩)) (none) [
  (.body 69 0 0, 1)
] 1 = true := by decide +kernel

example : 1 = 1 := by decide +kernel
example : check .december09 (some (.wholeStarted ⟨2009, 12, 17, by decide +kernel⟩)) (none) [
  (.body 88 0 0, 13),
  (.body 89 0 0, 18),
  (.body 90 0 0, 17),
  (.body 91 0 0, 11),
  (.body 92 0 0, 7),
  (.body 93 0 0, 7),
  (.body 94 0 0, 10),
  (.body 95 0 0, 10),
  (.body 96 0 0, 8),
  (.body 97 0 0, 10),
  (.body 98 0 0, 15),
  (.body 99 0 0, 13),
  (.body 100 0 0, 11),
  (.body 101 0 0, 6),
  (.body 102 0 0, 10),
  (.body 103 0 0, 11),
  (.body 104 0 0, 19),
  (.body 105 0 0, 5),
  (.body 106 0 0, 16),
  (.body 107 0 0, 14),
  (.body 108 0 0, 16),
  (.body 109 0 0, 17),
  (.body 110 0 0, 17),
  (.body 111 0 0, 11),
  (.body 112 0 0, 8),
  (.body 113 0 0, 12),
  (.body 118 0 0, 11),
  (.body 119 0 0, 1),
  (.body 120 0 0, 1),
  (.schedule 6 0, 1),
  (.schedule 6 1, 1),
  (.schedule 6 2, 1),
  (.schedule 6 3, 4),
  (.schedule 6 4, 1),
  (.schedule 6 5, 1),
  (.schedule 6 6, 1),
  (.schedule 6 7, 1),
  (.schedule 6 8, 1),
  (.schedule 6 9, 1),
  (.schedule 6 10, 1),
  (.schedule 6 11, 1),
  (.schedule 6 12, 1),
  (.schedule 6 13, 1),
  (.schedule 6 14, 1),
  (.schedule 6 15, 3),
  (.schedule 6 16, 1),
  (.schedule 6 17, 1),
  (.schedule 6 18, 5),
  (.schedule 6 19, 1),
  (.schedule 6 20, 1)
] 355 = true := by decide +kernel

example : check .december09 (some (.wholeStarted ⟨2009, 12, 17, by decide +kernel⟩)) (none) [
  (.schedule 6 21, 6),
  (.schedule 6 22, 1),
  (.schedule 6 23, 1),
  (.schedule 6 24, 1),
  (.schedule 6 25, 1),
  (.schedule 6 26, 1),
  (.schedule 6 27, 1),
  (.schedule 6 28, 1),
  (.schedule 6 29, 1),
  (.schedule 6 30, 1),
  (.schedule 6 31, 1),
  (.schedule 6 32, 1),
  (.schedule 6 33, 1),
  (.schedule 6 34, 1),
  (.schedule 6 35, 1),
  (.schedule 6 36, 1),
  (.schedule 6 37, 1),
  (.schedule 6 38, 1),
  (.schedule 6 39, 1),
  (.schedule 6 40, 1),
  (.schedule 6 41, 6),
  (.schedule 6 42, 1),
  (.schedule 6 43, 3),
  (.schedule 6 44, 1),
  (.schedule 6 45, 1),
  (.schedule 6 46, 1),
  (.schedule 6 47, 1),
  (.schedule 6 48, 1),
  (.schedule 6 49, 1),
  (.schedule 6 50, 1),
  (.schedule 6 51, 1),
  (.schedule 6 52, 1),
  (.schedule 6 53, 1),
  (.schedule 6 54, 1),
  (.schedule 6 55, 1),
  (.schedule 6 56, 6),
  (.schedule 6 57, 1),
  (.schedule 6 58, 1),
  (.schedule 6 59, 1),
  (.schedule 6 60, 1),
  (.schedule 6 61, 4),
  (.schedule 6 62, 1),
  (.schedule 6 63, 1),
  (.schedule 6 64, 1),
  (.schedule 6 65, 1),
  (.schedule 6 66, 1),
  (.schedule 6 67, 1),
  (.schedule 6 68, 4),
  (.schedule 6 69, 3),
  (.schedule 6 70, 1)
] 75 = true := by decide +kernel

example : check .december09 (some (.wholeStarted ⟨2009, 12, 17, by decide +kernel⟩)) (none) [
  (.schedule 6 71, 4),
  (.schedule 6 72, 1),
  (.schedule 6 73, 1),
  (.schedule 6 74, 1),
  (.schedule 6 75, 1),
  (.schedule 6 76, 1),
  (.schedule 6 77, 1),
  (.schedule 6 78, 1),
  (.schedule 6 79, 4),
  (.schedule 6 80, 1),
  (.schedule 6 81, 11),
  (.schedule 6 82, 4),
  (.schedule 6 83, 1),
  (.schedule 6 84, 1),
  (.schedule 6 85, 3),
  (.schedule 6 86, 1),
  (.schedule 6 87, 1),
  (.schedule 6 88, 1),
  (.schedule 6 89, 1),
  (.schedule 6 90, 1),
  (.schedule 6 91, 1),
  (.schedule 6 92, 3),
  (.schedule 6 93, 1),
  (.schedule 6 94, 1),
  (.schedule 6 95, 1),
  (.schedule 6 96, 1),
  (.schedule 6 97, 7),
  (.schedule 6 98, 4),
  (.schedule 6 99, 11),
  (.schedule 6 100, 4),
  (.schedule 6 101, 1),
  (.schedule 6 102, 5),
  (.schedule 6 103, 6),
  (.schedule 6 104, 6),
  (.schedule 6 105, 1),
  (.schedule 6 106, 6),
  (.schedule 6 107, 4),
  (.schedule 6 108, 1),
  (.schedule 6 109, 3),
  (.schedule 6 110, 4),
  (.schedule 6 111, 1),
  (.schedule 6 112, 1),
  (.schedule 6 113, 1),
  (.schedule 6 114, 1),
  (.schedule 6 115, 13),
  (.schedule 6 116, 1),
  (.schedule 6 117, 4),
  (.schedule 6 118, 1),
  (.schedule 6 119, 1),
  (.schedule 6 120, 1)
] 137 = true := by decide +kernel

example : check .december09 (some (.wholeStarted ⟨2009, 12, 17, by decide +kernel⟩)) (none) [
  (.schedule 6 121, 4),
  (.schedule 6 122, 1),
  (.schedule 6 123, 1),
  (.schedule 6 124, 1),
  (.schedule 6 125, 1),
  (.schedule 6 126, 1),
  (.schedule 6 127, 1),
  (.schedule 6 128, 1),
  (.schedule 6 129, 1),
  (.schedule 6 130, 1)
] 13 = true := by decide +kernel

example : 355 + 75 + 137 + 13 = 580 := by decide +kernel
example : check .january10 (some (.wholeStarted ⟨2010, 1, 12, by decide +kernel⟩)) (none) [
  (.body 114 0 0, 5),
  (.body 115 0 0, 21),
  (.body 116 0 0, 3),
  (.body 117 0 0, 5)
] 34 = true := by decide +kernel

example : 34 = 34 := by decide +kernel
example : check .november (some (.wholeStarted ⟨2009, 11, 25, by decide +kernel⟩)) (none) [
  (.body 69 3 0, 6),
  (.body 69 6 0, 4),
  (.body 69 7 0, 3),
  (.body 69 8 0, 1),
  (.body 71 0 0, 17),
  (.body 84 0 0, 9),
  (.body 86 0 0, 3),
  (.body 87 0 0, 1)
] 44 = true := by decide +kernel

example : 44 = 44 := by decide +kernel
example : check .petitionAfterPower (none) (some (.fullyStartedBy ⟨2010, 6, 15, by decide +kernel⟩)) [
  (.body 14 0 0, 1),
  (.body 14 4 0, 3),
  (.body 19 0 0, 11),
  (.body 20 0 0, 16),
  (.body 21 0 0, 6),
  (.body 22 0 0, 5)
] 42 = true := by decide +kernel

example : 42 = 42 := by decide +kernel
example : check .petitionDecember (none) (some (.wholeStarted ⟨2010, 12, 15, by decide +kernel⟩)) [
  (.body 10 1 0, 1),
  (.body 10 2 0, 1),
  (.body 12 1 4, 1),
  (.body 12 3 2, 1)
] 4 = true := by decide +kernel

example : 4 = 4 := by decide +kernel
example : check .petitionJune (none) (some (.wholeStarted ⟨2010, 6, 15, by decide +kernel⟩)) [
  (.body 10 3 0, 7),
  (.body 10 4 0, 1),
  (.body 11 0 0, 10),
  (.body 12 1 1, 1),
  (.body 12 1 2, 1),
  (.body 12 1 3, 1),
  (.body 12 2 0, 1),
  (.body 12 3 1, 1),
  (.body 13 0 0, 5),
  (.body 14 1 0, 3),
  (.body 14 2 0, 5),
  (.body 14 3 0, 3),
  (.body 14 5 0, 1),
  (.body 14 6 0, 9),
  (.body 14 7 0, 3),
  (.body 14 8 0, 1),
  (.body 14 9 0, 3),
  (.body 15 0 0, 7),
  (.body 16 0 0, 33),
  (.body 17 0 0, 16),
  (.body 18 0 0, 6)
] 118 = true := by decide +kernel

example : 118 = 118 := by decide +kernel
example : check .petitionSplit (none) (some (.fullyStartedBy ⟨2010, 12, 15, by decide +kernel⟩)) [
  (.body 10 0 0, 1),
  (.body 12 0 0, 1),
  (.body 12 1 0, 1),
  (.body 12 3 0, 1)
] 4 = true := by decide +kernel

example : 4 = 4 := by decide +kernel
example : check .previouslyCovered (none) (none) [
  (.body 25 0 0, 20),
  (.body 26 0 0, 15),
  (.body 27 0 0, 3),
  (.body 28 0 0, 12),
  (.body 29 0 0, 11),
  (.body 30 0 0, 13),
  (.body 32 0 0, 3),
  (.body 33 0 0, 4),
  (.body 62 0 0, 24),
  (.body 64 0 0, 3),
  (.body 68 0 0, 1),
  (.body 121 0 0, 16),
  (.body 122 0 0, 9),
  (.body 123 0 0, 52),
  (.body 124 0 0, 11),
  (.body 125 0 0, 9),
  (.body 126 0 0, 12),
  (.body 127 0 0, 8),
  (.body 128 0 0, 21),
  (.body 129 0 0, 3),
  (.body 130 0 0, 3),
  (.body 131 0 0, 6),
  (.body 132 0 0, 19),
  (.body 133 0 0, 12),
  (.body 134 0 0, 7),
  (.body 135 0 0, 4),
  (.body 136 0 0, 5),
  (.body 137 0 0, 1),
  (.body 138 0 0, 7),
  (.body 139 0 0, 5),
  (.body 140 0 0, 1),
  (.body 141 0 0, 1),
  (.body 142 0 0, 4),
  (.body 143 0 0, 6),
  (.body 144 0 0, 5),
  (.body 145 0 0, 5),
  (.body 146 0 0, 9),
  (.body 147 0 0, 6),
  (.body 148 0 0, 28),
  (.body 149 0 0, 14),
  (.body 150 0 0, 1),
  (.schedule 3 0, 1),
  (.schedule 3 1, 4),
  (.schedule 3 2, 9)
] 413 = true := by decide +kernel

example : 413 = 413 := by decide +kernel
example : check .reserved (none) (none) [
  (.body 1 0 0, 10),
  (.body 2 0 0, 51),
  (.body 3 0 0, 10),
  (.body 4 0 0, 6),
  (.body 5 0 0, 13),
  (.body 6 0 0, 8),
  (.body 7 0 0, 1),
  (.body 8 0 0, 4),
  (.body 9 0 0, 1),
  (.body 34 0 0, 23),
  (.body 35 0 0, 31),
  (.body 36 0 0, 18),
  (.body 37 0 0, 10),
  (.body 38 0 0, 19),
  (.body 39 0 0, 4),
  (.body 40 0 0, 6),
  (.body 41 0 0, 9),
  (.body 42 0 0, 10),
  (.body 43 0 0, 18),
  (.body 44 0 0, 23),
  (.body 45 0 0, 14),
  (.body 46 0 0, 6),
  (.body 47 0 0, 23),
  (.body 48 0 0, 17),
  (.body 49 0 0, 26),
  (.body 50 0 0, 23),
  (.body 51 0 0, 5),
  (.body 52 0 0, 4),
  (.body 53 0 0, 8),
  (.body 54 0 0, 3),
  (.schedule 7 0, 1)
] 405 = true := by decide +kernel

example : 405 = 405 := by decide +kernel
example : 44 + 580 + 34 + 752 = 1410 := by decide +kernel
example : 1 = 1 := by decide +kernel
example : 42 + 4 + 118 + 4 + 405 = 573 := by decide +kernel
example : 379 + 34 = 413 := by decide +kernel
example : 1410 + 1 = 1411 := by decide +kernel
example : 1411 + 573 = 1984 := by decide +kernel
example : 413 + 1984 = 2397 := by decide +kernel

example : democracyRepeal = ⟨2012,1,15,by decide⟩ ∧
  petitionsRepeal = ⟨2012,4,1,by decide⟩ ∧
  enabling = ⟨2010,3,20,by decide⟩ := by decide +kernel

example : articleTwo (.body 14 4 0) .established ⟨2010,3,19,by decide⟩ = .ruledOut ∧
  articleTwo (.body 14 4 0) .established enabling = .established ∧
  articleTwo (.body 14 4 0) .ruledOut enabling = .ruledOut ∧
  articleTwo (.body 14 0 0) .established enabling = .ruledOut ∧
  articleTwo (.body 22 0 0) .unverified enabling = .unverified ∧
  additional (stage (.body 22 0 0)) = none := by decide +kernel

example : prepare .county .established first = .ruledOut ∧
  prepare .county .established ⟨2010,3,31,by decide⟩ = .ruledOut ∧
  prepare .county .established april = .established ∧
  prepare .county .ruledOut april = .ruledOut ∧
  prepare .districtUnitary .established april = .established ∧
  prepare .districtNonUnitary .established april = .ruledOut ∧
  cooperate .county .established .established .established april = .established ∧
  cooperate .county .established .unverified .established april = .unverified ∧
  prepare .county .established reviewCutoff = .unverified := by decide +kernel

private def p : Petition :=
  ⟨.established, .established, some 10, some 10, .established, true, .ruledOut,
    .established, .established, .established, .established⟩

example : petitionGate ⟨2010,6,14,by decide⟩ p = .ruledOut ∧
  petitionGate june p = .established ∧
  petitionGate ⟨2010,12,14,by decide⟩ p = .established ∧
  petitionGate december p = .ruledOut ∧
  petitionGate december { p with viaFacility := .established } = .established ∧
  petitionGate june { p with requiredByScheme := none } = .unverified ∧
  petitionGate june { p with qualifyingSignatures := some 9 } = .ruledOut ∧
  petitionGate june { p with englishPrincipal := .ruledOut } = .ruledOut := by decide +kernel

example : duties december { p with electronic := false, relevant := .ruledOut } =
    ⟨.established,.ruledOut,.ruledOut,.ruledOut⟩ ∧
  duties december { p with electronic := false, publicationAppropriate := .ruledOut } =
    ⟨.established,.established,.established,.ruledOut⟩ ∧
  duties ⟨2012,3,31,by decide⟩ { p with electronic := false } =
    ⟨.established,.established,.established,.established⟩ ∧
  duties petitionsRepeal { p with electronic := false } =
    ⟨.ruledOut,.ruledOut,.ruledOut,.ruledOut⟩ := by decide +kernel
