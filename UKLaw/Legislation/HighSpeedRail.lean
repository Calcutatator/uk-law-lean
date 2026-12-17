import UKLaw.Evidence
import UKLaw.Interpretation.Periods

/-! High Speed Rail (London – West Midlands) Act 2017, ss 10, 70 and Sch 13.
High Speed Rail (West Midlands – Crewe) Act 2021, ss 9, 59, 64 and Sch 13.
The two Acts use the same acquisition limits and interest tests. Evaluate
each parcel, qualifying interest and notice separately. -/

namespace UKLaw.Legislation.HighSpeedRail
open Std.Time Interpretation.Periods

inductive Act where
  | london | crewe
deriving Repr, DecidableEq

def assent : Act → PlainDate
  | .london => ⟨2017, 2, 23, by decide⟩
  | .crewe => ⟨2021, 2, 11, by decide⟩

/-- Distinguish the original material, the appointment by SI 2017/209
reg 2, the consequent changes, and later amendments by the second Act. -/
inductive Origin where
  | atPassage (act : Act)
  | section11OrSchedule14
  | amendmentBySchedule14
  | amendmentByCrewe
deriving Repr, DecidableEq

def start : Origin → PlainDate
  | .atPassage a => assent a
  | .section11OrSchedule14 | .amendmentBySchedule14 =>
    (PlainDate.ofYearMonthDayClip 2017 2 23).addDays 1
  | .amendmentByCrewe => assent .crewe

def ordinaryLastDay (a : Act) : PlainDate := lastDayBeginningWith (assent a) 60

/-- The order must relate to this land. Establishing procedural validity
(including special parliamentary procedure) is a separate input. -/
structure Extension where
  earlierExtensionOfThisLand : Finding
  validOrderInEffectForLand : Finding
  finalDay : PlainDate

def extensionWithinLimits (a : Act) (e : Extension) : Finding :=
  if compare e.finalDay (ordinaryLastDay a) != .gt ||
     compare e.finalDay (lastDayBeginningWith (assent a) 120) == .gt then .ruledOut
  else e.earlierExtensionOfThisLand.not.and e.validOrderInEffectForLand

theorem noSecondExtension (a : Act) (e : Extension)
    (prior : e.earlierExtensionOfThisLand = .established) :
    extensionWithinLimits a e = .ruledOut := by
  unfold extensionWithinLimits
  split
  · rfl
  · rw [prior]
    cases e.validOrderInEffectForLand <;> rfl

/-- Review the potentially operative order in an otherwise complete history.
If the search is incomplete use unknown. A failed second order cannot
displace the first one, which must be reviewed in its own right. -/
inductive OrderEvidence where
  | noExtension | reviewed (order : Extension) | unknown

/-- The time bar is common to serving the specified notice to treat
and executing the specified vesting declaration. It does not settle
whether other conditions for exercising either power are satisfied. -/
def timeBar (a : Act) (day : PlainDate) (order : OrderEvidence) : Finding :=
  if compare day (ordinaryLastDay a) != .gt then .ruledOut
  else if compare day (lastDayBeginningWith (assent a) 120) == .gt then .established
  else match order with
    | .noExtension => .established
    | .unknown => .unverified
    | .reviewed e =>
      if e.earlierExtensionOfThisLand != .ruledOut then .unverified
      else if compare day e.finalDay == .gt then .established else (extensionWithinLimits a e).not

theorem earlierOrderNeedsReview (a : Act) (d : PlainDate) (e : Extension)
    (past : compare d (ordinaryLastDay a) = .gt)
    (withinCap : compare d (lastDayBeginningWith (assent a) 120) ≠ .gt)
    (prior : e.earlierExtensionOfThisLand = .established) :
    timeBar a d (.reviewed e) = .unverified := by
  simp [timeBar, past, withinCap, prior]

theorem beyondOuterLimit (a : Act) (day : PlainDate) (order : OrderEvidence)
    (past : compare day (ordinaryLastDay a) = .gt)
    (outer : compare day (lastDayBeginningWith (assent a) 120) = .gt) :
    timeBar a day order = .established := by
  simp [timeBar, past, outer]

/-! The 2017 Act Sch 6 para 2(4) and the 2021 Act Sch 7 para 2(5)
apply the Compulsory Purchase Act 1965 s 22(2) despite expiry of
the corresponding five-year period. This is a separate rule about
undisturbed possession following an omission after entry. -/

inductive OmissionClock where
  | undisputed (notice : PlainDate)
  | disputed (finallyEstablishedForClaimant : PlainDate)
  | unresolved

def omissionDeadline : OmissionClock → Option PlainDate
  | .undisputed d | .disputed d => some (d.addMonthsClip 6)
  | .unresolved => none

structure Omission where
  enteredOnCompulsoryPurchaseLand : Finding
  omittedByMistakeOrInadvertence : Finding
  clock : OmissionClock
  /-- Later of purchase or compensation for the interest and full payment
  of recoverable mesne profits to all entitled persons, where applicable. -/
  completedOn : Option PlainDate
  purchaseOrCompensationAndFullMesneProfits : Finding
  statutoryPaymentProcedureOrAsNearAsCircumstancesAdmit : Finding

def completedInTime (o : Omission) : Finding :=
  match omissionDeadline o.clock, o.completedOn with
  | some last, some done => if compare done last == .gt then .ruledOut else .established
  | _, _ => .unverified

/-- Only the subsection (1) protection. Supply compensation assessed
at entry, disregarding the acquiring authority's works, under (4)–(5). -/
def undisturbedPossession (o : Omission) : Finding :=
  (((o.enteredOnCompulsoryPurchaseLand.and o.omittedByMistakeOrInadvertence).and
    o.purchaseOrCompensationAndFullMesneProfits).and
    o.statutoryPaymentProcedureOrAsNearAsCircumstancesAdmit).and (completedInTime o)

theorem lateOmission (o : Omission) (last done : PlainDate)
    (window : omissionDeadline o.clock = some last) (paid : o.completedOn = some done)
    (late : compare done last = .gt) : undisturbedPossession o = .ruledOut := by
  have ht : completedInTime o = .ruledOut := by simp [completedInTime, window, paid, late]
  unfold undisturbedPossession
  rw [ht]
  have h (f : Finding) : f.and .ruledOut = .ruledOut := by cases f <;> rfl
  apply h

structure Interest where
  mayDisposeFeeSimpleInPossessionOrReversion : Finding
  mortgageeOutOfPossession : Finding
  holdsLease : Finding
  /-- Completed years remaining on the date notice is given. -/
  remainingYears : Option Nat

def qualifies (i : Interest) : Finding :=
  let owner := i.mayDisposeFeeSimpleInPossessionOrReversion.and i.mortgageeOutOfPossession.not
  let term := match i.remainingYears with
    | none => Finding.unverified
    | some n => if n ≥ 21 then .established else .ruledOut
  owner.or (i.holdsLease.and term)

/-- Depth in millimetres. The exclusion needs both the specified subsoil
or under-surface and exclusive use for construction at that depth. -/
def excluded (onlyForWorkAtLevel : Finding) (depth : Option Nat) : Finding :=
  onlyForWorkAtLevel.and (match depth with
    | none => .unverified
    | some n => if n > 9000 then .established else .ruledOut)

structure Request where
  interest : Interest
  subsurfaceOnlyForWorkAtLevel : Finding
  depthMM : Option Nat
  noticeToSecretarySpecifiesLandAndRequestsAcquisition : Finding

/-- Schedule 13 paragraphs 1–2. Assess the order as at the relevant notice. -/
def responseRequired (a : Act) (e : Extension) (r : Request) : Finding :=
  (((extensionWithinLimits a e).and
    (excluded r.subsurfaceOnlyForWorkAtLevel r.depthMM).not).and
    (qualifies r.interest)).and r.noticeToSecretarySpecifiesLandAndRequestsAcquisition

theorem deepSubsoil (a : Act) (e : Extension) (r : Request) (mm : Nat)
    (only : r.subsurfaceOnlyForWorkAtLevel = .established)
    (known : r.depthMM = some mm) (deep : 9000 < mm) :
    responseRequired a e r = .ruledOut := by
  simp only [responseRequired, excluded, only, known, if_pos deep]
  cases extensionWithinLimits a e <;> cases qualifies r.interest <;>
    cases r.noticeToSecretarySpecifiesLandAndRequestsAcquisition <;> rfl

/-- Three calendar months immediately following receipt. The receipt day
is excluded and the last day is clipped for a short final month. -/
def responseDeadline (received : PlainDate) : PlainDate := received.addMonthsClip 3

inductive Answer where
  | agreedWholeOrPart | exercisedPowersWholeOrPart | declinedAllByNotice
deriving Repr, DecidableEq

/-- All input events are for this person's specified interest. A complete
search must include agreements and exercises in relation to *part* only. -/
structure History where
  received : PlainDate
  asOf : PlainDate
  replies : List (PlainDate × Answer)
  completeThroughAsOf : Finding
  withdrewCompliantNoticeToTreat : Finding
  acquiredOnlyPartInPursuanceOfResponse : Finding

def timely (h : History) (d : PlainDate) : Bool :=
  compare d h.received == .gt && compare d h.asOf != .gt &&
    compare d (responseDeadline h.received) != .gt

def failure (h : History) : Finding :=
  if h.replies.any (fun p => timely h p.1) ||
      compare h.asOf (responseDeadline h.received) != .gt then .ruledOut
  else if h.completeThroughAsOf == .established then .established else .unverified

def declined (h : History) : Finding :=
  if h.replies.any (fun p => timely h p.1 && p.2 == .declinedAllByNotice) then .established
  else if h.completeThroughAsOf == .established then .ruledOut else .unverified

/-- Paragraph 3. Failure, withdrawal or refusal affects *all* the specified
land for that interest. Actual partial acquisition affects the remainder.
A negative answer here leaves other grounds of cessation open. -/
def ceased (duty : Finding) (h : History) (inRemainder : Finding) : Finding :=
  let allLand := ((failure h).or h.withdrewCompliantNoticeToTreat).or (declined h)
  duty.and (allLand.or (h.acquiredOnlyPartInPursuanceOfResponse.and inRemainder))

theorem withdrawalEndsAll (h : History) (rem : Finding)
    (withdrawn : h.withdrewCompliantNoticeToTreat = .established) :
    ceased .established h rem = .established := by
  unfold ceased
  rw [withdrawn]
  cases failure h <;> rfl

theorem partialEndsRemainder (h : History)
    (part : h.acquiredOnlyPartInPursuanceOfResponse = .established) :
    ceased .established h .established = .established := by
  unfold ceased
  rw [part]
  cases failure h <;> cases h.withdrewCompliantNoticeToTreat <;> cases declined h <;> rfl

/-- 2021 s 59(3)–(4). The clock restarts on actual publication.
Use none only for the first report. -/
def woodlandDeadline (previousPublication : Option PlainDate) : PlainDate :=
  lastDayBeginningWith (previousPublication.getD (assent .crewe)) 12

/-- Section 59(1),(2),(5). Per qualifying phase and reporting period,
alongside any other information specified by the Secretary of State. -/
def woodlandOmission (works impactInfo furtherRequiredInfo : Finding) : Finding :=
  works.and (impactInfo.and furtherRequiredInfo).not

end UKLaw.Legislation.HighSpeedRail
