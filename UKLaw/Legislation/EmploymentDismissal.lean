import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Legislation.EmploymentDismissalSources

namespace UKLaw.EmploymentDismissal

open Std.Time EmploymentDismissalSources Interpretation.AppointedCommencement

private def before (a b : PlainDate) : Bool := (compare a b).isLT

private def later (a b : PlainDate) : PlainDate := if before a b then b else a

private def observed (condition : Bool) : Finding :=
  if condition then .established else .ruledOut

private def absent : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

private def dated (evidence : Option PlainDate) (missing : EvidenceNeeded) : Assessment PlainDate :=
  match evidence with
  | some day => .established day
  | none => .needsEvidence missing

inductive Jurisdiction where
  | greatBritain
  | northernIreland
deriving DecidableEq, Repr

inductive FirstEvent where
  | occurred (day : PlainDate)
  | didNotOccur
  | unverified
deriving DecidableEq, Repr

structure CommunicationFacts where
  firstInformed : FirstEvent
  firstReasonableOpportunity : FirstEvent
deriving DecidableEq, Repr

/-- *Gisda Cyf v Barratt*, paras. 31, 35–36 and 41. The circumstances of communication
    or reasonable discovery need evidence. The posted letter's date alone supplies neither. -/
def summaryDismissalDate (facts : CommunicationFacts) : Assessment PlainDate :=
  match facts.firstInformed, facts.firstReasonableOpportunity with
  | .occurred read, .occurred opportunity => .established (if before read opportunity then read else opportunity)
  | .occurred day, .didNotOccur | .didNotOccur, .occurred day => .established day
  | .didNotOccur, .didNotOccur => .outsideRule
  | _, _ => .needsEvidence .documentDate

inductive PostedNoticeTerm where
  | ordinaryContractRule
  | expressTermSatisfied (dateOfEffectiveService : PlainDate)
  | notEstablished
deriving DecidableEq, Repr

/-- *Haywood*, paras. 39–40. This is the effective giving of posted notice by an
    employer. The communication facts concern that notice. Its later expiry requires
    the notice wording and applicable contract terms. -/
def postedEmployerNoticeDate (term : PostedNoticeTerm) (actuallyReceived : Option PlainDate)
    (facts : CommunicationFacts) : Assessment PlainDate :=
  match term with
  | .expressTermSatisfied service => .established service
  | .notEstablished => .needsEvidence .applicableRegime
  | .ordinaryContractRule => (dated actuallyReceived .noticeStartDay).andThen fun receipt =>
    (summaryDismissalDate facts).andThen fun discovered =>
      if before discovered receipt then .needsEvidence .conflictingRules else .established discovered

inductive Ending where
  | notice (given expires : Option PlainDate)
  | withoutNotice (takesEffect : Assessment PlainDate)
  | limitingEvent (takesEffect : Option PlainDate)
deriving DecidableEq, Repr

inductive Actor where
  | employer
  | employee (entitledToResignByReasonOfEmployerConduct : Finding)
      (materialDateDuringEmployerNotice : Finding) (employerNoticeExpiry : Option PlainDate)
  | limitedTerm (renewedUnderSameContract : Finding)
deriving DecidableEq, Repr

structure Termination where
  actor : Actor
  ending : Ending
deriving DecidableEq, Repr

/-- Section 97(1) of the 1996 Act and Article 129(1) of the Northern Ireland order.
    The input records the legally effective notice, expiry or ending of the contract. -/
def ordinaryTerminationDate : Ending → Assessment PlainDate
  | .notice (some given) (some expiry) =>
    if before expiry given then .needsEvidence .conflictingRules else .established expiry
  | .notice _ expiry => dated expiry .endingDate
  | .withoutNotice effective => effective
  | .limitingEvent effective => dated effective .endingDate

private def withinEmployerNotice (ending : Ending) (gaveDuring : Finding) (employerExpiry : Option PlainDate) : Finding :=
  match ending with
  | .notice _ expiry =>
    let earlier := match expiry, employerExpiry with
      | some actual, some expected => observed (before actual expected)
      | _, _ => .unverified
    gaveDuring.and earlier
  | _ => .ruledOut

/-- Section 95 of the 1996 Act and Article 127 in Northern Ireland. The facts about
    a renewal, constructive dismissal, or an employee's earlier counter-notice are case evidence. -/
def isDismissal (termination : Termination) : Finding :=
  match termination.actor with
  | .employer => .established
  | .limitedTerm renewed => absent renewed
  | .employee constructive counterNotice expiry =>
    constructive.or (withinEmployerNotice termination.ending counterNotice expiry)

inductive DatePurpose where
  | general
  | qualifyingService
  | basicAward
  | weekPay
  | gbWrittenReasons
deriving DecidableEq, Repr

structure MinimumNoticeFacts where
  completedContinuousMonthsAtMaterialDate : Option Nat
  noMinimumUnderApplicableNoticeLaw : Finding
deriving DecidableEq, Repr

/-- Section 86(1) and Article 118(1). A month is a statutory calendar month.
    The evidence includes the rules on continuity, including the treatment of gaps. -/
def standardEmployerNoticeWeeks (continuousMonths : Nat) : Nat :=
  if continuousMonths == 0 then 0 else min 12 (max 1 (continuousMonths / 12))

/-- *Lancaster & Duke v Wileman*, paras. 33–34 and 38–39. Actual entitlement
    to end without notice matters. A dismissal described as gross misconduct can
    still require a finding under section 86(6). -/
def employerNoticeWeeks (facts : MinimumNoticeFacts) : Assessment Nat :=
  match facts.noMinimumUnderApplicableNoticeLaw, facts.completedContinuousMonthsAtMaterialDate with
  | .established, _ | _, some 0 => .established 0
  | .ruledOut, some months => .established (standardEmployerNoticeWeeks months)
  | _, _ => .needsEvidence .applicableRegime

private def extensionApplies (purpose : DatePurpose) : Actor → Finding :=
  if purpose == .general then fun _ => .ruledOut
  else fun actor => match actor with
    | .employer => .established
    | .employee _ duringNotice _ => if purpose == .gbWrittenReasons then .ruledOut else absent duringNotice
    | .limitedTerm _ => .ruledOut

private def materialDate (termination : Termination) (ordinary : PlainDate) : Assessment PlainDate :=
  match termination.ending with
  | .notice given _ => dated given .noticeStartDay
  | _ => .established ordinary

/-- The extension is limited to the purposes in section 97(2), (4) or Article 129(2), (4).
    Section 92(7) gives the separate Great Britain date rule for written reasons.
    The notice calculation uses calendar weeks from the material date. -/
def effectiveTerminationDate (jurisdiction : Jurisdiction) (purpose : DatePurpose) (termination : Termination)
    (notice : MinimumNoticeFacts) : Assessment PlainDate :=
  if purpose == .gbWrittenReasons && jurisdiction == .northernIreland then .outsideRule
  else
    (ordinaryTerminationDate termination.ending).andThen fun ordinary =>
      match extensionApplies purpose termination.actor with
      | .ruledOut => .established ordinary
      | .unverified => .needsEvidence .noticeStartDay
      | .established => (employerNoticeWeeks notice).andThen fun weeks =>
        if weeks == 0 then .established ordinary
        else (materialDate termination ordinary).map fun start => later ordinary (start.addDays (Day.Offset.ofNat (weeks * 7)))

inductive DismissalPhase where
  | priorRules
  | januaryAmendment
deriving DecidableEq, Repr

def phaseFor (effectiveDay : PlainDate) : DismissalPhase :=
  if before effectiveDay dismissalChangeDay then .priorRules else .januaryAmendment

inductive StagePurpose where
  | schedule3Paragraph5
  | anotherPurpose
  | unverified
deriving DecidableEq, Repr

/-- Regulation 2 appoints only Schedule 3 paragraph 5 and the corresponding use of
    section 25(5). Regulation 3 appoints the remainder, subject to regulation 4. -/
def appointment (path : String) (purpose : StagePurpose) : Assessment PlainDate :=
  if Provisions.coverage ⟨["schedule/3/paragraph/5"], []⟩ path == .entire then .established consequentialAuthorityDay
  else if path == "section/25/5" then
    match purpose with
    | .schedule3Paragraph5 => .established consequentialAuthorityDay
    | .anotherPurpose => .established dismissalChangeDay
    | .unverified => .needsEvidence .subjectMatter
  else if path == "section/25" || path == "schedule/3" then .needsEvidence .subjectMatter
  else if Provisions.coverage ⟨["section/25", "schedule/3"], []⟩ path == .entire then .established dismissalChangeDay
  else .outsideRule

/-- The case-sensitive set covers exactly the amendments listed in regulation 4(1).
    A parent path spanning both saved and unsaved changes requires a more specific query. -/
def amendmentPhase (path : String) (asOf effective : PlainDate) : Assessment DismissalPhase :=
  match Provisions.coverage ⟨caseSensitiveAmendments, []⟩ path with
  | .outside => .outsideRule
  | .part => .needsEvidence .subjectMatter
  | .entire => if before asOf dismissalChangeDay then .established .priorRules else .established (phaseFor effective)

def regulationSavedFromSection25Four (alreadyMadeUnderPrevious209Five : Finding) (asOf : PlainDate) : Finding :=
  (observed (!before asOf dismissalChangeDay)).and alreadyMadeUnderPrevious209Five

inductive QualificationTransitionReading where
  | ordinaryDateForRegulation4
  | section108DateForRegulation4
  | unsettled
deriving DecidableEq, Repr

/-- Preserve the question of which date to use when only the section 97 extension crosses
    the regulation 4 boundary. This concerns selection of the section 108(1) text.
    Measuring service under the selected text still uses the section 108(1) date. -/
def section108Phase (ordinary qualificationDay : PlainDate) (reading : QualificationTransitionReading)
    : Assessment DismissalPhase :=
  let ordinaryPhase := phaseFor ordinary
  let qualificationPhase := phaseFor qualificationDay
  match reading with
  | .ordinaryDateForRegulation4 => .established ordinaryPhase
  | .section108DateForRegulation4 => .established qualificationPhase
  | .unsettled =>
    if ordinaryPhase == qualificationPhase then .established ordinaryPhase else .needsEvidence .conflictingRules

inductive QualificationGround where
  | ordinary
  | specifiedMedicalSuspensionRequirement
  | rehabilitationExceptionUnderNew108Three
  | anotherEstablishedException
deriving DecidableEq, Repr

/-- Sections 108(1)–(5) and Article 140, taking the statutory ground as a reviewed fact.
    A spent conviction alone supplies no finding that the Rehabilitation of Offenders Act
    provision, read with the relevant exceptions order, applies. -/
def qualifyingMonthsRequired (jurisdiction : Jurisdiction) (phase : DismissalPhase) (ground : QualificationGround) : Nat :=
  let ordinary := match jurisdiction, phase with
    | .greatBritain, .priorRules => oldQualifyingMonths
    | .greatBritain, .januaryAmendment => newQualifyingMonths
    | .northernIreland, _ => niQualifyingMonths
  match ground with
  | .ordinary => ordinary
  | .specifiedMedicalSuspensionRequirement => 1
  | .rehabilitationExceptionUnderNew108Three =>
    if jurisdiction == .greatBritain && phase == .januaryAmendment then 0 else ordinary
  | .anotherEstablishedException => 0

/-- Section 211(3) postpones the statutory start by the days in the specified gaps
    that preserve continuity while being excluded from its length. -/
def adjustedServiceStart (start : PlainDate) (excludedDaysThatPreserveContinuity : Nat) : PlainDate :=
  start.addDays (Day.Offset.ofNat excludedDaysThatPreserveContinuity)

structure ServiceEvidence where
  measuredThrough : PlainDate
  completedStatutoryCalendarMonths : Nat
deriving DecidableEq, Repr

def meetsServiceRequirement (required : Nat) (measuredThrough : PlainDate) (service : Option ServiceEvidence) : Finding :=
  if required == 0 then .established else
  match service with
  | some evidence =>
    if evidence.measuredThrough == measuredThrough then observed (required ≤ evidence.completedStatutoryCalendarMonths) else .unverified
  | none => .unverified

/-- Assess the service condition for an established dismissal. Qualification under
    other enactments, the merits and the remedy are separate questions. -/
def serviceCondition (asOf : PlainDate) (jurisdiction : Jurisdiction) (termination : Termination)
    (notice : MinimumNoticeFacts) (ground : QualificationGround) (reading : QualificationTransitionReading)
    (service : Option ServiceEvidence) : Assessment Finding :=
  match isDismissal termination with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established =>
    (effectiveTerminationDate jurisdiction .general termination notice).andThen fun actual =>
      (effectiveTerminationDate jurisdiction .qualifyingService termination notice).andThen fun measuredThrough =>
        let phase := if jurisdiction == .northernIreland || before asOf dismissalChangeDay then .established .priorRules
          else section108Phase actual measuredThrough reading
        phase.map fun selected => meetsServiceRequirement (qualifyingMonthsRequired jurisdiction selected ground) measuredThrough service

inductive ReasonsDuty where
  | automatic
  | withinDaysOfRequest (days : Nat)
deriving DecidableEq, Repr

/-- Section 92 in Great Britain. The grounds and requested or automatic route are
    separate facts from the effective date against which service is measured. -/
def writtenReasonsDuty (phase : DismissalPhase) (baseScope automaticGround request : Finding)
    (section92Date : PlainDate) (service : Option ServiceEvidence) : Assessment ReasonsDuty :=
  match baseScope.and automaticGround with
  | .established => .established .automatic
  | .unverified => .needsEvidence .subjectMatter
  | .ruledOut =>
    let required := qualifyingMonthsRequired .greatBritain phase .ordinary
    match (baseScope.and request).and (meetsServiceRequirement required section92Date service) with
    | .established => .established (.withinDaysOfRequest 14)
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .subjectMatter

inductive FormerAwardLimit where
  | fixedCeiling (pence : Nat)
  | excludedBySection124OneA
  | section124OmittedForCase
deriving DecidableEq, Repr

/-- Read the former section 124(1ZA) ceiling for an ordinary compensatory award.
    The weekly pay has its own date under section 227. Higher amounts allowed by
    section 124(3) and (4) for reinstatement or re-engagement are separate. -/
def ordinaryAwardLimit (asOf effective : PlainDate) (weeksPayPence : Nat) (exception124OneA : Finding)
    : Assessment FormerAwardLimit :=
  let usesRepeal := !before asOf dismissalChangeDay && phaseFor effective == .januaryAmendment
  if usesRepeal then .established .section124OmittedForCase
  else match exception124OneA with
    | .established => .established .excludedBySection124OneA
    | .unverified => .needsEvidence .subjectMatter
    | .ruledOut =>
      if before effective cap2025Day || before dismissalAuditDay effective then .needsEvidence .applicableRegime
      else
        let ceiling := if before effective cap2026Day then oldCapPence else newCapPence
        .established (.fixedCeiling (min ceiling (weeksPayLimit * weeksPayPence)))

private def noShortNoticeException : MinimumNoticeFacts := ⟨some 8, .ruledOut⟩
private def lastDecemberDay := dismissalChangeDay.addDays (-1)
private def shortDecemberDismissal : Termination :=
  ⟨.employer, .withoutNotice (.established lastDecemberDay)⟩

theorem theJulyAppointmentIsLimitedToConsequentialAuthority :
    appointment "schedule/3/paragraph/5/3/a" .anotherPurpose = .established consequentialAuthorityDay ∧
    appointment "section/25/5" .schedule3Paragraph5 = .established consequentialAuthorityDay ∧
    appointment "section/25/2" .anotherPurpose = .established dismissalChangeDay ∧
    amendmentPhase "schedule/3/paragraph/1/3/a" dismissalChangeDay lastDecemberDay = .established .priorRules ∧
    amendmentPhase "schedule/3/paragraph/1/3/b" dismissalChangeDay lastDecemberDay = .outsideRule ∧
    caseSensitiveAmendments.length = 11 := by
  decide +kernel

theorem communicationCanAffectTheOrdinaryDate :
    summaryDismissalDate ⟨.occurred gisdaOpportunityDay, .occurred gisdaOpportunityDay⟩ = .established gisdaOpportunityDay ∧
    before gisdaDeliveryDay gisdaOpportunityDay = true ∧
    postedEmployerNoticeDate .ordinaryContractRule (some haywoodOpportunityDay)
      ⟨.occurred haywoodOpportunityDay, .occurred haywoodOpportunityDay⟩ = .established haywoodOpportunityDay ∧
    postedEmployerNoticeDate .ordinaryContractRule (some haywoodOpportunityDay)
      ⟨.unverified, .unverified⟩ = .needsEvidence .documentDate := by
  decide +kernel

theorem actualNoticeExpiryCanBringTheCaseIntoJanuary :
    effectiveTerminationDate .greatBritain .general
      ⟨.employer, .notice (some (lastDecemberDay.addDays (-14))) (some dismissalChangeDay)⟩ noShortNoticeException =
      .established dismissalChangeDay ∧
    amendmentPhase "section/25/2" dismissalChangeDay dismissalChangeDay = .established .januaryAmendment := by
  decide +kernel

theorem shortNoticeChangesOnlyTheSpecifiedPurposes :
    effectiveTerminationDate .greatBritain .general shortDecemberDismissal noShortNoticeException = .established lastDecemberDay ∧
    effectiveTerminationDate .greatBritain .qualifyingService shortDecemberDismissal noShortNoticeException =
      .established (lastDecemberDay.addDays 7) ∧
    effectiveTerminationDate .greatBritain .qualifyingService shortDecemberDismissal
      { noShortNoticeException with noMinimumUnderApplicableNoticeLaw := .established } = .established lastDecemberDay ∧
    effectiveTerminationDate .greatBritain .qualifyingService shortDecemberDismissal
      { noShortNoticeException with noMinimumUnderApplicableNoticeLaw := .unverified } = .needsEvidence .applicableRegime ∧
    section108Phase lastDecemberDay (lastDecemberDay.addDays 7) .unsettled = .needsEvidence .conflictingRules ∧
    section108Phase lastDecemberDay (lastDecemberDay.addDays 7) .ordinaryDateForRegulation4 = .established .priorRules ∧
    section108Phase lastDecemberDay (lastDecemberDay.addDays 7) .section108DateForRegulation4 = .established .januaryAmendment := by
  decide +kernel

theorem thresholdsAndCapDependOnTheRuleApplicableToTheCase :
    qualifyingMonthsRequired .greatBritain .priorRules .ordinary = 24 ∧
    qualifyingMonthsRequired .greatBritain .januaryAmendment .ordinary = 6 ∧
    qualifyingMonthsRequired .northernIreland .januaryAmendment .ordinary = 12 ∧
    qualifyingMonthsRequired .greatBritain .januaryAmendment .rehabilitationExceptionUnderNew108Three = 0 ∧
    ordinaryAwardLimit dismissalChangeDay cap2026Day 50000 .ruledOut = .established (.fixedCeiling 2600000) ∧
    ordinaryAwardLimit dismissalChangeDay cap2026Day 400000 .ruledOut = .established (.fixedCeiling 12354300) ∧
    ordinaryAwardLimit dismissalChangeDay dismissalChangeDay 400000 .ruledOut = .established .section124OmittedForCase := by
  decide +kernel

theorem aShortDecemberDismissalCanRequireResolvingTheCutoffReading :
    let service := some ⟨lastDecemberDay.addDays 7, 8⟩
    serviceCondition (lastDecemberDay.addDays 7) .greatBritain shortDecemberDismissal noShortNoticeException
      .ordinary .ordinaryDateForRegulation4 service = .established .ruledOut ∧
    serviceCondition (lastDecemberDay.addDays 7) .greatBritain shortDecemberDismissal noShortNoticeException
      .ordinary .section108DateForRegulation4 service = .established .established ∧
    serviceCondition (lastDecemberDay.addDays 7) .greatBritain shortDecemberDismissal noShortNoticeException
      .ordinary .unsettled service = .needsEvidence .conflictingRules ∧
    serviceCondition (lastDecemberDay.addDays 7) .northernIreland shortDecemberDismissal noShortNoticeException
      .ordinary .unsettled service = .established .ruledOut := by
  decide +kernel

end UKLaw.EmploymentDismissal
