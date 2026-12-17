import UKLaw.Interpretation.PrimaryCommencement

/-! Original commencement of 33 public general Acts of 2010. Subjects are
canonical addresses in the reviewed Acts. The subject matcher is separate from
the source reader and its allocation of clause scopes. -/
namespace UKLaw.Legislation.WestminsterTiming2010

open Std.Time UKLaw.Interpretation.PrimaryCommencement

inductive Route where
  | statutoryDefault | assent | instant | nextDay | oneMonth | twoMonths | twelveMonths
  | byOrder | mixed
  deriving BEq, DecidableEq, Repr

/-- Zero after the main number denotes the parent address. A sole unnumbered
schedule is represented by 1. -/
inductive Subject where
  | body (sectionNo sub : Nat)
  | schedule (number paragraph sub : Nat)
  deriving BEq, DecidableEq, Repr

/-- Chapter 24 ss 28(8) and 47. The teletext amendments are distinguished
from the controls over the order. Repeal entries are below the address level. -/
def digitalEconomy : Subject → Route
  | .body 16 0 | .body 28 0 | .body 40 0 | .body 41 0 | .body 41 2
  | .body 45 _ | .schedule 2 .. | .schedule 1 0 _ | .schedule 1 10 0 => .mixed
  | .body 16 1 => .assent
  | .body 28 k => if k ≤ 7 then .byOrder else .twoMonths
  | .body 40 k => if [2,3,5,6].contains k then .byOrder else .twoMonths
  | .body 41 1 | .schedule 1 10 2 => .byOrder
  | .body n _ =>
    if [5,6,7,15,30,31,32,46,47,48].contains n then .assent
    else if [19,20,21,29,43].contains n then .byOrder else .twoMonths
  | .schedule 1 p _ => if [2,3,4,6,7,8,9].contains p then .byOrder else .twoMonths
  | _ => .mixed

/-- Chapter 28 s 26. The insertion of a new Schedule 1A is a single
address. Exceptions within its inserted text prevent dating the whole. -/
def financialServices : Subject → Route
  | .body 2 0 | .body 2 6 | .body 3 0 | .body 24 0 | .body 24 1 | .body 24 2
  | .schedule 1 0 _ | .schedule 1 1 _ | .schedule 2 0 _
  | .schedule 2 16 0 | .schedule 2 24 0 | .schedule 2 33 0 => .mixed
  | .body 2 k => if 2 ≤ k && k ≤ 4 then .byOrder else .assent
  | .body 3 k => if k == 1 || k == 4 then .assent else .twoMonths
  | .body n _ =>
    if (6 ≤ n && n ≤ 12) || n == 18 then .twoMonths
    else if [13,14,15,17].contains n then .byOrder else .assent
  | .schedule 1 2 _ => .assent
  | .schedule 2 16 k => if k == 3 then .twoMonths else .assent
  | .schedule 2 24 k => if k == 3 then .byOrder else .assent
  | .schedule 2 33 k => if k == 2 then .byOrder else if k == 4 then .twoMonths else .assent
  | .schedule 2 p _ =>
    if (7 ≤ p && p ≤ 10) || [12,14,15,17,18,19,20,26,29,46,47].contains p then .twoMonths
    else if [21,23,36].contains p then .byOrder else .assent
  | _ => .mixed

/-- Whole-address treatment. A direct route is withheld for a purpose-qualified
address, a split parent or an unsettled relationship to a Part. -/
def route (chapter : Nat) (subject : Subject) : Route :=
  match chapter, subject with
  | 1, _ | 6, _ | 11, _ | 35, _ | 41, _ => .assent
  | 2, _ => .instant
  | 3, _ | 14, _ | 34, _ | 39, _ => .statutoryDefault
  | 7, .body 8 _ | 19, .body 4 _ => .statutoryDefault
  | 7, _ | 10, _ | 18, _ | 19, _ => .byOrder
  | 9, .body n _ => if 19 ≤ n && n ≤ 26 then .twoMonths else .assent
  | 9, _ => .assent
  | 15, .body 186 0 | 15, .schedule 24 .. | 15, .schedule 28 .. => .mixed
  | 15, .body 186 2 => .assent
  | 15, .body n _ => if n ≥ 202 && ![202,206,211].contains n then .assent else .byOrder
  | 15, _ => .byOrder
  | 16, .body 3 _ => .assent
  | 16, _ => .byOrder
  | 17, .body n _ =>
    if n == 33 || (47 ≤ n && n ≤ 54) || 57 ≤ n then .assent else .byOrder
  | 17, _ => .byOrder
  | 20, _ => .twelveMonths
  | 21, _ | 22, _ => .twoMonths
  | 23, .body 17 0 | 23, .body 19 0 => .mixed
  | 23, .body 17 k => if k ≥ 4 then .assent else .byOrder
  | 23, .body 19 k => if k ≤ 4 then .assent else .byOrder
  | 23, .body n _ => if [16,18,20].contains n then .assent else .byOrder
  | 23, _ => .byOrder
  | 24, s => digitalEconomy s
  | 25, .body n _ => if n == 41 || n == 42 || n ≥ 47 then .assent else .byOrder
  | 25, _ => .byOrder
  | 26, .body 23 _ => .twoMonths
  | 26, .body n _ => if n == 24 || n ≥ 26 then .assent else .byOrder
  | 26, .schedule 3 0 _ => .mixed
  | 26, _ => .byOrder
  | 27, .body 35 _ | 27, .schedule 1 0 _ | 27, .schedule 1 1 _ | 27, .schedule 1 5 _ => .mixed
  | 27, .body n _ =>
    if n ≥ 30 then .assent else if 18 ≤ n && n ≤ 23 then .byOrder else .twoMonths
  | 27, .schedule _ p _ => if p == 7 || p == 8 then .byOrder else .twoMonths
  | 28, s => financialServices s
  | 29, .body n _ => if n ≥ 48 then .assent else .byOrder
  | 29, .schedule 5 .. | 29, .schedule 4 43 _ => .byOrder
  | 29, _ => .mixed
  | 32, .body n _ => if n ≥ 15 then .assent else .byOrder
  | 32, _ => .byOrder
  | 36, .body 2 _ | 37, .body 2 _ => .twoMonths
  | 36, _ | 37, _ => .assent
  | 38, .body 51 _ | 38, .schedule 1 11 _ => .byOrder
  | 38, .body 52 _ | 38, .schedule 1 0 _ | 38, .schedule 2 .. => .mixed
  | 38, .body n _ => if n ≥ 53 then .assent else .nextDay
  | 38, .schedule 1 .. => .nextDay
  | 40, .body n _ => if [2,3,14].contains n then .assent else .oneMonth
  | 40, _ => .oneMonth
  | _, _ => .mixed

/-- Only unqualified calendar starts can be projected through this function.
Chapter 2 s 3(2) specifies the passing instant within the known date. -/
def clock (assent : PlainDate) (r : Route) : Option Reading :=
  let read := readTiming .parliamentAct assent .commencement
  match r with
  | .statutoryDefault => some (read .statutoryDefault)
  | .assent => some (read (.daysFromAssent 0))
  | .nextDay => some (read (.daysFromAssent 1))
  | .oneMonth => some (read (.monthsAndDaysBeginningFromAssent 0 1 0))
  | .twoMonths => some (read (.monthsAndDaysBeginningFromAssent 0 2 0))
  | .twelveMonths => some (read (.monthsAndDaysBeginningFromAssent 0 12 0))
  | .byOrder => some (read .byAppointment)
  | .mixed | .instant => none

theorem noOrderDate (d : PlainDate) : clock d .byOrder = some .delegatedAppointment := rfl
theorem noInstantToMidnight (d : PlainDate) : clock d .instant = none := rfl
theorem noWholeDate (d : PlainDate) : clock d .mixed = none := rfl

structure Group where
  subject : Subject
  stated : Route
  count : Nat

private def earlier : Subject → Subject → Bool
  | .body a b, .body x y => a < x || (a == x && b < y)
  | .body .., .schedule .. => true
  | .schedule .., .body .. => false
  | .schedule a b c, .schedule x y z => a < x || (a == x && (b < y || (b == y && c < z)))

/-- Ordered keys enforce uniqueness. Each canonical address contributes one
unit of weight, including when multiple CLML fragments share that address. -/
def partition (chapter sections schedules addresses : Nat) (groups : List Group) : Bool :=
  let keys := groups.map Group.subject
  let bodyRoots := keys.filterMap fun | .body n 0 => some n | _ => none
  let scheduleRoots := keys.filterMap fun | .schedule n 0 0 => some n | _ => none
  bodyRoots == (List.range sections).map (· + 1) &&
    scheduleRoots == (List.range schedules).map (· + 1) &&
    (keys.zipWith earlier keys.tail).all id &&
    (groups.map Group.count).sum == addresses &&
    groups.all (fun g => g.count > 0 && route chapter g.subject == g.stated)

/-- Chapter 17 ss 33 and 59. Even a documented pilot supplies no
general commencement under s 59. The pilot itself can be limited by area. -/
def pilot (n : Nat) (hasOrder inPeriod inArea evaluationPurpose : Bool) : Bool :=
  24 ≤ n && n ≤ 32 && hasOrder && inPeriod && inArea && evaluationPurpose

theorem pilotDoesNotAppoint (n : Nat) (h : 24 ≤ n) (k : n ≤ 32) :
    route 17 (.body n 0) = .byOrder := by
  simp [route, show n ≠ 33 by omega, show ¬ 47 ≤ n by omega, show ¬ 57 ≤ n by omega]

/-- Chapter 24 s 28(9) to (11). The facts concern an OFCOM s 218A report
laid by the Secretary of State and applications for the teletext licence. -/
def teletextGate (reportLaid invited noTimelyApplications noAwardPossible
    satisfiedPublicInterest draftLaidBoth approvedBoth : Bool) : Bool :=
  (reportLaid || (invited && (noTimelyApplications || noAwardPossible))) &&
    satisfiedPublicInterest && draftLaidBoth && approvedBoth

/-- Chapter 28 s 26(1)(b),(k). Only for the inserted paragraphs in
Schedule 1A and the associated portions of s 2(6). -/
def insertedSchedule1A (paragraph : Nat) : Route :=
  if paragraph == 0 || paragraph > 16 then .mixed
  else if [13,15,16].contains paragraph then .byOrder else .assent

/-- Chapter 26 s 19(3) to (6). The elapsed months are from the earliest
s 11 commencement for any purpose. Each argument is a factual condition. -/
def review19 (elapsedMonths : Nat) (independentReview publicConsultation reportLaid
    draftLaidBoth approvedBoth : Bool) : Bool :=
  elapsedMonths ≥ 18 && independentReview && publicConsultation &&
    reportLaid && draftLaidBoth && approvedBoth

/-- The extra s 20 conditions apply to Schedule 1. The elapsed time
under s 20(2) is an independent input, with no transfer of the s 19(5)
earliest-purpose definition beyond its stated scope. -/
def scheduleOneGate (met19 : Bool) (elapsedMonths : Nat)
    (pilotReviewCompleted fullIndependentEvaluation reportLaid : Bool) : Bool :=
  met19 && elapsedMonths ≥ 18 && pilotReviewCompleted && fullIndependentEvaluation && reportLaid

/-! Separate evidence for two numbering anomalies. This evidence does not
alter the original statutory routes. -/

inductive Numbering where
  | printedAndDated | xmlOnly | other
  deriving DecidableEq

def numbering (printed enacted dated : List String) : Numbering :=
  if printed == enacted && enacted == dated && !(decide printed.Nodup) then .printedAndDated
  else if decide printed.Nodup && !(decide enacted.Nodup) && dated.isEmpty then .xmlOnly
  else .other

/-- SI 2010/2169 arts 3(2)(a) and 4 and the Schedule. The earlier
date is limited to what is needed to exercise the power in s 4(2)(f). -/
def floodStart (neededForPower : Bool) : PlainDate :=
  if neededForPower then ⟨2010, 9, 1, by decide⟩ else ⟨2010, 10, 1, by decide⟩

/-- Protection of Freedoms Act 2012 Sch 9 para 4(2) and Sch 10 Pt 1.
The date assumes commencement of those provisions under SI 2013/2104. -/
def omittedByParagraph4 (sectionNo : Nat) : Option PlainDate :=
  if sectionNo == 14 || (16 ≤ sectionNo && sectionNo ≤ 19) || (21 ≤ sectionNo && sectionNo ≤ 23)
  then some ⟨2013, 10, 31, by decide⟩ else none

end UKLaw.Legislation.WestminsterTiming2010
