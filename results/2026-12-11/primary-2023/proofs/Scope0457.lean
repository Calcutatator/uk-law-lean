import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[324, 116, 244, 320, 289]], [], (some [.england, .wales, .scotland, .northernIreland]), .whole⟩
private def authority1 : IndexedScope := ⟨[[324, 116, 244, 320, 289]], [], (some [.england, .wales, .scotland, .northernIreland]), .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [324, 116, 244, 320, 289, 204, 295], .scotland, true, 1),
  (authority0, [324, 116, 244, 320, 289, 204, 295], .northernIreland, true, 1),
  (authority1, [324, 116, 244, 320, 289], .england, true, 1),
  (authority1, [324, 116, 244, 320, 289], .wales, true, 1),
  (authority1, [324, 116, 244, 320, 289], .scotland, true, 1),
  (authority1, [324, 116, 244, 320, 289], .northernIreland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 0], .england, true, 1),
  (authority1, [324, 116, 244, 320, 289, 0], .wales, true, 1),
  (authority1, [324, 116, 244, 320, 289, 0], .scotland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 0], .northernIreland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111], .england, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111], .wales, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111], .scotland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111], .northernIreland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111, 292], .england, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111, 292], .wales, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111, 292], .scotland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111, 292], .northernIreland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111, 295], .england, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111, 295], .wales, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111, 295], .scotland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 111, 295], .northernIreland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204], .england, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204], .wales, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204], .scotland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204], .northernIreland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204, 292], .england, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204, 292], .wales, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204, 292], .scotland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204, 292], .northernIreland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204, 295], .england, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204, 295], .wales, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204, 295], .scotland, true, 1),
  (authority1, [324, 116, 244, 320, 289, 204, 295], .northernIreland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 34 := by decide +kernel
