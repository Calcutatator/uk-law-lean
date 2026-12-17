import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[179, 61, 76, 176, 82]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [179, 61, 76, 176, 82, 82, 148], .northernIreland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 151], .england, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 151], .wales, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 151], .scotland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 151], .northernIreland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 152], .england, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 152], .wales, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 152], .scotland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 152], .northernIreland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 153], .england, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 153], .wales, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 153], .scotland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 82, 153], .northernIreland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 93], .england, true, 1),
  (authority0, [179, 61, 76, 176, 82, 93], .wales, true, 1),
  (authority0, [179, 61, 76, 176, 82, 93], .scotland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 93], .northernIreland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 104], .england, true, 1),
  (authority0, [179, 61, 76, 176, 82, 104], .wales, true, 1),
  (authority0, [179, 61, 76, 176, 82, 104], .scotland, true, 1),
  (authority0, [179, 61, 76, 176, 82, 104], .northernIreland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 21 := by decide +kernel
