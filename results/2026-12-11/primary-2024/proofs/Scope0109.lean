import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authority0 : IndexedScope := ⟨[[151, 30, 35]], [], none, .whole⟩

private def cases : List (IndexedScope × List Nat × Territory × Bool × Nat) := [
  (authority0, [151, 30, 35, 147, 28, 28, 122], .england, true, 1),
  (authority0, [151, 30, 35, 147, 28, 28, 122], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 28, 28, 122], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 28, 40], .england, true, 1),
  (authority0, [151, 30, 35, 147, 28, 40], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 28, 40], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 40], .england, true, 1),
  (authority0, [151, 30, 35, 147, 40], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 40], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 0], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 0], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 0], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 28], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 28], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 28], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40, 118], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40, 118], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40, 118], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40, 121], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40, 121], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 40, 121], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51, 118], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51, 118], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51, 118], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51, 121], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51, 121], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 51, 121], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 62], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 62], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 62], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 73], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 73], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 73], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 51, 84], .england, true, 1),
  (authority0, [151, 30, 35, 147, 51, 84], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 51, 84], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 62], .england, true, 1),
  (authority0, [151, 30, 35, 147, 62], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 62], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 62, 0], .england, true, 1),
  (authority0, [151, 30, 35, 147, 62, 0], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 62, 0], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 62, 28], .england, true, 1),
  (authority0, [151, 30, 35, 147, 62, 28], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 62, 28], .scotland, true, 1),
  (authority0, [151, 30, 35, 147, 62, 40], .england, true, 1),
  (authority0, [151, 30, 35, 147, 62, 40], .wales, true, 1),
  (authority0, [151, 30, 35, 147, 62, 40], .scotland, true, 1)
]

example : cases.all (fun (a, p, t, expected, _) => a.covers p t == expected) = true ∧
    (cases.map (fun (_, _, _, _, count) => count)).sum = 57 := by decide +kernel
