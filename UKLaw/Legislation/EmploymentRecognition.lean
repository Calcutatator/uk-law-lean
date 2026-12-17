import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Legislation.EmploymentRecognitionSources

namespace UKLaw.EmploymentRecognition

open Std.Time EmploymentRecognitionSources Interpretation.AppointedCommencement

private def before (day cutoff : PlainDate) : Bool := (compare day cutoff).isLT

private def observed (condition : Bool) : Finding :=
  if condition then .established else .ruledOut

private def dateEvidence (test : PlainDate → Bool) : Option PlainDate → Finding
  | some day => observed (test day)
  | none => .unverified

private def covers (targets : List String) (query : String) : Finding :=
  match Provisions.coverage ⟨targets, []⟩ query with
  | .entire => .established
  | .outside => .ruledOut
  | .part => .unverified

inductive Purpose where
  | acasAccessAndUnfairPracticesCode
  | secretaryOfStateAccessAndUnfairPracticesCode
  | other
  | unverified
deriving DecidableEq, Repr

/-- Positive earlier appointments established by the January code-making list and the
    whole subdivisions of the April order. The April linked and purpose-specific parts
    have separate wording. The appointment alone supplies no determination of case savings. -/
def documentedEarlierAppointment (target : String) (purpose : Purpose) : Option PlainDate :=
  let codePurpose := purpose == .acasAccessAndUnfairPracticesCode || purpose == .secretaryOfStateAccessAndUnfairPracticesCode
  if codePurpose && covers codeTargets target == .established then some recognitionCodeDay
  else if covers aprilEntireTargets target == .established then some recognitionAprilDay
  else none

inductive Application where
  | noRelevantApplication
  | received (scheduleA1Paragraph : Nat) (receivedDay : PlainDate)
  | unverified
deriving DecidableEq, Repr

private def receiptBefore (allowed : List Nat) (cutoff : PlainDate) : Application → Finding
  | .noRelevantApplication => .ruledOut
  | .received paragraph receivedDay => observed (allowed.contains paragraph && before receivedDay cutoff)
  | .unverified => .unverified

private def newRemainder (alreadyInForce : Finding) : Finding :=
  match alreadyInForce with
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

private def excludedByGroup (row : OctoberTransition) (target : String) (application : Application)
    (alreadyInForce : Finding) : Finding :=
  let relevantApplication := receiptBefore row.applications recognitionOctoberDay application
  let coverage := covers row.targets target
  let portion := if row.remainderOnly then newRemainder alreadyInForce else .established
  (coverage.and relevantApplication).and portion

/-- S.I. 2026/1065 regulation 4. An established result means this regulation excludes
    the queried amendment for the supplied case. The five remainder-only groups use the
    legal status of the queried portion immediately before the October appointment. -/
def excludedByOctoberTransition (day : PlainDate) (target : String) (application : Application)
    (alreadyInForce : Finding) : Finding :=
  if before day recognitionOctoberDay then .ruledOut
  else octoberTransitions.foldl (fun found row =>
    found.or (excludedByGroup row target application alreadyInForce)) .ruledOut

structure AdditionalReferences where
  provision : String
  references : List String
deriving DecidableEq, Repr

private def afterOctoberAppointment (asOf : CivilInstant) : Bool :=
  (compare (.beginningOfDay recognitionOctoberDay : CivilInstant) asOf).isLT

private def readingWhen (condition : Finding) (reading : AdditionalReferences) : Assessment AdditionalReferences :=
  match condition with
  | .established => .established reading
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .transitionalRegulations

/-- Regulation 5 preserves the old declaration references for cases governed by
    paragraph 33 once that paragraph starts. The declaration date is distinct from the
    date the application was received under regulation 4. -/
def cessationReferences (asOf : CivilInstant) (paragraph33Applies : Finding)
    (declarationIssued : Option PlainDate) : Assessment AdditionalReferences :=
  let priorDeclaration := dateEvidence (before · recognitionOctoberDay) declarationIssued
  let applies := (observed (afterOctoberAppointment asOf)).and (paragraph33Applies.and priorDeclaration)
  readingWhen applies ⟨"schedule/A1/paragraph/49/1", ["schedule/A1/paragraph/119D/4", "schedule/A1/paragraph/119H/5"]⟩

inductive DerecognitionRoute where
  | agreedTerms
  | specifiedTerms
deriving DecidableEq, Repr

/-- Regulation 6 is gated by paragraphs 56 and 57. It extends the reference to a
    declaration under paragraph 19P(4) if the earlier paragraph 27D(3) declaration
    exists and the relevant new amendment applies to a qualifying application. -/
def derecognitionReferences (asOf : CivilInstant) (route : DerecognitionRoute) (relevantAmendmentApplies : Finding)
    (applicationMade : Option PlainDate) (formerDeclarationUnder27D3 : Finding) : Assessment AdditionalReferences :=
  let onOrAfterStart := dateEvidence (!before · recognitionOctoberDay) applicationMade
  let gate := (observed (afterOctoberAppointment asOf)).and onOrAfterStart
  let provision := match route with
    | .agreedTerms => "schedule/A1/paragraph/122/1/a"
    | .specifiedTerms => "schedule/A1/paragraph/123/1/a"
  let applies := (gate.and relevantAmendmentApplies).and formerDeclarationUnder27D3
  readingWhen applies ⟨provision, ["schedule/A1/paragraph/27D/3"]⟩

inductive TimeOffClaim where
  | unionOfficialUnder168
  | learningRepresentativeUnder168A
  | other
deriving DecidableEq, Repr

/-- Regulation 7 turns on the date of the employer's failure for the specified tribunal
    claim. This condition concerns the amendments made by section 64. -/
def timeOffSaving (asOf : PlainDate) (claim : TimeOffClaim) (failureToPermitTimeOff : Finding)
    (failureDay : Option PlainDate) : Finding :=
  let eligibleClaim := observed (!before asOf recognitionOctoberDay && claim != .other)
  (eligibleClaim.and failureToPermitTimeOff).and (dateEvidence (before · recognitionOctoberDay) failureDay)

/-- Regulation 8 deems the notice and training conditions in section 168B(3) satisfied.
    Evidence for the function and appointment under union rules is still required. -/
def equalityNoticeAndTrainingDeemed (asOf : PlainDate) (hasQualifyingFunctionBeforeChange : Finding)
    (appointedOrElectedUnderUnionRules : Finding) (functionHeldContinuouslySince : Option CivilInstant) : Finding :=
  let sixMonthsEarlier := CivilInstant.beginningOfDay (recognitionOctoberDay.subMonthsClip 6)
  let duration := match functionHeldContinuouslySince with
    | none => .unverified
    | some since => observed ((compare since sixMonthsEarlier).isLE)
  let caseEvidence := hasQualifyingFunctionBeforeChange.and appointedOrElectedUnderUnionRules
  ((observed (!before asOf recognitionOctoberDay)).and caseEvidence).and duration

private def priorApplicationDay := recognitionOctoberDay.addDays (-1)
private def afterOctoberStart : CivilInstant := ⟨recognitionOctoberDay, 1⟩

theorem protectedApplicationGroupsAreAccountedFor :
    octoberTransitions.map (·.regulationParagraph) = List.range' 1 12 ∧
    (octoberTransitions.flatMap (·.targets)).length = 70 ∧
    (octoberTransitions.flatMap (·.targets)).Nodup ∧
    (octoberTransitions.filter (·.remainderOnly)).map (·.regulationParagraph) = [2, 5, 7, 9, 11] := by
  decide +kernel

theorem eachListedChangeMatchesItsApplicationGroup :
    octoberTransitions.all (fun row => row.targets.all fun target => row.applications.all fun paragraph =>
      excludedByGroup row target (.received paragraph priorApplicationDay) .ruledOut == .established) = true := by
  decide +kernel

theorem earlyPurposesAndOctoberApplicationsHaveDistinctScopes :
    documentedEarlierAppointment "schedule/6/paragraph/40" .acasAccessAndUnfairPracticesCode = some recognitionCodeDay ∧
    documentedEarlierAppointment "schedule/6/paragraph/19/3" .other = some recognitionAprilDay ∧
    excludedByOctoberTransition recognitionOctoberDay "schedule/6/paragraph/40"
      (.received 66 priorApplicationDay) .established = .ruledOut ∧
    excludedByOctoberTransition recognitionOctoberDay "schedule/6/paragraph/40"
      (.received 66 priorApplicationDay) .ruledOut = .established ∧
    excludedByOctoberTransition recognitionOctoberDay "schedule/6/paragraph/40"
      (.received 66 priorApplicationDay) .unverified = .unverified := by
  decide +kernel

theorem onlyTheIdentifiedParagraphAndReceiptDateEngageTheSavings :
    excludedByOctoberTransition recognitionOctoberDay "schedule/6/paragraph/66/5/e"
      (.received 75 priorApplicationDay) .ruledOut = .established ∧
    excludedByOctoberTransition recognitionOctoberDay "schedule/6/paragraph/66/5/e"
      (.received 106 priorApplicationDay) .ruledOut = .ruledOut ∧
    excludedByOctoberTransition recognitionOctoberDay "schedule/6/paragraph/56"
      (.received 128 recognitionOctoberDay) .ruledOut = .ruledOut := by
  decide +kernel

theorem historicalDeclarationsAreReadIntoTheNewReferences :
    cessationReferences afterOctoberStart .established (some priorApplicationDay) =
      .established ⟨"schedule/A1/paragraph/49/1", ["schedule/A1/paragraph/119D/4", "schedule/A1/paragraph/119H/5"]⟩ ∧
    cessationReferences afterOctoberStart .established (some recognitionOctoberDay) = .outsideRule ∧
    derecognitionReferences afterOctoberStart .agreedTerms .established (some recognitionOctoberDay) .established =
      .established ⟨"schedule/A1/paragraph/122/1/a", ["schedule/A1/paragraph/27D/3"]⟩ ∧
    derecognitionReferences afterOctoberStart .specifiedTerms .established (some recognitionOctoberDay) .established =
      .established ⟨"schedule/A1/paragraph/123/1/a", ["schedule/A1/paragraph/27D/3"]⟩ ∧
    derecognitionReferences afterOctoberStart .specifiedTerms .established (some priorApplicationDay) .established = .outsideRule := by
  decide +kernel

theorem representativesHaveSeparateTransitionalTests :
    timeOffSaving recognitionOctoberDay .unionOfficialUnder168 .established (some priorApplicationDay) = .established ∧
    timeOffSaving recognitionOctoberDay .learningRepresentativeUnder168A .established (some recognitionOctoberDay) = .ruledOut ∧
    equalityNoticeAndTrainingDeemed recognitionOctoberDay .established .established
      (some (.beginningOfDay (recognitionOctoberDay.subMonthsClip 6))) = .established ∧
    equalityNoticeAndTrainingDeemed recognitionOctoberDay .established .established
      (some ⟨recognitionOctoberDay.subMonthsClip 6, 1⟩) = .ruledOut := by
  decide +kernel

end UKLaw.EmploymentRecognition
