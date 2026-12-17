import UKLaw.Interpretation.ProvisionLifecycle

/-! National Security Act 2023: historical starts of the reviewed addresses.
    Python binds each ledger address to one of these classes after checking the
    official text. Lean checks the start reading for every class it uses. -/

namespace NationalSecurity2023Review

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

inductive Area where
  | england | wales | scotland | northernIreland
deriving DecidableEq, Repr

inductive Insertion where
  | stateThreats      -- National Security (State Threats) Act 2026, s. 7(1)
  | weapons           -- Crime and Policing Act 2026, ss. 232(2) and 255(3)(i)
  | designatedBodies  -- S.I. 2026/847, reg. 1(2)
deriving DecidableEq, Repr

inductive Address where
  | schedule (number : Nat)            -- an original schedule address
  | electoralAmendment (paragraph : Nat) -- Schedule 1 Part 2, extent follows s. 98(2)
  | inserted (source : Insertion)
  | weaponsParent                      -- original text now containing the 2026 weapons insertion
  | pendingInsertionParent             -- an insertion recorded without any commencement date
  | partFive                           -- ss. 84 to 91 and Schedule 16, no appointment
deriving DecidableEq, Repr

def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
def december : PlainDate := ⟨2023, 12, 20, by decide +kernel⟩
def july : PlainDate := ⟨2025, 7, 1, by decide +kernel⟩

def insertionDay : Insertion → PlainDate
  | .weapons => ⟨2026, 6, 29, by decide +kernel⟩
  | .stateThreats => ⟨2026, 7, 8, by decide +kernel⟩
  | .designatedBodies => ⟨2026, 7, 17, by decide +kernel⟩

/-- The Part containing the section that introduces each schedule. -/
def partOfSchedule : Nat → Option Nat
  | 1 | 2 | 3 | 4 | 5 | 6 => some 1
  | 7 | 8 | 9 | 10 | 11 | 12 => some 2
  | 13 | 14 | 15 => some 4
  | 16 => some 5
  | _ => none

/-- S.I. 2023/1272 reg. 2(a) to (c) and S.I. 2025/674 reg. 2. Part 5 has no appointment. -/
def appointed : Nat → Option PlainDate
  | 1 | 2 | 3 => some december
  | 4 => some july
  | _ => none

def scheduleDay (n : Nat) : Option PlainDate := (partOfSchedule n).bind appointed

def wholeDates : Address → Area → List PlainDate
  | .schedule n, _ => (scheduleDay n).toList
  | .electoralAmendment 1, .northernIreland => (scheduleDay 1).toList
  | .electoralAmendment _, _ => []
  | .inserted source, _ => [insertionDay source]
  | .weaponsParent, _ => []
  | .pendingInsertionParent, _ => []
  | .partFive, _ => []

def remainderDates : Address → Area → List PlainDate
  | .weaponsParent, _ => [insertionDay .weapons]
  | _, _ => []

def result (address : Address) (area : Area) : StartReading :=
  readStart snapshot .insidePublishedExtent (wholeDates address area) (remainderDates address area)

example : result (.schedule 16) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 1) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 1) .northernIreland = .wholeStarted december := by decide +kernel
example : result (.electoralAmendment 2) .northernIreland = .noWholeAuthorityLocated := by decide +kernel
example : result .weaponsParent .wales = .fullyStartedBy (insertionDay .weapons) := by decide +kernel
example : readOrdinary snapshot (result (.schedule 6) .scotland) none true = .laterEffectNeedsReview := by decide +kernel
example : compare december (insertionDay .weapons) == .lt := by decide +kernel
example : compare (insertionDay .designatedBodies) snapshot == .lt := by decide +kernel

example : 9600 + 8 = 9608 := by decide +kernel
example : 9608 + 484 = 10092 := by decide +kernel
example : 72 + 400 + 12 = 484 := by decide +kernel

example : result (.electoralAmendment 0) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 0) .northernIreland = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 0) .scotland = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 0) .wales = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 1) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 1) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.electoralAmendment 1) .scotland = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 1) .wales = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 2) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 2) .northernIreland = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 2) .scotland = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 2) .wales = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 3) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 3) .northernIreland = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 3) .scotland = .noWholeAuthorityLocated := by decide +kernel
example : result (.electoralAmendment 3) .wales = .noWholeAuthorityLocated := by decide +kernel
example : result (.inserted .designatedBodies) .england = .wholeStarted ⟨2026, 7, 17, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .designatedBodies) .northernIreland = .wholeStarted ⟨2026, 7, 17, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .designatedBodies) .scotland = .wholeStarted ⟨2026, 7, 17, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .designatedBodies) .wales = .wholeStarted ⟨2026, 7, 17, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .stateThreats) .england = .wholeStarted ⟨2026, 7, 8, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .stateThreats) .northernIreland = .wholeStarted ⟨2026, 7, 8, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .stateThreats) .scotland = .wholeStarted ⟨2026, 7, 8, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .stateThreats) .wales = .wholeStarted ⟨2026, 7, 8, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .weapons) .england = .wholeStarted ⟨2026, 6, 29, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .weapons) .northernIreland = .wholeStarted ⟨2026, 6, 29, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .weapons) .scotland = .wholeStarted ⟨2026, 6, 29, by decide +kernel⟩ := by decide +kernel
example : result (.inserted .weapons) .wales = .wholeStarted ⟨2026, 6, 29, by decide +kernel⟩ := by decide +kernel
example : result (.partFive) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.partFive) .northernIreland = .noWholeAuthorityLocated := by decide +kernel
example : result (.partFive) .scotland = .noWholeAuthorityLocated := by decide +kernel
example : result (.partFive) .wales = .noWholeAuthorityLocated := by decide +kernel
example : result (.pendingInsertionParent) .england = .noWholeAuthorityLocated := by decide +kernel
example : result (.pendingInsertionParent) .northernIreland = .noWholeAuthorityLocated := by decide +kernel
example : result (.pendingInsertionParent) .scotland = .noWholeAuthorityLocated := by decide +kernel
example : result (.pendingInsertionParent) .wales = .noWholeAuthorityLocated := by decide +kernel
example : result (.schedule 10) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 10) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 10) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 10) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 11) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 11) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 11) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 11) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 12) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 12) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 12) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 12) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 13) .england = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 13) .northernIreland = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 13) .scotland = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 13) .wales = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 14) .england = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 14) .northernIreland = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 14) .scotland = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 14) .wales = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 15) .england = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 15) .northernIreland = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 15) .scotland = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 15) .wales = .wholeStarted ⟨2025, 7, 1, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 2) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 2) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 2) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 2) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 3) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 3) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 3) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 3) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 4) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 4) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 4) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 4) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 5) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 5) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 5) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 5) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 6) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 6) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 6) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 6) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 7) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 7) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 7) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 7) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 8) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 8) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 8) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 8) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 9) .england = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 9) .northernIreland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 9) .scotland = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.schedule 9) .wales = .wholeStarted ⟨2023, 12, 20, by decide +kernel⟩ := by decide +kernel
example : result (.weaponsParent) .england = .fullyStartedBy ⟨2026, 6, 29, by decide +kernel⟩ := by decide +kernel
example : result (.weaponsParent) .northernIreland = .fullyStartedBy ⟨2026, 6, 29, by decide +kernel⟩ := by decide +kernel
example : result (.weaponsParent) .scotland = .fullyStartedBy ⟨2026, 6, 29, by decide +kernel⟩ := by decide +kernel
example : result (.weaponsParent) .wales = .fullyStartedBy ⟨2026, 6, 29, by decide +kernel⟩ := by decide +kernel

end NationalSecurity2023Review
