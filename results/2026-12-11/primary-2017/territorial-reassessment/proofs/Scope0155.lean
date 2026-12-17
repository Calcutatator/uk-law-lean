import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[186, 68, 82, 183, 78]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [186, 68, 82, 183, 78, 66, 158], .wales, true, 1),
  (authority0, [186, 68, 82, 183, 78, 66, 158], .scotland, true, 1),
  (authority0, [186, 68, 82, 183, 78, 66, 158], .northernIreland, true, 1),
  (authority0, [186, 68, 82, 183, 78, 66, 159], .england, true, 1),
  (authority0, [186, 68, 82, 183, 78, 66, 159], .wales, true, 1),
  (authority0, [186, 68, 82, 183, 78, 66, 159], .scotland, true, 1),
  (authority0, [186, 68, 82, 183, 78, 66, 159], .northernIreland, true, 1),
  (authority0, [186, 68, 82, 183, 78, 78], .england, true, 1),
  (authority0, [186, 68, 82, 183, 78, 78], .wales, true, 1),
  (authority0, [186, 68, 82, 183, 78, 78], .scotland, true, 1),
  (authority0, [186, 68, 82, 183, 78, 78], .northernIreland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 11 := by decide +kernel
