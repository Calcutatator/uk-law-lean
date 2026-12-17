import UKLaw.Legislation.CrossBorderTrade2018
open Std.Time UKLaw.Legislation.CrossBorderTrade2018 UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace UKLaw.CheckedCrossBorderTrade2018
def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
example : start .customs16 = .fullyStartedBy ⟨2019, 4, 8, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2019, 4, 8, by decide +kernel⟩] = start .customs16 := by decide +kernel
example : start .dumping = .wholeStarted ⟨2019, 3, 4, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2019, 3, 4, by decide +kernel⟩] [] = start .dumping := by decide +kernel
example : start .finance22 = .fullyStartedBy ⟨2022, 2, 24, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2022, 2, 24, by decide +kernel⟩] = start .finance22 := by decide +kernel
example : start .finance23 = .fullyStartedBy ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 7, 11, by decide +kernel⟩] = start .finance23 := by decide +kernel
example : start .finance26 = .fullyStartedBy ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2026, 3, 18, by decide +kernel⟩] = start .finance26 := by decide +kernel
example : start .ip = .fullyStartedBy ⟨2020, 12, 31, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2020, 12, 31, by decide +kernel⟩] = start .ip := by decide +kernel
example : start .preference = .wholeStarted ⟨2019, 1, 23, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2019, 1, 23, by decide +kernel⟩] [] = start .preference := by decide +kernel
example : start .remedies22 = .wholeStarted ⟨2020, 1, 30, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2020, 1, 30, by decide +kernel⟩] [] = start .remedies22 := by decide +kernel
example : start .remedies23 = .fullyStartedBy ⟨2023, 8, 25, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2023, 8, 25, by decide +kernel⟩] = start .remedies23 := by decide +kernel
example : start .remediesComplete = .fullyStartedBy ⟨2020, 1, 30, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2020, 1, 30, by decide +kernel⟩] = start .remediesComplete := by decide +kernel
example : start .remediesLast = .wholeStarted ⟨2019, 5, 7, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2019, 5, 7, by decide +kernel⟩] [] = start .remediesLast := by decide +kernel
example : start .safeguards24 = .fullyStartedBy ⟨2024, 5, 13, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 5, 13, by decide +kernel⟩] = start .safeguards24 := by decide +kernel
example : start .vat14 = .wholeStarted ⟨2018, 12, 16, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2018, 12, 16, by decide +kernel⟩] [] = start .vat14 := by decide +kernel
example : start .vat2021 = .fullyStartedBy ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2021, 6, 10, by decide +kernel⟩] = start .vat2021 := by decide +kernel
private def g0 : List (Subject × Rule × Bool × Nat) := [
  (.earlyCustoms, .customs16, false, 8),
  (.postTransition, .ip, false, 688),
  (.referenceDocuments, .finance22, false, 36),
  (.safeguards, .safeguards24, false, 452),
  (.scheduleNo 1 0, .ip, false, 4),
  (.scheduleNo 1 1, .ip, false, 68),
  (.scheduleNo 1 10, .ip, false, 12),
  (.scheduleNo 1 11, .ip, false, 32),
  (.scheduleNo 1 12, .ip, false, 12),
  (.scheduleNo 1 13, .ip, false, 40),
  (.scheduleNo 1 14, .ip, false, 28),
  (.scheduleNo 1 15, .ip, false, 24),
  (.scheduleNo 1 16, .ip, false, 12),
  (.scheduleNo 1 17, .ip, false, 72),
  (.scheduleNo 1 18, .ip, false, 12),
  (.scheduleNo 1 19, .ip, false, 12),
  (.scheduleNo 1 2, .ip, false, 32),
  (.scheduleNo 1 3, .ip, false, 60),
  (.scheduleNo 1 4, .ip, false, 12),
  (.scheduleNo 1 5, .ip, false, 12),
  (.scheduleNo 1 6, .ip, false, 52),
  (.scheduleNo 1 7, .ip, false, 40),
  (.scheduleNo 1 8, .ip, false, 12),
  (.scheduleNo 1 9, .ip, false, 48),
  (.scheduleNo 2 0, .ip, false, 4),
  (.scheduleNo 2 1, .ip, false, 64),
  (.scheduleNo 2 10, .ip, false, 4),
  (.scheduleNo 2 11, .ip, false, 12),
  (.scheduleNo 2 12, .ip, false, 12),
  (.scheduleNo 2 13, .ip, false, 4),
  (.scheduleNo 2 14, .ip, false, 4),
  (.scheduleNo 2 15, .ip, false, 12),
  (.scheduleNo 2 16, .ip, false, 4),
  (.scheduleNo 2 17, .ip, false, 28),
  (.scheduleNo 2 18, .ip, false, 64),
  (.scheduleNo 2 19, .ip, false, 32),
  (.scheduleNo 2 2, .ip, false, 40),
  (.scheduleNo 2 20, .ip, false, 24),
  (.scheduleNo 2 21, .ip, false, 12),
  (.scheduleNo 2 22, .ip, false, 68)
]
example : g0.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g0.map (fun (_, _, _, n) => n)).sum = 2168 := by decide +kernel
example : (g0.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g0.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 0 := by decide +kernel
example : (g0.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 2168 := by decide +kernel
private def g40 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 2 23, .ip, false, 36),
  (.scheduleNo 2 24, .ip, false, 4),
  (.scheduleNo 2 3, .ip, false, 24),
  (.scheduleNo 2 4, .ip, false, 24),
  (.scheduleNo 2 5, .ip, false, 40),
  (.scheduleNo 2 6, .ip, false, 28),
  (.scheduleNo 2 7, .ip, false, 12),
  (.scheduleNo 2 8, .ip, false, 12),
  (.scheduleNo 2 9, .ip, false, 104),
  (.scheduleNo 3 0, .preference, false, 4),
  (.scheduleNo 3 1, .preference, false, 12),
  (.scheduleNo 3 2, .preference, false, 28),
  (.scheduleNo 4 0, .remediesComplete, false, 4),
  (.scheduleNo 4 1, .dumping, false, 64),
  (.scheduleNo 4 10, .dumping, false, 52),
  (.scheduleNo 4 11, .dumping, false, 68),
  (.scheduleNo 4 12, .dumping, false, 20),
  (.scheduleNo 4 13, .dumping, false, 76),
  (.scheduleNo 4 14, .dumping, false, 72),
  (.scheduleNo 4 15, .dumping, false, 68),
  (.scheduleNo 4 16, .dumping, false, 24),
  (.scheduleNo 4 17, .dumping, false, 68),
  (.scheduleNo 4 17, .dumping, true, 12),
  (.scheduleNo 4 18, .dumping, false, 68),
  (.scheduleNo 4 19, .dumping, false, 48),
  (.scheduleNo 4 2, .dumping, false, 12),
  (.scheduleNo 4 20, .dumping, false, 52),
  (.scheduleNo 4 21, .dumping, false, 132),
  (.scheduleNo 4 22, .remedies22, false, 68),
  (.scheduleNo 4 23, .dumping, false, 116),
  (.scheduleNo 4 24, .dumping, false, 64),
  (.scheduleNo 4 25, .dumping, false, 108),
  (.scheduleNo 4 26, .dumping, false, 68),
  (.scheduleNo 4 27, .dumping, false, 12),
  (.scheduleNo 4 28, .dumping, false, 24),
  (.scheduleNo 4 29, .dumping, false, 32),
  (.scheduleNo 4 3, .dumping, false, 52),
  (.scheduleNo 4 30, .remediesLast, false, 12),
  (.scheduleNo 4 31, .dumping, false, 48),
  (.scheduleNo 4 32, .dumping, false, 16)
]
example : g40.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g40.map (fun (_, _, _, n) => n)).sum = 1788 := by decide +kernel
example : (g40.map (fun (_, _, h, n) => if h then n else 0)).sum = 12 := by decide +kernel
example : (g40.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1500 := by decide +kernel
example : (g40.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 288 := by decide +kernel
private def g80 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 4 4, .dumping, false, 32),
  (.scheduleNo 4 5, .dumping, false, 44),
  (.scheduleNo 4 6, .dumping, false, 44),
  (.scheduleNo 4 7, .dumping, false, 28),
  (.scheduleNo 4 8, .dumping, false, 36),
  (.scheduleNo 4 9, .dumping, false, 164),
  (.scheduleNo 5 0, .remediesComplete, false, 4),
  (.scheduleNo 5 1, .dumping, false, 40),
  (.scheduleNo 5 10, .dumping, false, 20),
  (.scheduleNo 5 11, .dumping, false, 68),
  (.scheduleNo 5 12, .dumping, false, 44),
  (.scheduleNo 5 13, .dumping, false, 56),
  (.scheduleNo 5 14, .dumping, false, 48),
  (.scheduleNo 5 14, .dumping, true, 8),
  (.scheduleNo 5 15, .dumping, false, 48),
  (.scheduleNo 5 15, .dumping, true, 8),
  (.scheduleNo 5 16, .dumping, false, 76),
  (.scheduleNo 5 17, .dumping, false, 96),
  (.scheduleNo 5 18, .dumping, false, 108),
  (.scheduleNo 5 19, .dumping, false, 48),
  (.scheduleNo 5 19, .dumping, true, 8),
  (.scheduleNo 5 2, .dumping, false, 28),
  (.scheduleNo 5 20, .dumping, false, 48),
  (.scheduleNo 5 20, .dumping, true, 8),
  (.scheduleNo 5 21, .dumping, false, 156),
  (.scheduleNo 5 22, .remedies22, false, 68),
  (.scheduleNo 5 23, .dumping, false, 84),
  (.scheduleNo 5 24, .dumping, false, 68),
  (.scheduleNo 5 25, .dumping, false, 12),
  (.scheduleNo 5 26, .dumping, false, 60),
  (.scheduleNo 5 27, .dumping, false, 16),
  (.scheduleNo 5 28, .dumping, false, 28),
  (.scheduleNo 5 29, .remediesLast, false, 12),
  (.scheduleNo 5 3, .dumping, false, 48),
  (.scheduleNo 5 30, .dumping, false, 48),
  (.scheduleNo 5 31, .dumping, false, 16),
  (.scheduleNo 5 4, .dumping, false, 28),
  (.scheduleNo 5 5, .dumping, false, 12),
  (.scheduleNo 5 6, .dumping, false, 20),
  (.scheduleNo 5 7, .dumping, false, 120)
]
example : g80.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g80.map (fun (_, _, _, n) => n)).sum = 1908 := by decide +kernel
example : (g80.map (fun (_, _, h, n) => if h then n else 0)).sum = 32 := by decide +kernel
example : (g80.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1904 := by decide +kernel
example : (g80.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 4 := by decide +kernel
private def g120 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 5 8, .dumping, false, 12),
  (.scheduleNo 5 9, .dumping, false, 56),
  (.scheduleNo 6 0, .ip, false, 4),
  (.scheduleNo 6 1, .ip, false, 4),
  (.scheduleNo 6 10, .ip, false, 64),
  (.scheduleNo 6 11, .ip, false, 4),
  (.scheduleNo 6 12, .ip, false, 28),
  (.scheduleNo 6 2, .ip, false, 24),
  (.scheduleNo 6 3, .ip, false, 32),
  (.scheduleNo 6 4, .ip, false, 12),
  (.scheduleNo 6 5, .ip, false, 48),
  (.scheduleNo 6 6, .ip, false, 24),
  (.scheduleNo 6 7, .ip, false, 4),
  (.scheduleNo 6 8, .ip, false, 32),
  (.scheduleNo 6 9, .ip, false, 4),
  (.scheduleNo 7 1, .ip, false, 52),
  (.scheduleNo 7 10, .ip, false, 20),
  (.scheduleNo 7 100, .ip, false, 4),
  (.scheduleNo 7 101, .ip, false, 4),
  (.scheduleNo 7 102, .ip, false, 4),
  (.scheduleNo 7 103, .ip, false, 16),
  (.scheduleNo 7 104, .ip, false, 28),
  (.scheduleNo 7 105, .ip, false, 28),
  (.scheduleNo 7 106, .ip, false, 4),
  (.scheduleNo 7 107, .ip, false, 24),
  (.scheduleNo 7 108, .ip, false, 12),
  (.scheduleNo 7 109, .ip, false, 4),
  (.scheduleNo 7 11, .ip, false, 20),
  (.scheduleNo 7 110, .ip, false, 4),
  (.scheduleNo 7 111, .ip, false, 40),
  (.scheduleNo 7 112, .ip, false, 12),
  (.scheduleNo 7 113, .ip, false, 4),
  (.scheduleNo 7 114, .ip, false, 4),
  (.scheduleNo 7 115, .ip, false, 12),
  (.scheduleNo 7 116, .ip, false, 4),
  (.scheduleNo 7 117, .ip, false, 16),
  (.scheduleNo 7 118, .ip, false, 4),
  (.scheduleNo 7 119, .ip, false, 4),
  (.scheduleNo 7 12, .ip, false, 20),
  (.scheduleNo 7 120, .ip, false, 4)
]
example : g120.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g120.map (fun (_, _, _, n) => n)).sum = 700 := by decide +kernel
example : (g120.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g120.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 68 := by decide +kernel
example : (g120.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 632 := by decide +kernel
private def g160 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 7 121, .ip, false, 4),
  (.scheduleNo 7 122, .ip, false, 4),
  (.scheduleNo 7 123, .ip, false, 4),
  (.scheduleNo 7 124, .ip, false, 4),
  (.scheduleNo 7 125, .ip, false, 48),
  (.scheduleNo 7 126, .ip, false, 12),
  (.scheduleNo 7 127, .ip, false, 12),
  (.scheduleNo 7 128, .ip, false, 4),
  (.scheduleNo 7 129, .ip, false, 4),
  (.scheduleNo 7 13, .ip, false, 20),
  (.scheduleNo 7 130, .ip, false, 4),
  (.scheduleNo 7 131, .ip, false, 80),
  (.scheduleNo 7 132, .ip, false, 20),
  (.scheduleNo 7 133, .ip, false, 4),
  (.scheduleNo 7 134, .ip, false, 4),
  (.scheduleNo 7 135, .ip, false, 4),
  (.scheduleNo 7 136, .ip, false, 24),
  (.scheduleNo 7 137, .ip, false, 4),
  (.scheduleNo 7 138, .ip, false, 52),
  (.scheduleNo 7 139, .ip, false, 4),
  (.scheduleNo 7 14, .ip, false, 4),
  (.scheduleNo 7 140, .ip, false, 4),
  (.scheduleNo 7 141, .ip, false, 4),
  (.scheduleNo 7 142, .ip, false, 4),
  (.scheduleNo 7 143, .ip, false, 4),
  (.scheduleNo 7 144, .ip, false, 12),
  (.scheduleNo 7 145, .ip, false, 84),
  (.scheduleNo 7 146, .ip, false, 4),
  (.scheduleNo 7 147, .ip, false, 4),
  (.scheduleNo 7 148, .ip, false, 20),
  (.scheduleNo 7 149, .ip, false, 4),
  (.scheduleNo 7 15, .ip, false, 4),
  (.scheduleNo 7 150, .ip, false, 36),
  (.scheduleNo 7 151, .ip, false, 12),
  (.scheduleNo 7 152, .ip, false, 4),
  (.scheduleNo 7 153, .ip, false, 4),
  (.scheduleNo 7 154, .ip, false, 4),
  (.scheduleNo 7 155, .ip, false, 4),
  (.scheduleNo 7 156, .ip, false, 28),
  (.scheduleNo 7 157, .ip, false, 4)
]
example : g160.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g160.map (fun (_, _, _, n) => n)).sum = 564 := by decide +kernel
example : (g160.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g160.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 0 := by decide +kernel
example : (g160.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 564 := by decide +kernel
private def g200 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 7 16, .ip, false, 36),
  (.scheduleNo 7 17, .ip, false, 36),
  (.scheduleNo 7 18, .ip, false, 28),
  (.scheduleNo 7 19, .ip, false, 32),
  (.scheduleNo 7 2, .ip, false, 4),
  (.scheduleNo 7 20, .ip, false, 24),
  (.scheduleNo 7 21, .ip, false, 16),
  (.scheduleNo 7 22, .ip, false, 20),
  (.scheduleNo 7 23, .ip, false, 12),
  (.scheduleNo 7 24, .ip, false, 48),
  (.scheduleNo 7 25, .ip, false, 48),
  (.scheduleNo 7 26, .ip, false, 4),
  (.scheduleNo 7 27, .ip, false, 56),
  (.scheduleNo 7 28, .ip, false, 4),
  (.scheduleNo 7 29, .ip, false, 4),
  (.scheduleNo 7 3, .ip, false, 4),
  (.scheduleNo 7 30, .ip, false, 4),
  (.scheduleNo 7 31, .ip, false, 4),
  (.scheduleNo 7 32, .ip, false, 4),
  (.scheduleNo 7 33, .ip, false, 4),
  (.scheduleNo 7 34, .ip, false, 48),
  (.scheduleNo 7 35, .ip, false, 20),
  (.scheduleNo 7 36, .ip, false, 24),
  (.scheduleNo 7 37, .ip, false, 96),
  (.scheduleNo 7 38, .ip, false, 4),
  (.scheduleNo 7 39, .ip, false, 4),
  (.scheduleNo 7 4, .ip, false, 88),
  (.scheduleNo 7 40, .ip, false, 4),
  (.scheduleNo 7 41, .ip, false, 4),
  (.scheduleNo 7 42, .ip, false, 4),
  (.scheduleNo 7 43, .ip, false, 40),
  (.scheduleNo 7 44, .ip, false, 24),
  (.scheduleNo 7 45, .ip, false, 4),
  (.scheduleNo 7 46, .ip, false, 4),
  (.scheduleNo 7 47, .ip, false, 36),
  (.scheduleNo 7 48, .ip, false, 4),
  (.scheduleNo 7 49, .ip, false, 28),
  (.scheduleNo 7 5, .ip, false, 24),
  (.scheduleNo 7 50, .ip, false, 4),
  (.scheduleNo 7 51, .ip, false, 4)
]
example : g200.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g200.map (fun (_, _, _, n) => n)).sum = 860 := by decide +kernel
example : (g200.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g200.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 0 := by decide +kernel
example : (g200.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 860 := by decide +kernel
private def g240 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 7 52, .ip, false, 4),
  (.scheduleNo 7 53, .ip, false, 4),
  (.scheduleNo 7 54, .ip, false, 4),
  (.scheduleNo 7 55, .ip, false, 4),
  (.scheduleNo 7 56, .ip, false, 4),
  (.scheduleNo 7 57, .ip, false, 4),
  (.scheduleNo 7 58, .ip, false, 4),
  (.scheduleNo 7 59, .ip, false, 4),
  (.scheduleNo 7 6, .ip, false, 40),
  (.scheduleNo 7 60, .ip, false, 16),
  (.scheduleNo 7 61, .ip, false, 4),
  (.scheduleNo 7 62, .ip, false, 4),
  (.scheduleNo 7 63, .ip, false, 44),
  (.scheduleNo 7 64, .ip, false, 20),
  (.scheduleNo 7 65, .ip, false, 28),
  (.scheduleNo 7 66, .ip, false, 40),
  (.scheduleNo 7 67, .ip, false, 44),
  (.scheduleNo 7 68, .ip, false, 12),
  (.scheduleNo 7 69, .ip, false, 44),
  (.scheduleNo 7 7, .ip, false, 4),
  (.scheduleNo 7 70, .ip, false, 12),
  (.scheduleNo 7 71, .ip, false, 4),
  (.scheduleNo 7 72, .ip, false, 4),
  (.scheduleNo 7 73, .ip, false, 20),
  (.scheduleNo 7 74, .ip, false, 4),
  (.scheduleNo 7 75, .ip, false, 4),
  (.scheduleNo 7 76, .ip, false, 32),
  (.scheduleNo 7 77, .ip, false, 4),
  (.scheduleNo 7 78, .ip, false, 28),
  (.scheduleNo 7 79, .ip, false, 16),
  (.scheduleNo 7 8, .ip, false, 12),
  (.scheduleNo 7 80, .ip, false, 4),
  (.scheduleNo 7 81, .ip, false, 16),
  (.scheduleNo 7 82, .ip, false, 16),
  (.scheduleNo 7 83, .ip, false, 20),
  (.scheduleNo 7 84, .ip, false, 4),
  (.scheduleNo 7 85, .ip, false, 4),
  (.scheduleNo 7 86, .ip, false, 4),
  (.scheduleNo 7 87, .ip, false, 40),
  (.scheduleNo 7 88, .ip, false, 32)
]
example : g240.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g240.map (fun (_, _, _, n) => n)).sum = 612 := by decide +kernel
example : (g240.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g240.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 0 := by decide +kernel
example : (g240.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 612 := by decide +kernel
private def g280 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 7 89, .ip, false, 4),
  (.scheduleNo 7 9, .ip, false, 20),
  (.scheduleNo 7 91, .ip, false, 4),
  (.scheduleNo 7 92, .ip, false, 16),
  (.scheduleNo 7 93, .ip, false, 4),
  (.scheduleNo 7 94, .ip, false, 4),
  (.scheduleNo 7 95, .ip, false, 16),
  (.scheduleNo 7 96, .ip, false, 4),
  (.scheduleNo 7 97, .ip, false, 40),
  (.scheduleNo 7 98, .ip, false, 4),
  (.scheduleNo 7 99, .ip, false, 20),
  (.scheduleNo 8 0, .ip, false, 4),
  (.scheduleNo 8 1, .ip, false, 4),
  (.scheduleNo 8 10, .ip, false, 12),
  (.scheduleNo 8 100, .ip, false, 12),
  (.scheduleNo 8 101, .ip, false, 12),
  (.scheduleNo 8 102, .ip, false, 24),
  (.scheduleNo 8 103, .ip, false, 12),
  (.scheduleNo 8 104, .ip, false, 12),
  (.scheduleNo 8 105, .ip, false, 4),
  (.scheduleNo 8 106, .ip, false, 4),
  (.scheduleNo 8 107, .ip, false, 16),
  (.scheduleNo 8 108, .ip, false, 4),
  (.scheduleNo 8 109, .ip, false, 4),
  (.scheduleNo 8 11, .ip, false, 4),
  (.scheduleNo 8 110, .ip, false, 4),
  (.scheduleNo 8 111, .ip, false, 16),
  (.scheduleNo 8 112, .ip, false, 4),
  (.scheduleNo 8 113, .ip, false, 44),
  (.scheduleNo 8 114, .ip, false, 52),
  (.scheduleNo 8 115, .ip, false, 4),
  (.scheduleNo 8 116, .ip, false, 4),
  (.scheduleNo 8 117, .ip, false, 4),
  (.scheduleNo 8 118, .ip, false, 24),
  (.scheduleNo 8 119, .ip, false, 12),
  (.scheduleNo 8 12, .ip, false, 4),
  (.scheduleNo 8 120, .ip, false, 4),
  (.scheduleNo 8 121, .ip, false, 40),
  (.scheduleNo 8 122, .ip, false, 4),
  (.scheduleNo 8 123, .ip, false, 52)
]
example : g280.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g280.map (fun (_, _, _, n) => n)).sum = 536 := by decide +kernel
example : (g280.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g280.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 0 := by decide +kernel
example : (g280.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 536 := by decide +kernel
private def g320 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 8 124, .ip, false, 4),
  (.scheduleNo 8 125, .ip, false, 4),
  (.scheduleNo 8 126, .ip, false, 4),
  (.scheduleNo 8 127, .ip, false, 4),
  (.scheduleNo 8 128, .ip, false, 4),
  (.scheduleNo 8 129, .ip, false, 4),
  (.scheduleNo 8 13, .ip, false, 4),
  (.scheduleNo 8 130, .ip, false, 16),
  (.scheduleNo 8 131, .ip, false, 28),
  (.scheduleNo 8 132, .ip, false, 68),
  (.scheduleNo 8 14, .vat14, false, 4),
  (.scheduleNo 8 15, .ip, false, 20),
  (.scheduleNo 8 16, .ip, false, 116),
  (.scheduleNo 8 17, .ip, false, 20),
  (.scheduleNo 8 18, .ip, false, 48),
  (.scheduleNo 8 19, .ip, false, 4),
  (.scheduleNo 8 2, .ip, false, 24),
  (.scheduleNo 8 20, .ip, false, 24),
  (.scheduleNo 8 21, .ip, false, 24),
  (.scheduleNo 8 22, .ip, false, 4),
  (.scheduleNo 8 23, .ip, false, 52),
  (.scheduleNo 8 24, .ip, false, 80),
  (.scheduleNo 8 25, .ip, false, 24),
  (.scheduleNo 8 26, .ip, false, 4),
  (.scheduleNo 8 27, .ip, false, 4),
  (.scheduleNo 8 28, .ip, false, 16),
  (.scheduleNo 8 29, .ip, false, 48),
  (.scheduleNo 8 3, .ip, false, 12),
  (.scheduleNo 8 30, .ip, false, 16),
  (.scheduleNo 8 31, .ip, false, 32),
  (.scheduleNo 8 32, .ip, false, 36),
  (.scheduleNo 8 33, .ip, false, 32),
  (.scheduleNo 8 34, .ip, false, 40),
  (.scheduleNo 8 35, .ip, false, 44),
  (.scheduleNo 8 36, .ip, false, 16),
  (.scheduleNo 8 37, .ip, false, 16),
  (.scheduleNo 8 38, .ip, false, 4),
  (.scheduleNo 8 39, .ip, false, 56),
  (.scheduleNo 8 4, .ip, false, 4),
  (.scheduleNo 8 40, .ip, false, 12)
]
example : g320.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g320.map (fun (_, _, _, n) => n)).sum = 976 := by decide +kernel
example : (g320.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g320.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 4 := by decide +kernel
example : (g320.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 972 := by decide +kernel
private def g360 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 8 41, .ip, false, 4),
  (.scheduleNo 8 42, .ip, false, 4),
  (.scheduleNo 8 43, .ip, false, 4),
  (.scheduleNo 8 44, .ip, false, 28),
  (.scheduleNo 8 45, .ip, false, 20),
  (.scheduleNo 8 46, .ip, false, 32),
  (.scheduleNo 8 47, .ip, false, 16),
  (.scheduleNo 8 48, .ip, false, 28),
  (.scheduleNo 8 49, .ip, false, 16),
  (.scheduleNo 8 5, .ip, false, 4),
  (.scheduleNo 8 50, .ip, false, 20),
  (.scheduleNo 8 51, .ip, false, 20),
  (.scheduleNo 8 52, .ip, false, 4),
  (.scheduleNo 8 53, .ip, false, 32),
  (.scheduleNo 8 54, .ip, false, 4),
  (.scheduleNo 8 55, .ip, false, 4),
  (.scheduleNo 8 56, .ip, false, 4),
  (.scheduleNo 8 57, .ip, false, 4),
  (.scheduleNo 8 58, .ip, false, 16),
  (.scheduleNo 8 59, .ip, false, 40),
  (.scheduleNo 8 6, .ip, false, 16),
  (.scheduleNo 8 60, .ip, false, 44),
  (.scheduleNo 8 61, .ip, false, 4),
  (.scheduleNo 8 62, .ip, false, 12),
  (.scheduleNo 8 63, .ip, false, 48),
  (.scheduleNo 8 64, .ip, false, 24),
  (.scheduleNo 8 65, .ip, false, 4),
  (.scheduleNo 8 66, .ip, false, 4),
  (.scheduleNo 8 67, .ip, false, 24),
  (.scheduleNo 8 68, .ip, false, 4),
  (.scheduleNo 8 69, .ip, false, 48),
  (.scheduleNo 8 7, .ip, false, 28),
  (.scheduleNo 8 70, .ip, false, 4),
  (.scheduleNo 8 71, .ip, false, 16),
  (.scheduleNo 8 72, .ip, false, 32),
  (.scheduleNo 8 73, .ip, false, 12),
  (.scheduleNo 8 74, .ip, false, 20),
  (.scheduleNo 8 75, .ip, false, 36),
  (.scheduleNo 8 76, .ip, false, 4),
  (.scheduleNo 8 77, .ip, false, 4)
]
example : g360.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g360.map (fun (_, _, _, n) => n)).sum = 692 := by decide +kernel
example : (g360.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g360.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 0 := by decide +kernel
example : (g360.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 692 := by decide +kernel
private def g400 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 8 78, .ip, false, 4),
  (.scheduleNo 8 79, .ip, false, 32),
  (.scheduleNo 8 8, .ip, false, 4),
  (.scheduleNo 8 80, .ip, false, 16),
  (.scheduleNo 8 81, .ip, false, 40),
  (.scheduleNo 8 82, .ip, false, 16),
  (.scheduleNo 8 83, .ip, false, 4),
  (.scheduleNo 8 84, .ip, false, 4),
  (.scheduleNo 8 85, .ip, false, 12),
  (.scheduleNo 8 86, .ip, false, 4),
  (.scheduleNo 8 87, .ip, false, 4),
  (.scheduleNo 8 88, .ip, false, 20),
  (.scheduleNo 8 89, .ip, false, 200),
  (.scheduleNo 8 9, .ip, false, 4),
  (.scheduleNo 8 90, .ip, false, 4),
  (.scheduleNo 8 91, .ip, false, 40),
  (.scheduleNo 8 92, .ip, false, 4),
  (.scheduleNo 8 93, .ip, false, 4),
  (.scheduleNo 8 94, .ip, false, 144),
  (.scheduleNo 8 95, .ip, false, 64),
  (.scheduleNo 8 96, .ip, false, 16),
  (.scheduleNo 8 97, .ip, false, 92),
  (.scheduleNo 8 98, .ip, false, 12),
  (.scheduleNo 8 99, .ip, false, 12),
  (.scheduleNo 9 0, .ip, false, 4),
  (.scheduleNo 9 1, .ip, false, 4),
  (.scheduleNo 9 2, .ip, false, 4),
  (.scheduleNo 9 3, .ip, false, 28),
  (.scheduleNo 9 4, .ip, false, 4),
  (.scheduleNo 9 5, .ip, false, 16),
  (.scheduleNo 9 6, .ip, false, 24),
  (.scheduleNo 9 7, .ip, false, 4),
  (.scheduleNo 9 8, .ip, false, 12),
  (.scheduleNo 9 9, .ip, false, 4),
  (.sectionNo 1, .ip, false, 4),
  (.sectionNo 10, .preference, false, 68),
  (.sectionNo 11, .ip, false, 80),
  (.sectionNo 12, .ip, false, 44),
  (.sectionNo 13, .dumping, false, 40),
  (.sectionNo 14, .ip, false, 40)
]
example : g400.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g400.map (fun (_, _, _, n) => n)).sum = 1136 := by decide +kernel
example : (g400.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g400.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 108 := by decide +kernel
example : (g400.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 1028 := by decide +kernel
private def g440 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 15, .preference, false, 28),
  (.sectionNo 16, .ip, false, 44),
  (.sectionNo 17, .ip, false, 80),
  (.sectionNo 18, .ip, false, 40),
  (.sectionNo 19, .ip, false, 68),
  (.sectionNo 2, .ip, false, 4),
  (.sectionNo 20, .ip, false, 28),
  (.sectionNo 21, .ip, false, 68),
  (.sectionNo 22, .ip, false, 40),
  (.sectionNo 23, .ip, false, 100),
  (.sectionNo 24, .ip, false, 56),
  (.sectionNo 27, .ip, false, 20),
  (.sectionNo 28, .ip, false, 32),
  (.sectionNo 29, .ip, false, 20),
  (.sectionNo 3, .ip, false, 72),
  (.sectionNo 30, .ip, false, 12),
  (.sectionNo 31, .ip, false, 72),
  (.sectionNo 32, .ip, false, 124),
  (.sectionNo 33, .ip, false, 88),
  (.sectionNo 34, .ip, false, 68),
  (.sectionNo 35, .ip, false, 56),
  (.sectionNo 36, .ip, false, 104),
  (.sectionNo 37, .ip, false, 84),
  (.sectionNo 38, .ip, false, 4),
  (.sectionNo 4, .ip, false, 84),
  (.sectionNo 41, .ip, false, 24),
  (.sectionNo 42, .ip, false, 76),
  (.sectionNo 43, .ip, false, 4),
  (.sectionNo 47, .ip, false, 24),
  (.sectionNo 5, .ip, false, 28),
  (.sectionNo 50, .ip, false, 4),
  (.sectionNo 6, .ip, false, 84),
  (.sectionNo 7, .ip, false, 48),
  (.sectionNo 8, .ip, false, 80),
  (.sectionNo 9, .ip, false, 24),
  (.specialProcedures, .ip, false, 12),
  (.tariffAndDischarge, .finance23, false, 20),
  (.tariffs, .finance26, false, 8),
  (.tradeRemedies, .remedies23, false, 820),
  (.vatClarification, .vat2021, false, 4)
]
example : g440.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g440.map (fun (_, _, _, n) => n)).sum = 2656 := by decide +kernel
example : (g440.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g440.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 28 := by decide +kernel
example : (g440.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 2628 := by decide +kernel
example : 2168 + 1788 + 1908 + 700 + 564 + 860 + 612 + 536 + 976 + 692 + 1136 + 2656 = 14596 := by decide +kernel
example : 0 + 12 + 32 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 = 44 := by decide +kernel
example : 0 + 1500 + 1904 + 68 + 0 + 0 + 0 + 0 + 4 + 0 + 108 + 28 = 3612 := by decide +kernel
example : 2168 + 288 + 4 + 632 + 564 + 860 + 612 + 536 + 972 + 692 + 1028 + 2628 = 10984 := by decide +kernel
example : rule (.scheduleNo 7 0) = .hold := by decide +kernel
example : rule (.scheduleNo 7 90) = .hold := by decide +kernel
example : rule (.scopeConflict) = .hold := by decide +kernel
example : rule (.sectionNo 25) = .hold := by decide +kernel
example : rule (.sectionNo 26) = .hold := by decide +kernel

example : rule (.scheduleNo 7 9) = .ip ∧ rule (.scheduleNo 7 90) = .hold ∧
    rule (.scheduleNo 7 0) = .hold := by decide +kernel
example : rule (.sectionNo 41) = .ip ∧ rule (.sectionNo 43) = .ip ∧
    rule (.scheduleNo 8 14) = .vat14 := by decide +kernel
example : rule (.scheduleNo 4 29) = .dumping ∧ rule (.scheduleNo 5 29) = .remediesLast ∧
    rule (.scheduleNo 5 22) = .remedies22 := by decide +kernel
example : 14596 + 120 = 14716 ∧ 14716 + 852 = 3892 * 4 := by decide +kernel

open Liability

example : review none = none ∧
    review (some ⟨.free, 3, some 6, true, []⟩) = some [.freeAcceptance 6] ∧
    review (some ⟨.free, 3, none, true, []⟩) = some [] := by decide +kernel
example : review (some ⟨.storage, 5, none, true,
    [.declarationOrSch2 10 false, .otherOfficerRequirement 5]⟩) = some [] := by decide +kernel
example : review (some ⟨.transit, 5, some 6, true, [.declarationOrSch2 10 false,
    .otherOfficerRequirement 11, .declarationOrSch2 8 true]⟩) =
    some [.firstFailure 8] := by decide +kernel
example : review (some ⟨.inward, 5, none, false, [.otherOfficerRequirement 7]⟩) =
    some [.noEntitlement 5, .firstFailure 7] := by decide +kernel
example : review (some ⟨.temporaryAdmission, 5, some 8, true, [.otherOfficerRequirement 10]⟩) =
    some [.reducedAcceptance 8, .furtherWithCredit 10] := by decide +kernel
example : review (some ⟨.authorisedUse, 5, some 8, false, []⟩) =
    some [.normalAcceptance 8] := by decide +kernel
example : review (some ⟨.authorisedUse, 5, some 3, true, []⟩) = none ∧
    review (some ⟨.temporaryAdmission, 1, some 4, true,
      [.otherOfficerRequirement 8, .otherOfficerRequirement 9]⟩) = none := by decide +kernel
example : withinCap 500 [200, 300] ∧ ¬withinCap 500 [200, 301] := by decide +kernel

end UKLaw.CheckedCrossBorderTrade2018
