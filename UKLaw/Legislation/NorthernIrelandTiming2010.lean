import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.NorthernIrelandPeriods

/-! Original commencement rules of the thirteen non-Budget Northern Ireland
Acts of 2010. Appointed days and subsequent changes require separate evidence. -/
namespace UKLaw.Legislation.NorthernIrelandTiming2010

open Std.Time UKLaw.Interpretation.PrimaryCommencement

inductive Route where
  | statutoryDefault | assent | nextDay | twoMonths | byOrder | mixed
  deriving DecidableEq, BEq, Repr

/-- Zero in a subordinate field denotes the parent. A single unnumbered
schedule is represented as schedule 1 within that Act. -/
inductive Subject where
  | body (sectionNo sub : Nat)
  | schedule (number paragraph sub : Nat)
  deriving DecidableEq, BEq, Repr

open Subject

def route (chapter : Nat) (subject : Subject) : Route :=
  match chapter, subject with
  | 1, .body n _ => if [22, 23].contains n then .statutoryDefault else .byOrder
  | 2, .body n _ => if [54, 57, 58, 60, 61].contains n then .assent else .byOrder
  | 3, .body 3 _ => .statutoryDefault
  | 4, .body n _ => if [2, 4, 5, 6].contains n then .nextDay else .byOrder
  | 5, .body .. => .statutoryDefault
  | 7, .body 3 7 => .nextDay
  | 7, .body 3 _ => .mixed
  | 7, .body n _ => if n ≥ 9 then .nextDay else .byOrder
  | 9, .body n _ => if n ≥ 18 then .statutoryDefault else .byOrder
  | 10, .body n _ => if [35, 36, 37, 39, 40].contains n then .statutoryDefault else .byOrder
  | 12, .body 3 _ => .byOrder
  | 12, _ => .nextDay
  | 13, .body 32 0 | 13, .body 34 0 => .mixed
  | 13, .body 32 3 | 13, .body 34 2 | 13, .body 34 3 => .assent
  | 13, .body n _ =>
    if [1,2,3,8,14,19,20,22,23,24,27,28,29,30,33,35,36,37].contains n then .assent else .byOrder
  | 13, .schedule 3 .. => .assent
  | 13, .schedule 4 .. => .mixed
  | 14, .body 6 _ | 14, .schedule 1 .. => .byOrder
  | 14, .body 8 _ | 14, .schedule 3 .. | 14, .schedule 2 0 _ | 14, .schedule 2 6 0 => .mixed
  | 14, .schedule 2 6 n => if n ≤ 2 then .byOrder else .nextDay
  | 14, .schedule 2 p _ => if [3,4,5].contains p then .byOrder else .nextDay
  | 14, _ => .nextDay
  | 15, _ => .twoMonths
  | 16, .body n _ => if [5,7,8,9].contains n then .statutoryDefault else .byOrder
  | _, _ => .byOrder

/-- No date for a mixed address. An order route is a delegation. -/
def clock (assent : PlainDate) (r : Route) : Option Reading :=
  match r with
  | .mixed => none
  | .statutoryDefault => some (readTiming .northernIrelandAct assent .commencement .statutoryDefault)
  | .assent => some (readTiming .northernIrelandAct assent .commencement (.daysFromAssent 0))
  | .nextDay => some (readTiming .northernIrelandAct assent .commencement (.daysFromAssent 1))
  | .twoMonths => some (readTiming .northernIrelandAct assent .commencement (.monthsFromAssent 2))
  | .byOrder => some (readTiming .northernIrelandAct assent .commencement .byAppointment)

theorem noOrderDate (d : PlainDate) : clock d .byOrder = some .delegatedAppointment := rfl
theorem noPromotion (d : PlainDate) : clock d .mixed = none := rfl

structure Group where
  subject : Subject
  stated : Route
  count : Nat
  deriving DecidableEq

/-- The observed body and schedule roots must match the complete sequences.
Descendants with identical treatment may share a group. -/
def partition (chapter sections schedules addresses : Nat) (groups : List Group) : Bool :=
  let keys := groups.map Group.subject
  let bodyRoots := keys.filterMap fun
    | .body n 0 => some n
    | _ => none
  let scheduleRoots := keys.filterMap fun
    | .schedule n 0 0 => some n
    | _ => none
  bodyRoots == (List.range sections).map (· + 1) &&
    scheduleRoots == (List.range schedules).map (· + 1) &&
    keys.eraseDups.length == groups.length &&
    (groups.map Group.count).sum == addresses &&
    groups.all (fun g => g.count > 0 && route chapter g.subject == g.stated)

/-- Chapter 7 s.26(1)(a) and (2) in relation to s.3 only. -/
def certification (confersRegulationPower : Bool) : Route :=
  if confersRegulationPower then .nextDay else .byOrder

/-- Ch 7 s.24(1)(a) regulations under s.3(7), and ch 10 s.39(2)
orders concerning any provision of s.10, each require both steps. -/
def affirmative (draftLaid resolutionApproves : Finding) : Finding :=
  draftLaid.and resolutionApproves

/-- Chapter 3 s.3(2). This is only the joint exercise requirement. -/
def jointExercise (firstMinister deputyFirstMinister actingJointly : Finding) : Finding :=
  (firstMinister.and deputyFirstMinister).and actingJointly

/-- Chapter 14 s.9(2)(c),(d). Schedule 3 entries count from the first
substantive row and include continuation lines under a rowspan. -/
def roadsLink (sub entry limb : Nat) : Route :=
  if sub == 1 then route 14 (.schedule 2 entry limb)
  else if sub == 2 && entry ≥ 1 && entry ≤ 10 then
    if [3,4,10].contains entry then .byOrder else .nextDay
  else .mixed

/-- Chapter 13 s.34(2) and s.36(1)(p). Rows 4 and 8 of Part 2
split between distinct clocks. Rows are numbered after the heading. -/
def welfareEntry (row member : Nat) : Route :=
  if row == 4 then
    if member == 90 then .assent else if [88,89,91,92].contains member then .byOrder else .mixed
  else if row == 8 then
    if member == 7 then .assent else if member == 10 then .byOrder else .mixed
  else if [1,2,3,5,6,9,10,11,12,13].contains row then .assent
  else if [7,14,15,16].contains row then .byOrder
  else .mixed

def welfareAssent : PlainDate := ⟨2010, 8, 13, by decide⟩
def relevantDate := welfareAssent.addDays 1
def carerCutoff : PlainDate := ⟨2020, 4, 6, by decide⟩

/-- A start at assent can implement a repeal only on the following day.
No conclusion about the rest of Schedule 4 under later orders. -/
def welfareEffect (row member : Nat) : Option PlainDate :=
  if welfareEntry row member == .assent then some relevantDate else none

/-- Chapter 13 s.14(2)(a). Maternity allowance periods are closed intervals. -/
def maternitySaving (first last : PlainDate) : Bool :=
  (compare first relevantDate).isLT && (compare last relevantDate).isGE

/-- Section 14(2)(b) and (3). Status covers immediate entitlement or
continued beneficiary status under s.92. A missing cessation date is open. -/
def carerSaving (day : PlainDate) (claimBefore statusImmediatelyBefore : Finding)
    (ceased : Option PlainDate) : Finding :=
  if (compare day relevantDate).isLT || (compare day carerCutoff).isGE then .ruledOut
  else (claimBefore.and statusImmediatelyBefore).and
    (match ceased with
     | none => .unverified
     | some d => if (compare day d).isLT then .established else .ruledOut)

theorem noCarerSavingFromCutoff (day : PlainDate) (h : (compare day carerCutoff).isGE = true)
    (claim status : Finding) (ceased : Option PlainDate) :
    carerSaving day claim status ceased = .ruledOut := by simp [carerSaving, h]

/-- Chapter 13 s.34(3), read with the correction slip. Whatever the
independent effect of S.R. 2003/212 art.2, paragraph 9's repeal leaves it alone. -/
def preservedBy34 (independent : Finding) := independent

theorem noNewSaving : preservedBy34 .unverified = .unverified := rfl

/-- Chapter 15 s.9(3). Input is a payment due under the contract.
The offer, if supplied, is the one accepted to form that contract.
A negative result only clears this exclusion. -/
def paymentExcluded (begins contract : PlainDate) (acceptedOffer : Option PlainDate) : Bool :=
  (compare contract begins).isLT || acceptedOffer.any (fun d => (compare d begins).isLT)

theorem earlierContractExcluded (begins contract : PlainDate)
    (h : (compare contract begins).isLT = true) (offer : Option PlainDate) :
    paymentExcluded begins contract offer = true := by simp [paymentExcluded, h]

end UKLaw.Legislation.NorthernIrelandTiming2010
