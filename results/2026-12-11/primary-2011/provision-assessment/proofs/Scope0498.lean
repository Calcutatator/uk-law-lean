import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[429, 115, 168]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [429, 115, 168, 425, 382, 0], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 388], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 388], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 388], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 391], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 391], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 391], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 392], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 392], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 392], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 395], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 395], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 395], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 398], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 398], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 398], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 399], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 399], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 0, 399], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111, 388], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111, 388], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111, 388], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111, 391], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111, 391], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 111, 391], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223, 388], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223, 388], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223, 388], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223, 391], .england, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223, 391], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 382, 223, 391], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 383], .england, true, 1),
  (authority0, [429, 115, 168, 425, 383], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 383], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0], .england, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0, 388], .england, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0, 388], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0, 388], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0, 391], .england, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0, 391], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 383, 0, 391], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 383, 111], .england, true, 1),
  (authority0, [429, 115, 168, 425, 383, 111], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 383, 111], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 383, 223], .england, true, 1),
  (authority0, [429, 115, 168, 425, 383, 223], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 383, 223], .northernIreland, true, 1),
  (authority0, [429, 115, 168, 425, 383, 318], .england, true, 1),
  (authority0, [429, 115, 168, 425, 383, 318], .wales, true, 1),
  (authority0, [429, 115, 168, 425, 383, 318], .northernIreland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 58 := by decide +kernel
