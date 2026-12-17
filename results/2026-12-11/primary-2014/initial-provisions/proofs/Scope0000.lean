import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[6, 2, 1, 7, 4]], [], none, .whole⟩
private def authority1 : IndexedScope := ⟨[[6, 2, 1, 7, 4]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [6, 2, 1, 7, 4], .northernIreland, true, 1),
  (authority0, [6, 2, 1, 7, 4, 0], .northernIreland, true, 1),
  (authority0, [6, 2, 1, 7, 4, 1], .northernIreland, true, 1),
  (authority0, [6, 2, 1, 7, 4, 3], .northernIreland, true, 1),
  (authority0, [6, 2, 1, 7, 4, 5], .northernIreland, true, 1),
  (authority1, [6, 2, 1, 7, 4], .northernIreland, true, 1),
  (authority1, [6, 2, 1, 7, 4, 0], .northernIreland, true, 1),
  (authority1, [6, 2, 1, 7, 4, 1], .northernIreland, true, 1),
  (authority1, [6, 2, 1, 7, 4, 3], .northernIreland, true, 1),
  (authority1, [6, 2, 1, 7, 4, 5], .northernIreland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 10 := by decide +kernel
