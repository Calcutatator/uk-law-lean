import UKLaw.Judgments.SourceDates
import UKLaw.Judgments.Treatment

namespace UKLaw.Judgments.CaseStudies

open Std.Time

def sianDirection : Decision := ⟨.overseasPrivyCouncil, SourceDates.sian, .willersDirection⟩
def jardineDirection : Decision := ⟨.overseasPrivyCouncil, SourceDates.jardine, .willersDirection⟩
def iveyDirection : Decision :=
  ⟨.supremeCourt (.ordinaryAppeal .englandAndWales), SourceDates.ivey, .supremeCourtDirection .established⟩
def odonnellHolding : Decision := ⟨.niAppeal, SourceDates.odonnell, .ratio⟩
def jwanczukHolding : Decision := ⟨.supremeCourt (.ordinaryAppeal .englandAndWales), SourceDates.jwanczuk, .ratio⟩
def referenceHolding : Decision := ⟨.justiciaryAppeal, SourceDates.lordAdvocateReference, .ratio⟩
def independenceReferenceHolding : Decision :=
  ⟨.supremeCourt .devolutionMatter, SourceDates.devolution, .ratio⟩
def dalyKeirHolding : Decision :=
  ⟨.supremeCourt .scottishCompatibilityIssue, SourceDates.dalyKeir, .ratio⟩

inductive ScottishCompatibilityRoute where
  | appealSection288AA
  | referenceSection288ZB
  | other
  | unverified
deriving DecidableEq, Repr

inductive CompatibilityOutcome where
  | determineCompatibilityIssue
  | mustRemitToHighCourt
  | outsideRoute
  | needsEvidence
deriving DecidableEq, Repr

/-- Criminal Procedure (Scotland) Act 1995 ss. 288AA(2)–(3) and
    288ZB(6)–(7), and Daly and Keir [2025] UKSC 38 paras. 1–2. A route
    already established by evidence supplies jurisdiction for the
    compatibility issue. Permission and related routes need separate facts. -/
def compatibilityProcedure (route : ScottishCompatibilityRoute) (issueDetermined : Finding) : CompatibilityOutcome :=
  match route with
  | .other => .outsideRoute
  | .unverified => .needsEvidence
  | .appealSection288AA | .referenceSection288ZB =>
    match issueDetermined with
    | .established => .mustRemitToHighCourt
    | .ruledOut => .determineCompatibilityIssue
    | .unverified => .needsEvidence

inductive ContractClause where
  | generalArbitration
  | generalExclusiveJurisdiction
  | specificallyAddressesLiquidation
  | none
  | unknown
deriving DecidableEq, Repr

inductive PetitionOutcome where
  | noStayOrDismissalOnClauseAlone
  | debtRequiresSeparateResolution
  | needsClauseEvidence
  | specialWordingNeedsAssessment
  | needsDebtEvidence
  | needsAuthorityEvidence
  | outsideDecision
deriving DecidableEq, Repr

/-- Sian [2024] UKPC 16 paras. 99, 124–126. The context is a creditor's
    winding-up petition on inability to pay, within the English direction.
    The outcome neither orders liquidation nor resolves the disputed debt. -/
def windingUpOnDisputedDebt (ctx : Context) (creditorPetitionInScope : Finding)
    (clause : ContractClause) (debtGenuinelyDisputedOnSubstantialGrounds : Finding) : PetitionOutcome :=
  match creditorPetitionInScope, clause with
  | .ruledOut, _ | _, .none => .outsideDecision
  | .unverified, _ => .needsAuthorityEvidence
  | .established, .unknown => .needsClauseEvidence
  | .established, .specificallyAddressesLiquidation => .specialWordingNeedsAssessment
  | .established, .generalArbitration | .established, .generalExclusiveJurisdiction =>
    match authorityAt sianDirection ctx with
    | .bindingByDirection =>
      match debtGenuinelyDisputedOnSubstantialGrounds with
      | .established => .debtRequiresSeparateResolution
      | .ruledOut => .noStayOrDismissalOnClauseAlone
      | .unverified => .needsDebtEvidence
    | .notYetGiven | .irrelevant => .outsideDecision
    | _ => .needsAuthorityEvidence

inductive PrivilegeOutcome where
  | shareholderStatusSuppliesNoOverride
  | needsSeparateGroundAssessment
  | outsideDecision
  | needsEvidence
deriving DecidableEq, Repr

/-- Jardine (No 2) [2025] UKPC 34 paras. 78–84, 108–113. This concerns
    legal advice privilege in an English or Welsh litigation disclosure
    exercise. Another ground, such as a genuinely joint retainer, needs
    its own assessment. -/
def shareholderPrivilege (ctx : Context) (privilegedCompanyAdviceInIssue : Finding)
    (anotherGroundIsAdvanced : Finding) : PrivilegeOutcome :=
  match privilegedCompanyAdviceInIssue, authorityAt jardineDirection ctx with
  | .ruledOut, _ | _, .notYetGiven | _, .irrelevant => .outsideDecision
  | .established, .bindingByDirection =>
    match anotherGroundIsAdvanced with
    | .ruledOut => .shareholderStatusSuppliesNoOverride
    | .established => .needsSeparateGroundAssessment
    | .unverified => .needsEvidence
  | _, _ => .needsEvidence

/-- Ivey [2017] UKSC 67 para. 74 and Barton and Booth [2020] EWCA Crim
    575 paras. 104–108. The second finding assesses conduct by the
    standards of ordinary decent people on the facts as actually known or
    believed by the individual. Awareness of that objective evaluation does
    not enter this test. This determines one element of a legal claim. -/
def dishonestyUnderIvey (actualKnowledgeOrBeliefEstablished : Finding)
    (conductDishonestUnderOrdinaryStandards : Finding) : Finding :=
  if actualKnowledgeOrBeliefEstablished == .established then conductDishonestUnderOrdinaryStandards
  else .unverified

inductive ContributionReading where
  | pensionsAct2014AsDecidedInJwanczuk
  | pensionsActNI2015AsDecidedInODonnell
deriving DecidableEq, Repr

structure ContributionYear where
  duringWorkingLife : Finding
  classOneOrTwoActuallyPaid : Finding
  earningsFactor : Option Nat
  lowerEarningsLimit : Option Nat
deriving DecidableEq, Repr

private def qualifyingYear (year : ContributionYear) : Finding :=
  let quantitative := match year.earningsFactor, year.lowerEarningsLimit with
    | some factor, some limit =>
      if limit == 0 then .unverified else if 25 * limit ≤ factor then .established else .ruledOut
    | _, _ => .unverified
  (year.duringWorkingLife.and year.classOneOrTwoActuallyPaid).and quantitative

/-- Pensions Act 2014 s. 31 and Pensions Act (NI) 2015 s. 30. The judicial
    readings are separate inputs tied to the legal system and controlling
    version. The industrial-death finding includes employed-earner status
    and the statutory cause. Eligibility apart from this condition, reciprocal
    agreements and later overriding law remain separate. -/
def bereavementContributionCondition (reading : ContributionReading) (applicable : Finding)
    (years : List ContributionYear) (completeContributionHistory statutoryIndustrialDeath
      unableToWorkThroughoutWorkingLifeDueToDisability : Finding) : Finding :=
  if applicable != .established then .unverified else
  let result : Finding := years.foldl (fun found year => Finding.or found (qualifyingYear year)) .ruledOut
  let contributions : Finding := if result == .ruledOut && completeContributionHistory != .established
    then .unverified else result
  let disability : Finding := match reading with
    | .pensionsAct2014AsDecidedInJwanczuk => .ruledOut
    | .pensionsActNI2015AsDecidedInODonnell => unableToWorkThroughoutWorkingLifeDueToDisability
  (contributions.or statutoryIndustrialDeath).or disability

inductive ReferenceOutcome where
  | existingVerdictUnaffected
  | outsideSection123
  | needsStatutoryRouteEvidence
deriving DecidableEq, Repr

/-- Criminal Procedure (Scotland) Act 1995 s. 123(1) and (5). The effect
    of the answer in later cases is assessed separately from the verdict
    in the trial that generated the reference. -/
def effectOnOriginalVerdict (referenceUnderSection123 : Finding) : ReferenceOutcome :=
  match referenceUnderSection123 with
  | .established => .existingVerdictUnaffected
  | .ruledOut => .outsideSection123
  | .unverified => .needsStatutoryRouteEvidence

inductive CorroborationReading where
  | capableOfCorroboration
  | notEstablishedByThisRule
  | needsEvidence
deriving DecidableEq, Repr

/-- Lord Advocate's Reference No 1 of 2023 [2023] HCJAC 40 paras.
    235–240. The first input concerns an independent observation of
    genuine distress. This addresses its capacity to support the complainer's testimony and supplies no
    conclusion about credibility, identity or the sufficiency of all evidence. -/
def distressCanCorroborate (independentObservation recentAndConnectedToIncident : Finding) : CorroborationReading :=
  match independentObservation.and recentAndConnectedToIncident with
  | .established => .capableOfCorroboration
  | .ruledOut => .notEstablishedByThisRule
  | .unverified => .needsEvidence

end UKLaw.Judgments.CaseStudies
