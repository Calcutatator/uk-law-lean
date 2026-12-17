import UKLaw.Judgments.Authority

namespace UKLaw.Judgments.RenewableHeatAppeals

structure PropertyFindings where
  protectedPossession : Finding
  interference : Finding
  prescribedByLaw : Finding
  servesPublicInterest : Finding
  freeFromArbitrariness : Finding
  fairBalance : Finding
deriving DecidableEq, Repr

inductive PropertyReading where
  | outsideInterferenceReview
  | needsPossessionOrInterferenceEvidence
  | needsThresholdEvidence
  | failsThreshold
  | needsFairBalanceFinding
  | imposesExcessiveBurden
  | justifiedInterference
deriving DecidableEq, Repr

/-- [2023] NICA 13 paras. 125 and 143–164. For the interference question,
    the fair balance stage comes after lawfulness, public interest and
    freedom from arbitrariness. The balance itself is a judicial finding
    about the evidence, including compensation where it matters. -/
def reviewPropertyInterference (facts : PropertyFindings) : PropertyReading :=
  match facts.protectedPossession.and facts.interference with
  | .ruledOut => .outsideInterferenceReview
  | .unverified => .needsPossessionOrInterferenceEvidence
  | .established =>
    let threshold := facts.prescribedByLaw.and (facts.servesPublicInterest.and facts.freeFromArbitrariness)
    match threshold with
    | .ruledOut => .failsThreshold
    | .unverified => .needsThresholdEvidence
    | .established =>
      match facts.fairBalance with
      | .established => .justifiedInterference
      | .ruledOut => .imposesExcessiveBurden
      | .unverified => .needsFairBalanceFinding

theorem confirmedPublicInterestDoesNotSettleFairBalance :
    reviewPropertyInterference ⟨.established, .established, .established, .established,
      .established, .unverified⟩ = .needsFairBalanceFinding := rfl

end UKLaw.Judgments.RenewableHeatAppeals
