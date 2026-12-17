import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[185, 75, 83, 183, 127], [185, 75, 83, 183, 129], [185, 75, 83, 183, 130], [185, 75, 83, 183, 131], [185, 75, 83, 183, 132, 0], [185, 75, 83, 183, 133], [185, 75, 83, 183, 134]], [], none, .whole⟩
private def authority1 : IndexedScope := ⟨[[185, 75, 84, 183, 74]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [185, 75, 83, 183, 134, 85, 158], .northernIreland, true, 1),
  (authority0, [185, 75, 83, 183, 134, 97], .england, true, 1),
  (authority0, [185, 75, 83, 183, 134, 97], .wales, true, 1),
  (authority0, [185, 75, 83, 183, 134, 97], .scotland, true, 1),
  (authority0, [185, 75, 83, 183, 134, 97], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 0], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 0], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 0], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 0], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 1], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 1], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 1], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 1], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 73], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 73], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 73], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 73], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 85], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 85], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 85], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 85], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 97], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 97], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 97], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 97], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 108], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 108], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 108], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 108], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 118], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 118], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 118], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 118], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 128], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 128], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 128], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 128], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 135], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 135], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 135], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 135], .northernIreland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 145], .england, true, 1),
  (authority1, [185, 75, 84, 183, 74, 145], .wales, true, 1),
  (authority1, [185, 75, 84, 183, 74, 145], .scotland, true, 1),
  (authority1, [185, 75, 84, 183, 74, 145], .northernIreland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 49 := by decide +kernel
