import UKLaw.Interpretation.ProvisionLifecycle

/-! Initial commencement on selected original addresses of the Coroners and
    Justice Act 2009, s.182(4) and (5). No test of present force or application. -/
namespace UKLaw.Legislation.CoronersAppointments2009
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

inductive Subject
  | body (n : Nat) (limb : String)
  | schedule (n paragraph : Nat) (limb : String)
deriving DecidableEq, Repr

inductive Step
  | december | january | february | april | october | parole | convictions
  | witnesses | service | links | may | coroners | tribunals
deriving DecidableEq, Repr

def Step.day : Step → PlainDate
  | .december => ⟨2009, 12, 14, by decide⟩
  | .january => ⟨2010, 1, 12, by decide⟩
  | .february => ⟨2010, 2, 1, by decide⟩
  | .april => ⟨2010, 4, 6, by decide⟩
  | .october => ⟨2010, 10, 4, by decide⟩
  | .parole => ⟨2010, 8, 2, by decide⟩
  | .convictions => ⟨2010, 8, 15, by decide⟩
  | .witnesses => ⟨2011, 6, 27, by decide⟩
  | .service => ⟨2012, 9, 24, by decide⟩
  | .links => ⟨2012, 10, 8, by decide⟩
  | .may => ⟨2013, 5, 28, by decide⟩
  | .coroners => ⟨2013, 7, 25, by decide⟩
  | .tribunals => ⟨2013, 11, 18, by decide⟩

def Step.authority : Step → Nat × Nat × Nat
  | .december => (2009, 3253, 2)
  | .january => (2010, 28, 2)
  | .february => (2010, 145, 2)
  | .april => (2010, 816, 2)
  | .october => (2010, 816, 5)
  | .parole => (2010, 1858, 2)
  | .convictions => (2010, 1858, 3)
  | .witnesses => (2011, 1452, 2)
  | .service => (2012, 2374, 2)
  | .links => (2012, 2374, 3)
  | .may => (2013, 1104, 2)
  | .coroners => (2013, 1869, 2)
  | .tribunals => (2013, 2908, 2)

inductive Route
  | exactDay (s : Step)
  | byDay (s : Step)
  | held
deriving DecidableEq, Repr

open Route

def sectionRoute (n : Nat) (limb : String) : Route :=
  if n = 109 ∨ n = 110 ∨ (n = 106 ∧ ["2","4","5"].contains limb) then exactDay .december
  else if n = 139 then exactDay .january
  else if [35,59,60,61,72,112,114,115,140,141,149,150,153,174,180].contains n then exactDay .february
  else if (62 ≤ n ∧ n ≤ 71) ∨ (119 ≤ n ∧ n ≤ 136) ∨ (155 ≤ n ∧ n ≤ 172) ∨
      [84,113,146,147].contains n then exactDay .april
  else if n = 118 ∨ n = 173 then byDay .april
  else if n = 52 ∨ n = 57 ∨ (n = 56 ∧ limb = "2/a") then exactDay .october
  else if n = 145 then exactDay .parole
  else if (98 ≤ n ∧ n ≤ 103) ∨ [105,111].contains n then exactDay .witnesses
  else if n = 12 ∨ n = 50 then exactDay .service
  else if 106 ≤ n ∧ n ≤ 108 then byDay .links
  else if (1 ≤ n ∧ n ≤ 11) ∨ (13 ≤ n ∧ n ≤ 17) ∨ [22,23,33,34,37,46].contains n then exactDay .coroners
  else if n = 148 then exactDay .tribunals
  else held

def amendments (p : Nat) (limb : String) : Route :=
  if p = 52 then exactDay .october
  else if (53 ≤ p ∧ p ≤ 61) ∨ (74 ≤ p ∧ p ≤ 78) then exactDay .february
  else if p = 63 ∨ p = 64 ∨ (79 ≤ p ∧ p ≤ 89) then exactDay .april
  else if p = 72 ∨ p = 73 then exactDay .witnesses
  else if (1 ≤ p ∧ p ≤ 7) ∨ (22 ≤ p ∧ p ≤ 25) ∨ [28,30,32,33,34,35,36,44,45].contains p ∨
      (p = 8 ∧ limb = "4") ∨ (p = 9 ∧ limb = "3/d") ∨ (p = 11 ∧ limb = "3") ∨
      (p = 15 ∧ ["1","3","4"].contains limb) ∨ (p = 18 ∧ ["3","4"].contains limb) then exactDay .coroners
  else held

def route : Subject → Route
  | .body n limb => sectionRoute n limb
  | .schedule 21 p limb => amendments p limb
  | .schedule 22 p _ =>
    if p = 38 then exactDay .january
    else if [7,8,9,10,11,25,28,39].contains p then exactDay .february
    else if [12,13,14,15,27,44,45,46].contains p then exactDay .april
    else if p = 43 then exactDay .parole
    else if p = 23 ∨ p = 24 then exactDay .witnesses else held
  | .schedule 17 p _ =>
    if [1,3,6,7,10,11,12,13,14,15].contains p then exactDay .convictions
    else if p = 4 ∨ p = 5 then exactDay .may else held
  | .schedule 8 _ _ | .schedule 12 _ _ => exactDay .february
  | .schedule 13 _ _ | .schedule 19 _ _ => exactDay .april
  | .schedule 14 _ _ => exactDay .witnesses
  | .schedule 15 p _ =>
    if [1,2,3,4,6,9].contains p then exactDay .february else byDay .april
  | .schedule 20 p _ =>
    if 1 ≤ p ∧ p ≤ 3 then exactDay .february
    else if 5 ≤ p ∧ p ≤ 14 then exactDay .april else held
  | .schedule 1 p _ => if 2 ≤ p ∧ p ≤ 11 then exactDay .coroners else held
  | .schedule 2 _ _ | .schedule 3 _ _ | .schedule 6 _ _ | .schedule 7 _ _ => exactDay .coroners
  | .schedule 5 p _ => if [1,2,6,7].contains p then exactDay .coroners else held
  | .schedule 10 p _ => if [1,3,5].contains p then exactDay .coroners else held
  | _ => held

def assess (cutoff : PlainDate) : Route → StartReading
  | .exactDay s => readStart cutoff .insidePublishedExtent [s.day] []
  | .byDay s => readStart cutoff .insidePublishedExtent [] [s.day]
  | .held => .noWholeAuthorityLocated

theorem upperBoundOnly (step : Step) :
    assess step.day (.byDay step) = .fullyStartedBy step.day :=
  aRemainderSuppliesAnUpperBound step.day

theorem earlyPurposesAndRemainder :
    route (.schedule 15 1 "") = .exactDay .february ∧
    route (.schedule 15 5 "") = .byDay .april ∧
    route (.schedule 15 0 "") = .byDay .april := by decide +kernel

theorem noGeneralDayFromLimitedStarts :
    route (.body 56 "") = .held ∧ route (.body 56 "2/a") = .exactDay .october ∧
    route (.body 142 "") = .held ∧ route (.schedule 23 0 "") = .held := by decide +kernel

end UKLaw.Legislation.CoronersAppointments2009
