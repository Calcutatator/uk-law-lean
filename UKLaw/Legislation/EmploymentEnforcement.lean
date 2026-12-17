import UKLaw.Legislation.EmploymentEnforcementSources
import UKLaw.Legislation.AppointmentTransitions

namespace UKLaw.EmploymentEnforcement

open Std.Time EmploymentEnforcementSources
open Interpretation.AppointedCommencement AppointmentTransitions

/-- The scheduled legislation references are expanded in the official
    order and the enacted hierarchy of Schedule 7 Part 1. -/
def legislationWithinAprilScope (path : String) : Finding :=
  let provisions : Provisions := ⟨specifiedLegislation, []⟩
  match provisions.coverage path with
  | .entire => .established
  | .part => .unverified
  | .outside => .ruledOut

/-- S.I. 2026/3 reg. 2(34)(a) and S.I. 2026/323 reg. 4(51).
    The ordinary definitions have a remaining date. The offence
    definition at that date is limited to the specified legislation. -/
def definitionStart (name : String) (legislation : Option String) : Assessment PlainDate :=
  if !(definitionNames.contains name) then .outsideRule
  else if earlierDefinitions.contains name then .established earlierDefinitionsDay
  else if name == "labour market offence" then
    let relevant := match legislation with
      | none => Finding.unverified
      | some path => legislationWithinAprilScope path
    match relevant with
    | .established => .established enforcementDay
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .subjectMatter
  else .established enforcementDay

/-- S.I. 2026/323 reg. 7 as amended. While s. 6(1) has yet to come
    fully into force, the two readings of Part 2A can each satisfy the
    corresponding zero-hours definition. -/
def temporaryZeroHoursReading (section6FullyCommenced meetsEarlierReading meetsFutureReading : Finding) : Assessment Finding :=
  match section6FullyCommenced with
  | .established => .outsideRule
  | .unverified => .needsEvidence .commencementText
  | .ruledOut => .established (meetsEarlierReading.or meetsFutureReading)

inductive FormerReference where
  | authority
  | chiefExecutive
  | labourAbusePreventionOfficer
deriving DecidableEq, Repr

inductive ContinuingReference where
  | secretaryOfState
  | employmentRightsEnforcementOfficer
  | formerLabourAbusePreventionOfficer
deriving DecidableEq, Repr

/-- Regulation 8(2)(a)(i) and (ii), applying to the continued regulations
    made under s. 26D of the Police Reform Act 2002. -/
def continuedRegulationReference (day : PlainDate) (anySection26CARegulationsInForce : Finding)
    (reference : FormerReference) : Assessment ContinuingReference :=
  match temporaryReading enforcementDay day anySection26CARegulationsInForce .established with
  | .selectedUse =>
    match reference with
    | .authority | .chiefExecutive => .established .secretaryOfState
    | .labourAbusePreventionOfficer => .established .employmentRightsEnforcementOfficer
  | .needsEvidence => .needsEvidence .implementingRegulations
  | _ => .outsideRule

/-- Regulation 8(3) and (4) preserves process in progress immediately
    before the changeover. Continuing an existing proceeding under the
    saving is a separate question from reading a title in the regulations. -/
def pendingMatterContinuation (day : PlainDate) (anySection26CARegulationsInForce alreadyUnderway : Finding)
    (reference : FormerReference) : Assessment ContinuingReference :=
  match temporaryReading enforcementDay day anySection26CARegulationsInForce alreadyUnderway with
  | .selectedUse =>
    match reference with
    | .authority => .outsideRule
    | .chiefExecutive => .established .secretaryOfState
    | .labourAbusePreventionOfficer => .established .formerLabourAbusePreventionOfficer
  | .needsEvidence => .needsEvidence .applicableRegime
  | _ => .outsideRule

theorem theDefinitionsUseTheEarlierListAndTheAprilLegislativeScope :
    earlierDefinitions.length = 11 ∧
    specifiedLegislation.length = 21 ∧
    definitionStart "enforcement officer" none = .established earlierDefinitionsDay ∧
    definitionStart "enforcement officer" (some "schedule/7/paragraph/3") = .established earlierDefinitionsDay ∧
    definitionStart "labour market offence" (some "schedule/7/paragraph/13") = .established enforcementDay ∧
    definitionStart "labour market offence" (some "schedule/7/paragraph/12") = .outsideRule ∧
    definitionStart "labour market offence" none = .needsEvidence .subjectMatter := by
  decide +kernel

theorem temporaryDefinitionsAcceptEitherZeroHoursReadingWhileTheTriggerIsOpen :
    temporaryZeroHoursReading .ruledOut .established .ruledOut = .established .established ∧
    temporaryZeroHoursReading .ruledOut .ruledOut .established = .established .established ∧
    temporaryZeroHoursReading .established .established .established = .outsideRule ∧
    temporaryZeroHoursReading .unverified .established .established = .needsEvidence .commencementText := by
  decide +kernel

theorem aContinuedProceedingCanKeepTheFormerOfficer :
    continuedRegulationReference enforcementDay .ruledOut .labourAbusePreventionOfficer =
      .established .employmentRightsEnforcementOfficer ∧
    pendingMatterContinuation enforcementDay .ruledOut .established .labourAbusePreventionOfficer =
      .established .formerLabourAbusePreventionOfficer ∧
    pendingMatterContinuation enforcementDay .ruledOut .established .chiefExecutive = .established .secretaryOfState ∧
    continuedRegulationReference enforcementDay .unverified .authority = .needsEvidence .implementingRegulations ∧
    continuedRegulationReference enforcementDay .established .authority = .outsideRule := by
  decide +kernel

theorem theAmendingClauseUsesADifferentTitle :
    titleInAmendingClause ≠ titleInCitationClause := by
  decide +kernel

end UKLaw.EmploymentEnforcement
