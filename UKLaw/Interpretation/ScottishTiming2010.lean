import UKLaw.Interpretation.PrimaryInventory
import UKLaw.Interpretation.PrimaryCommencement

namespace UKLaw.Interpretation.ScottishTiming2010

open Std.Time Scope PrimaryCommencement

/-- The order ceased generally under 2010 asp 10 s.55(1) but is saved by s.55(2)(a)
for bills assented to earlier. The 2010 Act also expressly includes itself in Part 1.
For its own commencement we always take the express limbs of s.58. -/
inductive Regime where
  | savedOrder
  | reformActItself
  | reformPartOne
deriving DecidableEq, Repr

def regime (reformAct : Bool) (assent : PlainDate) : Regime :=
  if reformAct then .reformActItself
  else if compare assent scotlandCutover.day == .lt then .savedOrder else .reformPartOne

def Regime.route : Regime → CommencementRoute
  | .savedOrder => .pre2010ScottishAct
  | .reformActItself | .reformPartOne => .standard .scottishParliamentAct

/-- Silence concerns the particular provision under review. A direction to appoint a
day is a commencement provision, even when no appointment has yet been found. -/
inductive Clock where
  | silent
  | appointment
  | specified (day : PlainDate)
  | unread
deriving DecidableEq, Repr

def start (law : Regime) (assent : PlainDate) (contrary : Finding)
    (clock : Clock) : Assessment CivilInstant :=
  match clock with
  | .unread => .needsEvidence .commencementText
  | .appointment => .needsEvidence .appointment
  | .specified day =>
    match contrary with
    | .unverified => .needsEvidence .contraryIntention
    | .established => .displaced
    | .ruledOut => commencementUnder law.route (.day assent) (.specifiedDay day)
  | .silent =>
    match law, contrary with
    | .reformActItself, _ => .needsEvidence .commencementText
    | _, .unverified => .needsEvidence .contraryIntention
    | _, .established => .displaced
    | _, .ruledOut => commencementUnder law.route (.day assent) .noProvision

theorem savedDefault (day : PlainDate) :
    start .savedOrder day .ruledOut .silent = .established (.beginningOfDay day) := rfl

theorem partOneDefault (day : PlainDate) :
    start .reformPartOne day .ruledOut .silent =
      .established (.beginningOfDay (day.addDays 1)) := rfl

theorem appointmentHasNoDefault (law : Regime) (day : PlainDate) (contrary : Finding) :
    start law day contrary .appointment = .needsEvidence .appointment := rfl

theorem specifiedDayStartsAtMidnight (law : Regime) (assent day : PlainDate) :
    start law assent .ruledOut (.specified day) = .established (.beginningOfDay day) := by
  cases law <;> rfl

theorem unreadHasNoDefault (law : Regime) (day : PlainDate) (contrary : Finding) :
    start law day contrary .unread = .needsEvidence .commencementText := rfl

theorem uncertainContraryHasNoDefault (law : Regime) (day : PlainDate) (instant : CivilInstant) :
    start law day .unverified .silent ≠ .established instant := by
  cases law <;> simp [start]

theorem noDefaultForReformAct (day : PlainDate) (contrary : Finding) :
    start .reformActItself day contrary .silent = .needsEvidence .commencementText := rfl

/-- A body unit is a whole section (subsection zero), except for the two sections whose
subsections have different commencement rules. Bands express consecutive whole sections
or consecutive subsections of one section. The reference number is a clause index,
with zero reserved for the statutory default. -/
structure Band where
  firstSection : Nat
  firstSubsection : Nat
  count : Nat
  reference : Nat
deriving DecidableEq, Repr

def Band.units (band : Band) : List (Nat × Nat) :=
  (List.range band.count).map fun i =>
    if band.firstSubsection == 0 then (band.firstSection + i, 0)
    else (band.firstSection, band.firstSubsection + i)

def body (sectionCount splitAtSection subsections : Nat) : List (Nat × Nat) :=
  (List.range sectionCount).flatMap fun i =>
    if i + 1 == splitAtSection then (List.range subsections).map fun j => (i + 1, j + 1)
    else [(i + 1, 0)]

/-- Check membership in the available clauses as well as equality to the entire ordered
body. This covers section text only. Schedules are not counted as sections. -/
def complete (sectionCount splitAtSection subsections : Nat)
    (available : List Nat) (bands : List Band) : Bool :=
  let splitOK := if splitAtSection == 0 then subsections == 0
                 else splitAtSection <= sectionCount && subsections > 0
  splitOK && bands.all (fun b => b.count > 0 && available.contains b.reference) &&
    bands.flatMap Band.units == body sectionCount splitAtSection subsections

/-- 2010 asp 8 s.134(8) restricts when the order may be made for the specified
subjects. It does not fix a date of commencement. -/
def firstPermittedMaking (assent : PlainDate) : PlainDate :=
  (Periods.lastDayBeginningWith assent 12).addDays 1

def satisfiesMakingLimit (assent : PlainDate) (restricted : Finding)
    (made : Option PlainDate) : Finding :=
  match restricted, made with
  | .ruledOut, _ => .established
  | .established, some day =>
    if compare day (firstPermittedMaking assent) == .lt then .ruledOut else .established
  | _, _ => .unverified

theorem unknownMakingDate (assent : PlainDate) :
    satisfiesMakingLimit assent .established none = .unverified := rfl

/-- 2010 asp 11 s.31(3), (5). This asks solely about Schedule 2 paragraph 14.
The unknown slice cannot inherit either the specific or the residual date. -/
def insertionDate (inserts10C : Finding) : Assessment PlainDate :=
  match inserts10C with
  | .established => .established ⟨2010, 8, 1, by decide +kernel⟩
  | .ruledOut => .established ⟨2011, 4, 1, by decide +kernel⟩
  | .unverified => .needsEvidence .subjectMatter

end UKLaw.Interpretation.ScottishTiming2010
