import UKLaw.Evidence
import UKLaw.Legislation.HolidayPayClaims
import UKLaw.Interpretation.Periods
import UKLaw.Interpretation.EventCommencement

/-! Initial appointments of the Apprenticeships, Skills, Children and
    Learning Act 2009, with study and training as a worked example. -/
namespace UKLaw.Legislation.StudyTraining2009
open Std.Time UKLaw.Interpretation.EventCommencement

def jan : PlainDate := ⟨2010,1,12,by decide⟩
def april : PlainDate := ⟨2010,4,1,by decide⟩
def sep : PlainDate := ⟨2010,9,1,by decide⟩
def sepEnd : PlainDate := ⟨2010,9,30,by decide⟩
def feb : PlainDate := ⟨2011,2,28,by decide⟩
def march : PlainDate := ⟨2011,3,1,by decide⟩
def spring : PlainDate := ⟨2011,4,6,by decide⟩
def august : PlainDate := ⟨2011,8,1,by decide⟩

inductive Reading
  | exactStart (day : PlainDate)
  | startedBy (day : PlainDate)
  | reserved
deriving Repr, DecidableEq

inductive Subject
  | body (n sub : Nat) (limb : String)
  | schedule (n paragraph sub : Nat)
deriving Repr, DecidableEq

/-- Only the reviewed complete units. In particular S.I. 2010/1891
    changes the entries for ss.242–250 and S.I. 2010/1702 removes s.155. -/
def body (n i : Nat) (limb : String) : Reading :=
  if [55,56,126,195,203,204,226,257,258,261].contains n ||
     (227 ≤ n && n ≤ 241) || (251 ≤ n && n ≤ 255) ||
     (n == 112 && [1,2,3].contains i) || (n == 178 && i == 2) ||
     (n == 202 && [1,2].contains i) ||
     (n == 193 && ([1,3,4,5].contains i || (i == 2 && limb == "a"))) then .exactStart jan
  else if [112,125,194,225,178].contains n then .startedBy april
  else if n == 193 then
    if i == 2 && limb == "b" then .exactStart april else .startedBy april
  else if (41 ≤ n && n ≤ 44) || [46,47,53,54,57].contains n ||
          (60 ≤ n && n ≤ 90) || (100 ≤ n && n ≤ 104) || (106 ≤ n && n ≤ 111) ||
          (113 ≤ n && n ≤ 124) || n == 196 || n == 197 || n == 256 ||
          (127 ≤ n && n ≤ 144) || n == 147 ||
          (n == 148 && (i == 2 || (i == 1 && ["a","b"].contains limb))) ||
          (149 ≤ n && n ≤ 154) || n == 156 || n == 157 || (n == 158 && i == 2) ||
          ([159,160].contains n && [1,2].contains i) || (161 ≤ n && n ≤ 173) ||
          (175 ≤ n && n ≤ 177) || n == 179 || (181 ≤ n && n ≤ 191) then .exactStart april
  else if n == 59 then .startedBy sep
  else if (242 ≤ n && n ≤ 245) || (n == 249 && i == 3) then .exactStart sep
  else if 23 ≤ n && n ≤ 27 then .exactStart sepEnd
  else if n == 202 then (if i == 3 then .exactStart feb else .startedBy feb)
  else if (13 ≤ n && n ≤ 16) || n == 38 then .exactStart march
  else if [1,3,4,5,6,17,37,105].contains n then .exactStart spring
  else if 32 ≤ n && n ≤ 36 then .startedBy august
  else .reserved

/-- Welsh powers under s.269(3) mean the orders of the Secretary of
    State alone cannot settle every paragraph of Schedules 6 and 12. -/
def schedule (n p i : Nat) : Reading :=
  if [13,15].contains n || (n == 2 && p == 10) || (n == 8 && 12 ≤ p && p ≤ 14)
    then .exactStart jan
  else if n == 2 then
    if 2 ≤ p && p ≤ 5 then .exactStart april
    else if 7 ≤ p && p ≤ 9 then .startedBy april else .startedBy sep
  else if n == 8 then .startedBy april
  else if n == 3 && p > 0 && (p != 13 || [1,3,4].contains i) then .exactStart april
  else if [4,5,7,9,10,11].contains n ||
      (n == 6 && p > 0 && !(54 ≤ p && p ≤ 56)) ||
      (n == 12 && ((1 ≤ p && p ≤ 10) || p == 12 || (20 ≤ p && p ≤ 26) ||
        p == 28 || (30 ≤ p && p ≤ 43))) then .exactStart april
  else .reserved

def initial : Subject → Reading
  | .body n i limb => body n i limb
  | .schedule n p i => schedule n p i

/-- 2010/303 Sch.3 uses the mean monthly head count, including anyone
    employed for only part of that month. Avoid truncating the mean. -/
def largeEnough (monthsInExistence : Nat) (monthly : List Nat) : Finding :=
  let n := min monthsInExistence 12
  if n == 0 || monthly.length != n then .unverified
  else if monthly.sum < 250 * n then .ruledOut else .established

/-- 2011/882 removed the whole proposed second stage in advance. -/
def smallEmployerStage (asOf : PlainDate) :=
  activation spring (some ⟨2011,3,21,by decide⟩) asOf

def covered (asOf : PlainDate) (monthsInExistence : Nat) (monthly : List Nat) : Finding :=
  if compare asOf (⟨2010,4,6,by decide⟩ : PlainDate) == .lt then .ruledOut
  else largeEnough monthsInExistence monthly

/-- Specific Education Act amendments in 2009/3317 art.3 and
    2010/303 art.8. The year is the opening year under s.509AC.
    No restriction on an entire s.57 is inferred from two insertions. -/
inductive TransportAmendment
  | section55 | section56 | scheduleTwo (paragraph : Nat)
  | insertion509AB6ca | insertion508G | insertion508I | other
deriving Repr, DecidableEq

def academicYearCondition (change : TransportAmendment) (firstYear : Nat) : Finding :=
  let fromYear (year : Nat) := if firstYear < year then Finding.ruledOut else .established
  match change with
  | .section55 | .section56 => fromYear 2010
  | .scheduleTwo p => if 7 ≤ p && p ≤ 9 then fromYear 2010 else .unverified
  | .insertion509AB6ca | .insertion508G | .insertion508I => fromYear 2011
  | .other => .unverified

/-- Sch.3 para.13(2),(4) and 2010/303 Sch.2. The YPLA's first
    academic year is a short one. Only the advance-publication
    condition starts with the second year. Later repeal is separate. -/
inductive PlanYear
  | first
  | subsequent (indexFromZero : Nat)
deriving DecidableEq, Repr

def planOpening : PlanYear → PlainDate
  | .first => april
  | .subsequent n => sep.addYearsClip (Year.Offset.ofNat n)

def advancePublication (year : PlanYear) (published : PlainDate) : Option Bool :=
  match year with
  | .first => none
  | .subsequent _ => some (compare published (planOpening year) == .lt)

theorem firstPlan :
    advancePublication .first april = none ∧
    advancePublication (.subsequent 0) ⟨2010,8,31,by decide⟩ = some true ∧
    advancePublication (.subsequent 0) sep = some false := by decide +kernel

/-- S.I. 2010/1891 art.3. The start of s.249(3) does not by itself
    rename pupil referral units. -/
def readAsPupilReferralUnit (day : PlainDate) (subsectionOneStarted : Finding) : Finding :=
  if compare day sep == .lt then .ruledOut else
  match subsectionOneStarted with
  | .ruledOut => .established
  | .established => .ruledOut
  | .unverified => .unverified

/-- Enacted ERA ss.63D–E and 2010/800 reg.2, 2010/156 regs.3–4.
    The statutory weeks are supplied after the Part XIV continuity rules.
    The last-application details are required only if there was one. -/
structure Request where
  employee : Finding
  continuousWeeks : Option Nat
  excludedClass : Finding
  studyOrTraining : Finding
  improveEffectiveness : Finding
  improveBusiness : Finding
  identifiesStatutoryRequest : Finding
  writtenAndDated : Finding
  proposedStudyDetails : Finding
  explainsBenefits : Finding
  previousApplication : Finding
  previousDateAndMethod : Finding
  furtherConditions : Finding
deriving DecidableEq, Repr

def service : Option Nat → Finding
  | none => .unverified
  | some weeks => if weeks < 26 then .ruledOut else .established

def allRequired (xs : List Finding) : Finding := xs.foldr Finding.and .established

def request (coverage : Finding) (r : Request) : Finding :=
  allRequired [coverage, r.employee, service r.continuousWeeks, r.excludedClass.not,
    r.studyOrTraining, r.improveEffectiveness, r.improveBusiness, r.identifiesStatutoryRequest,
    r.writtenAndDated, r.proposedStudyDetails, r.explainsBenefits,
    r.previousApplication.not.or r.previousDateAndMethod, r.furtherConditions]

/-- s.63F. The earlier request must fall in the twelve months ending
    with receipt of this one. Ignoring an earlier request is separate
    from supplying the previous submission details in this request. -/
def handlingDuty (validReceived earlierInPeriod disregard : Finding) : Finding :=
  validReceived.and (earlierInPeriod.not.or disregard)

inductive Refusal
  | employeeEffectiveness | businessPerformance | costs | customerDemand
  | reorganisation | recruitment | quality | performance | insufficientWork
  | plannedStructuralChanges | other (specifiedByRegulations : Finding)
deriving DecidableEq, Repr

/-- This addresses the statutory restriction on reasons for refusal.
    The belief must concern the application or the part being refused. -/
def reasonTest (reason : Refusal) (employerThinksApplicable : Finding) : Finding :=
  match reason with
  | .other specified => specified.and employerThinksApplicable
  | _ => employerThinksApplicable

def awardCap (statutoryWeekPay : Nat) := 8 * statutoryWeekPay

theorem serviceBoundary : service (some 25) = .ruledOut ∧ service (some 26) = .established ∧
    service none = .unverified := by decide

theorem priorDisregarded (valid : Finding) :
    handlingDuty valid .established .established = valid := by cases valid <;> rfl

theorem unlistedReason (belief : Finding) :
    reasonTest (.other .ruledOut) belief = .ruledOut := by rfl

/-- S.I. 2010/155 reg.3, conditional on the specified reasons for
    failure to start or the three conditions for mistaken resubmission. -/
def disregardRequired (requested preventedByEmergency cancelledByListedPerson
    employeeResponsible mistakenTooEarly otherwiseConsiderable withdrawalAtSubmission : Finding) : Finding :=
  let failedStart := preventedByEmergency.or (cancelledByListedPerson.and employeeResponsible.not)
  requested.and (failedStart.or (allRequired [mistakenTooEarly, otherwiseConsiderable, withdrawalAtSubmission]))

/-- Ordinary days for regs.4–5, 8, 10–11 with no extension, absence
    or other special timing arrangement. Meeting exceptions are separate. -/
inductive Step
  | applicationMeeting | decision | appeal | appealMeeting | appealDecision
deriving Repr, DecidableEq

def ordinaryLastDay (step : Step) (trigger : PlainDate) : PlainDate :=
  trigger.addDays (if step == .applicationMeeting then 28 else 14)

/-- Regulation 2(3)(b) actually names the s.63D application in the
    rule for a posted notice. Keep the two dates visible to the caller.
    No reading is selected where they differ. -/
inductive Transmission
  | electronic (sent : PlainDate)
  | post (applicationDelivery noticeDelivery : PlainDate)
  | unknown
deriving Repr, DecidableEq

def noticeDay : Transmission → Option PlainDate
  | .electronic d => some d
  | .post a b => if a = b then some a else none
  | .unknown => none

def ordinaryAppealEnd (delivery : Transmission) : Option PlainDate :=
  (noticeDay delivery).map (ordinaryLastDay .appeal)

theorem differentPostalDays (a b : PlainDate) (h : a ≠ b) :
    ordinaryAppealEnd (.post a b) = none := by simp [ordinaryAppealEnd, noticeDay, h]

theorem samePostalDay (a : PlainDate) :
    ordinaryAppealEnd (.post a a) = ordinaryAppealEnd (.electronic a) := by
  simp [ordinaryAppealEnd, noticeDay]

def meetingRequired (duty timelyWrittenAcceptance : Finding) :=
  duty.and timelyWrittenAcceptance.not

/-- Regs.6–7. The grant and refusal particulars are cumulative when
    the decision is split. Any variation needs documented agreement. -/
inductive Decision
  | fullGrant | fullRefusal | splitDecision
deriving Repr, DecidableEq

def decisionNotice (d : Decision) (writtenDated grantDetails refusalDetails
    identifiesParts varied variationExplained evidenceOfAgreement terms : Finding) : Finding :=
  let grant := allRequired [terms, grantDetails, varied.not.or (variationExplained.and evidenceOfAgreement)]
  writtenDated.and (match d with
    | .fullGrant => grant
    | .fullRefusal => refusalDetails
    | .splitDecision => allRequired [identifiesParts, grant, refusalDetails])

/-- Reg.19. Each counted absence is a qualifying missed meeting
    without reasonable cause. The last argument already includes
    the necessity of the requested information and lack of good cause. -/
def withdrawal (oral written : Finding) (missed : Nat) (refusal : Finding) :=
  oral.or (written.or ((if missed > 1 then Finding.established else .ruledOut).or refusal))

def confirmInWriting (oral written : Finding) (missed : Nat) (refusal : Finding) :=
  (withdrawal oral written missed refusal).and written.not

theorem missedMeetings :
    withdrawal .ruledOut .ruledOut 1 .ruledOut = .ruledOut ∧
    confirmInWriting .ruledOut .ruledOut 2 .ruledOut = .established ∧
    confirmInWriting .established .ruledOut 0 .ruledOut = .established ∧
    confirmInWriting .ruledOut .established 2 .ruledOut = .ruledOut := by decide

/-- Regulation 16. The employer must permit a single chosen fellow
    worker on a reasonable request for a covered meeting. -/
def accompany (coveredMeeting reasonableRequest oneChosenFellowWorker : Finding) : Finding :=
  allRequired [coveredMeeting, reasonableRequest, oneChosenFellowWorker]

/-- Compare dates for the outer limit. A later time on the same day
    can only be distinguished with additional time evidence. -/
def postpone (right unavailable convenient : Finding) (original alternative : PlainDate)
    (laterSameDay : Finding := .unverified) : Finding :=
  let later := match compare original alternative with
    | .lt => Finding.established
    | .gt => .ruledOut
    | .eq => laterSameDay
  if compare alternative (original.addDays 7) == .gt then .ruledOut
  else allRequired [right, unavailable, convenient, later]

theorem alternativeTime :
    postpone .established .established .established april april = .unverified ∧
    postpone .established .established .established april april .established = .established ∧
    postpone .established .established .established april (april.addDays 7) = .established ∧
    postpone .established .established .established april (april.addDays 8) = .ruledOut := by decide +kernel

/-- Only the complaint about a failure or threat under reg.16(2),(3),(5).
    Regulation 17(2) as amended by 2026/473, including its transitional
    rule. No extension, early conciliation or other adjustment is applied. -/
def ordinaryComplaintEnd (failureOrThreat : PlainDate) : Option PlainDate :=
  if compare failureOrThreat (⟨2010,4,6,by decide⟩ : PlainDate) == .lt then none else
    let months := if compare failureOrThreat (⟨2026,10,1,by decide⟩ : PlainDate) == .lt then 3 else 6
    some (UKLaw.Interpretation.Periods.lastDayBeginningWith failureOrThreat months)

/-- The week has to be valued and limited under the applicable legislation. -/
def companionCap (statutoryWeekPay : Nat) := 2 * statutoryWeekPay

/-- Regulation 17A, on the post-insertion facts. Day B is the
    earlier of actual or deemed receipt. The tribunal's discretionary
    further period under reg.17(2)(b) is a separate issue. -/
def adjustedComplaintEnd (failureOrThreat : PlainDate) (conciliation : HolidayPayClaims.Conciliation) :
    Assessment PlainDate :=
  if compare failureOrThreat (⟨2014,4,6,by decide⟩ : PlainDate) == .lt then
    .needsEvidence .proceedingsCommencement
  else
    match ordinaryComplaintEnd failureOrThreat with
    | none => .needsEvidence .proceedingsCommencement
    | some last => HolidayPayClaims.adjustedLastDay failureOrThreat last conciliation

theorem conciliationMinimum :
    adjustedComplaintEnd ⟨2026,10,1,by decide⟩
      (.establishedDates ⟨2027,3,28,by decide⟩ ⟨2027,4,2,by decide⟩) =
        .established ⟨2027,5,2,by decide⟩ := by decide +kernel

theorem separateCaps (w : Nat) (hw : 0 < w) : companionCap w < awardCap w := by
  unfold companionCap awardCap
  omega

theorem complaintTransition :
    ordinaryComplaintEnd ⟨2026,9,30,by decide⟩ = some ⟨2026,12,29,by decide⟩ ∧
    ordinaryComplaintEnd ⟨2026,10,1,by decide⟩ = some ⟨2027,3,31,by decide⟩ := by decide +kernel

theorem cancelledExpansion :
    smallEmployerStage spring = .revokedBeforeStart ∧
    covered spring 2 [249,250] = .ruledOut ∧ covered spring 2 [249,251] = .established := by decide +kernel

theorem noHistory (day : PlainDate) : covered day 0 [] ≠ .established := by
  unfold covered
  split <;> decide

theorem threshold (age : Nat) (l : List Nat)
    (pos : min age 12 ≠ 0) (h : l.length = min age 12) :
    largeEnough age l = .established ↔ 250 * min age 12 ≤ l.sum := by
  simp [largeEnough, h, pos]

theorem exceptionsPreserved :
    body 155 0 "" = .reserved ∧ body 249 1 "" = .reserved ∧
    body 249 3 "" = .exactStart sep ∧ body 250 0 "" = .reserved ∧
    body 40 0 "" = .reserved ∧ schedule 1 4 0 = .reserved := by decide +kernel

end UKLaw.Legislation.StudyTraining2009
