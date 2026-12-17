import UKLaw.Interpretation.TransitoryPeriod
import UKLaw.Legislation.ScottishEducationSources

namespace UKLaw.ScottishEducation

open Std.Time ScottishEducationSources Interpretation.TransitoryPeriod

private def before (earlier later : PlainDate) : Bool := (compare earlier later).isLT

private def observed (condition : Bool) : Finding :=
  if condition then .established else .ruledOut

private def absent : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

inductive CouncilPurpose where
  | makeEstablishmentRegulations
  | ministersIssueGuidance
  | consultationAndRegardToGuidance
  | publishGuidanceOrProcedures
deriving DecidableEq, Repr

/-- Section 9 begins before the regulations are made. Regulation 2(8) of S.S.I.
    2026/2 takes the date from the regulations made under that power. Section 8(2)
    has the separate earlier purpose for issuing guidance. -/
def councilAppointment : CouncilPurpose → PlainDate
  | .makeEstablishmentRegulations => councilPowerDay
  | .ministersIssueGuidance | .publishGuidanceOrProcedures => qualificationsTransferDay
  | .consultationAndRegardToGuidance => councilEstablishedDay

def temporaryDissolutionDefinition : Period Unit :=
  ⟨qualificationsTransferDay, .fullCommencement ()⟩

/-- Regulation 10 applies the February transfer date as the definition in section
    61(5) until the legal dissolution of the authority. -/
def dissolutionDateForSection61 (asOf : PlainDate) : Assessment PlainDate :=
  match temporaryDissolutionDefinition.read (fun _ => .onDay authorityDissolutionDay) asOf with
  | .beforeStart => .outsideRule
  | .applies => .established qualificationsTransferDay
  | .ended => .established authorityDissolutionDay
  | .needsEndEvidence => .needsEvidence .endingDate

inductive StaffTransfer where
  | continuesWithQualificationsScotland (day : PlainDate)
  | endsAfterOptOut (day : PlainDate)
deriving DecidableEq, Repr

/-- Schedule 3 paragraph 2. Continued employment depends on employment immediately
    before the transfer and whether the person notified the authority before that day.
    Paragraph 2(5) excludes treating the paragraph's operation as a dismissal. -/
def staffTransfer (asOf : PlainDate) (employeeImmediatelyBeforeTransfer optedOutBeforeTransfer : Finding)
    : Assessment StaffTransfer :=
  if before asOf qualificationsTransferDay then .outsideRule
  else match employeeImmediatelyBeforeTransfer, optedOutBeforeTransfer with
    | .ruledOut, _ => .outsideRule
    | .established, .established => .established (.endsAfterOptOut (qualificationsTransferDay.addDays (-1)))
    | .established, .ruledOut => .established (.continuesWithQualificationsScotland qualificationsTransferDay)
    | _, _ => .needsEvidence .subjectMatter

inductive AuthorityScope where
  | inOrAsRegardsScotland
  | functionsOutsideScotland
  | unresolved
deriving DecidableEq, Repr

inductive ContinuationAuthority where
  | section61
  | section61AsAppliedByUKOrder
deriving DecidableEq, Repr

inductive AuthorityMatter where
  | completed (day : PlainDate) (continuationNecessary : Finding)
  | inProcess (boundaryChecked : PlainDate) (underwayImmediatelyBeforeBoundary : Finding)
deriving DecidableEq, Repr

private def continuationAuthority : AuthorityScope → Assessment ContinuationAuthority
  | .inOrAsRegardsScotland => .established .section61
  | .functionsOutsideScotland => .established .section61AsAppliedByUKOrder
  | .unresolved => .needsEvidence .territorialApplication

private def matterContinues (boundary : PlainDate) : AuthorityMatter → Finding
  | .completed done effectNeeded => (observed (before done boundary)).and effectNeeded
  | .inProcess boundaryChecked underway => if boundaryChecked == boundary then underway else .unverified

/-- Section 61(1), (2) and (5), with article 3 of S.I. 2025/1350 for functions outside
    Scotland. The evidence that a thing remains in process is tied to the statutory
    boundary used for the particular reading. -/
def authorityContinuation (asOf : PlainDate) (scope : AuthorityScope) (wouldBeDoneByOrInRelationToSuccessor : Finding)
    (matter : AuthorityMatter) : Assessment ContinuationAuthority :=
  (dissolutionDateForSection61 asOf).andThen fun boundary =>
    match (matterContinues boundary matter).and wouldBeDoneByOrInRelationToSuccessor with
    | .established => continuationAuthority scope
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .accruedMatter

inductive EnforcementStage where
  | inspectionReference
  | preliminaryNotice
  | direction
  | recommendation
deriving DecidableEq, Repr

inductive EnforcementSource where
  | educationAct1980
  | standardsAct2000
deriving DecidableEq, Repr

structure ContinuedEnforcement where
  formerAuthority : String
  replacementAuthorities : List String
deriving DecidableEq, Repr

private def formerEnforcementAuthority : EnforcementSource → EnforcementStage → String
  | .educationAct1980, .inspectionReference => "section/66B/2"
  | .educationAct1980, .preliminaryNotice => "section/66C/1"
  | .educationAct1980, .direction => "section/66D/1"
  | .educationAct1980, .recommendation => "section/66D/10"
  | .standardsAct2000, .inspectionReference => "section/10A"
  | .standardsAct2000, .preliminaryNotice => "section/10B/1"
  | .standardsAct2000, .direction => "section/10C/1"
  | .standardsAct2000, .recommendation => "section/10C/10"

private def replacementEnforcementAuthorities : EnforcementStage → List String
  | .inspectionReference => ["section/55/2", "section/38/1"]
  | .preliminaryNotice => ["section/56/1"]
  | .direction => ["section/57/1"]
  | .recommendation => ["section/57/8"]

/-- Regulations 7 and 8. The earlier act must satisfy the identified source rule.
    Continuing a reference as a referral also requires the absence of a preliminary
    notice before the handover. The other three stages have their own date tests. -/
def continueEnforcement (asOf : PlainDate) (source : EnforcementSource) (step : EnforcementStage)
    (validEarlierStep : Finding) (day : Option PlainDate) (earlierPreliminaryNotice : Finding)
    : Assessment ContinuedEnforcement :=
  if before asOf inspectionHandoverDay then .outsideRule
  else
    let beforeHandover := match day with
      | some atDay => observed (before atDay inspectionHandoverDay)
      | none => .unverified
    let extra := if step == .inspectionReference then absent earlierPreliminaryNotice else .established
    match (validEarlierStep.and beforeHandover).and extra with
    | .established => .established ⟨formerEnforcementAuthority source step, replacementEnforcementAuthorities step⟩
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .accruedMatter

/-- Regulation 9 covers enactments in Part 2 of Schedule 4, with three express
    exceptions. The fact about the Chief Inspector asks who would perform the
    equivalent act under the replacement wording. -/
def continueInspectorMatter (asOf : PlainDate) (scheduleParagraph : Nat)
    (wouldBeDoneByOrInRelationToChiefInspector : Finding) (matter : AuthorityMatter) : Finding :=
  if before asOf inspectionHandoverDay || !(16 ≤ scheduleParagraph && scheduleParagraph ≤ 27) ||
      [21, 22, 27].contains scheduleParagraph then .ruledOut
  else (matterContinues inspectionHandoverDay matter).and wouldBeDoneByOrInRelationToChiefInspector

inductive AnnualReportField where
  | section17ThreeB
  | section17Four
  | other
deriving DecidableEq, Repr

def firstAnnualReportExcludes (asOf yearEnd : PlainDate) (field : AnnualReportField) : Bool :=
  !before asOf reportingDay && yearEnd == firstAnnualReportYearEnd && field != .other

/-- Regulations 5 and 6 remove the requirement for a report relating to a period
    before 1 April. A date for a period wholly before that boundary is sufficient
    to apply the exclusion. -/
def earlierReportingPeriodExcluded (asOf periodEnd : PlainDate) : Bool :=
  !before asOf reportingDay && before periodEnd reportingDay

/-- The literal path in regulation 3 is absent. Treating the matching charter
    subparagraph as the intended provision requires an accepted reading of that
    reference. For other plans regulation 3 supplies no exception. -/
def corporatePlanCharterExemption (asOf : PlainDate) (firstSubmittedPlan acceptedReadingOfCitation : Finding) : Finding :=
  (observed (!before asOf qualificationsTransferDay)).and (firstSubmittedPlan.and acceptedReadingOfCitation)

theorem theCouncilStartUsesTheInstrumentWithTheSectionNinePower :
    councilAppointment .makeEstablishmentRegulations = councilPowerDay ∧
    councilAppointment .ministersIssueGuidance = qualificationsTransferDay ∧
    councilAppointment .consultationAndRegardToGuidance = councilEstablishedDay ∧
    councilAppointment .consultationAndRegardToGuidance ≠ recordedCouncilRemainderDay := by
  decide +kernel

theorem theTemporaryDefinitionEndsWhenTheAuthorityDissolves :
    dissolutionDateForSection61 (qualificationsTransferDay.addDays (-1)) = .outsideRule ∧
    dissolutionDateForSection61 qualificationsTransferDay = .established qualificationsTransferDay ∧
    dissolutionDateForSection61 (authorityDissolutionDay.addDays (-1)) = .established qualificationsTransferDay ∧
    dissolutionDateForSection61 authorityDissolutionDay = .established authorityDissolutionDay ∧
    staffTransfer qualificationsTransferDay .established .established =
      .established (.endsAfterOptOut (qualificationsTransferDay.addDays (-1))) := by
  decide +kernel

theorem theNewDefinitionCanBringAnEarlierActWithinTheHandover :
    let event := AuthorityMatter.completed (qualificationsTransferDay.addDays 1) .established
    authorityContinuation (authorityDissolutionDay.addDays (-1)) .inOrAsRegardsScotland .established event = .outsideRule ∧
    authorityContinuation authorityDissolutionDay .inOrAsRegardsScotland .established event = .established .section61 ∧
    authorityContinuation authorityDissolutionDay .functionsOutsideScotland .established event = .established .section61AsAppliedByUKOrder ∧
    authorityContinuation authorityDissolutionDay .inOrAsRegardsScotland .established
      (.inProcess qualificationsTransferDay .established) = .needsEvidence .accruedMatter := by
  decide +kernel

theorem earlierReferencesAndTheInspectorExceptionsUseTheMarchBoundary :
    let yesterday := inspectionHandoverDay.addDays (-1)
    continueEnforcement inspectionHandoverDay .educationAct1980 .inspectionReference .established (some yesterday) .ruledOut =
      .established ⟨"section/66B/2", ["section/55/2", "section/38/1"]⟩ ∧
    continueEnforcement inspectionHandoverDay .standardsAct2000 .inspectionReference .established (some yesterday) .established = .outsideRule ∧
    continueEnforcement inspectionHandoverDay .standardsAct2000 .preliminaryNotice .established (some yesterday) .established =
      .established ⟨"section/10B/1", ["section/56/1"]⟩ ∧
    continueEnforcement inspectionHandoverDay .standardsAct2000 .recommendation .established (some inspectionHandoverDay) .ruledOut = .outsideRule ∧
    continueInspectorMatter inspectionHandoverDay 21 .established (.inProcess inspectionHandoverDay .established) = .ruledOut ∧
    continueInspectorMatter inspectionHandoverDay 23 .established (.inProcess inspectionHandoverDay .established) = .established := by
  decide +kernel

theorem thePlanCitationAndReportExceptionsRemainSpecific :
    corporatePlanSubparagraphs.contains citedCharterPath = false ∧
    corporatePlanSubparagraphs.contains matchingCharterPath = true ∧
    corporatePlanCharterExemption qualificationsTransferDay .established .unverified = .unverified ∧
    firstAnnualReportExcludes reportingDay firstAnnualReportYearEnd .section17ThreeB = true ∧
    firstAnnualReportExcludes reportingDay firstAnnualReportYearEnd .other = false ∧
    earlierReportingPeriodExcluded reportingDay reportingDay = false := by
  decide +kernel

end UKLaw.ScottishEducation
