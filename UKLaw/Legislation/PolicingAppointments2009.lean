import UKLaw.Legislation.LateTiming2009

/-! Initial whole starts only for selected orders under 2009 c.26 s.116.
The subject supplied is from the original edition. No current status or
conclusions on individual application follow. -/
namespace UKLaw.Legislation.PolicingAppointments2009
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

abbrev Subject := UKLaw.Legislation.LateTiming2009.Subject
def prior := UKLaw.Legislation.LateTiming2009.policing

inductive Stage
  | priorDate | unresolved | nov | jan25 | jan29 | mar12 | mar15 | apr1 | split | apr19 | sep1 | nov6 | jan31
deriving DecidableEq, Repr

def sections (n sub : Nat) : Stage :=
  if n == 1 then .mar15
  else if n == 2 && sub == 2 then .sep1
  else if n == 3 || n == 4 then .apr19
  else if n == 5 then .mar12
  else if n == 88 || n == 91 then .nov
  else if (6 ≤ n && n ≤ 9) || [26,51,61,62,64,98,99,101].contains n || (67 ≤ n && n ≤ 78) then .jan25
  else if (10 ≤ n && n ≤ 13) || (28 ≤ n && n ≤ 33) || [83,97,110].contains n then .jan29
  else if (14 ≤ n && n ≤ 20) || (22 ≤ n && n ≤ 25) || (103 ≤ n && n ≤ 107) then .apr1
  else if n == 79 || n == 80 then .split
  else if n == 108 then
    if [1,2,3,6].contains sub then .apr1
    else if [0,4,5].contains sub then .split else .unresolved
  else if n == 109 then .nov6
  else if 34 ≤ n && n ≤ 50 then .jan31
  else .unresolved

def schedules (n p : Nat) : Stage :=
  match n with
  | 1 => .apr1
  | 4 => .jan29
  | 5 => .jan31
  | 6 => .split
  | 7 =>
    if 1 ≤ p && p ≤ 11 then .mar12
    else if (12 ≤ p && p ≤ 17) || p == 25 || p == 117 then .jan25
    else if (18 ≤ p && p ≤ 22) || [24,26,121].contains p then .apr1
    else if 27 ≤ p && p ≤ 44 then .jan29
    else .unresolved
  | _ => .unresolved

def stage (s : Subject) : Stage :=
  if prior s ≠ .pending then .priorDate
  else match s with
    | .body n sub => sections n sub
    | .schedule n p _ => schedules n p

def apr : PlainDate := ⟨2010,4,1,by decide⟩
def airportGB : PlainDate := ⟨2010,1,29,by decide⟩
def regulationPower : PlainDate := ⟨2010,3,2,by decide⟩
def reading : Stage → Option StartReading
  | .priorDate | .unresolved => none
  | .nov => some (.wholeStarted ⟨2009,11,30,by decide⟩)
  | .jan25 => some (.wholeStarted ⟨2010,1,25,by decide⟩)
  | .jan29 => some (.wholeStarted airportGB)
  | .mar12 => some (.wholeStarted ⟨2010,3,12,by decide⟩)
  | .mar15 => some (.wholeStarted ⟨2010,3,15,by decide⟩)
  | .apr1 => some (.wholeStarted apr)
  | .split => some (.fullyStartedBy apr)
  | .apr19 => some (.wholeStarted ⟨2010,4,19,by decide⟩)
  | .sep1 => some (.wholeStarted ⟨2010,9,1,by decide⟩)
  | .nov6 => some (.wholeStarted ⟨2010,11,6,by decide⟩)
  | .jan31 => some (.wholeStarted ⟨2011,1,31,by decide⟩)

theorem no_duplicate (s : Subject) (h : prior s ≠ .pending) :
    reading (stage s) = none := by simp [stage,h,reading]

theorem amended_order :
    reading (stage (.body 2 0)) = none ∧
    reading (stage (.body 2 1)) = none ∧
    reading (stage (.body 2 2)) = some (.wholeStarted ⟨2010,9,1,by decide⟩) := by decide +kernel

/-- The earlier purpose or territory cannot by itself establish the boundary. -/
def combined (earlier later : Option PlainDate) : Option StartReading := do
  let a ← earlier
  let b ← later
  return .fullyStartedBy (if (compare a b).isLT then b else a)

theorem boundaries :
    combined (some airportGB) (some apr) = reading (stage (.schedule 6 0 0)) ∧
    combined (some regulationPower) (some apr) = reading (stage (.body 108 4)) ∧
    combined (some airportGB) none = none ∧
    reading (stage (.body 84 0)) = none ∧
    reading (stage (.body 21 0)) = none ∧
    reading (stage (.body 112 1)) = none := by decide +kernel

end UKLaw.Legislation.PolicingAppointments2009
