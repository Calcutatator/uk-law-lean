import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.Periods

/-! Finance (No. 2) Act 2017 (c.32). Historical starts of the reviewed
addresses and Schedule 16 penalties, including the 2021 changes to related
arrangements. Legal classifications and evidence are supplied facts. -/
namespace UKLaw.Legislation.FinanceNo2_2017

open Std.Time UKLaw.Interpretation.ProvisionLifecycle UKLaw.Interpretation.Periods

def assent : PlainDate := ⟨2017, 11, 16, by decide⟩
def reform : PlainDate := ⟨2021, 6, 10, by decide⟩
def digital : PlainDate := ⟨2026, 4, 1, by decide⟩

inductive Subject
  | sectionNo (n sub : Nat)
  | scheduleNo (n para : Nat)
  | vatPower | loan2018 | loan2020 | capitalLoss | imports
  | penaltyChanges | disclosureChanges | disclosure2026
deriving DecidableEq, Repr

inductive Rule
  | defaultDay | retrospective | disclosure | reviews | fulfilment
  | digitalParts | digitalWhole | vat | added18 | added20 | post | added21 | added26 | hold
deriving DecidableEq, Repr

/-- Only over the identified statutory addresses. The exceptional
section 62(3)(b) is supplied separately. A zero limb means the parent. -/
def rule : Subject → Rule
  | .sectionNo n sub =>
    if n = 0 ∨ n > 72 then .hold
    else if n = 44 ∧ sub ≠ 4 then .retrospective
    else if n = 56 ∧ (sub = 2 ∨ sub = 3) then .reviews
    else if 48 ≤ n ∧ n ≤ 59 then .fulfilment
    else if n = 60 then
      if sub = 0 then .digitalWhole else if sub ≤ 3 then .digitalParts else .defaultDay
    else if n = 61 then
      if sub ≤ 1 then .hold else if sub ≤ 5 then .digitalParts else .defaultDay
    else if n = 62 ∧ (sub = 0 ∨ sub = 3 ∨ sub = 4) then .vat
    else if n = 66 then .disclosure
    else .defaultDay
  | .scheduleNo n p =>
    if n = 0 ∨ n > 18 ∨ n = 14 ∨ (n = 2 ∧ (p = 0 ∨ p = 59)) ∨
        (n = 12 ∧ (p = 0 ∨ p = 2)) ∨ (n = 16 ∧ (p = 0 ∨ p = 42 ∨ p = 43)) then .hold
    else if n = 1 ∧ (p = 0 ∨ p = 10) then .retrospective
    else if n = 13 then .fulfilment
    else if n = 17 then .disclosure
    else .defaultDay
  | .vatPower => .defaultDay
  | .loan2018 => .added18
  | .loan2020 | .capitalLoss => .added20
  | .imports => .post
  | .penaltyChanges | .disclosureChanges => .added21
  | .disclosure2026 => .added26

def start : Rule → StartReading
  | .defaultDay => .wholeStarted assent
  | .retrospective => .fullyStartedBy assent
  | .disclosure => .fullyStartedBy ⟨2018, 1, 1, by decide⟩
  | .reviews => .fullyStartedBy ⟨2018, 4, 1, by decide⟩
  | .fulfilment | .vat => .fullyStartedBy ⟨2019, 4, 1, by decide⟩
  | .digitalParts => .wholeStarted digital
  | .digitalWhole => .fullyStartedBy digital
  | .added18 => .fullyStartedBy ⟨2018, 3, 15, by decide⟩
  | .added20 => .fullyStartedBy ⟨2020, 7, 22, by decide⟩
  | .post => .fullyStartedBy ⟨2020, 12, 31, by decide⟩
  | .added21 => .fullyStartedBy reform
  | .added26 => .fullyStartedBy ⟨2026, 3, 18, by decide⟩
  | .hold => .noWholeAuthorityLocated

theorem historicalOnly (day : PlainDate) (r : Rule) (ok : r ≠ .hold) :
    readOrdinary day (start r) none true = .laterEffectNeedsReview := by
  cases r <;> first | rfl | contradiction

/-- SI 2021/1079 reg.2 as amended by SI 2024/422. SI 2026/356 reg.3
revoked the appointment before the substituted date. -/
def delayed : PlainDate := ⟨2026, 4, 6, by decide⟩
def revoked : PlainDate := ⟨2026, 3, 24, by decide⟩
def oldAppointmentApplies (day : PlainDate) : Bool :=
  compare day delayed != .lt && compare day revoked == .lt

theorem noOverlap : compare revoked digital = .lt ∧ compare digital delayed = .lt ∧
    rule (.sectionNo 61 1) = .hold ∧ rule (.sectionNo 61 2) = .digitalParts ∧
    oldAppointmentApplies delayed = false := by decide +kernel

namespace Enablers

/-- Schedule 16 paras 4–6. Document includes the extended forms in para 5(5)–(6).
Each counteraction can be of all or part of the advantage. Finality includes
both the adjustments/assessment and amounts arising from them. -/
structure Defeat where
  listedDocumentClaimedAdvantage : Bool
  adjustmentsCounteracted : Bool
  adjustmentsAndAmountsFinal : Bool
  assessmentCounteredReasonablyExpectedAdvantage : Bool
  settlement : Option Bool  -- none = no settlement, some = whether it meets para 6(4)
  assessmentAndAmountsFinal : Bool
deriving Repr

inductive Route | document | assessment
deriving DecidableEq, Repr

def defeat (d : Defeat) : Option Route :=
  if d.listedDocumentClaimedAdvantage && d.adjustmentsCounteracted && d.adjustmentsAndAmountsFinal then
    some .document
  else if d.assessmentCounteredReasonablyExpectedAdvantage &&
          d.settlement.getD d.assessmentAndAmountsFinal then some .assessment
  else none

theorem conditionAPrecedesB (d : Defeat) (a : d.listedDocumentClaimedAdvantage = true)
    (b : d.adjustmentsCounteracted = true) (c : d.adjustmentsAndAmountsFinal = true) :
    defeat d = some .document := by simp [defeat, a, b, c]

/-- Paragraph 8. Advice includes opinions. Suggestion includes a proposal
or alteration. Evaluate each suggestion separately, at the time of advice. -/
structure Advice where
  usedInDesign : Bool
  suggestsArrangements : Bool
  reasonablyReadAsRecommendingAgainst : Bool
  reasonableViewToTaxAdvantage : Bool
  knewOrShouldKnowOfUseOrLikelyUseInAbusiveDesign : Bool
deriving Repr

def designAdvice (a : Advice) : Bool :=
  a.usedInDesign && a.suggestsArrangements && !a.reasonablyReadAsRecommendingAgainst &&
    a.reasonableViewToTaxAdvantage && a.knewOrShouldKnowOfUseOrLikelyUseInAbusiveDesign

/-- Paragraphs 7–12. A composite role is determined after disregarding
pre-assent acts. Business means the actor's business. Each knowledge
finding includes what the actor could reasonably be expected to know at
the statutory time. A non-advice designer is independently responsible
for design of these arrangements or a proposal they implemented.
The withdrawal exclusion here applies to that contribution alone.
Indispensability tests participation in the same capacity including by
another person. Relevant parties are T or a paragraph 11 participant. -/
inductive Role
  | designer (inBusiness responsible : Bool) (adviceOnly : Option Advice)
  | manager (inBusiness responsible knewAbusive withdrawalOnly noTaxPurposeInWithdrawal : Bool)
  | participant (entered indispensableForAdvantage knewAbusive : Bool)
  | financial (inBusiness suppliedProductToRelevantParty participationPurpose knewAbusivePurpose : Bool)
  | marketing (inBusiness implementedForT madeAvailable communicated withViewToEntry : Bool)
deriving Repr

def qualifies : Role → Bool
  | .designer business responsible advice =>
    business && responsible && advice.all designAdvice
  | .manager business responsible knows withdrawal noPurpose =>
    business && responsible && knows && !(withdrawal && noPurpose)
  | .participant entered needed knows => entered && needed && knows
  | .financial business product purpose knows => business && product && purpose && knows
  | .marketing business implemented offered informed purpose =>
    business && implemented && (offered || (informed && purpose))

theorem adverseAdvice (a : Advice) (b r : Bool) :
    qualifies (.designer b r (some {a with reasonablyReadAsRecommendingAgainst := true})) = false := by
  simp [qualifies, designAdvice]

theorem withdrawalOnly (b r k : Bool) :
    qualifies (.manager b r k true true) = false := by simp [qualifies]

structure Contribution where
  day : PlainDate
  role : Role
deriving Repr

def qualifying (a : Contribution) : Bool :=
  compare a.day assent != .lt && qualifies a.role

/-- A separate assessment for each actor. 'sameGroupCompanies' requires
both T and the actor to be companies and in the same statutory group.
No finding is inferred from absent evidence. -/
structure Case where
  entered : PlainDate
  reasonableMainTaxPurpose : Bool
  cannotReasonablyRegardCourseAsReasonable : Bool
  outcome : Defeat
  contributions : List Contribution
  isT : Bool
  sameGroupCompanies : Bool
  convictedForConduct : Bool
deriving Repr

/-- Paragraphs 1, 3, 7, 13, 52 and 62. -/
def liable (f : Case) : Bool :=
  compare f.entered assent != .lt && f.reasonableMainTaxPurpose &&
    f.cannotReasonablyRegardCourseAsReasonable && (defeat f.outcome).isSome &&
    f.contributions.any qualifying && !f.isT && !f.sameGroupCompanies && !f.convictedForConduct

theorem exclusions (f : Case) :
    liable {f with isT := true} = false ∧ liable {f with sameGroupCompanies := true} = false ∧
    liable {f with convictedForConduct := true} = false := by simp [liable]

theorem oldContributionIgnored (f : Case) (c : Contribution) (early : compare c.day assent = .lt) :
    liable {f with contributions := c :: f.contributions} = liable f := by
  simp [liable, qualifying, early]

/-- Single-bargain grouping and just and reasonable apportionment under
para 16(4)–(5) have already been performed. Every allocated share must
appear once. Inputs are in a consistent integral monetary unit. -/
inductive Destination | actor | thirdPartyByArrangement | other
deriving DecidableEq, Repr

structure Share where
  gross : Nat
  vatChargedByActor : Nat
  vatWithinGross : vatChargedByActor ≤ gross
  destination : Destination
  forEnablingWork : Bool
  countedPreviously : Bool

def relevant (s : Share) : Nat :=
  if s.forEnablingWork && !s.countedPreviously && s.destination != .other then
    s.gross - s.vatChargedByActor else 0

structure OtherPenalty where
  amount : Nat
  incurredForSameConduct : Bool
  assessed : Bool
  outsideParagraphOne : Bool
deriving Repr

def credit (p : OtherPenalty) : Nat :=
  if p.incurredForSameConduct && p.assessed && p.outsideParagraphOne then p.amount else 0

/-- Paragraphs 15–17. Leave excess-credit cases undecided. No choice
of discretionary reduction, remission, stay or compromise under para 18. -/
def amount (fees : List Share) (others : List OtherPenalty) : Option Nat :=
  let base := (fees.map relevant).sum
  let reduction := (others.map credit).sum
  if reduction ≤ base then some (base - reduction) else none

theorem noReuse (s : Share) (xs : List Share) (ps : List OtherPenalty) :
    amount ({s with countedPreviously := true} :: xs) ps = amount xs ps := by
  simp [amount, relevant]

theorem unassessedIgnored (p : OtherPenalty) (xs : List Share) (ps : List OtherPenalty) :
    amount xs ({p with assessed := false} :: ps) = amount xs ps := by
  simp [amount, credit]

/-- Schedule 16 para 21 and FA 2021 s.123(9)–(11). Only the actor's
contributions grounding this liability determine which regime applies. -/
def revised (f : Case) : Bool :=
  f.contributions.any (fun c => qualifying c && compare c.day reform != .lt)

/-- Cross multiplication avoids rounding percentage thresholds. The
counts are HMRC's reasonable belief, not an inference about actual defeats. -/
def threshold (updated : Bool) (total losses : Nat) : Bool :=
  if !updated then decide (2 * losses > total)
  else if total ≤ 20 then decide (2 * losses ≥ total)
  else if total ≤ 43 then decide (losses ≥ 11)
  else if total < 200 then decide (4 * losses ≥ total)
  else decide (losses ≥ 50)

theorem halfBoundary (n : Nat) (lo : 0 < n) (hi : n ≤ 10) :
    threshold false (2*n) n = false ∧ threshold true (2*n) n = true := by
  simp [threshold, show 2*n ≤ 20 by omega]

theorem thresholdNotTighter (n losses : Nat) (h : threshold false n losses = true) :
    threshold true n losses = true := by
  simp [threshold] at h
  simp only [threshold, Bool.not_true, Bool.false_eq_true, if_false]
  split
  · simp only [decide_eq_true_eq]; omega
  split
  · simp only [decide_eq_true_eq]; omega
  split <;> simp only [decide_eq_true_eq] <;> omega

/-- For related arrangements, evidence includes whether a threshold was
already reached at defeat or in the intervening period. Tribunal confirmation
includes the adjustments/assessment criterion in para 21(2C)–(2E).
The newer regime allows earlier defeats among the related cases to count. -/
structure Related where
  total : Nat
  losses : Nat
  repeated : 1 < total
  valid : losses ≤ total
  supportedByReasonableBelief : Bool
  reachedPreviously : Bool
  tribunalDefeatIncludingThisOne : Bool
  requestedEarlierAssessment : Bool

def passesDelay (updated : Bool) (r : Option Related) : Bool :=
  match r with
  | none => true  -- established unrelated case
  | some x => x.requestedEarlierAssessment || x.reachedPreviously ||
      (updated && x.tribunalDefeatIncludingThisOne) ||
      (x.supportedByReasonableBelief && threshold updated x.total x.losses)

theorem requestSufficesForDelayOnly (updated : Bool) (x : Related) :
    passesDelay updated (some {x with requestedEarlierAssessment := true}) = true := by
  simp [passesDelay]

/-- Paragraph 22. Supply the applicable base time under subpara (2)
as a day. Where a request was made it replaces the extension based on
the first qualifying defeat threshold. Dates here are proven past events. -/
def extend (base : PlainDate) : Option PlainDate → PlainDate
  | none => base
  | some event =>
    let untilDay := lastDayBeginningWith event 12
    if compare base untilDay == .lt then untilDay else base

def lastAssessment (base : PlainDate)
    (firstAfterDelay request materialInaccuracyKnown : Option PlainDate) : PlainDate :=
  extend (extend base (request.orElse fun _ => firstAfterDelay)) materialInaccuracyKnown

theorem requestOverridesThreshold (base d : PlainDate) (first knowledge : Option PlainDate) :
    lastAssessment base first (some d) knowledge = extend (extend base (some d)) knowledge := rfl

/-- A separate set of facts for each paragraph 23 route avoids mixing
the final decision notice with a different paragraph 26 referral. -/
structure Panel where
  qualifyingFinalNoticeOrReferralOpinion : Bool
  noticeRequired : Bool
  noticeGiven : Bool
  representationsPeriodExpired : Bool
  officerConsideredOpinionAndRepresentations : Bool
deriving Repr

def ready (p : Panel) : Bool :=
  p.qualifyingFinalNoticeOrReferralOpinion &&
    (!p.noticeRequired || (p.noticeGiven && p.representationsPeriodExpired)) &&
    p.officerConsideredOpinionAndRepresentations

structure Assessment where
  facts : Case
  related : Option Related
  relevantTime : PlainDate
  assessmentDay : PlainDate
  designatedOfficerDecision : Bool
  finalNoticeRoute : Panel
  referralRoute : Panel

/-- Paragraphs 19, 21–23. The relevant time is the separately established
paragraph 22 limit. Use a consistent chronology at the assessment date. -/
def assessAndNotify (a : Assessment) : Bool :=
  liable a.facts && passesDelay (revised a.facts) a.related &&
    compare a.assessmentDay a.relevantTime != .gt && a.designatedOfficerDecision &&
    (ready a.finalNoticeRoute || ready a.referralRoute)

def review : Option Assessment → Option Bool := Option.map assessAndNotify

theorem panelRequired (a : Assessment) (h : ready a.finalNoticeRoute = false)
    (j : ready a.referralRoute = false) : assessAndNotify a = false := by simp [assessAndNotify, h, j]

theorem convictionBlocksAssessment (a : Assessment) :
    assessAndNotify {a with facts := {a.facts with convictedForConduct := true}} = false := by
  simp [assessAndNotify, liable]

/-- Paragraphs 20 and 38. Only the ordinary payment window with no
appeal or stay. No new deadline inferred from the outcome of an appeal. -/
def paymentLastDay (issued : PlainDate) (appealOrStay : Bool) : Option PlainDate :=
  if appealOrStay then none else some (issued.addDays 29)

/-- Paragraphs 25(3)–(4) and 35(3)–(4). The optional date is a granted
extension following a written request. A request alone changes nothing. -/
def representationsLastDay (given : PlainDate) (granted : Option PlainDate) : PlainDate :=
  let ordinary := given.addDays 29
  match granted with
  | none => ordinary
  | some d => if compare ordinary d == .lt then d else ordinary

/-- Paragraph 22(2). For paragraphs 25 and 35 use a complete calendar-day
window. The new period begins at the end of its final day. For paragraph
26 the opinion is given as defined in paragraph 34(6). The referral
date rule applies only in the absence of the paragraph 35 notice. -/
inductive Clock
  | sameArrangements (defeatDay : PlainDate)
  | equivalent (noticeGiven : PlainDate) (extension : Option PlainDate)
  | referralWithoutNotice (opinionGiven : PlainDate)
  | referralWithNotice (noticeGiven : PlainDate) (extension : Option PlainDate)
deriving Repr

def baseLimit : Clock → PlainDate
  | .sameArrangements day | .referralWithoutNotice day => lastDayBeginningWith day 12
  | .equivalent day extension | .referralWithNotice day extension =>
    lastDayBeginningWith ((representationsLastDay day extension).addDays 1) 12

/-- Paragraph 23(4). Check what must accompany a notification when
given. Missing required reports do not undo the underlying liability. -/
def reportsIncluded (a : Assessment) (decisionReport referralReport : Bool) : Bool :=
  (!ready a.finalNoticeRoute || decisionReport) && (!ready a.referralRoute || referralReport)

theorem decisionReportRequired (a : Assessment) (h : ready a.finalNoticeRoute = true)
    (other : Bool) : reportsIncluded a false other = false := by simp [reportsIncluded, h]

/-- Paragraph 19(2) permits an estimate only for missing information
after all reasonable steps, with a reasonable estimate of consideration. -/
def estimateRoute (infoMissing reasonableSteps reasonableEstimate : Bool) : Bool :=
  infoMissing && reasonableSteps && reasonableEstimate

end Enablers
end UKLaw.Legislation.FinanceNo2_2017
