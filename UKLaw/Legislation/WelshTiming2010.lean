import UKLaw.Legislation.RemunerationBoard2010
import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.WelshTiming2010

open Std.Time
open UKLaw.Interpretation
open RemunerationBoard2010 (Notice)

/-- The numbers of the eight Measures as approved. -/
inductive Measure where
  | children | socialCare | redMeat | remuneration | carers | playingFields | mentalHealth | waste
deriving DecidableEq, Repr

/-- Only use section and schedule roots checked against the enacted text. The single
unnumbered schedule of the Waste Measure has index zero. -/
inductive Root where
  | sec (number : Nat)
  | sub (number subsection : Nat)
  | schedule (number : Nat)
  | para (schedule paragraph : Nat)
deriving DecidableEq, Repr

inductive Clock where
  | approval | followingApproval | afterTwoMonths | followingNotice
  | order | qualified | outside
deriving DecidableEq, Repr

def sectionCount : Measure → Nat
  | .children => 76
  | .socialCare | .redMeat => 19
  | .remuneration => 20
  | .carers => 12
  | .playingFields => 5
  | .mentalHealth => 56
  | .waste => 22

/-- The extra roots represent express subdivisions of otherwise mixed provisions. -/
def roots (m : Measure) : List Root :=
  let sections := (List.range (sectionCount m)).map fun i => Root.sec (i + 1)
  sections ++ match m with
    | .children => [.schedule 1, .schedule 2, .para 1 19, .para 1 20]
    | .redMeat => [.schedule 1, .schedule 2]
    | .remuneration => [.schedule 1, .schedule 2, .schedule 3]
    | .mentalHealth => [.schedule 1, .schedule 2, .sub 53 1, .sub 53 2, .sub 53 3, .sub 53 4]
    | .waste => [.schedule 0]
    | _ => []

/-- A direct root must be wholly covered. In particular, s.75(1) of Measure 1 is
qualified for s.2. Section 72 introduces the schedule but is not itself named in
s.75(2). In Measure 7, s.55(2)(b) alone only reaches the conferral of a power. -/
private def classify (m : Measure) (r : Root) (scheduleFollowsIntroduction : Finding) : Clock :=
  match m, r with
  | .children, .sec n =>
    if n ∈ [1, 3, 74, 75, 76] then .afterTwoMonths
    else if n == 2 || n == 72 then .qualified else .order
  | .children, .schedule 1 => .qualified
  | .children, .para 1 19 | .children, .para 1 20 => .approval
  | .socialCare, .sec n | .redMeat, .sec n =>
    if n ∈ [17, 18, 19] then .afterTwoMonths else .order
  | .remuneration, .sec n =>
    if n ∈ RemunerationBoard2010.initial then .followingApproval else .followingNotice
  | .remuneration, .schedule 1 | .remuneration, .schedule 2 =>
    if scheduleFollowsIntroduction == .established then .followingApproval else .qualified
  | .remuneration, .schedule 3 => .followingNotice
  | .playingFields, _ => .approval
  | .mentalHealth, .sec n =>
    if n ∈ [49, 50, 51, 52, 55, 56] then .afterTwoMonths
    else if n == 54 then .order else .qualified
  | .mentalHealth, .sub 53 1 => .order
  | .mentalHealth, .sub 53 _ => .afterTwoMonths
  | .waste, .sec 3 => .order
  | .waste, _ => .afterTwoMonths
  | _, _ => .order

def clock (m : Measure) (r : Root) (scheduleFollowsIntroduction : Finding) : Clock :=
  if r ∈ roots m then classify m r scheduleFollowsIntroduction else .outside

def afterTwo (approval : PlainDate) : PlainDate :=
  (Periods.lastDayBeginningWith approval 2).addDays 1

/-- Approval in Council is the event. The notice date requires the evidence
for s.20(4) and follows the same test as the remaining Board sections. -/
def dateFor (approval : PlainDate) (notice : Option Notice) : Clock → Option PlainDate
  | .approval => some approval
  | .followingApproval => some (approval.addDays 1)
  | .afterTwoMonths => some (afterTwo approval)
  | .followingNotice => do
    let n ← notice
    guard (n.adequate = .established ∧ compare n.laid approval = .gt)
    return n.laid.addDays 1
  | .order | .qualified | .outside => none

def wholeStart (m : Measure) (r : Root) (approval : PlainDate) (notice : Option Notice)
    (scheduleFollowsIntroduction : Finding) : Option PlainDate :=
  dateFor approval notice (clock m r scheduleFollowsIntroduction)

/-- The caller supplies the finding for the precise application or purpose queried.
A date here never turns into a whole-section binding. -/
def childrenSectionTwo (approval : PlainDate) (appliesToWelshMinisters : Finding) : Option PlainDate :=
  if appliesToWelshMinisters == .established then some (afterTwo approval) else none

def mentalHealthPower (approval : PlainDate) (confersRegulationOrOrderPower : Finding) : Option PlainDate :=
  if confersRegulationOrOrderPower == .established then some (afterTwo approval) else none

theorem noOrderDate (day : PlainDate) (notice : Option Notice) :
    dateFor day notice .order = none := rfl

theorem partialNeverMeansWhole (day : PlainDate) (notice : Option Notice) :
    dateFor day notice .qualified = none := rfl

theorem noImplicitStart {m : Measure} {r : Root} (absent : r ∉ roots m)
    (day : PlainDate) (notice : Option Notice) (supported : Finding) :
    wholeStart m r day notice supported = none := by
  simp [wholeStart, clock, absent, dateFor]

theorem missingNotice (day : PlainDate) : dateFor day none .followingNotice = none := rfl

theorem inadequateNotice (day : PlainDate) (n : Notice) (h : n.adequate ≠ .established) :
    dateFor day (some n) .followingNotice = none := by
  simp [dateFor, guard, h]

theorem noWholeChildDutyFromMinisters (day : PlainDate) (notice : Option Notice) (supported : Finding) :
    wholeStart .children (.sec 2) day notice supported = none := rfl

theorem generalPowerNeedsEvidence (day : PlainDate) (fact : Finding)
    (h : fact ≠ .established) : mentalHealthPower day fact = none := by
  cases fact <;> simp_all [mentalHealthPower]

theorem noWholeMentalHealthSection53 (day : PlainDate) (notice : Option Notice) (supported : Finding) :
    wholeStart .mentalHealth (.sec 53) day notice supported = none := rfl

theorem boardSchedulesNeedInterpretation (day : PlainDate) (notice : Option Notice) :
    wholeStart .remuneration (.schedule 1) day notice .unverified = none ∧
    wholeStart .remuneration (.schedule 2) day notice .unverified = none := by
  constructor <;> rfl

end UKLaw.Legislation.WelshTiming2010
