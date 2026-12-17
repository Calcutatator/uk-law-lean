import UKLaw.Core

namespace UKLaw.Interpretation.StatutoryConstruction

structure DraftingEvidence where
  purposeEstablishedToRequiredStandard : Finding
  inadvertentFailureEstablishedToRequiredStandard : Finding
  intendedSubstanceEstablishedToRequiredStandard : Finding
  alterationWithinInterpretiveLimits : Finding
deriving DecidableEq, Repr

/-- *Inco Europe* [2000] 1 WLR 586 at 592 and *Davies* [2013] UKSC 12
    [35]–[37]. Each finding uses the court's high standard of certainty about
    the proposed correction. A candidate may still exceed what interpretation
    permits given the enacted text and subject matter. -/
def correctionWithinPower (evidence : DraftingEvidence) : Finding :=
  ((evidence.purposeEstablishedToRequiredStandard.and evidence.inadvertentFailureEstablishedToRequiredStandard).and
    evidence.intendedSubstanceEstablishedToRequiredStandard).and evidence.alterationWithinInterpretiveLimits

structure ParliamentaryMaterial where
  ambiguous : Finding
  obscure : Finding
  conventionallyReadProducesAbsurdity : Finding
  statementByMinisterOrBillPromoter : Finding
  statementClearAndUnequivocalOnIssue : Finding
deriving DecidableEq, Repr

/-- The specific use of Parliamentary statements as an aid to construction
    under *Pepper v Hart*. See *R (O)* [2022] UKSC 3 [28]–[32] and
    *Canada Square v Potter* [2023] UKSC 41 [138]–[139]. -/
def parliamentaryStatementAdmissible (material : ParliamentaryMaterial) : Finding :=
  let gateway := material.ambiguous.or (material.obscure.or material.conventionallyReadProducesAbsurdity)
  (gateway.and material.statementByMinisterOrBillPromoter).and material.statementClearAndUnequivocalOnIssue

theorem incoAndDaviesPermitTheReviewedCorrection :
    correctionWithinPower ⟨.established, .established, .established, .established⟩ = .established := by
  decide +kernel

theorem anomalyAndUncertainRemedyInEnviroco :
    correctionWithinPower ⟨.established, .unverified, .unverified, .ruledOut⟩ = .ruledOut := by
  decide +kernel

theorem anUnreviewedSubstitutionRemainsOpen :
    correctionWithinPower ⟨.established, .established, .unverified, .unverified⟩ = .unverified := by
  decide +kernel

theorem certaintyAboutSubstanceDoesNotRemoveTheLimit :
    correctionWithinPower ⟨.established, .established, .established, .ruledOut⟩ = .ruledOut := by
  decide +kernel

theorem pepperGatewayAndClarityBothMatter :
    parliamentaryStatementAdmissible ⟨.ruledOut, .ruledOut, .ruledOut, .established, .established⟩ = .ruledOut ∧
    parliamentaryStatementAdmissible ⟨.established, .ruledOut, .ruledOut, .established, .ruledOut⟩ = .ruledOut ∧
    parliamentaryStatementAdmissible ⟨.ruledOut, .ruledOut, .established, .established, .established⟩ = .established := by
  decide +kernel

end UKLaw.Interpretation.StatutoryConstruction
