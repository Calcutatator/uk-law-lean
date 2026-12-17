import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[228, 112, 143, 226, 189]], [], (some [.england, .wales, .scotland, .northernIreland]), .whole⟩
private def authority1 : IndexedScope := ⟨[[228, 112, 143, 226, 189]], [], (some [.england, .wales, .scotland, .northernIreland]), .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [228, 112, 143, 226, 189, 0], .northernIreland, true, 1),
  (authority0, [228, 112, 143, 226, 189, 107], .england, true, 1),
  (authority0, [228, 112, 143, 226, 189, 107], .wales, true, 1),
  (authority0, [228, 112, 143, 226, 189, 107], .scotland, true, 1),
  (authority0, [228, 112, 143, 226, 189, 107], .northernIreland, true, 1),
  (authority0, [228, 112, 143, 226, 189, 123], .england, true, 1),
  (authority0, [228, 112, 143, 226, 189, 123], .wales, true, 1),
  (authority0, [228, 112, 143, 226, 189, 123], .scotland, true, 1),
  (authority0, [228, 112, 143, 226, 189, 123], .northernIreland, true, 1),
  (authority0, [228, 112, 143, 226, 189, 134], .england, true, 1),
  (authority0, [228, 112, 143, 226, 189, 134], .wales, true, 1),
  (authority0, [228, 112, 143, 226, 189, 134], .scotland, true, 1),
  (authority0, [228, 112, 143, 226, 189, 134], .northernIreland, true, 1),
  (authority1, [228, 112, 143, 226, 189], .england, true, 1),
  (authority1, [228, 112, 143, 226, 189], .wales, true, 1),
  (authority1, [228, 112, 143, 226, 189], .scotland, true, 1),
  (authority1, [228, 112, 143, 226, 189], .northernIreland, true, 1),
  (authority1, [228, 112, 143, 226, 189, 0], .england, true, 1),
  (authority1, [228, 112, 143, 226, 189, 0], .wales, true, 1),
  (authority1, [228, 112, 143, 226, 189, 0], .scotland, true, 1),
  (authority1, [228, 112, 143, 226, 189, 0], .northernIreland, true, 1),
  (authority1, [228, 112, 143, 226, 189, 107], .england, true, 1),
  (authority1, [228, 112, 143, 226, 189, 107], .wales, true, 1),
  (authority1, [228, 112, 143, 226, 189, 107], .scotland, true, 1),
  (authority1, [228, 112, 143, 226, 189, 107], .northernIreland, true, 1),
  (authority1, [228, 112, 143, 226, 189, 123], .england, true, 1),
  (authority1, [228, 112, 143, 226, 189, 123], .wales, true, 1),
  (authority1, [228, 112, 143, 226, 189, 123], .scotland, true, 1),
  (authority1, [228, 112, 143, 226, 189, 123], .northernIreland, true, 1),
  (authority1, [228, 112, 143, 226, 189, 134], .england, true, 1),
  (authority1, [228, 112, 143, 226, 189, 134], .wales, true, 1),
  (authority1, [228, 112, 143, 226, 189, 134], .scotland, true, 1),
  (authority1, [228, 112, 143, 226, 189, 134], .northernIreland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 33 := by decide +kernel
