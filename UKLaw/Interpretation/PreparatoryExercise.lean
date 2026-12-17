import UKLaw.Core

namespace UKLaw.Interpretation

inductive PreparatoryPurpose where
  | bringingIntoForce
  | givingFullEffect
  | other
deriving DecidableEq, Repr

/-- Permission under Interpretation Act 1978 s. 13 or the materially matching rule in
    S.I. 1999/1379, Sch. 1 para. 10. The caller establishes the applicable regime,
    the power conferred by the provision and its ordinary start for the proposed exercise.
    The rule concerns steps necessary or expedient to bring the provision into force
    or to give it full effect at or after commencement. Other powers and procedural
    conditions on the exercise of this power are outside the assessment. -/
def preparatoryExercise (assent ordinaryStart proposed : CivilInstant)
    (purpose : PreparatoryPurpose) (contraryIntention necessaryOrExpedient : Finding) :
    Assessment Bool :=
  if compare proposed ordinaryStart != .lt then .outsideRule
  else if compare proposed assent != .gt || purpose == .other then .established false
  else match contraryIntention with
  | .established => .displaced
  | .unverified => .needsEvidence .contraryIntention
  | .ruledOut => match necessaryOrExpedient with
    | .established => .established true
    | .ruledOut => .established false
    | .unverified => .needsEvidence .preparatoryNecessity

end UKLaw.Interpretation
