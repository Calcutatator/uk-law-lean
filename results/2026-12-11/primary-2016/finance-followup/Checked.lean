import UKLaw.Legislation.FinanceFollowup2016
open Std.Time UKLaw.Legislation.FinanceFollowup2016 UKLaw.Interpretation.ProvisionLifecycle
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace UKLaw.CheckedFinance2016
def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
example : start .amendments = .fullyStartedBy ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 4, 1, by decide +kernel⟩] = start .amendments := by decide +kernel
example : start .assetPenalty = .wholeStarted ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 4, 1, by decide +kernel⟩] [] = start .assetPenalty := by decide +kernel
example : start .defaultDay = .wholeStarted ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 9, 15, by decide +kernel⟩] [] = start .defaultDay := by decide +kernel
example : start .earlierAmendment = .fullyStartedBy ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 9, 15, by decide +kernel⟩] = start .earlierAmendment := by decide +kernel
example : start .facilitation = .fullyStartedBy ⟨2017, 1, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 1, 1, by decide +kernel⟩] = start .facilitation := by decide +kernel
example : start .facilitationAll = .wholeStarted ⟨2017, 1, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2017, 1, 1, by decide +kernel⟩] [] = start .facilitationAll := by decide +kernel
example : start .gifts = .fullyStartedBy ⟨2016, 11, 14, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 11, 14, by decide +kernel⟩] = start .gifts := by decide +kernel
example : start .levyErrors = .fullyStartedBy ⟨2017, 4, 6, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 4, 6, by decide +kernel⟩] = start .levyErrors := by decide +kernel
example : start .nextDay = .fullyStartedBy ⟨2016, 9, 16, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 9, 16, by decide +kernel⟩] = start .nextDay := by decide +kernel
example : start .offences = .fullyStartedBy ⟨2017, 10, 7, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 10, 7, by decide +kernel⟩] = start .offences := by decide +kernel
example : start .offshoreChanges = .fullyStartedBy ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 11, 16, by decide +kernel⟩] = start .offshoreChanges := by decide +kernel
example : start .oil = .fullyStartedBy ⟨2016, 11, 14, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 11, 14, by decide +kernel⟩] = start .oil := by decide +kernel
example : start .pensionRegulations = .fullyStartedBy ⟨2024, 11, 18, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2024, 11, 18, by decide +kernel⟩] = start .pensionRegulations := by decide +kernel
example : start .pensions = .fullyStartedBy ⟨2016, 9, 15, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 9, 15, by decide +kernel⟩] = start .pensions := by decide +kernel
example : start .scottishRates = .fullyStartedBy ⟨2016, 11, 30, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 11, 30, by decide +kernel⟩] = start .scottishRates := by decide +kernel
example : start .serialChanges = .fullyStartedBy ⟨2018, 1, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2018, 1, 1, by decide +kernel⟩] = start .serialChanges := by decide +kernel
example : start .simplification = .wholeStarted ⟨2016, 11, 28, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [⟨2016, 11, 28, by decide +kernel⟩] [] = start .simplification := by decide +kernel
example : start .stagedPenalty = .fullyStartedBy ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 4, 1, by decide +kernel⟩] = start .stagedPenalty := by decide +kernel
example : start .tobacco = .fullyStartedBy ⟨2016, 12, 6, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2016, 12, 6, by decide +kernel⟩] = start .tobacco := by decide +kernel
example : start .tobaccoMixed = .fullyStartedBy ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 4, 1, by decide +kernel⟩] = start .tobaccoMixed := by decide +kernel
example : start .vehicle = .fullyStartedBy ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readStart snapshot .insidePublishedExtent [] [⟨2017, 4, 1, by decide +kernel⟩] = start .vehicle := by decide +kernel
private def g0 : List (Subject × Rule × Bool × Nat) := [
  (.offshore, .offshoreChanges, false, 68),
  (.pensionChanges, .pensionRegulations, false, 52),
  (.scheduleNo 1 0, .defaultDay, false, 4),
  (.scheduleNo 1 1, .defaultDay, false, 12),
  (.scheduleNo 1 10, .defaultDay, false, 4),
  (.scheduleNo 1 11, .defaultDay, false, 32),
  (.scheduleNo 1 12, .defaultDay, false, 20),
  (.scheduleNo 1 13, .defaultDay, false, 4),
  (.scheduleNo 1 14, .defaultDay, false, 4),
  (.scheduleNo 1 15, .defaultDay, false, 4),
  (.scheduleNo 1 16, .defaultDay, false, 4),
  (.scheduleNo 1 17, .defaultDay, false, 4),
  (.scheduleNo 1 18, .defaultDay, false, 12),
  (.scheduleNo 1 19, .defaultDay, false, 4),
  (.scheduleNo 1 2, .defaultDay, false, 4),
  (.scheduleNo 1 20, .defaultDay, false, 12),
  (.scheduleNo 1 21, .defaultDay, false, 4),
  (.scheduleNo 1 22, .defaultDay, false, 4),
  (.scheduleNo 1 23, .defaultDay, false, 4),
  (.scheduleNo 1 24, .defaultDay, false, 12),
  (.scheduleNo 1 25, .defaultDay, false, 4),
  (.scheduleNo 1 26, .defaultDay, false, 12),
  (.scheduleNo 1 27, .defaultDay, false, 4),
  (.scheduleNo 1 28, .defaultDay, false, 4),
  (.scheduleNo 1 29, .defaultDay, false, 16),
  (.scheduleNo 1 3, .defaultDay, false, 4),
  (.scheduleNo 1 30, .defaultDay, false, 28),
  (.scheduleNo 1 31, .defaultDay, false, 4),
  (.scheduleNo 1 32, .defaultDay, false, 16),
  (.scheduleNo 1 33, .defaultDay, false, 20),
  (.scheduleNo 1 34, .defaultDay, false, 4),
  (.scheduleNo 1 35, .defaultDay, false, 4),
  (.scheduleNo 1 36, .defaultDay, false, 4),
  (.scheduleNo 1 37, .defaultDay, false, 16),
  (.scheduleNo 1 38, .defaultDay, false, 16),
  (.scheduleNo 1 39, .defaultDay, false, 44),
  (.scheduleNo 1 4, .defaultDay, false, 12),
  (.scheduleNo 1 40, .defaultDay, false, 20),
  (.scheduleNo 1 41, .defaultDay, false, 24),
  (.scheduleNo 1 42, .defaultDay, false, 24)
]
example : g0.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g0.map (fun (_, _, _, n) => n)).sum = 548 := by decide +kernel
example : (g0.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g0.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 428 := by decide +kernel
example : (g0.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 120 := by decide +kernel
private def g40 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 1 43, .defaultDay, false, 4),
  (.scheduleNo 1 44, .defaultDay, false, 16),
  (.scheduleNo 1 45, .defaultDay, false, 4),
  (.scheduleNo 1 46, .defaultDay, false, 4),
  (.scheduleNo 1 47, .defaultDay, false, 4),
  (.scheduleNo 1 48, .defaultDay, false, 4),
  (.scheduleNo 1 49, .defaultDay, false, 4),
  (.scheduleNo 1 5, .defaultDay, false, 4),
  (.scheduleNo 1 50, .defaultDay, false, 4),
  (.scheduleNo 1 51, .defaultDay, false, 84),
  (.scheduleNo 1 52, .defaultDay, false, 44),
  (.scheduleNo 1 53, .defaultDay, false, 4),
  (.scheduleNo 1 54, .defaultDay, false, 12),
  (.scheduleNo 1 55, .defaultDay, false, 4),
  (.scheduleNo 1 56, .defaultDay, false, 4),
  (.scheduleNo 1 57, .defaultDay, false, 32),
  (.scheduleNo 1 58, .defaultDay, false, 28),
  (.scheduleNo 1 59, .defaultDay, false, 4),
  (.scheduleNo 1 6, .defaultDay, false, 4),
  (.scheduleNo 1 60, .defaultDay, false, 12),
  (.scheduleNo 1 61, .defaultDay, false, 16),
  (.scheduleNo 1 62, .defaultDay, false, 4),
  (.scheduleNo 1 63, .defaultDay, false, 216),
  (.scheduleNo 1 64, .defaultDay, false, 4),
  (.scheduleNo 1 65, .defaultDay, false, 32),
  (.scheduleNo 1 66, .defaultDay, false, 52),
  (.scheduleNo 1 67, .defaultDay, false, 4),
  (.scheduleNo 1 68, .defaultDay, false, 32),
  (.scheduleNo 1 69, .defaultDay, false, 12),
  (.scheduleNo 1 7, .defaultDay, false, 12),
  (.scheduleNo 1 70, .defaultDay, false, 4),
  (.scheduleNo 1 71, .defaultDay, false, 12),
  (.scheduleNo 1 72, .defaultDay, false, 12),
  (.scheduleNo 1 73, .defaultDay, false, 112),
  (.scheduleNo 1 8, .defaultDay, false, 4),
  (.scheduleNo 1 9, .defaultDay, false, 4),
  (.scheduleNo 10 0, .defaultDay, false, 4),
  (.scheduleNo 10 1, .defaultDay, false, 4),
  (.scheduleNo 10 10, .defaultDay, false, 12),
  (.scheduleNo 10 11, .defaultDay, false, 12)
]
example : g40.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g40.map (fun (_, _, _, n) => n)).sum = 844 := by decide +kernel
example : (g40.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g40.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 844 := by decide +kernel
example : (g40.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g80 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 10 12, .defaultDay, false, 12),
  (.scheduleNo 10 13, .defaultDay, false, 12),
  (.scheduleNo 10 14, .defaultDay, false, 12),
  (.scheduleNo 10 15, .defaultDay, false, 4),
  (.scheduleNo 10 16, .defaultDay, false, 4),
  (.scheduleNo 10 17, .defaultDay, false, 4),
  (.scheduleNo 10 18, .defaultDay, false, 12),
  (.scheduleNo 10 19, .defaultDay, false, 4),
  (.scheduleNo 10 2, .defaultDay, false, 4),
  (.scheduleNo 10 20, .defaultDay, false, 4),
  (.scheduleNo 10 21, .defaultDay, false, 12),
  (.scheduleNo 10 22, .defaultDay, false, 12),
  (.scheduleNo 10 23, .defaultDay, false, 20),
  (.scheduleNo 10 24, .defaultDay, false, 20),
  (.scheduleNo 10 25, .defaultDay, false, 4),
  (.scheduleNo 10 3, .defaultDay, false, 12),
  (.scheduleNo 10 4, .defaultDay, false, 12),
  (.scheduleNo 10 5, .defaultDay, false, 12),
  (.scheduleNo 10 6, .defaultDay, false, 4),
  (.scheduleNo 10 7, .defaultDay, false, 12),
  (.scheduleNo 10 8, .defaultDay, false, 12),
  (.scheduleNo 10 9, .defaultDay, false, 4),
  (.scheduleNo 11 0, .defaultDay, false, 4),
  (.scheduleNo 11 1, .defaultDay, false, 4),
  (.scheduleNo 11 2, .defaultDay, false, 4),
  (.scheduleNo 11 3, .defaultDay, false, 4),
  (.scheduleNo 11 4, .defaultDay, false, 12),
  (.scheduleNo 11 5, .defaultDay, false, 4),
  (.scheduleNo 12 0, .defaultDay, false, 4),
  (.scheduleNo 12 1, .defaultDay, false, 4),
  (.scheduleNo 12 2, .defaultDay, false, 12),
  (.scheduleNo 12 3, .defaultDay, false, 4),
  (.scheduleNo 12 4, .defaultDay, false, 4),
  (.scheduleNo 12 5, .defaultDay, false, 4),
  (.scheduleNo 13 0, .defaultDay, false, 4),
  (.scheduleNo 13 1, .defaultDay, false, 4),
  (.scheduleNo 13 2, .defaultDay, false, 4),
  (.scheduleNo 13 3, .defaultDay, false, 4),
  (.scheduleNo 13 4, .defaultDay, false, 4),
  (.scheduleNo 13 5, .defaultDay, false, 4)
]
example : g80.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g80.map (fun (_, _, _, n) => n)).sum = 296 := by decide +kernel
example : (g80.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g80.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 296 := by decide +kernel
example : (g80.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g120 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 13 6, .defaultDay, false, 24),
  (.scheduleNo 14 0, .defaultDay, false, 4),
  (.scheduleNo 14 1, .defaultDay, false, 12),
  (.scheduleNo 14 2, .defaultDay, false, 4),
  (.scheduleNo 14 3, .defaultDay, false, 4),
  (.scheduleNo 15 0, .defaultDay, false, 4),
  (.scheduleNo 15 1, .defaultDay, false, 4),
  (.scheduleNo 15 10, .defaultDay, false, 4),
  (.scheduleNo 15 11, .defaultDay, false, 12),
  (.scheduleNo 15 12, .defaultDay, false, 48),
  (.scheduleNo 15 2, .defaultDay, false, 16),
  (.scheduleNo 15 3, .defaultDay, false, 28),
  (.scheduleNo 15 4, .defaultDay, false, 12),
  (.scheduleNo 15 5, .defaultDay, false, 4),
  (.scheduleNo 15 6, .defaultDay, false, 4),
  (.scheduleNo 15 7, .defaultDay, false, 24),
  (.scheduleNo 15 8, .defaultDay, false, 4),
  (.scheduleNo 15 9, .defaultDay, false, 4),
  (.scheduleNo 16 0, .defaultDay, false, 4),
  (.scheduleNo 16 1, .defaultDay, false, 4),
  (.scheduleNo 16 10, .defaultDay, false, 12),
  (.scheduleNo 16 11, .defaultDay, false, 4),
  (.scheduleNo 16 12, .defaultDay, false, 16),
  (.scheduleNo 16 13, .defaultDay, false, 4),
  (.scheduleNo 16 14, .defaultDay, false, 24),
  (.scheduleNo 16 15, .defaultDay, false, 40),
  (.scheduleNo 16 2, .defaultDay, false, 4),
  (.scheduleNo 16 3, .defaultDay, false, 4),
  (.scheduleNo 16 4, .defaultDay, false, 4),
  (.scheduleNo 16 5, .defaultDay, false, 4),
  (.scheduleNo 16 6, .defaultDay, false, 4),
  (.scheduleNo 16 7, .defaultDay, false, 32),
  (.scheduleNo 16 8, .defaultDay, false, 12),
  (.scheduleNo 16 9, .defaultDay, false, 32),
  (.scheduleNo 17 0, .oil, false, 4),
  (.scheduleNo 17 1, .oil, false, 4),
  (.scheduleNo 17 10, .oil, false, 4),
  (.scheduleNo 17 11, .oil, false, 4),
  (.scheduleNo 17 12, .oil, false, 4),
  (.scheduleNo 17 13, .oil, false, 4)
]
example : g120.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g120.map (fun (_, _, _, n) => n)).sum = 444 := by decide +kernel
example : (g120.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g120.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 420 := by decide +kernel
example : (g120.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 24 := by decide +kernel
private def g160 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 17 14, .defaultDay, false, 12),
  (.scheduleNo 17 2, .oil, false, 4),
  (.scheduleNo 17 3, .oil, false, 4),
  (.scheduleNo 17 4, .oil, false, 4),
  (.scheduleNo 17 5, .oil, false, 12),
  (.scheduleNo 17 6, .oil, false, 12),
  (.scheduleNo 17 7, .oil, false, 20),
  (.scheduleNo 17 8, .oil, false, 4),
  (.scheduleNo 17 9, .oil, false, 4),
  (.scheduleNo 18 0, .defaultDay, false, 4),
  (.scheduleNo 18 1, .defaultDay, false, 44),
  (.scheduleNo 18 10, .defaultDay, false, 60),
  (.scheduleNo 18 11, .defaultDay, false, 12),
  (.scheduleNo 18 12, .defaultDay, false, 24),
  (.scheduleNo 18 13, .defaultDay, false, 48),
  (.scheduleNo 18 14, .defaultDay, false, 100),
  (.scheduleNo 18 15, .defaultDay, false, 100),
  (.scheduleNo 18 16, .defaultDay, false, 68),
  (.scheduleNo 18 17, .defaultDay, false, 104),
  (.scheduleNo 18 18, .defaultDay, false, 108),
  (.scheduleNo 18 19, .defaultDay, false, 124),
  (.scheduleNo 18 2, .defaultDay, false, 44),
  (.scheduleNo 18 20, .defaultDay, false, 96),
  (.scheduleNo 18 21, .defaultDay, false, 36),
  (.scheduleNo 18 22, .defaultDay, false, 40),
  (.scheduleNo 18 23, .defaultDay, false, 12),
  (.scheduleNo 18 24, .defaultDay, false, 52),
  (.scheduleNo 18 25, .defaultDay, false, 40),
  (.scheduleNo 18 26, .defaultDay, false, 20),
  (.scheduleNo 18 27, .defaultDay, false, 4),
  (.scheduleNo 18 28, .defaultDay, false, 4),
  (.scheduleNo 18 29, .defaultDay, false, 44),
  (.scheduleNo 18 3, .defaultDay, false, 16),
  (.scheduleNo 18 30, .defaultDay, false, 28),
  (.scheduleNo 18 31, .defaultDay, false, 16),
  (.scheduleNo 18 32, .defaultDay, false, 48),
  (.scheduleNo 18 33, .defaultDay, false, 52),
  (.scheduleNo 18 34, .defaultDay, false, 20),
  (.scheduleNo 18 35, .defaultDay, false, 24),
  (.scheduleNo 18 36, .defaultDay, false, 68)
]
example : g160.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g160.map (fun (_, _, _, n) => n)).sum = 1536 := by decide +kernel
example : (g160.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g160.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1472 := by decide +kernel
example : (g160.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 64 := by decide +kernel
private def g200 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 18 37, .defaultDay, false, 12),
  (.scheduleNo 18 38, .defaultDay, false, 44),
  (.scheduleNo 18 39, .defaultDay, false, 16),
  (.scheduleNo 18 4, .defaultDay, false, 4),
  (.scheduleNo 18 4, .defaultDay, true, 44),
  (.scheduleNo 18 40, .defaultDay, false, 16),
  (.scheduleNo 18 41, .defaultDay, false, 48),
  (.scheduleNo 18 42, .defaultDay, false, 48),
  (.scheduleNo 18 43, .defaultDay, false, 32),
  (.scheduleNo 18 44, .defaultDay, false, 12),
  (.scheduleNo 18 45, .defaultDay, false, 16),
  (.scheduleNo 18 46, .defaultDay, false, 64),
  (.scheduleNo 18 47, .defaultDay, false, 28),
  (.scheduleNo 18 48, .defaultDay, false, 48),
  (.scheduleNo 18 49, .defaultDay, false, 28),
  (.scheduleNo 18 5, .defaultDay, false, 48),
  (.scheduleNo 18 50, .defaultDay, false, 36),
  (.scheduleNo 18 51, .defaultDay, false, 96),
  (.scheduleNo 18 52, .defaultDay, false, 64),
  (.scheduleNo 18 53, .defaultDay, false, 12),
  (.scheduleNo 18 54, .defaultDay, false, 12),
  (.scheduleNo 18 55, .defaultDay, false, 112),
  (.scheduleNo 18 56, .defaultDay, false, 24),
  (.scheduleNo 18 57, .defaultDay, false, 28),
  (.scheduleNo 18 58, .defaultDay, false, 28),
  (.scheduleNo 18 59, .defaultDay, false, 12),
  (.scheduleNo 18 6, .defaultDay, false, 32),
  (.scheduleNo 18 60, .defaultDay, false, 12),
  (.scheduleNo 18 61, .defaultDay, false, 16),
  (.scheduleNo 18 62, .defaultDay, false, 4),
  (.scheduleNo 18 63, .defaultDay, false, 4),
  (.scheduleNo 18 64, .defaultDay, false, 72),
  (.scheduleNo 18 65, .defaultDay, false, 28),
  (.scheduleNo 18 7, .defaultDay, false, 32),
  (.scheduleNo 18 8, .defaultDay, false, 36),
  (.scheduleNo 18 9, .defaultDay, false, 16),
  (.scheduleNo 19 0, .defaultDay, false, 4),
  (.scheduleNo 19 1, .defaultDay, false, 4),
  (.scheduleNo 19 10, .defaultDay, false, 64),
  (.scheduleNo 19 11, .defaultDay, false, 12)
]
example : g200.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g200.map (fun (_, _, _, n) => n)).sum = 1268 := by decide +kernel
example : (g200.map (fun (_, _, h, n) => if h then n else 0)).sum = 44 := by decide +kernel
example : (g200.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1268 := by decide +kernel
example : (g200.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g240 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 19 12, .defaultDay, false, 36),
  (.scheduleNo 19 13, .defaultDay, false, 16),
  (.scheduleNo 19 14, .defaultDay, false, 20),
  (.scheduleNo 19 15, .defaultDay, false, 64),
  (.scheduleNo 19 16, .defaultDay, false, 76),
  (.scheduleNo 19 17, .defaultDay, false, 56),
  (.scheduleNo 19 18, .defaultDay, false, 48),
  (.scheduleNo 19 19, .defaultDay, false, 68),
  (.scheduleNo 19 2, .defaultDay, false, 12),
  (.scheduleNo 19 20, .defaultDay, false, 16),
  (.scheduleNo 19 21, .defaultDay, false, 48),
  (.scheduleNo 19 22, .defaultDay, false, 60),
  (.scheduleNo 19 23, .defaultDay, false, 36),
  (.scheduleNo 19 24, .defaultDay, false, 48),
  (.scheduleNo 19 25, .defaultDay, false, 24),
  (.scheduleNo 19 26, .defaultDay, false, 12),
  (.scheduleNo 19 27, .defaultDay, false, 4),
  (.scheduleNo 19 28, .defaultDay, false, 32),
  (.scheduleNo 19 29, .defaultDay, false, 28),
  (.scheduleNo 19 3, .defaultDay, false, 20),
  (.scheduleNo 19 30, .defaultDay, false, 32),
  (.scheduleNo 19 31, .defaultDay, false, 20),
  (.scheduleNo 19 32, .defaultDay, false, 24),
  (.scheduleNo 19 33, .defaultDay, false, 16),
  (.scheduleNo 19 34, .defaultDay, false, 20),
  (.scheduleNo 19 35, .defaultDay, false, 16),
  (.scheduleNo 19 36, .defaultDay, false, 44),
  (.scheduleNo 19 37, .defaultDay, false, 32),
  (.scheduleNo 19 38, .defaultDay, false, 36),
  (.scheduleNo 19 39, .defaultDay, false, 28),
  (.scheduleNo 19 4, .defaultDay, false, 12),
  (.scheduleNo 19 40, .defaultDay, false, 12),
  (.scheduleNo 19 41, .defaultDay, false, 60),
  (.scheduleNo 19 42, .defaultDay, false, 40),
  (.scheduleNo 19 43, .defaultDay, false, 28),
  (.scheduleNo 19 44, .defaultDay, false, 52),
  (.scheduleNo 19 45, .defaultDay, false, 44),
  (.scheduleNo 19 46, .defaultDay, false, 92),
  (.scheduleNo 19 47, .defaultDay, false, 56),
  (.scheduleNo 19 48, .defaultDay, false, 4)
]
example : g240.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g240.map (fun (_, _, _, n) => n)).sum = 1392 := by decide +kernel
example : (g240.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g240.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1392 := by decide +kernel
example : (g240.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g280 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 19 49, .defaultDay, false, 84),
  (.scheduleNo 19 5, .defaultDay, false, 56),
  (.scheduleNo 19 50, .defaultDay, false, 44),
  (.scheduleNo 19 51, .defaultDay, false, 44),
  (.scheduleNo 19 52, .defaultDay, false, 100),
  (.scheduleNo 19 53, .defaultDay, false, 4),
  (.scheduleNo 19 54, .defaultDay, false, 4),
  (.scheduleNo 19 55, .defaultDay, false, 12),
  (.scheduleNo 19 6, .defaultDay, false, 28),
  (.scheduleNo 19 7, .defaultDay, false, 16),
  (.scheduleNo 19 8, .defaultDay, false, 52),
  (.scheduleNo 19 9, .defaultDay, false, 4),
  (.scheduleNo 2 0, .defaultDay, false, 4),
  (.scheduleNo 2 1, .defaultDay, false, 4),
  (.scheduleNo 2 2, .defaultDay, false, 4),
  (.scheduleNo 2 3, .defaultDay, false, 4),
  (.scheduleNo 2 4, .defaultDay, false, 20),
  (.scheduleNo 20 0, .facilitationAll, false, 4),
  (.scheduleNo 20 1, .facilitationAll, false, 136),
  (.scheduleNo 20 10, .facilitationAll, false, 68),
  (.scheduleNo 20 11, .facilitationAll, false, 4),
  (.scheduleNo 20 12, .facilitationAll, false, 12),
  (.scheduleNo 20 13, .facilitationAll, false, 20),
  (.scheduleNo 20 14, .facilitationAll, false, 40),
  (.scheduleNo 20 15, .facilitationAll, false, 12),
  (.scheduleNo 20 16, .facilitationAll, false, 16),
  (.scheduleNo 20 17, .facilitationAll, false, 12),
  (.scheduleNo 20 18, .facilitationAll, false, 12),
  (.scheduleNo 20 19, .facilitationAll, false, 24),
  (.scheduleNo 20 2, .facilitationAll, false, 88),
  (.scheduleNo 20 20, .facilitationAll, false, 20),
  (.scheduleNo 20 21, .facilitationAll, false, 4),
  (.scheduleNo 20 22, .facilitationAll, false, 112),
  (.scheduleNo 20 23, .facilitationAll, false, 16),
  (.scheduleNo 20 3, .facilitationAll, false, 44),
  (.scheduleNo 20 4, .facilitationAll, false, 40),
  (.scheduleNo 20 5, .facilitationAll, false, 20),
  (.scheduleNo 20 6, .facilitationAll, false, 12),
  (.scheduleNo 20 7, .facilitationAll, false, 56),
  (.scheduleNo 20 8, .facilitationAll, false, 56)
]
example : g280.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g280.map (fun (_, _, _, n) => n)).sum = 1312 := by decide +kernel
example : (g280.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g280.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1312 := by decide +kernel
example : (g280.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g320 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 20 9, .facilitationAll, false, 32),
  (.scheduleNo 21 0, .amendments, false, 4),
  (.scheduleNo 21 1, .amendments, false, 4),
  (.scheduleNo 21 10, .amendments, false, 36),
  (.scheduleNo 21 11, .amendments, false, 4),
  (.scheduleNo 21 12, .amendments, false, 4),
  (.scheduleNo 21 2, .amendments, false, 24),
  (.scheduleNo 21 3, .amendments, false, 4),
  (.scheduleNo 21 4, .amendments, false, 4),
  (.scheduleNo 21 5, .amendments, false, 4),
  (.scheduleNo 21 6, .amendments, false, 24),
  (.scheduleNo 21 7, .amendments, false, 4),
  (.scheduleNo 21 8, .amendments, false, 4),
  (.scheduleNo 21 9, .amendments, false, 4),
  (.scheduleNo 22 0, .stagedPenalty, false, 4),
  (.scheduleNo 22 1, .assetPenalty, false, 20),
  (.scheduleNo 22 10, .assetPenalty, false, 48),
  (.scheduleNo 22 11, .assetPenalty, false, 24),
  (.scheduleNo 22 12, .assetPenalty, false, 20),
  (.scheduleNo 22 13, .assetPenalty, false, 60),
  (.scheduleNo 22 14, .assetPenalty, false, 24),
  (.scheduleNo 22 15, .assetPenalty, false, 56),
  (.scheduleNo 22 16, .assetPenalty, false, 12),
  (.scheduleNo 22 17, .assetPenalty, false, 20),
  (.scheduleNo 22 18, .assetPenalty, false, 40),
  (.scheduleNo 22 19, .assetPenalty, false, 16),
  (.scheduleNo 22 2, .assetPenalty, false, 80),
  (.scheduleNo 22 20, .assetPenalty, false, 36),
  (.scheduleNo 22 21, .assetPenalty, false, 4),
  (.scheduleNo 22 3, .assetPenalty, false, 32),
  (.scheduleNo 22 4, .assetPenalty, false, 32),
  (.scheduleNo 22 5, .assetPenalty, false, 72),
  (.scheduleNo 22 6, .assetPenalty, false, 36),
  (.scheduleNo 22 7, .assetPenalty, false, 28),
  (.scheduleNo 22 8, .stagedPenalty, false, 68),
  (.scheduleNo 22 9, .assetPenalty, false, 32),
  (.scheduleNo 23 1, .defaultDay, false, 4),
  (.scheduleNo 23 2, .defaultDay, false, 4),
  (.scheduleNo 23 3, .defaultDay, false, 4),
  (.scheduleNo 23 4, .defaultDay, false, 4)
]
example : g320.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g320.map (fun (_, _, _, n) => n)).sum = 936 := by decide +kernel
example : (g320.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g320.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 740 := by decide +kernel
example : (g320.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 196 := by decide +kernel
private def g360 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 23 5, .defaultDay, false, 16),
  (.scheduleNo 23 6, .defaultDay, false, 4),
  (.scheduleNo 23 7, .defaultDay, false, 16),
  (.scheduleNo 23 8, .defaultDay, false, 4),
  (.scheduleNo 24 0, .defaultDay, false, 4),
  (.scheduleNo 25 1, .simplification, true, 40),
  (.scheduleNo 25 11, .simplification, true, 8),
  (.scheduleNo 25 2, .simplification, true, 12),
  (.scheduleNo 25 3, .simplification, true, 12),
  (.scheduleNo 25 5, .simplification, true, 36),
  (.scheduleNo 25 9, .simplification, true, 8),
  (.scheduleNo 3 0, .earlierAmendment, false, 4),
  (.scheduleNo 3 1, .earlierAmendment, false, 12),
  (.scheduleNo 3 2, .defaultDay, false, 20),
  (.scheduleNo 3 3, .defaultDay, false, 32),
  (.scheduleNo 3 4, .defaultDay, false, 32),
  (.scheduleNo 3 5, .defaultDay, false, 32),
  (.scheduleNo 3 6, .defaultDay, false, 24),
  (.scheduleNo 3 7, .defaultDay, false, 24),
  (.scheduleNo 3 8, .earlierAmendment, false, 12),
  (.scheduleNo 3 9, .defaultDay, false, 36),
  (.scheduleNo 4 0, .earlierAmendment, false, 4),
  (.scheduleNo 4 1, .defaultDay, false, 28),
  (.scheduleNo 4 10, .defaultDay, false, 64),
  (.scheduleNo 4 11, .defaultDay, false, 24),
  (.scheduleNo 4 12, .defaultDay, false, 4),
  (.scheduleNo 4 13, .defaultDay, false, 28),
  (.scheduleNo 4 14, .defaultDay, false, 156),
  (.scheduleNo 4 15, .defaultDay, false, 84),
  (.scheduleNo 4 16, .defaultDay, false, 92),
  (.scheduleNo 4 17, .defaultDay, false, 88),
  (.scheduleNo 4 18, .defaultDay, false, 96),
  (.scheduleNo 4 19, .defaultDay, false, 16),
  (.scheduleNo 4 2, .defaultDay, false, 32),
  (.scheduleNo 4 20, .defaultDay, false, 4),
  (.scheduleNo 4 21, .defaultDay, false, 4),
  (.scheduleNo 4 22, .defaultDay, false, 12),
  (.scheduleNo 4 23, .defaultDay, false, 12),
  (.scheduleNo 4 24, .defaultDay, false, 40),
  (.scheduleNo 4 25, .defaultDay, false, 48)
]
example : g360.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g360.map (fun (_, _, _, n) => n)).sum = 1224 := by decide +kernel
example : (g360.map (fun (_, _, h, n) => if h then n else 0)).sum = 116 := by decide +kernel
example : (g360.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 1192 := by decide +kernel
example : (g360.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 32 := by decide +kernel
private def g400 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 4 26, .defaultDay, false, 4),
  (.scheduleNo 4 27, .defaultDay, false, 12),
  (.scheduleNo 4 28, .earlierAmendment, false, 20),
  (.scheduleNo 4 29, .defaultDay, false, 12),
  (.scheduleNo 4 3, .defaultDay, false, 20),
  (.scheduleNo 4 30, .defaultDay, false, 4),
  (.scheduleNo 4 31, .defaultDay, false, 52),
  (.scheduleNo 4 4, .defaultDay, false, 132),
  (.scheduleNo 4 5, .defaultDay, false, 12),
  (.scheduleNo 4 6, .defaultDay, false, 4),
  (.scheduleNo 4 7, .defaultDay, false, 4),
  (.scheduleNo 4 8, .defaultDay, false, 28),
  (.scheduleNo 4 9, .defaultDay, false, 92),
  (.scheduleNo 5 0, .nextDay, false, 4),
  (.scheduleNo 5 1, .defaultDay, false, 32),
  (.scheduleNo 5 10, .defaultDay, false, 12),
  (.scheduleNo 5 11, .earlierAmendment, false, 20),
  (.scheduleNo 5 2, .defaultDay, false, 16),
  (.scheduleNo 5 3, .defaultDay, false, 48),
  (.scheduleNo 5 4, .defaultDay, false, 4),
  (.scheduleNo 5 5, .defaultDay, false, 12),
  (.scheduleNo 5 6, .nextDay, false, 44),
  (.scheduleNo 5 7, .defaultDay, false, 16),
  (.scheduleNo 5 8, .defaultDay, false, 24),
  (.scheduleNo 5 9, .defaultDay, false, 4),
  (.scheduleNo 6 0, .defaultDay, false, 4),
  (.scheduleNo 6 1, .defaultDay, false, 12),
  (.scheduleNo 6 10, .defaultDay, false, 16),
  (.scheduleNo 6 11, .defaultDay, false, 4),
  (.scheduleNo 6 12, .defaultDay, false, 12),
  (.scheduleNo 6 13, .defaultDay, false, 4),
  (.scheduleNo 6 14, .defaultDay, false, 4),
  (.scheduleNo 6 15, .defaultDay, false, 4),
  (.scheduleNo 6 16, .defaultDay, false, 4),
  (.scheduleNo 6 17, .defaultDay, false, 20),
  (.scheduleNo 6 18, .defaultDay, false, 4),
  (.scheduleNo 6 19, .defaultDay, false, 12),
  (.scheduleNo 6 2, .defaultDay, false, 4),
  (.scheduleNo 6 20, .defaultDay, false, 32),
  (.scheduleNo 6 21, .defaultDay, false, 12)
]
example : g400.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g400.map (fun (_, _, _, n) => n)).sum = 780 := by decide +kernel
example : (g400.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g400.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 692 := by decide +kernel
example : (g400.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 88 := by decide +kernel
private def g440 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 6 22, .defaultDay, false, 4),
  (.scheduleNo 6 23, .defaultDay, false, 4),
  (.scheduleNo 6 24, .defaultDay, false, 24),
  (.scheduleNo 6 25, .defaultDay, false, 36),
  (.scheduleNo 6 26, .defaultDay, false, 12),
  (.scheduleNo 6 27, .defaultDay, false, 32),
  (.scheduleNo 6 28, .defaultDay, false, 44),
  (.scheduleNo 6 3, .defaultDay, false, 4),
  (.scheduleNo 6 4, .defaultDay, false, 4),
  (.scheduleNo 6 5, .defaultDay, false, 28),
  (.scheduleNo 6 6, .defaultDay, false, 4),
  (.scheduleNo 6 7, .defaultDay, false, 4),
  (.scheduleNo 6 8, .defaultDay, false, 4),
  (.scheduleNo 6 9, .defaultDay, false, 4),
  (.scheduleNo 7 0, .defaultDay, false, 4),
  (.scheduleNo 7 1, .defaultDay, false, 4),
  (.scheduleNo 7 10, .defaultDay, false, 4),
  (.scheduleNo 7 11, .defaultDay, false, 20),
  (.scheduleNo 7 12, .defaultDay, false, 12),
  (.scheduleNo 7 2, .defaultDay, false, 4),
  (.scheduleNo 7 3, .defaultDay, false, 4),
  (.scheduleNo 7 4, .defaultDay, false, 4),
  (.scheduleNo 7 5, .defaultDay, false, 4),
  (.scheduleNo 7 6, .defaultDay, false, 4),
  (.scheduleNo 7 7, .defaultDay, false, 4),
  (.scheduleNo 7 8, .defaultDay, false, 4),
  (.scheduleNo 7 9, .defaultDay, false, 48),
  (.scheduleNo 8 0, .defaultDay, false, 4),
  (.scheduleNo 8 1, .defaultDay, false, 4),
  (.scheduleNo 8 10, .defaultDay, false, 4),
  (.scheduleNo 8 11, .defaultDay, false, 4),
  (.scheduleNo 8 12, .defaultDay, false, 12),
  (.scheduleNo 8 13, .defaultDay, false, 4),
  (.scheduleNo 8 14, .defaultDay, false, 4),
  (.scheduleNo 8 15, .defaultDay, false, 24),
  (.scheduleNo 8 16, .defaultDay, false, 4),
  (.scheduleNo 8 17, .defaultDay, false, 32),
  (.scheduleNo 8 18, .defaultDay, false, 24),
  (.scheduleNo 8 2, .defaultDay, false, 32),
  (.scheduleNo 8 3, .defaultDay, false, 4)
]
example : g440.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g440.map (fun (_, _, _, n) => n)).sum = 484 := by decide +kernel
example : (g440.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g440.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 484 := by decide +kernel
example : (g440.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g480 : List (Subject × Rule × Bool × Nat) := [
  (.scheduleNo 8 4, .defaultDay, false, 4),
  (.scheduleNo 8 5, .defaultDay, false, 24),
  (.scheduleNo 8 6, .defaultDay, false, 12),
  (.scheduleNo 8 7, .defaultDay, false, 4),
  (.scheduleNo 8 8, .defaultDay, false, 4),
  (.scheduleNo 8 9, .defaultDay, false, 4),
  (.scheduleNo 9 0, .defaultDay, false, 4),
  (.scheduleNo 9 1, .defaultDay, false, 4),
  (.scheduleNo 9 10, .defaultDay, false, 16),
  (.scheduleNo 9 11, .defaultDay, false, 4),
  (.scheduleNo 9 12, .defaultDay, false, 16),
  (.scheduleNo 9 13, .defaultDay, false, 40),
  (.scheduleNo 9 14, .defaultDay, false, 16),
  (.scheduleNo 9 15, .defaultDay, false, 4),
  (.scheduleNo 9 16, .defaultDay, false, 4),
  (.scheduleNo 9 17, .defaultDay, false, 4),
  (.scheduleNo 9 18, .defaultDay, false, 4),
  (.scheduleNo 9 19, .defaultDay, false, 16),
  (.scheduleNo 9 2, .defaultDay, false, 4),
  (.scheduleNo 9 20, .defaultDay, false, 20),
  (.scheduleNo 9 21, .defaultDay, false, 24),
  (.scheduleNo 9 22, .defaultDay, false, 4),
  (.scheduleNo 9 23, .defaultDay, false, 24),
  (.scheduleNo 9 24, .defaultDay, false, 20),
  (.scheduleNo 9 3, .defaultDay, false, 4),
  (.scheduleNo 9 4, .defaultDay, false, 36),
  (.scheduleNo 9 5, .defaultDay, false, 4),
  (.scheduleNo 9 6, .defaultDay, false, 4),
  (.scheduleNo 9 7, .defaultDay, false, 20),
  (.scheduleNo 9 8, .defaultDay, false, 4),
  (.scheduleNo 9 9, .defaultDay, false, 4),
  (.sectionNo 1 0, .defaultDay, false, 4),
  (.sectionNo 1 1, .defaultDay, false, 4),
  (.sectionNo 1 2, .defaultDay, false, 16),
  (.sectionNo 10 0, .defaultDay, false, 4),
  (.sectionNo 10 1, .defaultDay, false, 24),
  (.sectionNo 10 2, .defaultDay, false, 4),
  (.sectionNo 100 0, .defaultDay, false, 4),
  (.sectionNo 100 1, .defaultDay, false, 12),
  (.sectionNo 100 2, .defaultDay, false, 4)
]
example : g480.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g480.map (fun (_, _, _, n) => n)).sum = 432 := by decide +kernel
example : (g480.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g480.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 432 := by decide +kernel
example : (g480.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g520 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 100 3, .defaultDay, false, 4),
  (.sectionNo 100 4, .defaultDay, false, 4),
  (.sectionNo 100 5, .defaultDay, false, 12),
  (.sectionNo 100 6, .defaultDay, false, 4),
  (.sectionNo 101 0, .defaultDay, false, 4),
  (.sectionNo 101 1, .defaultDay, false, 12),
  (.sectionNo 101 10, .defaultDay, false, 4),
  (.sectionNo 101 11, .defaultDay, false, 12),
  (.sectionNo 101 12, .defaultDay, false, 4),
  (.sectionNo 101 13, .defaultDay, false, 20),
  (.sectionNo 101 14, .defaultDay, false, 4),
  (.sectionNo 101 15, .defaultDay, false, 4),
  (.sectionNo 101 16, .defaultDay, false, 4),
  (.sectionNo 101 17, .defaultDay, false, 4),
  (.sectionNo 101 18, .defaultDay, false, 4),
  (.sectionNo 101 19, .defaultDay, false, 4),
  (.sectionNo 101 2, .defaultDay, false, 4),
  (.sectionNo 101 3, .defaultDay, false, 4),
  (.sectionNo 101 4, .defaultDay, false, 4),
  (.sectionNo 101 5, .defaultDay, false, 4),
  (.sectionNo 101 6, .defaultDay, false, 12),
  (.sectionNo 101 7, .defaultDay, false, 4),
  (.sectionNo 101 8, .defaultDay, false, 24),
  (.sectionNo 101 9, .defaultDay, false, 4),
  (.sectionNo 102 0, .defaultDay, false, 4),
  (.sectionNo 102 1, .defaultDay, false, 12),
  (.sectionNo 102 10, .defaultDay, false, 4),
  (.sectionNo 102 11, .defaultDay, false, 12),
  (.sectionNo 102 12, .defaultDay, false, 4),
  (.sectionNo 102 13, .defaultDay, false, 20),
  (.sectionNo 102 14, .defaultDay, false, 4),
  (.sectionNo 102 15, .defaultDay, false, 4),
  (.sectionNo 102 16, .defaultDay, false, 4),
  (.sectionNo 102 17, .defaultDay, false, 20),
  (.sectionNo 102 18, .defaultDay, false, 4),
  (.sectionNo 102 19, .defaultDay, false, 4),
  (.sectionNo 102 2, .defaultDay, false, 4),
  (.sectionNo 102 3, .defaultDay, false, 4),
  (.sectionNo 102 4, .defaultDay, false, 4),
  (.sectionNo 102 5, .defaultDay, false, 4)
]
example : g520.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g520.map (fun (_, _, _, n) => n)).sum = 276 := by decide +kernel
example : (g520.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g520.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 276 := by decide +kernel
example : (g520.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g560 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 102 6, .defaultDay, false, 12),
  (.sectionNo 102 7, .defaultDay, false, 4),
  (.sectionNo 102 8, .defaultDay, false, 24),
  (.sectionNo 102 9, .defaultDay, false, 4),
  (.sectionNo 103 0, .defaultDay, false, 4),
  (.sectionNo 103 1, .defaultDay, false, 12),
  (.sectionNo 103 10, .defaultDay, false, 4),
  (.sectionNo 103 2, .defaultDay, false, 4),
  (.sectionNo 103 3, .defaultDay, false, 4),
  (.sectionNo 103 4, .defaultDay, false, 12),
  (.sectionNo 103 5, .defaultDay, false, 4),
  (.sectionNo 103 6, .defaultDay, false, 4),
  (.sectionNo 103 7, .defaultDay, false, 4),
  (.sectionNo 103 8, .defaultDay, false, 24),
  (.sectionNo 103 9, .defaultDay, false, 4),
  (.sectionNo 104 0, .defaultDay, false, 4),
  (.sectionNo 104 1, .defaultDay, false, 4),
  (.sectionNo 104 2, .defaultDay, false, 4),
  (.sectionNo 104 3, .defaultDay, false, 4),
  (.sectionNo 104 4, .defaultDay, false, 4),
  (.sectionNo 104 5, .defaultDay, false, 4),
  (.sectionNo 104 6, .defaultDay, false, 4),
  (.sectionNo 104 7, .defaultDay, false, 4),
  (.sectionNo 104 8, .defaultDay, false, 4),
  (.sectionNo 105 0, .defaultDay, false, 4),
  (.sectionNo 105 1, .defaultDay, false, 4),
  (.sectionNo 105 10, .defaultDay, false, 4),
  (.sectionNo 105 11, .defaultDay, false, 4),
  (.sectionNo 105 12, .defaultDay, false, 4),
  (.sectionNo 105 2, .defaultDay, false, 12),
  (.sectionNo 105 3, .defaultDay, false, 28),
  (.sectionNo 105 4, .defaultDay, false, 20),
  (.sectionNo 105 5, .defaultDay, false, 16),
  (.sectionNo 105 6, .defaultDay, false, 4),
  (.sectionNo 105 7, .defaultDay, false, 12),
  (.sectionNo 105 8, .defaultDay, false, 4),
  (.sectionNo 105 9, .defaultDay, false, 16),
  (.sectionNo 106 0, .defaultDay, false, 4),
  (.sectionNo 106 1, .defaultDay, false, 4),
  (.sectionNo 106 2, .defaultDay, false, 4)
]
example : g560.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g560.map (fun (_, _, _, n) => n)).sum = 304 := by decide +kernel
example : (g560.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g560.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 304 := by decide +kernel
example : (g560.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g600 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 107 0, .defaultDay, false, 4),
  (.sectionNo 107 1, .defaultDay, false, 36),
  (.sectionNo 107 2, .defaultDay, false, 4),
  (.sectionNo 107 3, .defaultDay, false, 4),
  (.sectionNo 108 0, .defaultDay, false, 4),
  (.sectionNo 108 1, .defaultDay, false, 4),
  (.sectionNo 108 2, .defaultDay, false, 4),
  (.sectionNo 108 3, .defaultDay, false, 4),
  (.sectionNo 108 4, .defaultDay, false, 16),
  (.sectionNo 108 5, .defaultDay, false, 4),
  (.sectionNo 108 6, .defaultDay, false, 4),
  (.sectionNo 108 7, .defaultDay, false, 4),
  (.sectionNo 108 8, .defaultDay, false, 4),
  (.sectionNo 109 0, .defaultDay, false, 4),
  (.sectionNo 109 1, .defaultDay, false, 16),
  (.sectionNo 109 2, .defaultDay, false, 4),
  (.sectionNo 11 0, .defaultDay, false, 4),
  (.sectionNo 11 1, .defaultDay, false, 4),
  (.sectionNo 11 2, .defaultDay, false, 4),
  (.sectionNo 11 3, .defaultDay, false, 4),
  (.sectionNo 11 4, .defaultDay, false, 4),
  (.sectionNo 110 0, .defaultDay, false, 4),
  (.sectionNo 110 1, .defaultDay, false, 16),
  (.sectionNo 110 2, .defaultDay, false, 4),
  (.sectionNo 111 0, .defaultDay, false, 4),
  (.sectionNo 111 1, .defaultDay, false, 12),
  (.sectionNo 111 2, .defaultDay, false, 12),
  (.sectionNo 111 3, .defaultDay, false, 4),
  (.sectionNo 112 0, .defaultDay, false, 4),
  (.sectionNo 113 0, .levyErrors, false, 4),
  (.sectionNo 113 10, .defaultDay, false, 4),
  (.sectionNo 113 11, .defaultDay, false, 12),
  (.sectionNo 113 12, .defaultDay, false, 4),
  (.sectionNo 113 13, .defaultDay, false, 4),
  (.sectionNo 113 14, .defaultDay, false, 4),
  (.sectionNo 113 15, .defaultDay, false, 4),
  (.sectionNo 113 16, .defaultDay, false, 4),
  (.sectionNo 113 17, .defaultDay, false, 4),
  (.sectionNo 113 18, .defaultDay, false, 4),
  (.sectionNo 113 5, .defaultDay, false, 4)
]
example : g600.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g600.map (fun (_, _, _, n) => n)).sum = 252 := by decide +kernel
example : (g600.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g600.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 248 := by decide +kernel
example : (g600.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 4 := by decide +kernel
private def g640 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 113 6, .defaultDay, false, 4),
  (.sectionNo 113 7, .defaultDay, false, 4),
  (.sectionNo 113 8, .defaultDay, false, 4),
  (.sectionNo 113 9, .defaultDay, false, 4),
  (.sectionNo 114 0, .defaultDay, false, 4),
  (.sectionNo 114 1, .defaultDay, false, 4),
  (.sectionNo 114 2, .defaultDay, false, 16),
  (.sectionNo 114 3, .defaultDay, false, 4),
  (.sectionNo 115 0, .defaultDay, false, 4),
  (.sectionNo 116 0, .defaultDay, false, 4),
  (.sectionNo 117 0, .defaultDay, false, 4),
  (.sectionNo 118 0, .defaultDay, false, 4),
  (.sectionNo 118 1, .defaultDay, false, 12),
  (.sectionNo 118 2, .defaultDay, false, 28),
  (.sectionNo 118 3, .defaultDay, false, 16),
  (.sectionNo 118 4, .defaultDay, false, 4),
  (.sectionNo 118 5, .defaultDay, false, 12),
  (.sectionNo 118 6, .defaultDay, false, 4),
  (.sectionNo 118 7, .defaultDay, false, 4),
  (.sectionNo 119 0, .defaultDay, false, 4),
  (.sectionNo 119 1, .defaultDay, false, 12),
  (.sectionNo 119 2, .defaultDay, false, 4),
  (.sectionNo 119 3, .defaultDay, false, 12),
  (.sectionNo 12 0, .defaultDay, false, 4),
  (.sectionNo 120 0, .defaultDay, false, 4),
  (.sectionNo 120 1, .defaultDay, false, 4),
  (.sectionNo 120 2, .defaultDay, false, 4),
  (.sectionNo 121 0, .defaultDay, false, 4),
  (.sectionNo 121 1, .defaultDay, false, 12),
  (.sectionNo 121 2, .defaultDay, false, 4),
  (.sectionNo 121 3, .defaultDay, false, 4),
  (.sectionNo 121 4, .defaultDay, false, 4),
  (.sectionNo 122 0, .defaultDay, false, 4),
  (.sectionNo 123 0, .defaultDay, false, 4),
  (.sectionNo 123 1, .defaultDay, false, 4),
  (.sectionNo 123 10, .defaultDay, false, 4),
  (.sectionNo 123 11, .defaultDay, false, 4),
  (.sectionNo 123 12, .defaultDay, false, 4),
  (.sectionNo 123 2, .defaultDay, false, 4),
  (.sectionNo 123 3, .defaultDay, false, 16)
]
example : g640.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g640.map (fun (_, _, _, n) => n)).sum = 260 := by decide +kernel
example : (g640.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g640.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 260 := by decide +kernel
example : (g640.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g680 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 123 4, .defaultDay, false, 4),
  (.sectionNo 123 5, .defaultDay, false, 4),
  (.sectionNo 123 6, .defaultDay, false, 16),
  (.sectionNo 123 7, .defaultDay, false, 4),
  (.sectionNo 123 8, .defaultDay, false, 12),
  (.sectionNo 123 9, .defaultDay, false, 4),
  (.sectionNo 124 0, .defaultDay, false, 4),
  (.sectionNo 124 1, .defaultDay, false, 4),
  (.sectionNo 124 2, .defaultDay, false, 4),
  (.sectionNo 124 3, .defaultDay, false, 4),
  (.sectionNo 124 4, .defaultDay, false, 12),
  (.sectionNo 125 0, .defaultDay, false, 4),
  (.sectionNo 126 0, .defaultDay, false, 4),
  (.sectionNo 126 1, .defaultDay, false, 4),
  (.sectionNo 126 2, .defaultDay, false, 12),
  (.sectionNo 126 3, .defaultDay, false, 4),
  (.sectionNo 126 4, .defaultDay, false, 4),
  (.sectionNo 126 5, .defaultDay, false, 4),
  (.sectionNo 126 6, .defaultDay, false, 12),
  (.sectionNo 127 0, .defaultDay, false, 4),
  (.sectionNo 127 1, .defaultDay, false, 4),
  (.sectionNo 127 10, .defaultDay, false, 4),
  (.sectionNo 127 11, .defaultDay, false, 4),
  (.sectionNo 127 12, .defaultDay, false, 4),
  (.sectionNo 127 13, .defaultDay, false, 12),
  (.sectionNo 127 14, .defaultDay, false, 12),
  (.sectionNo 127 15, .defaultDay, false, 16),
  (.sectionNo 127 16, .defaultDay, false, 4),
  (.sectionNo 127 2, .defaultDay, false, 4),
  (.sectionNo 127 3, .defaultDay, false, 28),
  (.sectionNo 127 4, .defaultDay, false, 24),
  (.sectionNo 127 5, .defaultDay, false, 4),
  (.sectionNo 127 6, .defaultDay, false, 12),
  (.sectionNo 127 7, .defaultDay, false, 12),
  (.sectionNo 127 8, .defaultDay, false, 4),
  (.sectionNo 127 9, .defaultDay, false, 4),
  (.sectionNo 128 0, .defaultDay, false, 4),
  (.sectionNo 128 1, .defaultDay, false, 4),
  (.sectionNo 128 10, .defaultDay, false, 4),
  (.sectionNo 128 2, .defaultDay, false, 4)
]
example : g680.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g680.map (fun (_, _, _, n) => n)).sum = 292 := by decide +kernel
example : (g680.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g680.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 292 := by decide +kernel
example : (g680.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g720 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 128 3, .defaultDay, false, 4),
  (.sectionNo 128 4, .defaultDay, false, 4),
  (.sectionNo 128 5, .defaultDay, false, 4),
  (.sectionNo 128 6, .defaultDay, false, 12),
  (.sectionNo 128 7, .defaultDay, false, 16),
  (.sectionNo 128 8, .defaultDay, false, 4),
  (.sectionNo 128 9, .defaultDay, false, 12),
  (.sectionNo 129 0, .defaultDay, false, 4),
  (.sectionNo 129 1, .defaultDay, false, 4),
  (.sectionNo 129 2, .defaultDay, false, 24),
  (.sectionNo 129 3, .defaultDay, false, 4),
  (.sectionNo 129 4, .defaultDay, false, 4),
  (.sectionNo 129 5, .defaultDay, false, 4),
  (.sectionNo 13 0, .defaultDay, false, 4),
  (.sectionNo 13 1, .defaultDay, false, 4),
  (.sectionNo 13 2, .defaultDay, false, 4),
  (.sectionNo 13 3, .defaultDay, false, 4),
  (.sectionNo 13 4, .defaultDay, false, 4),
  (.sectionNo 13 5, .defaultDay, false, 4),
  (.sectionNo 130 0, .defaultDay, false, 4),
  (.sectionNo 130 1, .defaultDay, false, 4),
  (.sectionNo 130 2, .defaultDay, false, 4),
  (.sectionNo 130 3, .defaultDay, false, 4),
  (.sectionNo 130 4, .defaultDay, false, 4),
  (.sectionNo 131 0, .defaultDay, false, 4),
  (.sectionNo 131 1, .defaultDay, false, 4),
  (.sectionNo 131 10, .defaultDay, false, 4),
  (.sectionNo 131 2, .defaultDay, false, 16),
  (.sectionNo 131 3, .defaultDay, false, 4),
  (.sectionNo 131 4, .defaultDay, false, 4),
  (.sectionNo 131 5, .defaultDay, false, 4),
  (.sectionNo 131 6, .defaultDay, false, 24),
  (.sectionNo 131 7, .defaultDay, false, 12),
  (.sectionNo 131 8, .defaultDay, false, 12),
  (.sectionNo 131 9, .defaultDay, false, 4),
  (.sectionNo 132 0, .defaultDay, false, 12),
  (.sectionNo 133 0, .defaultDay, false, 12),
  (.sectionNo 134 0, .defaultDay, false, 4),
  (.sectionNo 134 1, .defaultDay, false, 4),
  (.sectionNo 134 2, .defaultDay, false, 4)
]
example : g720.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g720.map (fun (_, _, _, n) => n)).sum = 272 := by decide +kernel
example : (g720.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g720.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 272 := by decide +kernel
example : (g720.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g760 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 134 3, .defaultDay, false, 4),
  (.sectionNo 134 4, .defaultDay, false, 4),
  (.sectionNo 134 5, .defaultDay, false, 4),
  (.sectionNo 134 6, .defaultDay, false, 4),
  (.sectionNo 134 7, .defaultDay, false, 4),
  (.sectionNo 135 0, .defaultDay, false, 4),
  (.sectionNo 135 1, .defaultDay, false, 4),
  (.sectionNo 135 10, .defaultDay, false, 12),
  (.sectionNo 135 11, .defaultDay, false, 4),
  (.sectionNo 135 12, .defaultDay, false, 4),
  (.sectionNo 135 2, .defaultDay, false, 4),
  (.sectionNo 135 3, .defaultDay, false, 12),
  (.sectionNo 135 4, .defaultDay, false, 4),
  (.sectionNo 135 5, .defaultDay, false, 4),
  (.sectionNo 135 6, .defaultDay, false, 20),
  (.sectionNo 135 7, .defaultDay, false, 4),
  (.sectionNo 135 8, .defaultDay, false, 12),
  (.sectionNo 135 9, .defaultDay, false, 12),
  (.sectionNo 136 0, .defaultDay, false, 4),
  (.sectionNo 136 1, .defaultDay, false, 4),
  (.sectionNo 136 2, .defaultDay, false, 4),
  (.sectionNo 136 3, .defaultDay, false, 12),
  (.sectionNo 136 4, .defaultDay, false, 12),
  (.sectionNo 136 5, .defaultDay, false, 4),
  (.sectionNo 136 6, .defaultDay, false, 4),
  (.sectionNo 136 7, .defaultDay, false, 4),
  (.sectionNo 136 8, .defaultDay, false, 4),
  (.sectionNo 137 0, .defaultDay, false, 4),
  (.sectionNo 137 1, .defaultDay, false, 4),
  (.sectionNo 137 2, .defaultDay, false, 4),
  (.sectionNo 137 3, .defaultDay, false, 4),
  (.sectionNo 137 4, .defaultDay, false, 4),
  (.sectionNo 137 5, .defaultDay, false, 4),
  (.sectionNo 137 6, .defaultDay, false, 4),
  (.sectionNo 138 0, .defaultDay, false, 4),
  (.sectionNo 138 1, .defaultDay, false, 4),
  (.sectionNo 138 2, .defaultDay, false, 16),
  (.sectionNo 138 3, .defaultDay, false, 4),
  (.sectionNo 138 4, .defaultDay, false, 16),
  (.sectionNo 138 5, .defaultDay, false, 4)
]
example : g760.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g760.map (fun (_, _, _, n) => n)).sum = 248 := by decide +kernel
example : (g760.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g760.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 248 := by decide +kernel
example : (g760.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g800 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 138 6, .defaultDay, false, 12),
  (.sectionNo 139 0, .defaultDay, false, 4),
  (.sectionNo 139 1, .defaultDay, false, 4),
  (.sectionNo 139 2, .defaultDay, false, 12),
  (.sectionNo 139 3, .defaultDay, false, 4),
  (.sectionNo 139 4, .defaultDay, false, 16),
  (.sectionNo 139 5, .defaultDay, false, 12),
  (.sectionNo 14 0, .defaultDay, false, 4),
  (.sectionNo 14 1, .defaultDay, false, 4),
  (.sectionNo 14 2, .defaultDay, false, 4),
  (.sectionNo 14 3, .defaultDay, false, 4),
  (.sectionNo 14 4, .defaultDay, false, 4),
  (.sectionNo 14 5, .defaultDay, false, 4),
  (.sectionNo 14 6, .defaultDay, false, 4),
  (.sectionNo 14 7, .defaultDay, false, 4),
  (.sectionNo 140 0, .defaultDay, false, 4),
  (.sectionNo 140 1, .defaultDay, false, 4),
  (.sectionNo 140 2, .defaultDay, false, 4),
  (.sectionNo 140 3, .defaultDay, false, 4),
  (.sectionNo 140 4, .defaultDay, false, 4),
  (.sectionNo 141 0, .defaultDay, false, 4),
  (.sectionNo 141 1, .defaultDay, false, 4),
  (.sectionNo 141 2, .defaultDay, false, 4),
  (.sectionNo 141 3, .defaultDay, false, 12),
  (.sectionNo 141 4, .defaultDay, false, 16),
  (.sectionNo 141 5, .defaultDay, false, 16),
  (.sectionNo 142 0, .defaultDay, false, 4),
  (.sectionNo 142 1, .defaultDay, false, 4),
  (.sectionNo 142 2, .defaultDay, false, 4),
  (.sectionNo 142 3, .defaultDay, false, 12),
  (.sectionNo 142 4, .defaultDay, false, 4),
  (.sectionNo 143 0, .defaultDay, false, 4),
  (.sectionNo 143 1, .defaultDay, false, 4),
  (.sectionNo 143 2, .defaultDay, false, 4),
  (.sectionNo 143 3, .defaultDay, false, 12),
  (.sectionNo 143 4, .defaultDay, false, 4),
  (.sectionNo 144 1, .defaultDay, false, 12),
  (.sectionNo 144 3, .defaultDay, false, 4),
  (.sectionNo 145 0, .defaultDay, false, 4),
  (.sectionNo 145 1, .defaultDay, false, 4)
]
example : g800.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g800.map (fun (_, _, _, n) => n)).sum = 252 := by decide +kernel
example : (g800.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g800.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 252 := by decide +kernel
example : (g800.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g840 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 145 2, .defaultDay, false, 4),
  (.sectionNo 146 0, .defaultDay, false, 4),
  (.sectionNo 146 1, .defaultDay, false, 4),
  (.sectionNo 146 2, .defaultDay, false, 4),
  (.sectionNo 147 0, .defaultDay, false, 4),
  (.sectionNo 147 1, .defaultDay, false, 4),
  (.sectionNo 147 2, .defaultDay, false, 4),
  (.sectionNo 148 0, .defaultDay, false, 4),
  (.sectionNo 148 1, .defaultDay, false, 12),
  (.sectionNo 148 2, .defaultDay, false, 4),
  (.sectionNo 149 0, .defaultDay, false, 4),
  (.sectionNo 149 1, .defaultDay, false, 12),
  (.sectionNo 149 2, .defaultDay, false, 4),
  (.sectionNo 15 0, .defaultDay, false, 4),
  (.sectionNo 150 0, .defaultDay, false, 4),
  (.sectionNo 150 1, .defaultDay, false, 4),
  (.sectionNo 150 2, .defaultDay, false, 4),
  (.sectionNo 150 3, .defaultDay, false, 12),
  (.sectionNo 150 4, .defaultDay, false, 4),
  (.sectionNo 150 5, .defaultDay, false, 16),
  (.sectionNo 150 6, .defaultDay, false, 4),
  (.sectionNo 151 0, .vehicle, false, 4),
  (.sectionNo 151 1, .vehicle, false, 4),
  (.sectionNo 151 2, .vehicle, false, 4),
  (.sectionNo 151 3, .vehicle, false, 4),
  (.sectionNo 151 4, .defaultDay, false, 4),
  (.sectionNo 152 0, .defaultDay, false, 4),
  (.sectionNo 152 1, .defaultDay, false, 4),
  (.sectionNo 152 2, .defaultDay, false, 4),
  (.sectionNo 153 0, .defaultDay, false, 4),
  (.sectionNo 153 1, .defaultDay, false, 4),
  (.sectionNo 153 2, .defaultDay, false, 4),
  (.sectionNo 153 3, .defaultDay, false, 4),
  (.sectionNo 153 4, .defaultDay, false, 4),
  (.sectionNo 154 0, .earlierAmendment, false, 4),
  (.sectionNo 154 1, .earlierAmendment, false, 4),
  (.sectionNo 154 2, .defaultDay, false, 4),
  (.sectionNo 155 0, .earlierAmendment, false, 4),
  (.sectionNo 155 1, .earlierAmendment, false, 4),
  (.sectionNo 155 2, .earlierAmendment, false, 4)
]
example : g840.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g840.map (fun (_, _, _, n) => n)).sum = 196 := by decide +kernel
example : (g840.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g840.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 160 := by decide +kernel
example : (g840.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 36 := by decide +kernel
private def g880 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 155 3, .earlierAmendment, false, 4),
  (.sectionNo 155 4, .defaultDay, false, 4),
  (.sectionNo 156 0, .defaultDay, false, 4),
  (.sectionNo 156 1, .defaultDay, false, 4),
  (.sectionNo 156 2, .defaultDay, false, 4),
  (.sectionNo 156 3, .defaultDay, false, 4),
  (.sectionNo 157 0, .defaultDay, false, 4),
  (.sectionNo 157 1, .defaultDay, false, 4),
  (.sectionNo 157 10, .defaultDay, false, 4),
  (.sectionNo 157 11, .defaultDay, false, 4),
  (.sectionNo 157 12, .defaultDay, false, 4),
  (.sectionNo 157 13, .defaultDay, false, 4),
  (.sectionNo 157 14, .defaultDay, false, 4),
  (.sectionNo 157 15, .defaultDay, false, 12),
  (.sectionNo 157 16, .defaultDay, false, 4),
  (.sectionNo 157 17, .defaultDay, false, 4),
  (.sectionNo 157 18, .defaultDay, false, 4),
  (.sectionNo 157 19, .defaultDay, false, 4),
  (.sectionNo 157 2, .defaultDay, false, 4),
  (.sectionNo 157 20, .defaultDay, false, 4),
  (.sectionNo 157 21, .defaultDay, false, 16),
  (.sectionNo 157 22, .defaultDay, false, 4),
  (.sectionNo 157 23, .defaultDay, false, 4),
  (.sectionNo 157 24, .defaultDay, false, 4),
  (.sectionNo 157 25, .defaultDay, false, 4),
  (.sectionNo 157 26, .defaultDay, false, 4),
  (.sectionNo 157 27, .defaultDay, false, 4),
  (.sectionNo 157 28, .defaultDay, false, 4),
  (.sectionNo 157 29, .defaultDay, false, 24),
  (.sectionNo 157 3, .defaultDay, false, 4),
  (.sectionNo 157 30, .defaultDay, false, 4),
  (.sectionNo 157 4, .defaultDay, false, 4),
  (.sectionNo 157 5, .defaultDay, false, 4),
  (.sectionNo 157 6, .defaultDay, false, 4),
  (.sectionNo 157 7, .defaultDay, false, 4),
  (.sectionNo 157 8, .defaultDay, false, 4),
  (.sectionNo 157 9, .defaultDay, false, 4),
  (.sectionNo 158 0, .defaultDay, false, 4),
  (.sectionNo 158 1, .defaultDay, false, 4),
  (.sectionNo 158 10, .defaultDay, false, 12)
]
example : g880.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g880.map (fun (_, _, _, n) => n)).sum = 208 := by decide +kernel
example : (g880.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g880.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 204 := by decide +kernel
example : (g880.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 4 := by decide +kernel
private def g920 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 158 11, .defaultDay, false, 12),
  (.sectionNo 158 12, .defaultDay, false, 4),
  (.sectionNo 158 13, .defaultDay, false, 4),
  (.sectionNo 158 14, .defaultDay, false, 4),
  (.sectionNo 158 15, .defaultDay, false, 4),
  (.sectionNo 158 2, .defaultDay, false, 4),
  (.sectionNo 158 3, .defaultDay, false, 4),
  (.sectionNo 158 4, .defaultDay, false, 4),
  (.sectionNo 158 5, .defaultDay, false, 4),
  (.sectionNo 158 6, .defaultDay, false, 4),
  (.sectionNo 158 7, .defaultDay, false, 4),
  (.sectionNo 158 8, .defaultDay, false, 4),
  (.sectionNo 158 9, .defaultDay, false, 4),
  (.sectionNo 159 0, .defaultDay, false, 4),
  (.sectionNo 16 0, .defaultDay, false, 4),
  (.sectionNo 160 0, .defaultDay, false, 4),
  (.sectionNo 160 1, .defaultDay, false, 4),
  (.sectionNo 160 10, .defaultDay, false, 4),
  (.sectionNo 160 11, .defaultDay, false, 4),
  (.sectionNo 160 12, .defaultDay, false, 4),
  (.sectionNo 160 13, .defaultDay, false, 4),
  (.sectionNo 160 14, .defaultDay, false, 4),
  (.sectionNo 160 15, .defaultDay, false, 20),
  (.sectionNo 160 16, .defaultDay, false, 4),
  (.sectionNo 160 17, .defaultDay, false, 4),
  (.sectionNo 160 18, .defaultDay, false, 4),
  (.sectionNo 160 19, .defaultDay, false, 12),
  (.sectionNo 160 2, .defaultDay, false, 4),
  (.sectionNo 160 20, .defaultDay, false, 12),
  (.sectionNo 160 21, .defaultDay, false, 12),
  (.sectionNo 160 22, .defaultDay, false, 12),
  (.sectionNo 160 23, .defaultDay, false, 16),
  (.sectionNo 160 24, .defaultDay, false, 4),
  (.sectionNo 160 25, .defaultDay, false, 4),
  (.sectionNo 160 3, .defaultDay, false, 4),
  (.sectionNo 160 4, .defaultDay, false, 4),
  (.sectionNo 160 5, .defaultDay, false, 4),
  (.sectionNo 160 6, .defaultDay, false, 4),
  (.sectionNo 160 7, .defaultDay, false, 4),
  (.sectionNo 160 8, .defaultDay, false, 4)
]
example : g920.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g920.map (fun (_, _, _, n) => n)).sum = 228 := by decide +kernel
example : (g920.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g920.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 228 := by decide +kernel
example : (g920.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g960 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 160 9, .defaultDay, false, 20),
  (.sectionNo 161 0, .defaultDay, false, 4),
  (.sectionNo 161 1, .defaultDay, false, 12),
  (.sectionNo 161 2, .defaultDay, false, 4),
  (.sectionNo 161 3, .defaultDay, false, 4),
  (.sectionNo 161 4, .defaultDay, false, 4),
  (.sectionNo 162 0, .facilitation, false, 4),
  (.sectionNo 162 1, .facilitationAll, false, 4),
  (.sectionNo 162 2, .defaultDay, false, 4),
  (.sectionNo 162 3, .defaultDay, false, 16),
  (.sectionNo 163 0, .defaultDay, false, 4),
  (.sectionNo 163 1, .defaultDay, false, 16),
  (.sectionNo 163 2, .defaultDay, false, 4),
  (.sectionNo 163 3, .defaultDay, false, 16),
  (.sectionNo 164 0, .amendments, false, 4),
  (.sectionNo 164 1, .amendments, false, 4),
  (.sectionNo 164 2, .amendments, false, 4),
  (.sectionNo 164 3, .amendments, false, 4),
  (.sectionNo 164 4, .amendments, false, 4),
  (.sectionNo 164 5, .amendments, false, 12),
  (.sectionNo 164 6, .amendments, false, 4),
  (.sectionNo 164 7, .defaultDay, false, 4),
  (.sectionNo 165 0, .defaultDay, false, 4),
  (.sectionNo 165 1, .defaultDay, false, 4),
  (.sectionNo 165 2, .defaultDay, false, 4),
  (.sectionNo 165 3, .defaultDay, false, 16),
  (.sectionNo 166 0, .offences, false, 4),
  (.sectionNo 166 1, .offences, false, 4),
  (.sectionNo 166 2, .defaultDay, false, 4),
  (.sectionNo 166 3, .defaultDay, false, 12),
  (.sectionNo 166 4, .defaultDay, false, 16),
  (.sectionNo 167 0, .defaultDay, false, 4),
  (.sectionNo 167 1, .defaultDay, false, 4),
  (.sectionNo 167 2, .defaultDay, false, 4),
  (.sectionNo 167 3, .defaultDay, false, 4),
  (.sectionNo 167 4, .defaultDay, false, 12),
  (.sectionNo 168 0, .defaultDay, false, 4),
  (.sectionNo 168 1, .defaultDay, false, 4),
  (.sectionNo 168 2, .defaultDay, false, 4),
  (.sectionNo 168 3, .defaultDay, false, 4)
]
example : g960.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g960.map (fun (_, _, _, n) => n)).sum = 268 := by decide +kernel
example : (g960.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g960.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 220 := by decide +kernel
example : (g960.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 48 := by decide +kernel
private def g1000 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 169 0, .defaultDay, false, 4),
  (.sectionNo 169 1, .defaultDay, false, 4),
  (.sectionNo 169 2, .defaultDay, false, 4),
  (.sectionNo 169 3, .defaultDay, false, 4),
  (.sectionNo 169 4, .defaultDay, false, 4),
  (.sectionNo 169 5, .defaultDay, false, 4),
  (.sectionNo 169 6, .defaultDay, false, 4),
  (.sectionNo 169 7, .defaultDay, false, 4),
  (.sectionNo 17 0, .earlierAmendment, false, 4),
  (.sectionNo 17 1, .earlierAmendment, false, 4),
  (.sectionNo 17 2, .earlierAmendment, false, 4),
  (.sectionNo 17 3, .earlierAmendment, false, 4),
  (.sectionNo 17 4, .defaultDay, false, 4),
  (.sectionNo 170 0, .defaultDay, false, 1),
  (.sectionNo 170 1, .defaultDay, false, 3),
  (.sectionNo 170 2, .defaultDay, false, 3),
  (.sectionNo 170 3, .defaultDay, false, 3),
  (.sectionNo 170 4, .defaultDay, false, 3),
  (.sectionNo 170 5, .defaultDay, false, 1),
  (.sectionNo 170 6, .defaultDay, false, 1),
  (.sectionNo 171 0, .defaultDay, false, 1),
  (.sectionNo 171 1, .defaultDay, false, 1),
  (.sectionNo 171 2, .defaultDay, false, 3),
  (.sectionNo 171 3, .defaultDay, false, 3),
  (.sectionNo 171 4, .defaultDay, false, 3),
  (.sectionNo 171 5, .defaultDay, false, 1),
  (.sectionNo 171 6, .defaultDay, false, 1),
  (.sectionNo 172 0, .defaultDay, false, 2),
  (.sectionNo 172 1, .defaultDay, false, 2),
  (.sectionNo 172 2, .defaultDay, false, 6),
  (.sectionNo 172 3, .defaultDay, false, 2),
  (.sectionNo 173 0, .gifts, false, 4),
  (.sectionNo 173 1, .gifts, false, 4),
  (.sectionNo 173 2, .defaultDay, false, 4),
  (.sectionNo 174 0, .defaultDay, false, 4),
  (.sectionNo 174 1, .defaultDay, false, 4),
  (.sectionNo 174 2, .defaultDay, false, 16),
  (.sectionNo 174 3, .defaultDay, false, 4),
  (.sectionNo 174 4, .defaultDay, false, 4),
  (.sectionNo 174 5, .defaultDay, false, 4)
]
example : g1000.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1000.map (fun (_, _, _, n) => n)).sum = 140 := by decide +kernel
example : (g1000.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1000.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 116 := by decide +kernel
example : (g1000.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 24 := by decide +kernel
private def g1040 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 175 0, .defaultDay, false, 4),
  (.sectionNo 175 1, .defaultDay, false, 4),
  (.sectionNo 175 2, .defaultDay, false, 4),
  (.sectionNo 175 3, .defaultDay, false, 16),
  (.sectionNo 175 4, .defaultDay, false, 4),
  (.sectionNo 175 5, .defaultDay, false, 16),
  (.sectionNo 175 6, .defaultDay, false, 4),
  (.sectionNo 176 0, .defaultDay, false, 4),
  (.sectionNo 176 1, .defaultDay, false, 4),
  (.sectionNo 176 2, .defaultDay, false, 4),
  (.sectionNo 177 0, .defaultDay, false, 4),
  (.sectionNo 177 1, .defaultDay, false, 4),
  (.sectionNo 177 2, .defaultDay, false, 16),
  (.sectionNo 177 3, .defaultDay, false, 16),
  (.sectionNo 177 4, .defaultDay, false, 4),
  (.sectionNo 177 5, .defaultDay, false, 4),
  (.sectionNo 178 0, .defaultDay, false, 4),
  (.sectionNo 178 1, .defaultDay, false, 4),
  (.sectionNo 178 2, .defaultDay, false, 4),
  (.sectionNo 178 3, .defaultDay, false, 12),
  (.sectionNo 178 4, .defaultDay, false, 16),
  (.sectionNo 179 0, .tobaccoMixed, false, 4),
  (.sectionNo 179 1, .tobaccoMixed, false, 4),
  (.sectionNo 179 2, .tobacco, false, 12),
  (.sectionNo 179 3, .tobacco, false, 4),
  (.sectionNo 179 4, .tobacco, false, 4),
  (.sectionNo 179 5, .defaultDay, false, 4),
  (.sectionNo 179 6, .defaultDay, false, 4),
  (.sectionNo 18 0, .defaultDay, false, 4),
  (.sectionNo 18 1, .defaultDay, false, 4),
  (.sectionNo 18 10, .defaultDay, false, 4),
  (.sectionNo 18 2, .defaultDay, false, 4),
  (.sectionNo 18 3, .defaultDay, false, 4),
  (.sectionNo 18 4, .defaultDay, false, 4),
  (.sectionNo 18 5, .defaultDay, false, 4),
  (.sectionNo 18 6, .defaultDay, false, 4),
  (.sectionNo 18 7, .defaultDay, false, 4),
  (.sectionNo 18 8, .defaultDay, false, 4),
  (.sectionNo 18 9, .defaultDay, false, 4),
  (.sectionNo 180 0, .defaultDay, false, 4)
]
example : g1040.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1040.map (fun (_, _, _, n) => n)).sum = 236 := by decide +kernel
example : (g1040.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1040.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 208 := by decide +kernel
example : (g1040.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 28 := by decide +kernel
private def g1080 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 180 1, .defaultDay, false, 4),
  (.sectionNo 180 10, .defaultDay, false, 4),
  (.sectionNo 180 11, .defaultDay, false, 4),
  (.sectionNo 180 2, .defaultDay, false, 4),
  (.sectionNo 180 3, .defaultDay, false, 16),
  (.sectionNo 180 4, .defaultDay, false, 12),
  (.sectionNo 180 5, .defaultDay, false, 12),
  (.sectionNo 180 6, .defaultDay, false, 12),
  (.sectionNo 180 7, .defaultDay, false, 4),
  (.sectionNo 180 8, .defaultDay, false, 4),
  (.sectionNo 180 9, .defaultDay, false, 24),
  (.sectionNo 181 0, .defaultDay, false, 4),
  (.sectionNo 181 1, .defaultDay, false, 4),
  (.sectionNo 181 2, .defaultDay, false, 4),
  (.sectionNo 181 3, .defaultDay, false, 4),
  (.sectionNo 181 4, .defaultDay, false, 4),
  (.sectionNo 182 0, .defaultDay, false, 4),
  (.sectionNo 182 1, .defaultDay, false, 4),
  (.sectionNo 182 2, .defaultDay, false, 4),
  (.sectionNo 182 3, .defaultDay, false, 4),
  (.sectionNo 182 4, .defaultDay, false, 4),
  (.sectionNo 182 5, .defaultDay, false, 4),
  (.sectionNo 182 6, .defaultDay, false, 4),
  (.sectionNo 183 0, .defaultDay, false, 4),
  (.sectionNo 183 1, .defaultDay, false, 4),
  (.sectionNo 183 10, .defaultDay, false, 4),
  (.sectionNo 183 11, .defaultDay, false, 4),
  (.sectionNo 183 2, .defaultDay, false, 16),
  (.sectionNo 183 3, .defaultDay, false, 4),
  (.sectionNo 183 4, .defaultDay, false, 44),
  (.sectionNo 183 5, .defaultDay, false, 12),
  (.sectionNo 183 6, .defaultDay, false, 12),
  (.sectionNo 183 7, .defaultDay, false, 4),
  (.sectionNo 183 8, .defaultDay, false, 4),
  (.sectionNo 183 9, .defaultDay, false, 4),
  (.sectionNo 184 1, .simplification, true, 4),
  (.sectionNo 184 2, .simplification, true, 4),
  (.sectionNo 185 1, .simplification, true, 4),
  (.sectionNo 185 2, .simplification, true, 16),
  (.sectionNo 185 3, .simplification, true, 4)
]
example : g1080.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1080.map (fun (_, _, _, n) => n)).sum = 296 := by decide +kernel
example : (g1080.map (fun (_, _, h, n) => if h then n else 0)).sum = 32 := by decide +kernel
example : (g1080.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 296 := by decide +kernel
example : (g1080.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1120 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 186 1, .simplification, true, 4),
  (.sectionNo 186 2, .simplification, true, 12),
  (.sectionNo 186 3, .simplification, true, 4),
  (.sectionNo 186 4, .simplification, true, 12),
  (.sectionNo 186 5, .simplification, true, 4),
  (.sectionNo 187 1, .simplification, true, 4),
  (.sectionNo 187 2, .simplification, true, 4),
  (.sectionNo 187 3, .simplification, true, 12),
  (.sectionNo 187 4, .simplification, true, 4),
  (.sectionNo 187 5, .simplification, true, 12),
  (.sectionNo 188 1, .simplification, true, 4),
  (.sectionNo 188 2, .simplification, true, 12),
  (.sectionNo 188 3, .simplification, true, 4),
  (.sectionNo 189 0, .defaultDay, false, 4),
  (.sectionNo 19 0, .earlierAmendment, false, 4),
  (.sectionNo 19 1, .defaultDay, false, 4),
  (.sectionNo 19 10, .defaultDay, false, 4),
  (.sectionNo 19 2, .defaultDay, false, 4),
  (.sectionNo 19 3, .defaultDay, false, 4),
  (.sectionNo 19 4, .defaultDay, false, 4),
  (.sectionNo 19 5, .earlierAmendment, false, 4),
  (.sectionNo 19 6, .defaultDay, false, 4),
  (.sectionNo 19 7, .defaultDay, false, 4),
  (.sectionNo 19 8, .defaultDay, false, 4),
  (.sectionNo 19 9, .defaultDay, false, 28),
  (.sectionNo 190 0, .defaultDay, false, 4),
  (.sectionNo 191 0, .defaultDay, false, 4),
  (.sectionNo 2 0, .defaultDay, false, 4),
  (.sectionNo 2 1, .defaultDay, false, 4),
  (.sectionNo 2 2, .defaultDay, false, 4),
  (.sectionNo 20 0, .pensions, false, 4),
  (.sectionNo 20 1, .defaultDay, false, 4),
  (.sectionNo 20 2, .pensions, false, 4),
  (.sectionNo 20 3, .pensions, false, 4),
  (.sectionNo 20 4, .pensions, false, 4),
  (.sectionNo 20 5, .pensions, false, 12),
  (.sectionNo 20 6, .defaultDay, false, 12),
  (.sectionNo 21 0, .earlierAmendment, false, 4),
  (.sectionNo 21 1, .earlierAmendment, false, 4),
  (.sectionNo 21 2, .earlierAmendment, false, 4)
]
example : g1120.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1120.map (fun (_, _, _, n) => n)).sum = 240 := by decide +kernel
example : (g1120.map (fun (_, _, h, n) => if h then n else 0)).sum = 92 := by decide +kernel
example : (g1120.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 192 := by decide +kernel
example : (g1120.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 48 := by decide +kernel
private def g1160 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 21 3, .earlierAmendment, false, 4),
  (.sectionNo 21 4, .earlierAmendment, false, 12),
  (.sectionNo 21 5, .earlierAmendment, false, 44),
  (.sectionNo 21 6, .defaultDay, false, 4),
  (.sectionNo 21 7, .defaultDay, false, 4),
  (.sectionNo 21 8, .defaultDay, false, 12),
  (.sectionNo 22 0, .defaultDay, false, 4),
  (.sectionNo 23 0, .defaultDay, false, 4),
  (.sectionNo 23 1, .defaultDay, false, 4),
  (.sectionNo 23 2, .defaultDay, false, 4),
  (.sectionNo 24 0, .defaultDay, false, 4),
  (.sectionNo 24 1, .defaultDay, false, 4),
  (.sectionNo 24 10, .defaultDay, false, 4),
  (.sectionNo 24 11, .defaultDay, false, 4),
  (.sectionNo 24 2, .defaultDay, false, 4),
  (.sectionNo 24 3, .defaultDay, false, 4),
  (.sectionNo 24 4, .defaultDay, false, 4),
  (.sectionNo 24 5, .defaultDay, false, 4),
  (.sectionNo 24 6, .defaultDay, false, 4),
  (.sectionNo 24 7, .defaultDay, false, 4),
  (.sectionNo 24 8, .defaultDay, false, 4),
  (.sectionNo 24 9, .defaultDay, false, 4),
  (.sectionNo 25 0, .defaultDay, false, 4),
  (.sectionNo 25 1, .defaultDay, false, 4),
  (.sectionNo 25 10, .defaultDay, false, 32),
  (.sectionNo 25 11, .defaultDay, false, 40),
  (.sectionNo 25 12, .defaultDay, false, 4),
  (.sectionNo 25 2, .defaultDay, false, 16),
  (.sectionNo 25 3, .defaultDay, false, 4),
  (.sectionNo 25 4, .defaultDay, false, 36),
  (.sectionNo 25 5, .defaultDay, false, 16),
  (.sectionNo 25 6, .defaultDay, false, 12),
  (.sectionNo 25 7, .defaultDay, false, 4),
  (.sectionNo 25 8, .defaultDay, false, 4),
  (.sectionNo 25 9, .defaultDay, false, 4),
  (.sectionNo 26 0, .defaultDay, false, 4),
  (.sectionNo 26 1, .defaultDay, false, 4),
  (.sectionNo 26 2, .defaultDay, false, 4),
  (.sectionNo 27 0, .defaultDay, false, 4),
  (.sectionNo 27 1, .defaultDay, false, 4)
]
example : g1160.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1160.map (fun (_, _, _, n) => n)).sum = 344 := by decide +kernel
example : (g1160.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1160.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 284 := by decide +kernel
example : (g1160.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 60 := by decide +kernel
private def g1200 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 27 2, .defaultDay, false, 12),
  (.sectionNo 27 3, .defaultDay, false, 4),
  (.sectionNo 27 4, .defaultDay, false, 4),
  (.sectionNo 28 0, .defaultDay, false, 4),
  (.sectionNo 28 1, .defaultDay, false, 4),
  (.sectionNo 28 2, .defaultDay, false, 4),
  (.sectionNo 28 3, .defaultDay, false, 32),
  (.sectionNo 28 4, .defaultDay, false, 32),
  (.sectionNo 28 5, .defaultDay, false, 4),
  (.sectionNo 28 6, .defaultDay, false, 4),
  (.sectionNo 29 0, .defaultDay, false, 4),
  (.sectionNo 29 1, .defaultDay, false, 12),
  (.sectionNo 29 2, .defaultDay, false, 12),
  (.sectionNo 29 3, .defaultDay, false, 12),
  (.sectionNo 29 4, .defaultDay, false, 12),
  (.sectionNo 29 5, .defaultDay, false, 12),
  (.sectionNo 29 6, .defaultDay, false, 4),
  (.sectionNo 3 0, .defaultDay, false, 4),
  (.sectionNo 3 1, .defaultDay, false, 4),
  (.sectionNo 3 2, .defaultDay, false, 4),
  (.sectionNo 30 0, .defaultDay, false, 4),
  (.sectionNo 30 1, .defaultDay, false, 24),
  (.sectionNo 30 2, .defaultDay, false, 4),
  (.sectionNo 30 3, .defaultDay, false, 4),
  (.sectionNo 30 4, .defaultDay, false, 12),
  (.sectionNo 30 5, .defaultDay, false, 4),
  (.sectionNo 30 6, .defaultDay, false, 4),
  (.sectionNo 31 0, .defaultDay, false, 4),
  (.sectionNo 31 1, .defaultDay, false, 4),
  (.sectionNo 31 2, .defaultDay, false, 4),
  (.sectionNo 31 3, .defaultDay, false, 4),
  (.sectionNo 31 4, .defaultDay, false, 4),
  (.sectionNo 31 5, .defaultDay, false, 16),
  (.sectionNo 31 6, .defaultDay, false, 4),
  (.sectionNo 31 7, .defaultDay, false, 12),
  (.sectionNo 31 8, .defaultDay, false, 4),
  (.sectionNo 32 0, .defaultDay, false, 4),
  (.sectionNo 32 1, .defaultDay, false, 4),
  (.sectionNo 32 2, .defaultDay, false, 4),
  (.sectionNo 32 3, .defaultDay, false, 4)
]
example : g1200.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1200.map (fun (_, _, _, n) => n)).sum = 312 := by decide +kernel
example : (g1200.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1200.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 312 := by decide +kernel
example : (g1200.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1240 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 32 4, .defaultDay, false, 4),
  (.sectionNo 33 0, .defaultDay, false, 4),
  (.sectionNo 33 1, .defaultDay, false, 4),
  (.sectionNo 33 10, .defaultDay, false, 20),
  (.sectionNo 33 2, .defaultDay, false, 16),
  (.sectionNo 33 3, .defaultDay, false, 12),
  (.sectionNo 33 4, .defaultDay, false, 40),
  (.sectionNo 33 5, .defaultDay, false, 12),
  (.sectionNo 33 6, .defaultDay, false, 20),
  (.sectionNo 33 7, .defaultDay, false, 4),
  (.sectionNo 33 8, .defaultDay, false, 12),
  (.sectionNo 33 9, .defaultDay, false, 12),
  (.sectionNo 34 0, .defaultDay, false, 4),
  (.sectionNo 34 1, .defaultDay, false, 4),
  (.sectionNo 34 2, .defaultDay, false, 4),
  (.sectionNo 34 3, .defaultDay, false, 4),
  (.sectionNo 34 4, .defaultDay, false, 4),
  (.sectionNo 34 5, .defaultDay, false, 4),
  (.sectionNo 34 6, .defaultDay, false, 4),
  (.sectionNo 34 7, .defaultDay, false, 4),
  (.sectionNo 34 8, .defaultDay, false, 12),
  (.sectionNo 34 9, .defaultDay, false, 12),
  (.sectionNo 35 0, .defaultDay, false, 4),
  (.sectionNo 35 1, .defaultDay, false, 4),
  (.sectionNo 35 2, .defaultDay, false, 4),
  (.sectionNo 35 3, .defaultDay, false, 4),
  (.sectionNo 36 0, .defaultDay, false, 4),
  (.sectionNo 36 1, .defaultDay, false, 4),
  (.sectionNo 36 2, .defaultDay, false, 16),
  (.sectionNo 36 3, .defaultDay, false, 4),
  (.sectionNo 36 4, .defaultDay, false, 4),
  (.sectionNo 36 5, .defaultDay, false, 4),
  (.sectionNo 37 0, .defaultDay, false, 4),
  (.sectionNo 37 1, .defaultDay, false, 4),
  (.sectionNo 37 2, .defaultDay, false, 4),
  (.sectionNo 37 3, .defaultDay, false, 4),
  (.sectionNo 37 4, .defaultDay, false, 4),
  (.sectionNo 38 0, .defaultDay, false, 4),
  (.sectionNo 38 1, .defaultDay, false, 4),
  (.sectionNo 38 2, .defaultDay, false, 4)
]
example : g1240.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1240.map (fun (_, _, _, n) => n)).sum = 300 := by decide +kernel
example : (g1240.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1240.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 300 := by decide +kernel
example : (g1240.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1280 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 39 0, .defaultDay, false, 4),
  (.sectionNo 4 0, .defaultDay, false, 4),
  (.sectionNo 4 1, .defaultDay, false, 4),
  (.sectionNo 4 10, .defaultDay, false, 4),
  (.sectionNo 4 11, .defaultDay, false, 12),
  (.sectionNo 4 12, .defaultDay, false, 4),
  (.sectionNo 4 13, .defaultDay, false, 4),
  (.sectionNo 4 14, .defaultDay, false, 16),
  (.sectionNo 4 15, .defaultDay, false, 4),
  (.sectionNo 4 16, .defaultDay, false, 4),
  (.sectionNo 4 17, .defaultDay, false, 4),
  (.sectionNo 4 18, .defaultDay, false, 4),
  (.sectionNo 4 19, .defaultDay, false, 4),
  (.sectionNo 4 2, .defaultDay, false, 4),
  (.sectionNo 4 20, .defaultDay, false, 16),
  (.sectionNo 4 21, .defaultDay, false, 4),
  (.sectionNo 4 3, .defaultDay, false, 16),
  (.sectionNo 4 4, .defaultDay, false, 4),
  (.sectionNo 4 5, .defaultDay, false, 4),
  (.sectionNo 4 6, .defaultDay, false, 4),
  (.sectionNo 4 7, .defaultDay, false, 20),
  (.sectionNo 4 8, .defaultDay, false, 4),
  (.sectionNo 4 9, .defaultDay, false, 4),
  (.sectionNo 40 0, .defaultDay, false, 4),
  (.sectionNo 40 1, .defaultDay, false, 4),
  (.sectionNo 40 2, .defaultDay, false, 4),
  (.sectionNo 40 3, .defaultDay, false, 4),
  (.sectionNo 40 4, .defaultDay, false, 4),
  (.sectionNo 40 5, .defaultDay, false, 4),
  (.sectionNo 40 6, .defaultDay, false, 12),
  (.sectionNo 40 7, .defaultDay, false, 4),
  (.sectionNo 40 8, .defaultDay, false, 4),
  (.sectionNo 41 0, .defaultDay, false, 4),
  (.sectionNo 41 1, .defaultDay, false, 4),
  (.sectionNo 41 2, .defaultDay, false, 4),
  (.sectionNo 41 3, .defaultDay, false, 4),
  (.sectionNo 41 4, .defaultDay, false, 4),
  (.sectionNo 42 0, .defaultDay, false, 4),
  (.sectionNo 42 1, .defaultDay, false, 4),
  (.sectionNo 42 2, .defaultDay, false, 4)
]
example : g1280.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1280.map (fun (_, _, _, n) => n)).sum = 228 := by decide +kernel
example : (g1280.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1280.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 228 := by decide +kernel
example : (g1280.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1320 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 42 3, .defaultDay, false, 4),
  (.sectionNo 42 4, .defaultDay, false, 4),
  (.sectionNo 42 5, .defaultDay, false, 12),
  (.sectionNo 42 6, .defaultDay, false, 4),
  (.sectionNo 42 7, .defaultDay, false, 24),
  (.sectionNo 42 8, .defaultDay, false, 4),
  (.sectionNo 42 9, .defaultDay, false, 20),
  (.sectionNo 43 0, .defaultDay, false, 4),
  (.sectionNo 43 1, .defaultDay, false, 4),
  (.sectionNo 43 2, .defaultDay, false, 4),
  (.sectionNo 43 3, .defaultDay, false, 4),
  (.sectionNo 43 4, .defaultDay, false, 4),
  (.sectionNo 43 5, .defaultDay, false, 4),
  (.sectionNo 43 6, .defaultDay, false, 4),
  (.sectionNo 43 7, .defaultDay, false, 4),
  (.sectionNo 43 8, .defaultDay, false, 12),
  (.sectionNo 44 0, .defaultDay, false, 4),
  (.sectionNo 44 1, .defaultDay, false, 16),
  (.sectionNo 44 2, .defaultDay, false, 4),
  (.sectionNo 44 3, .defaultDay, false, 12),
  (.sectionNo 44 4, .defaultDay, false, 16),
  (.sectionNo 44 5, .defaultDay, false, 4),
  (.sectionNo 44 6, .defaultDay, false, 4),
  (.sectionNo 44 7, .defaultDay, false, 4),
  (.sectionNo 44 8, .defaultDay, false, 4),
  (.sectionNo 45 0, .defaultDay, false, 4),
  (.sectionNo 46 0, .defaultDay, false, 4),
  (.sectionNo 47 0, .defaultDay, false, 4),
  (.sectionNo 47 1, .defaultDay, false, 4),
  (.sectionNo 47 10, .defaultDay, false, 4),
  (.sectionNo 47 11, .defaultDay, false, 20),
  (.sectionNo 47 12, .defaultDay, false, 4),
  (.sectionNo 47 13, .defaultDay, false, 12),
  (.sectionNo 47 14, .defaultDay, false, 12),
  (.sectionNo 47 15, .defaultDay, false, 4),
  (.sectionNo 47 2, .defaultDay, false, 4),
  (.sectionNo 47 3, .defaultDay, false, 12),
  (.sectionNo 47 4, .defaultDay, false, 4),
  (.sectionNo 47 5, .defaultDay, false, 20),
  (.sectionNo 47 6, .defaultDay, false, 12)
]
example : g1320.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1320.map (fun (_, _, _, n) => n)).sum = 308 := by decide +kernel
example : (g1320.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1320.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 308 := by decide +kernel
example : (g1320.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1360 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 47 7, .defaultDay, false, 4),
  (.sectionNo 47 8, .defaultDay, false, 4),
  (.sectionNo 47 9, .defaultDay, false, 12),
  (.sectionNo 48 0, .defaultDay, false, 4),
  (.sectionNo 48 1, .defaultDay, false, 4),
  (.sectionNo 48 2, .defaultDay, false, 12),
  (.sectionNo 48 3, .defaultDay, false, 16),
  (.sectionNo 48 4, .defaultDay, false, 4),
  (.sectionNo 49 0, .defaultDay, false, 4),
  (.sectionNo 5 0, .defaultDay, false, 4),
  (.sectionNo 5 1, .defaultDay, false, 4),
  (.sectionNo 5 10, .defaultDay, false, 4),
  (.sectionNo 5 11, .defaultDay, false, 4),
  (.sectionNo 5 2, .defaultDay, false, 4),
  (.sectionNo 5 3, .defaultDay, false, 20),
  (.sectionNo 5 4, .defaultDay, false, 4),
  (.sectionNo 5 5, .defaultDay, false, 4),
  (.sectionNo 5 6, .defaultDay, false, 12),
  (.sectionNo 5 7, .defaultDay, false, 12),
  (.sectionNo 5 8, .defaultDay, false, 4),
  (.sectionNo 5 9, .defaultDay, false, 28),
  (.sectionNo 50 0, .defaultDay, false, 4),
  (.sectionNo 50 1, .defaultDay, false, 4),
  (.sectionNo 50 2, .defaultDay, false, 4),
  (.sectionNo 50 3, .defaultDay, false, 4),
  (.sectionNo 50 4, .defaultDay, false, 4),
  (.sectionNo 51 0, .defaultDay, false, 4),
  (.sectionNo 51 1, .defaultDay, false, 4),
  (.sectionNo 51 2, .defaultDay, false, 4),
  (.sectionNo 52 0, .defaultDay, false, 4),
  (.sectionNo 52 1, .defaultDay, false, 4),
  (.sectionNo 52 2, .defaultDay, false, 4),
  (.sectionNo 52 3, .defaultDay, false, 4),
  (.sectionNo 52 4, .defaultDay, false, 4),
  (.sectionNo 52 5, .defaultDay, false, 4),
  (.sectionNo 52 6, .defaultDay, false, 4),
  (.sectionNo 52 7, .defaultDay, false, 12),
  (.sectionNo 53 0, .defaultDay, false, 4),
  (.sectionNo 53 1, .defaultDay, false, 4),
  (.sectionNo 53 2, .defaultDay, false, 4)
]
example : g1360.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1360.map (fun (_, _, _, n) => n)).sum = 252 := by decide +kernel
example : (g1360.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1360.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 252 := by decide +kernel
example : (g1360.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1400 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 53 3, .defaultDay, false, 4),
  (.sectionNo 54 0, .defaultDay, false, 4),
  (.sectionNo 55 0, .defaultDay, false, 16),
  (.sectionNo 56 0, .earlierAmendment, false, 4),
  (.sectionNo 56 1, .earlierAmendment, false, 4),
  (.sectionNo 56 10, .earlierAmendment, false, 4),
  (.sectionNo 56 11, .earlierAmendment, false, 4),
  (.sectionNo 56 12, .earlierAmendment, false, 4),
  (.sectionNo 56 13, .earlierAmendment, false, 4),
  (.sectionNo 56 14, .earlierAmendment, false, 12),
  (.sectionNo 56 15, .earlierAmendment, false, 4),
  (.sectionNo 56 2, .earlierAmendment, false, 4),
  (.sectionNo 56 3, .earlierAmendment, false, 4),
  (.sectionNo 56 4, .earlierAmendment, false, 4),
  (.sectionNo 56 5, .earlierAmendment, false, 4),
  (.sectionNo 56 6, .earlierAmendment, false, 4),
  (.sectionNo 56 7, .earlierAmendment, false, 4),
  (.sectionNo 56 8, .earlierAmendment, false, 4),
  (.sectionNo 56 9, .earlierAmendment, false, 12),
  (.sectionNo 57 0, .defaultDay, false, 4),
  (.sectionNo 57 1, .defaultDay, false, 4),
  (.sectionNo 57 2, .defaultDay, false, 4),
  (.sectionNo 57 3, .defaultDay, false, 4),
  (.sectionNo 57 4, .defaultDay, false, 4),
  (.sectionNo 57 5, .defaultDay, false, 4),
  (.sectionNo 57 6, .defaultDay, false, 20),
  (.sectionNo 58 0, .defaultDay, false, 4),
  (.sectionNo 58 1, .defaultDay, false, 4),
  (.sectionNo 58 2, .defaultDay, false, 4),
  (.sectionNo 58 3, .defaultDay, false, 4),
  (.sectionNo 58 4, .defaultDay, false, 12),
  (.sectionNo 58 5, .defaultDay, false, 4),
  (.sectionNo 58 6, .defaultDay, false, 4),
  (.sectionNo 59 0, .defaultDay, false, 4),
  (.sectionNo 59 1, .defaultDay, false, 4),
  (.sectionNo 59 2, .defaultDay, false, 4),
  (.sectionNo 59 3, .defaultDay, false, 12),
  (.sectionNo 59 4, .defaultDay, false, 12),
  (.sectionNo 59 5, .defaultDay, false, 4),
  (.sectionNo 59 6, .defaultDay, false, 12)
]
example : g1400.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1400.map (fun (_, _, _, n) => n)).sum = 236 := by decide +kernel
example : (g1400.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1400.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 156 := by decide +kernel
example : (g1400.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 80 := by decide +kernel
private def g1440 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 6 0, .scottishRates, false, 4),
  (.sectionNo 6 1, .scottishRates, false, 4),
  (.sectionNo 6 10, .scottishRates, false, 12),
  (.sectionNo 6 11, .scottishRates, false, 12),
  (.sectionNo 6 12, .scottishRates, false, 28),
  (.sectionNo 6 13, .scottishRates, false, 4),
  (.sectionNo 6 14, .scottishRates, false, 4),
  (.sectionNo 6 15, .scottishRates, false, 12),
  (.sectionNo 6 16, .scottishRates, false, 4),
  (.sectionNo 6 17, .scottishRates, false, 4),
  (.sectionNo 6 18, .scottishRates, false, 4),
  (.sectionNo 6 19, .scottishRates, false, 4),
  (.sectionNo 6 2, .scottishRates, false, 4),
  (.sectionNo 6 20, .scottishRates, false, 4),
  (.sectionNo 6 21, .scottishRates, false, 4),
  (.sectionNo 6 22, .scottishRates, false, 4),
  (.sectionNo 6 23, .scottishRates, false, 4),
  (.sectionNo 6 24, .defaultDay, false, 12),
  (.sectionNo 6 25, .defaultDay, false, 12),
  (.sectionNo 6 26, .defaultDay, false, 4),
  (.sectionNo 6 27, .defaultDay, false, 4),
  (.sectionNo 6 28, .defaultDay, false, 4),
  (.sectionNo 6 29, .defaultDay, false, 4),
  (.sectionNo 6 3, .scottishRates, false, 4),
  (.sectionNo 6 30, .defaultDay, false, 4),
  (.sectionNo 6 4, .scottishRates, false, 4),
  (.sectionNo 6 5, .scottishRates, false, 12),
  (.sectionNo 6 6, .scottishRates, false, 4),
  (.sectionNo 6 7, .scottishRates, false, 4),
  (.sectionNo 6 8, .scottishRates, false, 12),
  (.sectionNo 6 9, .scottishRates, false, 4),
  (.sectionNo 60 0, .defaultDay, false, 4),
  (.sectionNo 60 1, .defaultDay, false, 4),
  (.sectionNo 60 2, .defaultDay, false, 4),
  (.sectionNo 60 3, .defaultDay, false, 4),
  (.sectionNo 61 0, .defaultDay, false, 4),
  (.sectionNo 61 1, .defaultDay, false, 4),
  (.sectionNo 61 2, .defaultDay, false, 4),
  (.sectionNo 61 3, .defaultDay, false, 4),
  (.sectionNo 61 4, .defaultDay, false, 12)
]
example : g1440.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1440.map (fun (_, _, _, n) => n)).sum = 248 := by decide +kernel
example : (g1440.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1440.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 88 := by decide +kernel
example : (g1440.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 160 := by decide +kernel
private def g1480 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 62 0, .defaultDay, false, 4),
  (.sectionNo 62 1, .defaultDay, false, 4),
  (.sectionNo 62 2, .defaultDay, false, 4),
  (.sectionNo 62 3, .defaultDay, false, 4),
  (.sectionNo 62 4, .defaultDay, false, 4),
  (.sectionNo 62 5, .defaultDay, false, 4),
  (.sectionNo 63 0, .defaultDay, false, 4),
  (.sectionNo 63 1, .defaultDay, false, 4),
  (.sectionNo 63 2, .defaultDay, false, 4),
  (.sectionNo 63 3, .defaultDay, false, 4),
  (.sectionNo 64 0, .defaultDay, false, 4),
  (.sectionNo 64 1, .defaultDay, false, 4),
  (.sectionNo 64 10, .defaultDay, false, 12),
  (.sectionNo 64 11, .defaultDay, false, 4),
  (.sectionNo 64 12, .defaultDay, false, 16),
  (.sectionNo 64 13, .defaultDay, false, 4),
  (.sectionNo 64 14, .defaultDay, false, 4),
  (.sectionNo 64 2, .defaultDay, false, 12),
  (.sectionNo 64 3, .defaultDay, false, 4),
  (.sectionNo 64 4, .defaultDay, false, 20),
  (.sectionNo 64 5, .defaultDay, false, 4),
  (.sectionNo 64 6, .defaultDay, false, 4),
  (.sectionNo 64 7, .defaultDay, false, 4),
  (.sectionNo 64 8, .defaultDay, false, 4),
  (.sectionNo 64 9, .defaultDay, false, 12),
  (.sectionNo 65 0, .defaultDay, false, 4),
  (.sectionNo 65 1, .defaultDay, false, 4),
  (.sectionNo 65 2, .defaultDay, false, 4),
  (.sectionNo 65 3, .defaultDay, false, 4),
  (.sectionNo 65 4, .defaultDay, false, 4),
  (.sectionNo 65 5, .defaultDay, false, 4),
  (.sectionNo 66 0, .defaultDay, false, 4),
  (.sectionNo 67 0, .defaultDay, false, 4),
  (.sectionNo 67 1, .defaultDay, false, 4),
  (.sectionNo 67 2, .defaultDay, false, 12),
  (.sectionNo 67 3, .defaultDay, false, 4),
  (.sectionNo 67 4, .defaultDay, false, 12),
  (.sectionNo 67 5, .defaultDay, false, 4),
  (.sectionNo 68 0, .defaultDay, false, 4),
  (.sectionNo 68 1, .defaultDay, false, 4)
]
example : g1480.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1480.map (fun (_, _, _, n) => n)).sum = 228 := by decide +kernel
example : (g1480.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1480.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 228 := by decide +kernel
example : (g1480.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1520 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 68 2, .defaultDay, false, 4),
  (.sectionNo 68 3, .defaultDay, false, 4),
  (.sectionNo 69 0, .defaultDay, false, 4),
  (.sectionNo 7 0, .defaultDay, false, 4),
  (.sectionNo 7 1, .defaultDay, false, 4),
  (.sectionNo 7 2, .defaultDay, false, 4),
  (.sectionNo 7 3, .defaultDay, false, 4),
  (.sectionNo 7 4, .defaultDay, false, 4),
  (.sectionNo 7 5, .defaultDay, false, 4),
  (.sectionNo 7 6, .defaultDay, false, 12),
  (.sectionNo 7 7, .defaultDay, false, 12),
  (.sectionNo 7 8, .defaultDay, false, 4),
  (.sectionNo 7 9, .defaultDay, false, 4),
  (.sectionNo 70 0, .defaultDay, false, 4),
  (.sectionNo 70 1, .defaultDay, false, 4),
  (.sectionNo 70 10, .defaultDay, false, 4),
  (.sectionNo 70 11, .defaultDay, false, 4),
  (.sectionNo 70 2, .defaultDay, false, 4),
  (.sectionNo 70 3, .defaultDay, false, 4),
  (.sectionNo 70 4, .defaultDay, false, 4),
  (.sectionNo 70 5, .defaultDay, false, 4),
  (.sectionNo 70 6, .defaultDay, false, 12),
  (.sectionNo 70 7, .defaultDay, false, 12),
  (.sectionNo 70 8, .defaultDay, false, 4),
  (.sectionNo 70 9, .defaultDay, false, 4),
  (.sectionNo 71 0, .defaultDay, false, 4),
  (.sectionNo 71 1, .defaultDay, false, 4),
  (.sectionNo 71 2, .defaultDay, false, 4),
  (.sectionNo 71 3, .defaultDay, false, 4),
  (.sectionNo 71 4, .defaultDay, false, 4),
  (.sectionNo 71 5, .defaultDay, false, 4),
  (.sectionNo 71 6, .defaultDay, false, 4),
  (.sectionNo 71 7, .defaultDay, false, 4),
  (.sectionNo 72 0, .defaultDay, false, 4),
  (.sectionNo 72 1, .defaultDay, false, 12),
  (.sectionNo 72 2, .defaultDay, false, 12),
  (.sectionNo 72 3, .defaultDay, false, 4),
  (.sectionNo 72 4, .defaultDay, false, 4),
  (.sectionNo 72 5, .defaultDay, false, 12),
  (.sectionNo 73 0, .defaultDay, false, 4)
]
example : g1520.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1520.map (fun (_, _, _, n) => n)).sum = 216 := by decide +kernel
example : (g1520.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1520.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 216 := by decide +kernel
example : (g1520.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1560 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 73 1, .defaultDay, false, 4),
  (.sectionNo 73 2, .defaultDay, false, 4),
  (.sectionNo 73 3, .defaultDay, false, 4),
  (.sectionNo 73 4, .defaultDay, false, 4),
  (.sectionNo 73 5, .defaultDay, false, 4),
  (.sectionNo 73 6, .defaultDay, false, 4),
  (.sectionNo 73 7, .defaultDay, false, 4),
  (.sectionNo 73 8, .defaultDay, false, 4),
  (.sectionNo 73 9, .defaultDay, false, 12),
  (.sectionNo 74 0, .defaultDay, false, 4),
  (.sectionNo 74 1, .defaultDay, false, 12),
  (.sectionNo 74 2, .defaultDay, false, 4),
  (.sectionNo 74 3, .defaultDay, false, 12),
  (.sectionNo 74 4, .defaultDay, false, 4),
  (.sectionNo 74 5, .defaultDay, false, 12),
  (.sectionNo 75 0, .defaultDay, false, 4),
  (.sectionNo 75 1, .defaultDay, false, 20),
  (.sectionNo 75 2, .defaultDay, false, 4),
  (.sectionNo 75 3, .defaultDay, false, 12),
  (.sectionNo 75 4, .defaultDay, false, 4),
  (.sectionNo 76 0, .defaultDay, false, 4),
  (.sectionNo 76 1, .defaultDay, false, 4),
  (.sectionNo 76 10, .defaultDay, false, 4),
  (.sectionNo 76 11, .defaultDay, false, 4),
  (.sectionNo 76 2, .defaultDay, false, 4),
  (.sectionNo 76 3, .defaultDay, false, 4),
  (.sectionNo 76 4, .defaultDay, false, 4),
  (.sectionNo 76 5, .defaultDay, false, 4),
  (.sectionNo 76 6, .defaultDay, false, 4),
  (.sectionNo 76 7, .defaultDay, false, 4),
  (.sectionNo 76 8, .defaultDay, false, 12),
  (.sectionNo 76 9, .defaultDay, false, 4),
  (.sectionNo 77 0, .defaultDay, false, 4),
  (.sectionNo 77 1, .defaultDay, false, 4),
  (.sectionNo 77 10, .defaultDay, false, 4),
  (.sectionNo 77 2, .defaultDay, false, 4),
  (.sectionNo 77 3, .defaultDay, false, 4),
  (.sectionNo 77 4, .defaultDay, false, 4),
  (.sectionNo 77 5, .defaultDay, false, 4),
  (.sectionNo 77 6, .defaultDay, false, 12)
]
example : g1560.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1560.map (fun (_, _, _, n) => n)).sum = 232 := by decide +kernel
example : (g1560.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1560.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 232 := by decide +kernel
example : (g1560.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1600 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 77 7, .defaultDay, false, 4),
  (.sectionNo 77 8, .defaultDay, false, 4),
  (.sectionNo 77 9, .defaultDay, false, 4),
  (.sectionNo 78 0, .defaultDay, false, 4),
  (.sectionNo 78 1, .defaultDay, false, 12),
  (.sectionNo 78 2, .defaultDay, false, 4),
  (.sectionNo 78 3, .defaultDay, false, 4),
  (.sectionNo 78 4, .defaultDay, false, 4),
  (.sectionNo 78 5, .defaultDay, false, 4),
  (.sectionNo 79 0, .defaultDay, false, 4),
  (.sectionNo 79 1, .defaultDay, false, 4),
  (.sectionNo 79 10, .defaultDay, false, 4),
  (.sectionNo 79 11, .defaultDay, false, 4),
  (.sectionNo 79 2, .defaultDay, false, 12),
  (.sectionNo 79 3, .defaultDay, false, 4),
  (.sectionNo 79 4, .defaultDay, false, 12),
  (.sectionNo 79 5, .defaultDay, false, 4),
  (.sectionNo 79 6, .defaultDay, false, 12),
  (.sectionNo 79 7, .defaultDay, false, 4),
  (.sectionNo 79 8, .defaultDay, false, 4),
  (.sectionNo 79 9, .defaultDay, false, 4),
  (.sectionNo 8 0, .defaultDay, false, 4),
  (.sectionNo 8 1, .defaultDay, false, 4),
  (.sectionNo 8 2, .defaultDay, false, 4),
  (.sectionNo 8 3, .defaultDay, false, 16),
  (.sectionNo 8 4, .defaultDay, false, 4),
  (.sectionNo 8 5, .defaultDay, false, 4),
  (.sectionNo 8 6, .defaultDay, false, 12),
  (.sectionNo 8 7, .defaultDay, false, 4),
  (.sectionNo 8 8, .defaultDay, false, 12),
  (.sectionNo 8 9, .defaultDay, false, 4),
  (.sectionNo 80 0, .defaultDay, false, 4),
  (.sectionNo 80 1, .defaultDay, false, 16),
  (.sectionNo 80 2, .defaultDay, false, 4),
  (.sectionNo 80 3, .defaultDay, false, 12),
  (.sectionNo 80 4, .defaultDay, false, 4),
  (.sectionNo 81 0, .defaultDay, false, 4),
  (.sectionNo 81 1, .defaultDay, false, 4),
  (.sectionNo 81 10, .defaultDay, false, 4),
  (.sectionNo 81 11, .defaultDay, false, 4)
]
example : g1600.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1600.map (fun (_, _, _, n) => n)).sum = 240 := by decide +kernel
example : (g1600.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1600.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 240 := by decide +kernel
example : (g1600.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1640 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 81 12, .defaultDay, false, 12),
  (.sectionNo 81 13, .defaultDay, false, 4),
  (.sectionNo 81 14, .defaultDay, false, 12),
  (.sectionNo 81 15, .defaultDay, false, 4),
  (.sectionNo 81 2, .defaultDay, false, 4),
  (.sectionNo 81 3, .defaultDay, false, 4),
  (.sectionNo 81 4, .defaultDay, false, 16),
  (.sectionNo 81 5, .defaultDay, false, 4),
  (.sectionNo 81 6, .defaultDay, false, 4),
  (.sectionNo 81 7, .defaultDay, false, 4),
  (.sectionNo 81 8, .defaultDay, false, 12),
  (.sectionNo 81 9, .defaultDay, false, 4),
  (.sectionNo 82 0, .defaultDay, false, 4),
  (.sectionNo 82 1, .defaultDay, false, 4),
  (.sectionNo 82 10, .defaultDay, false, 4),
  (.sectionNo 82 11, .defaultDay, false, 4),
  (.sectionNo 82 12, .defaultDay, false, 12),
  (.sectionNo 82 13, .defaultDay, false, 4),
  (.sectionNo 82 14, .defaultDay, false, 12),
  (.sectionNo 82 15, .defaultDay, false, 4),
  (.sectionNo 82 2, .defaultDay, false, 4),
  (.sectionNo 82 3, .defaultDay, false, 4),
  (.sectionNo 82 4, .defaultDay, false, 16),
  (.sectionNo 82 5, .defaultDay, false, 4),
  (.sectionNo 82 6, .defaultDay, false, 4),
  (.sectionNo 82 7, .defaultDay, false, 4),
  (.sectionNo 82 8, .defaultDay, false, 12),
  (.sectionNo 82 9, .defaultDay, false, 4),
  (.sectionNo 83 0, .defaultDay, false, 4),
  (.sectionNo 83 1, .defaultDay, false, 4),
  (.sectionNo 83 10, .defaultDay, false, 4),
  (.sectionNo 83 11, .defaultDay, false, 4),
  (.sectionNo 83 12, .defaultDay, false, 4),
  (.sectionNo 83 13, .defaultDay, false, 4),
  (.sectionNo 83 14, .defaultDay, false, 4),
  (.sectionNo 83 15, .defaultDay, false, 4),
  (.sectionNo 83 16, .defaultDay, false, 4),
  (.sectionNo 83 17, .defaultDay, false, 4),
  (.sectionNo 83 18, .defaultDay, false, 4),
  (.sectionNo 83 19, .defaultDay, false, 4)
]
example : g1640.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1640.map (fun (_, _, _, n) => n)).sum = 232 := by decide +kernel
example : (g1640.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1640.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 232 := by decide +kernel
example : (g1640.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1680 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 83 2, .defaultDay, false, 4),
  (.sectionNo 83 3, .defaultDay, false, 12),
  (.sectionNo 83 4, .defaultDay, false, 4),
  (.sectionNo 83 5, .defaultDay, false, 4),
  (.sectionNo 83 6, .defaultDay, false, 4),
  (.sectionNo 83 7, .defaultDay, false, 4),
  (.sectionNo 83 8, .defaultDay, false, 4),
  (.sectionNo 83 9, .defaultDay, false, 4),
  (.sectionNo 84 0, .defaultDay, false, 4),
  (.sectionNo 84 1, .defaultDay, false, 4),
  (.sectionNo 84 10, .defaultDay, false, 4),
  (.sectionNo 84 11, .defaultDay, false, 4),
  (.sectionNo 84 12, .defaultDay, false, 4),
  (.sectionNo 84 13, .defaultDay, false, 4),
  (.sectionNo 84 14, .defaultDay, false, 4),
  (.sectionNo 84 2, .defaultDay, false, 12),
  (.sectionNo 84 3, .defaultDay, false, 4),
  (.sectionNo 84 4, .defaultDay, false, 12),
  (.sectionNo 84 5, .defaultDay, false, 4),
  (.sectionNo 84 6, .defaultDay, false, 4),
  (.sectionNo 84 7, .defaultDay, false, 4),
  (.sectionNo 84 8, .defaultDay, false, 4),
  (.sectionNo 84 9, .defaultDay, false, 4),
  (.sectionNo 85 0, .defaultDay, false, 4),
  (.sectionNo 85 1, .defaultDay, false, 4),
  (.sectionNo 85 2, .defaultDay, false, 20),
  (.sectionNo 85 3, .defaultDay, false, 4),
  (.sectionNo 85 4, .defaultDay, false, 4),
  (.sectionNo 85 5, .defaultDay, false, 4),
  (.sectionNo 85 6, .defaultDay, false, 4),
  (.sectionNo 85 7, .defaultDay, false, 12),
  (.sectionNo 85 8, .defaultDay, false, 4),
  (.sectionNo 85 9, .defaultDay, false, 4),
  (.sectionNo 86 0, .defaultDay, false, 4),
  (.sectionNo 87 0, .defaultDay, false, 4),
  (.sectionNo 88 0, .defaultDay, false, 4),
  (.sectionNo 88 1, .defaultDay, false, 4),
  (.sectionNo 88 10, .defaultDay, false, 4),
  (.sectionNo 88 2, .defaultDay, false, 4),
  (.sectionNo 88 3, .defaultDay, false, 4)
]
example : g1680.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1680.map (fun (_, _, _, n) => n)).sum = 208 := by decide +kernel
example : (g1680.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1680.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 208 := by decide +kernel
example : (g1680.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 0 := by decide +kernel
private def g1720 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 88 4, .defaultDay, false, 4),
  (.sectionNo 88 5, .defaultDay, false, 4),
  (.sectionNo 88 6, .defaultDay, false, 4),
  (.sectionNo 88 7, .defaultDay, false, 4),
  (.sectionNo 88 8, .defaultDay, false, 4),
  (.sectionNo 88 9, .defaultDay, false, 4),
  (.sectionNo 89 0, .defaultDay, false, 4),
  (.sectionNo 89 1, .defaultDay, false, 4),
  (.sectionNo 89 2, .defaultDay, false, 4),
  (.sectionNo 9 0, .defaultDay, false, 4),
  (.sectionNo 9 1, .defaultDay, false, 4),
  (.sectionNo 9 2, .defaultDay, false, 4),
  (.sectionNo 9 3, .defaultDay, false, 4),
  (.sectionNo 9 4, .defaultDay, false, 4),
  (.sectionNo 90 0, .defaultDay, false, 4),
  (.sectionNo 90 1, .defaultDay, false, 4),
  (.sectionNo 90 2, .defaultDay, false, 12),
  (.sectionNo 90 3, .defaultDay, false, 4),
  (.sectionNo 90 4, .defaultDay, false, 4),
  (.sectionNo 91 0, .defaultDay, false, 4),
  (.sectionNo 92 0, .defaultDay, false, 4),
  (.sectionNo 93 0, .defaultDay, false, 4),
  (.sectionNo 94 0, .earlierAmendment, false, 4),
  (.sectionNo 94 1, .defaultDay, false, 4),
  (.sectionNo 94 2, .defaultDay, false, 4),
  (.sectionNo 94 3, .defaultDay, false, 4),
  (.sectionNo 94 4, .earlierAmendment, false, 4),
  (.sectionNo 94 5, .defaultDay, false, 28),
  (.sectionNo 94 6, .defaultDay, false, 12),
  (.sectionNo 95 0, .defaultDay, false, 4),
  (.sectionNo 95 1, .defaultDay, false, 4),
  (.sectionNo 95 2, .defaultDay, false, 4),
  (.sectionNo 95 3, .defaultDay, false, 4),
  (.sectionNo 96 0, .defaultDay, false, 4),
  (.sectionNo 96 1, .defaultDay, false, 4),
  (.sectionNo 96 2, .defaultDay, false, 4),
  (.sectionNo 96 3, .defaultDay, false, 4),
  (.sectionNo 96 4, .defaultDay, false, 4),
  (.sectionNo 97 0, .defaultDay, false, 4),
  (.sectionNo 97 1, .defaultDay, false, 4)
]
example : g1720.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1720.map (fun (_, _, _, n) => n)).sum = 200 := by decide +kernel
example : (g1720.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1720.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 192 := by decide +kernel
example : (g1720.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 8 := by decide +kernel
private def g1760 : List (Subject × Rule × Bool × Nat) := [
  (.sectionNo 97 2, .defaultDay, false, 12),
  (.sectionNo 97 3, .defaultDay, false, 32),
  (.sectionNo 97 4, .defaultDay, false, 44),
  (.sectionNo 97 5, .defaultDay, false, 32),
  (.sectionNo 97 6, .defaultDay, false, 4),
  (.sectionNo 97 7, .defaultDay, false, 12),
  (.sectionNo 97 8, .defaultDay, false, 4),
  (.sectionNo 98 0, .defaultDay, false, 4),
  (.sectionNo 98 1, .defaultDay, false, 4),
  (.sectionNo 98 2, .defaultDay, false, 4),
  (.sectionNo 99 0, .defaultDay, false, 4),
  (.sectionNo 99 1, .defaultDay, false, 12),
  (.sectionNo 99 2, .defaultDay, false, 4),
  (.sectionNo 99 3, .defaultDay, false, 4),
  (.sectionNo 99 4, .defaultDay, false, 4),
  (.sectionNo 99 5, .defaultDay, false, 4),
  (.sectionNo 99 6, .defaultDay, false, 4),
  (.serialTax, .serialChanges, false, 288)
]
example : g1760.all (fun (s, r, _, n) => decide (rule s = r ∧ r ≠ .hold ∧ n > 0))
    = true := by decide +kernel
example : (g1760.map (fun (_, _, _, n) => n)).sum = 476 := by decide +kernel
example : (g1760.map (fun (_, _, h, n) => if h then n else 0)).sum = 0 := by decide +kernel
example : (g1760.map (fun (_, r, _, n) => match start r with | .wholeStarted _ => n | _ => 0)).sum = 188 := by decide +kernel
example : (g1760.map (fun (_, r, _, n) => match start r with | .fullyStartedBy _ => n | _ => 0)).sum = 288 := by decide +kernel
example : 548 + 844 + 296 + 444 + 1536 + 1268 + 1392 + 1312 + 936 + 1224 + 780 + 484 + 432 + 276 + 304 + 252 + 260 + 292 + 272 + 248 + 252 + 196 + 208 + 228 + 268 + 140 + 236 + 296 + 240 + 344 + 312 + 300 + 228 + 308 + 252 + 236 + 248 + 228 + 216 + 232 + 240 + 232 + 208 + 200 + 476 = 19724 := by decide +kernel
example : 0 + 0 + 0 + 0 + 0 + 44 + 0 + 0 + 0 + 116 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 32 + 92 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 + 0 = 284 := by decide +kernel
example : 428 + 844 + 296 + 420 + 1472 + 1268 + 1392 + 1312 + 740 + 1192 + 692 + 484 + 432 + 276 + 304 + 248 + 260 + 292 + 272 + 248 + 252 + 160 + 204 + 228 + 220 + 116 + 208 + 296 + 192 + 284 + 312 + 300 + 228 + 308 + 252 + 156 + 88 + 228 + 216 + 232 + 240 + 232 + 208 + 192 + 188 = 18412 := by decide +kernel
example : 120 + 0 + 0 + 24 + 64 + 0 + 0 + 0 + 196 + 32 + 88 + 0 + 0 + 0 + 0 + 4 + 0 + 0 + 0 + 0 + 0 + 36 + 4 + 0 + 48 + 24 + 28 + 0 + 48 + 60 + 0 + 0 + 0 + 0 + 0 + 80 + 160 + 0 + 0 + 0 + 0 + 0 + 0 + 8 + 288 = 1312 := by decide +kernel
example : rule (.incompleteAppointment) = .hold := by decide +kernel
example : rule (.scheduleNo 23 0) = .hold := by decide +kernel
example : rule (.scheduleNo 23 9) = .hold := by decide +kernel
example : rule (.sectionNo 144 0) = .hold := by decide +kernel
example : rule (.sectionNo 144 2) = .hold := by decide +kernel

example : rule (.sectionNo 144 1) = .defaultDay ∧ rule (.sectionNo 144 2) = .hold ∧
    rule (.scheduleNo 23 8) = .defaultDay ∧ rule (.scheduleNo 23 9) = .hold := by decide +kernel
example : rule (.sectionNo 179 1) = .tobaccoMixed ∧ rule (.sectionNo 179 2) = .tobacco ∧
    rule (.sectionNo 179 5) = .defaultDay := by decide +kernel
example : rule (.sectionNo 126 1) = .defaultDay ∧ rule (.sectionNo 166 1) = .offences ∧
    rule (.scheduleNo 22 8) = .stagedPenalty ∧ rule (.scheduleNo 22 9) = .assetPenalty := by decide +kernel
example : tobaccoDutyChange ⟨2016,3,16,by decide⟩ 1079 = false ∧
    tobaccoDutyChange ⟨2016,3,16,by decide⟩ 1080 = true := by decide +kernel
open Levy
private def threshold : Payment := ⟨300000000, true, true, false⟩
private def deemed : Payment := ⟨20000000, true, false, true⟩
example : assess 2016 .established [threshold, deemed] .ruledOut .single = none ∧
    assess 2017 .established [threshold] .ruledOut .single = some 0 ∧
    assess 2017 .established [threshold, deemed] .ruledOut .single = some (200 * 100000) := by decide +kernel
example : assess 2017 .established [threshold] .ruledOut (.unit 1000000 [500000]) = some (200 * 500000) ∧
    assess 2017 .established [threshold] .ruledOut (.unit 0 [1500000]) = some 300000000 ∧
    assess 2017 .established [threshold] .ruledOut (.unit 1500000 [500000]) = none := by decide +kernel
example : assess 2017 .established [threshold] .unverified .single = none ∧
    assess 2017 .established [threshold] .established .unknown = some 300000000 ∧
    assess 2017 .established [] .unverified .unknown = some 0 := by decide +kernel
end UKLaw.CheckedFinance2016
