import UKLaw.Legislation.WelshEducationPeriodSources

namespace UKLaw.WelshEducationPeriods

open Std.Time WelshEducationPeriodSources
open Interpretation.TransitoryPeriod

def reading (rule : Modification) (evidence : Trigger → FullCommencement) (day : PlainDate) : Reading :=
  (period rule).read evidence day

/-- Article 4(4)(a) and (b) uses different end events for the two exclusions
    in s. 51(b). The second exclusion also applies to the four listed limbs
    of ss. 52 and 53 under article 4(5). -/
def monitoringExclusion (evidence : Trigger → FullCommencement) (day : PlainDate)
    (fundedUnderSection65 providedByUnregisteredRegulatedInstitution : Finding) : Finding :=
  ((reading .monitoringLegacyFunding evidence day).isOperative.and fundedUnderSection65).or
  ((reading .qualityOfUnregisteredProviders evidence day).isOperative.and providedByUnregisteredRegulatedInstitution)

def adviceOrReviewExclusion (evidence : Trigger → FullCommencement) (day : PlainDate)
    (providedByUnregisteredRegulatedInstitution : Finding) : Finding :=
  (reading .qualityOfUnregisteredProviders evidence day).isOperative.and providedByUnregisteredRegulatedInstitution

/-- Article 5(2) and (3), additions to the funding references in s. 110(3)
    and (4)(b). The funding source is established for the case in question. -/
def directionsIncludeSection65 (evidence : Trigger → FullCommencement) (day : PlainDate)
    (fundedUnderSection65 : Finding) : Finding :=
  (reading .financialSupportDirections evidence day).isOperative.and fundedUnderSection65

inductive ProviderWording where
  | beforeAppointment
  | regulatedInstitution
  | registeredProvider
  | needsEvidence
deriving DecidableEq, Repr

/-- Article 6 changes the reference in s. 131(2)(b)(ii) to (v) during the
    stated period. The statutory wording resumes after that period. -/
def providerWording (day : PlainDate) : ProviderWording :=
  match reading .regulatedInstitutionInformation (fun _ => .unresolved) day with
  | .beforeStart => .beforeAppointment
  | .applies => .regulatedInstitution
  | .ended => .registeredProvider
  | .needsEndEvidence => .needsEvidence

/-- Article 18(3), the temporary exclusion in s. 54(3). -/
def assessmentExclusion (evidence : Trigger → FullCommencement) (day : PlainDate)
    (providedByUnregisteredRegulatedInstitution : Finding) : Finding :=
  (reading .higherEducationAssessment evidence day).isOperative.and providedByUnregisteredRegulatedInstitution

/-- Article 19(3), inclusion within the higher education sector for the
    careers-services duty. The two routes have independent ends. -/
def careersDutyIncludesUniversity (evidence : Trigger → FullCommencement) (day : PlainDate)
    (unregisteredUniversity approvedPlan legacyFunding : Finding) : Finding :=
  let plan := (reading .careersApprovedPlan evidence day).isOperative.and approvedPlan
  let funding := (reading .careersLegacyFunding evidence day).isOperative.and legacyFunding
  unregisteredUniversity.and (plan.or funding)

/-- Article 20(3), additions to the universities within s. 91(5) of the
    1992 Act. Case evidence establishes the relevant university type. -/
def universityDefinitionExtension (evidence : Trigger → FullCommencement) (day : PlainDate)
    (universityOutsideParagraphA regulatedInstitution legacyFunding : Finding) : Finding :=
  let regulated := (reading .definitionOfRegulatedUniversity evidence day).isOperative.and regulatedInstitution
  let funded := (reading .definitionOfLegacyFundedUniversity evidence day).isOperative.and legacyFunding
  universityOutsideParagraphA.and (regulated.or funded)

inductive CommissionerList where
  | childrensReview
  | childrensArrangements
  | olderPeoplesFunctions
  | olderPeoplesArrangements
deriving DecidableEq, Repr

/-- Article 21 and S.I. 2026/72 reg. 3(3). The case facts concern a
    section 65-funded university and the exceptions in the selected list. -/
def commissionerListIncludesUniversity (list : CommissionerList)
    (evidence : Trigger → FullCommencement) (day : PlainDate)
    (legacyFundedUniversity outsideExistingEntries : Finding) : Finding :=
  let rule := match list with
    | .childrensReview => Modification.childrensCommissionerReview
    | .childrensArrangements => .childrensCommissionerArrangements
    | .olderPeoplesFunctions => .olderPeoplesCommissionerFunctions
    | .olderPeoplesArrangements => .olderPeoplesCommissionerArrangements
  (reading rule evidence day).isOperative.and (legacyFundedUniversity.and outsideExistingEntries)

/-- Article 23 adds a separate funding source to the list in s. 131(2)(b)
    for application-to-acceptance information. -/
def applicationInformationIncludesSection65 (evidence : Trigger → FullCommencement)
    (day : PlainDate) (fundedUnderSection65 : Finding) : Finding :=
  (reading .applicationAndAcceptanceInformation evidence day).isOperative.and fundedUnderSection65

private def julyLast : PlainDate := PlainDate.ofYearMonthDayClip 2026 7 31
private def augustFirst : PlainDate := PlainDate.ofYearMonthDayClip 2026 8 1

theorem informationWordingChangesAfterTheInclusiveLastDay :
    providerWording julyLast = .regulatedInstitution ∧
    providerWording augustFirst = .registeredProvider ∧
    reading .applicationAndAcceptanceInformation (fun _ => .unresolved) julyLast = .beforeStart ∧
    reading .applicationAndAcceptanceInformation (fun _ => .unresolved) augustFirst = .needsEndEvidence := by
  decide +kernel

theorem theParagraph31PartialAppointmentSuppliesNoFullCommencementDay :
    reading .higherEducationAssessment (fun _ => .unresolved) auditDay = .needsEndEvidence ∧
    reading .careersApprovedPlan (fun _ => .unresolved) auditDay = .needsEndEvidence ∧
    reading .financialSupportDirections (fun _ => .unresolved) auditDay = .needsEndEvidence := by
  decide +kernel

private def full2015RepealOnly : Trigger → FullCommencement
  | .higherEducationActRepeal => .onDay julyLast
  | .section65Repeal => .incompleteThrough auditDay

theorem differentTriggerEvidenceChangesDifferentRules :
    reading .qualityOfUnregisteredProviders full2015RepealOnly julyLast = .ended ∧
    reading .monitoringLegacyFunding full2015RepealOnly julyLast = .applies ∧
    reading .definitionOfRegulatedUniversity full2015RepealOnly auditDay = .ended ∧
    reading .definitionOfLegacyFundedUniversity full2015RepealOnly auditDay = .applies ∧
    careersDutyIncludesUniversity full2015RepealOnly auditDay .established .established .ruledOut = .ruledOut ∧
    careersDutyIncludesUniversity full2015RepealOnly auditDay .established .ruledOut .established = .established ∧
    reading .childrensCommissionerArrangements full2015RepealOnly (auditDay.addDays 1) = .needsEndEvidence := by
  decide +kernel

theorem theReviewedTimelineKeepsTheTwoDependentPeriodsOpenAtTheSnapshot :
    (reviewedModifications.filter (fun rule => reading rule evidenceAtSnapshot auditDay == .applies)).length = 13 ∧
    (reviewedModifications.filter (fun rule => reading rule evidenceAtSnapshot auditDay == .ended)) =
      [.regulatedInstitutionInformation] ∧
    reading .financialSupportDirections evidenceAtSnapshot auditDay = .applies ∧
    reading .higherEducationAssessment evidenceAtSnapshot auditDay = .applies ∧
    reading .regulatedInstitutionInformation evidenceAtSnapshot auditDay = .ended ∧
    reading .financialSupportDirections evidenceAtSnapshot (auditDay.addDays 1) = .needsEndEvidence := by
  decide +kernel

end UKLaw.WelshEducationPeriods
