import UKLaw.Interpretation.PurposeCommencement
import UKLaw.Legislation.ScottishLegalServicesSources

namespace UKLaw.ScottishLegalServices

open Std.Time ScottishLegalServicesSources
open Interpretation.PurposeCommencement

inductive Provision where
  | legalServicesDefinition
  | regulatoryFunctionsDefinition
  | providerRegister
deriving DecidableEq, Repr

structure PurposeEvidence where
  lordPresidentMakingRules : Finding
  lawSocietyPreparingRules : Finding
deriving DecidableEq, Repr

/-- Regulation of Legal Services (Scotland) Act 2025 ss. 5, 6 and 16.
    S.S.I. 2026/96 provides the specified earlier purposes. The remaining
    uses follow the respective Parts of the schedule to S.S.I. 2026/357. -/
def firstDay (provision : Provision) (purpose : PurposeEvidence) : Assessment PlainDate :=
  let remainingDay := match provision with
    | .legalServicesDefinition | .regulatoryFunctionsDefinition => remainingDefinitionsDay
    | .providerRegister => remainingRegisterDay
  let stages := [(lordPresidentDay, purpose.lordPresidentMakingRules), (remainingDay, .established)]
  firstApplicableDay (if provision == .legalServicesDefinition then
    (lawSocietyDay, purpose.lawSocietyPreparingRules) :: stages else stages)

def commencedForPurpose (provision : Provision) (purpose : PurposeEvidence) (asOf : PlainDate) : Assessment Bool :=
  (firstDay provision purpose).map (fun day => (compare day asOf).isLE)

inductive DisciplinaryBody where
  | associationOfConstructionAttorneys
  | facultyOfAdvocates
  | lawSocietyOfScotland
  | tribunal
  | otherBody
deriving DecidableEq, Repr

/-- Transitional filter in S.S.I. 2026/357 reg. 3 for the sanction fields in
    s. 16(2)(a)(iv) and (b)(iv). The case facts identify the body that imposed
    the sanction, receipt of the complaint and the sanction's connection to it. -/
def sanctionDisclosureEligible (asOf : PlainDate) (body : Option DisciplinaryBody)
    (complaintReceived : Option PlainDate) (connectedToComplaint : Finding) : Finding :=
  if compare asOf remainingRegisterDay == .lt then .ruledOut else
  let relevantBody : Finding := match body with
    | none => .unverified
    | some .otherBody => .ruledOut
    | some _ => .established
  let afterThreshold : Finding := match complaintReceived with
    | none => .unverified
    | some received => if compare received complaintCutoff == .lt then .ruledOut else .established
  relevantBody.and (afterThreshold.and connectedToComplaint)

theorem theSection5DefinitionHasThreePurposeDates :
    compare lordPresidentDay lawSocietyDay = .lt ∧
    compare lawSocietyDay remainingDefinitionsDay = .lt ∧
    firstDay .legalServicesDefinition ⟨.established, .established⟩ = .established lordPresidentDay ∧
    firstDay .legalServicesDefinition ⟨.ruledOut, .established⟩ = .established lawSocietyDay ∧
    firstDay .legalServicesDefinition ⟨.ruledOut, .ruledOut⟩ = .established remainingDefinitionsDay ∧
    firstDay .legalServicesDefinition ⟨.unverified, .established⟩ = .needsEvidence .earlierCommencement := by
  decide +kernel

theorem theCurrentSnapshotHasTheEarlierPurposesOnly :
    commencedForPurpose .legalServicesDefinition ⟨.established, .ruledOut⟩ auditDay = .established true ∧
    commencedForPurpose .legalServicesDefinition ⟨.ruledOut, .established⟩ auditDay = .established true ∧
    commencedForPurpose .legalServicesDefinition ⟨.ruledOut, .ruledOut⟩ auditDay = .established false ∧
    commencedForPurpose .regulatoryFunctionsDefinition ⟨.ruledOut, .established⟩ auditDay = .established false ∧
    commencedForPurpose .providerRegister ⟨.ruledOut, .ruledOut⟩ auditDay = .established false := by
  decide +kernel

theorem theSanctionTransitionUsesReceiptAndTheListedBody :
    complaintCutoff = remainingRegisterDay ∧
    sanctionDisclosureEligible auditDay (some .tribunal) (some complaintCutoff) .established = .ruledOut ∧
    sanctionDisclosureEligible complaintCutoff (some .tribunal) (some (complaintCutoff.addDays (-1))) .established = .ruledOut ∧
    sanctionDisclosureEligible complaintCutoff (some .tribunal) (some complaintCutoff) .established = .established ∧
    sanctionDisclosureEligible complaintCutoff (some .otherBody) (some complaintCutoff) .established = .ruledOut ∧
    sanctionDisclosureEligible complaintCutoff (some .lawSocietyOfScotland) none .established = .unverified ∧
    sanctionDisclosureEligible complaintCutoff (some .facultyOfAdvocates) (some complaintCutoff) .unverified = .unverified := by
  decide +kernel

end UKLaw.ScottishLegalServices
