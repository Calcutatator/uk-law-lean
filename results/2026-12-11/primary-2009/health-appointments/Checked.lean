import UKLaw.Legislation.HealthAppointments2009

open Std.Time UKLaw.Legislation.HealthAppointments2009
open UKLaw.Interpretation.ProvisionLifecycle

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def check (tag : Stage) (whole : Option StartReading)
    (entries : List (Subject × Nat)) (total : Nat) : Bool :=
  entries.all (fun (s,n) => n > 0 && decide (stage s = tag)) &&
    decide (reading tag = whole) && decide ((entries.map Prod.snd).sum = total)

example : check .advertising (some (.fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩)) [
  (.body 20 0 0, 1)
] 1 = true := by decide +kernel

example : 1 = 1 := by decide +kernel
example : check .february (some (.wholeStarted ⟨2010, 2, 15, by decide +kernel⟩)) [
  (.body 16 0 0, 1),
  (.body 17 0 0, 1),
  (.body 18 1 0, 1),
  (.body 18 2 0, 1),
  (.body 18 3 0, 1),
  (.body 18 4 0, 1),
  (.body 18 6 0, 1),
  (.body 18 7 0, 1),
  (.body 18 8 1, 1),
  (.body 18 10 0, 1),
  (.body 18 11 0, 1)
] 11 = true := by decide +kernel

example : 11 = 11 := by decide +kernel
example : check .january (some (.wholeStarted ⟨2010, 1, 19, by decide +kernel⟩)) [
  (.body 1 0 0, 7),
  (.body 2 0 0, 29),
  (.body 3 0 0, 21),
  (.body 4 0 0, 6),
  (.body 5 0 0, 5),
  (.body 6 0 0, 4),
  (.body 7 0 0, 3),
  (.body 11 0 0, 1),
  (.body 12 0 0, 8),
  (.body 13 0 0, 1),
  (.body 33 0 0, 6),
  (.body 36 0 0, 11),
  (.schedule 1 0 0 0, 1),
  (.schedule 1 1 0 0, 1),
  (.schedule 1 2 0 0, 1),
  (.schedule 1 3 0 0, 1),
  (.schedule 1 4 0 0, 1),
  (.schedule 1 5 0 0, 3),
  (.schedule 1 6 0 0, 1),
  (.schedule 1 7 0 0, 5),
  (.schedule 1 8 0 0, 1),
  (.schedule 1 9 0 0, 1),
  (.schedule 1 10 0 0, 1),
  (.schedule 1 11 0 0, 1),
  (.schedule 1 12 0 0, 1),
  (.schedule 1 13 0 0, 1),
  (.schedule 1 14 0 0, 4),
  (.schedule 1 15 0 0, 4),
  (.schedule 3 1 0 0, 4),
  (.schedule 3 2 0 0, 8),
  (.schedule 3 3 0 0, 4),
  (.schedule 3 4 0 0, 1),
  (.schedule 3 5 0 0, 5),
  (.schedule 3 6 0 0, 1),
  (.schedule 3 7 0 0, 1),
  (.schedule 3 8 0 0, 4),
  (.schedule 3 9 0 0, 1),
  (.schedule 3 10 0 0, 1),
  (.schedule 3 11 0 0, 1),
  (.schedule 3 12 0 0, 4),
  (.schedule 3 13 0 0, 4),
  (.schedule 3 18 1 1, 1)
] 170 = true := by decide +kernel

example : 170 = 170 := by decide +kernel
example : check .northernBound (some (.fullyStartedBy ⟨2012, 3, 1, by decide +kernel⟩)) [
  (.body 23 0 0, 1)
] 1 = true := by decide +kernel

example : 1 = 1 := by decide +kernel
example : check .october (some (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)) [
  (.body 35 0 0, 1),
  (.schedule 5 0 0 0, 1),
  (.schedule 5 1 0 0, 1),
  (.schedule 5 2 0 0, 1),
  (.schedule 5 3 0 0, 1),
  (.schedule 5 4 0 0, 1),
  (.schedule 5 5 0 0, 4),
  (.schedule 5 6 0 0, 1),
  (.schedule 5 7 0 0, 1),
  (.schedule 5 8 0 0, 4),
  (.schedule 5 9 0 0, 1),
  (.schedule 5 10 0 0, 1),
  (.schedule 5 11 0 0, 7),
  (.schedule 5 12 0 0, 1),
  (.schedule 5 13 0 0, 1),
  (.schedule 5 14 0 0, 1),
  (.schedule 5 15 0 0, 1)
] 29 = true := by decide +kernel

example : 29 = 29 := by decide +kernel
example : check .pharmacyBound (some (.fullyStartedBy ⟨2010, 5, 24, by decide +kernel⟩)) [
  (.body 25 0 0, 1)
] 1 = true := by decide +kernel

example : 1 = 1 := by decide +kernel
example : check .previous (none) [
  (.body 34 0 0, 1),
  (.body 37 0 0, 26),
  (.body 39 0 0, 8),
  (.body 40 0 0, 31),
  (.body 41 0 0, 1),
  (.schedule 4 1 0 0, 1),
  (.schedule 4 4 3 0, 1),
  (.schedule 4 4 4 0, 1),
  (.schedule 4 4 6 0, 1),
  (.schedule 4 5 0 0, 4),
  (.schedule 4 6 3 0, 1),
  (.schedule 4 7 2 0, 1),
  (.schedule 4 9 2 0, 1),
  (.schedule 4 9 3 0, 1),
  (.schedule 4 9 4 0, 1)
] 80 = true := by decide +kernel

example : 80 = 80 := by decide +kernel
example : check .quality (some (.wholeStarted ⟨2010, 4, 1, by decide +kernel⟩)) [
  (.body 9 1 0, 1),
  (.body 9 2 0, 3),
  (.body 9 3 0, 1),
  (.body 9 4 0, 1),
  (.body 9 6 0, 1),
  (.body 9 7 0, 1),
  (.body 9 8 0, 3),
  (.body 9 9 0, 1)
] 12 = true := by decide +kernel

example : 12 = 12 := by decide +kernel
example : check .qualityBound (some (.fullyStartedBy ⟨2010, 4, 1, by decide +kernel⟩)) [
  (.body 8 0 0, 17),
  (.body 9 0 0, 1),
  (.body 9 5 0, 5),
  (.body 10 0 0, 7)
] 30 = true := by decide +kernel

example : 30 = 30 := by decide +kernel
example : check .reserved (none) [
  (.body 14 0 0, 6),
  (.body 15 0 0, 3),
  (.body 18 0 0, 1),
  (.body 18 5 0, 1),
  (.body 18 8 0, 1),
  (.body 18 8 2, 1),
  (.body 18 8 3, 1),
  (.body 18 9 0, 1),
  (.body 18 12 0, 1),
  (.body 19 0 0, 1),
  (.body 21 0 0, 1),
  (.body 24 0 0, 1),
  (.body 30 0 0, 1),
  (.body 31 0 0, 1),
  (.body 31 1 0, 1),
  (.body 32 0 0, 9),
  (.body 38 0 0, 1),
  (.schedule 2 0 0 0, 1),
  (.schedule 3 0 0 0, 1),
  (.schedule 3 18 0 0, 1),
  (.schedule 3 18 1 0, 1),
  (.schedule 3 18 1 2, 1),
  (.schedule 3 18 2 0, 1),
  (.schedule 3 19 0 0, 1),
  (.schedule 4 0 0 0, 1),
  (.schedule 4 2 0 0, 1),
  (.schedule 4 3 0 0, 4),
  (.schedule 4 4 0 0, 1),
  (.schedule 4 4 1 0, 1),
  (.schedule 4 4 2 0, 1),
  (.schedule 4 4 5 0, 1),
  (.schedule 4 6 0 0, 1),
  (.schedule 4 6 1 0, 1),
  (.schedule 4 6 2 0, 1),
  (.schedule 4 7 0 0, 1),
  (.schedule 4 7 1 0, 1),
  (.schedule 4 7 3 0, 1),
  (.schedule 4 7 4 0, 1),
  (.schedule 4 7 5 0, 1),
  (.schedule 4 7 6 0, 1),
  (.schedule 4 8 0 0, 7),
  (.schedule 4 9 0 0, 1),
  (.schedule 4 9 1 0, 1),
  (.schedule 4 10 0 0, 1),
  (.schedule 4 11 0 0, 5),
  (.schedule 4 12 0 0, 1),
  (.schedule 4 13 0 0, 1),
  (.schedule 6 0 0 0, 1)
] 76 = true := by decide +kernel

example : 76 = 76 := by decide +kernel
example : check .september (some (.wholeStarted ⟨2012, 9, 1, by decide +kernel⟩)) [
  (.body 26 0 0, 13),
  (.body 27 0 0, 1),
  (.body 28 0 0, 1),
  (.body 29 0 0, 21)
] 36 = true := by decide +kernel

example : 36 = 36 := by decide +kernel
example : check .vending (some (.fullyStartedBy ⟨2012, 2, 1, by decide +kernel⟩)) [
  (.body 22 0 0, 5)
] 5 = true := by decide +kernel

example : 5 = 5 := by decide +kernel
example : check .welsh (some (.wholeStarted ⟨2010, 4, 1, by decide +kernel⟩)) [
  (.schedule 3 14 0 0, 1),
  (.schedule 3 15 0 0, 1),
  (.schedule 3 16 0 0, 4),
  (.schedule 3 17 0 0, 4)
] 10 = true := by decide +kernel

example : 10 = 10 := by decide +kernel
example : check .welshLater (some (.wholeStarted ⟨2023, 9, 26, by decide +kernel⟩)) [
  (.body 31 2 0, 1)
] 1 = true := by decide +kernel

example : 1 = 1 := by decide +kernel
example : 170 + 11 + 12 + 10 + 1 + 29 + 36 = 269 := by decide +kernel
example : 38 = 38 := by decide +kernel
example : 269 + 38 = 307 := by decide +kernel
example : 307 + 76 = 383 := by decide +kernel
example : 80 + 383 = 463 := by decide +kernel

example : remainingDay .england 21 .qualifyingLarge = some ⟨2012,4,6,by decide⟩ ∧
  remainingDay .wales 21 .qualifyingLarge = some ⟨2012,12,3,by decide⟩ ∧
  remainingDay .northernIreland 21 .qualifyingLarge = some ⟨2012,10,31,by decide⟩ ∧
  remainingDay .england 21 .other = some generalDisplay ∧
  remainingDay .wales 21 .unresolved = none ∧
  reading (stage (.body 21 0 0)) = none := by decide +kernel

example : reading (stage (.body 18 8 1)) = some (.wholeStarted ⟨2010,2,15,by decide⟩) ∧
  reading (stage (.body 18 8 2)) = none ∧
  reading (stage (.body 18 8 0)) = none ∧
  reading (stage (.body 31 0 0)) = none := by decide +kernel

