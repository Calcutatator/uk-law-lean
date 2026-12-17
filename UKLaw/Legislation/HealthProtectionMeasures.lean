import UKLaw.Core

namespace UKLaw.Legislation.HealthProtectionMeasures

/-- The first four special restrictions of section 45G(2) receive separate
    treatment in section 45D(3). Ordinary restrictions include those listed in
    section 45C(4)(a)–(c). -/
inductive RestrictionKind where
  | ordinary
  | medicalExamination
  | removalToHospitalOrOtherEstablishment
  | detentionInHospitalOrOtherEstablishment
  | isolationOrQuarantine
  | placesOrContacts
  | otherSpecial
deriving DecidableEq, Repr

inductive Imposition where
  | direct (ministerConsideredProportionate : Finding)
  | enables
    (requiresDecisionMakerToConsiderProportionality : Finding)
    (madeInResponseToSeriousAndImminentThreat : Finding)
    (impositionContingentOnSeriousAndImminentThreat : Finding)
deriving DecidableEq, Repr

def directSpecialProhibition : RestrictionKind → Bool
  | .medicalExamination | .removalToHospitalOrOtherEstablishment
  | .detentionInHospitalOrOtherEstablishment | .isolationOrQuarantine => true
  | .ordinary | .placesOrContacts | .otherSpecial => false

/-- Public Health (Control of Disease) Act 1984, section 45D. The authority
    depends on whether the regulation itself imposes the restriction or enables
    a later decision, and on the restriction's statutory kind. -/
def restrictionConditions45D (kind : RestrictionKind) : Imposition → Finding
  | .direct considered =>
    if directSpecialProhibition kind then .ruledOut else considered
  | .enables proportionality seriousThreat contingent =>
    if kind == .ordinary then proportionality
    else proportionality.and (seriousThreat.or contingent)

/-- Section 45C(1) and (3)(c), subject to section 45D. As construed in
    Dolan at paragraphs 59–64, the breadth of the general power and the types
    listed for justices of the peace are distinct questions. This assessment
    assumes the measure is classified from its actual terms. -/
def restrictionConditions45CAndD (publicHealthPurpose threatContext : Finding)
    (kind : RestrictionKind) (imposition : Imposition) : Finding :=
  publicHealthPurpose.and (threatContext.and (restrictionConditions45D kind imposition))

theorem directQuarantineExcluded (considered : Finding) :
    restrictionConditions45D .isolationOrQuarantine (.direct considered) = .ruledOut := by rfl

end UKLaw.Legislation.HealthProtectionMeasures
