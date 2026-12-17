import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[292, 101, 148, 288, 257]], [], none, .whole⟩
private def authority1 : IndexedScope := ⟨[[292, 101, 148, 288, 258]], [], none, .whole⟩
private def authority2 : IndexedScope := ⟨[[292, 101, 148, 288, 258]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [292, 101, 148, 288, 257, 97], .scotland, true, 1),
  (authority0, [292, 101, 148, 288, 257, 97], .northernIreland, true, 1),
  (authority1, [292, 101, 148, 288, 258], .england, true, 1),
  (authority1, [292, 101, 148, 288, 258], .wales, true, 1),
  (authority1, [292, 101, 148, 288, 258], .scotland, true, 1),
  (authority1, [292, 101, 148, 288, 258], .northernIreland, true, 1),
  (authority1, [292, 101, 148, 288, 258, 0], .england, true, 1),
  (authority1, [292, 101, 148, 288, 258, 0], .wales, true, 1),
  (authority1, [292, 101, 148, 288, 258, 0], .scotland, true, 1),
  (authority1, [292, 101, 148, 288, 258, 0], .northernIreland, true, 1),
  (authority1, [292, 101, 148, 288, 258, 97], .england, true, 1),
  (authority1, [292, 101, 148, 288, 258, 97], .wales, true, 1),
  (authority1, [292, 101, 148, 288, 258, 97], .scotland, true, 1),
  (authority1, [292, 101, 148, 288, 258, 97], .northernIreland, true, 1),
  (authority2, [292, 101, 148, 288, 258], .england, true, 1),
  (authority2, [292, 101, 148, 288, 258], .wales, true, 1),
  (authority2, [292, 101, 148, 288, 258], .scotland, true, 1),
  (authority2, [292, 101, 148, 288, 258], .northernIreland, true, 1),
  (authority2, [292, 101, 148, 288, 258, 0], .england, true, 1),
  (authority2, [292, 101, 148, 288, 258, 0], .wales, true, 1),
  (authority2, [292, 101, 148, 288, 258, 0], .scotland, true, 1),
  (authority2, [292, 101, 148, 288, 258, 0], .northernIreland, true, 1),
  (authority2, [292, 101, 148, 288, 258, 97], .england, true, 1),
  (authority2, [292, 101, 148, 288, 258, 97], .wales, true, 1),
  (authority2, [292, 101, 148, 288, 258, 97], .scotland, true, 1),
  (authority2, [292, 101, 148, 288, 258, 97], .northernIreland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 26 := by decide +kernel
