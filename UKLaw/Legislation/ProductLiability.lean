import UKLaw.Legislation.WindsorFramework

namespace UKLaw.ProductLiability

open Std.Time

inductive EUEdition where
  | original
  | corrected
deriving DecidableEq, Repr

inductive EURegime where
  | saved1985Directive
  | directive2024
  | unallocatedByLiteralText
deriving DecidableEq, Repr

def directiveCutover : PlainDate := ⟨2026, 12, 9, by decide +kernel⟩

/-- Article 21 saves the old directive for products placed or put into service
    before the repeal. The May 2026 corrigendum changes Article 2(1)'s
    "after 9 December" to "after 8 December". -/
def euRegime (placedOrPutIntoService : PlainDate) (edition : EUEdition) : EURegime :=
  match compare placedOrPutIntoService directiveCutover, edition with
  | .lt, _ => .saved1985Directive
  | .eq, .original => .unallocatedByLiteralText
  | _, _ => .directive2024

/-- Faccini Dori, paragraph 20. This is the route based on the directive
    itself. The domestic cause of action and a conforming interpretation
    of national law have their own legal tests. -/
def directiveCanBeInvokedDirectlyAgainst
    (defendantIsStateOrEmanation provisionClearPreciseUnconditional transpositionDeadlineReached : Finding) : Finding :=
  defendantIsStateOrEmanation.and
    (provisionClearPreciseUnconditional.and transpositionDeadlineReached)

structure NIRole where
  producer : Finding
  heldOutAsProducerByNameOrMark : Finding
  importedIntoUKForBusinessSupply : Finding
  suppliedProduct : Finding
  identificationRequestedWithinReasonablePeriod : Finding
  identifyingAllPrimaryPartiesNotReasonablyPracticable : Finding
  failedInReasonablePeriodToIdentifyPrimaryPartyOrOwnSupplier : Finding

/-- Consumer Protection (Northern Ireland) Order 1987, Article 5(2)–(3). -/
def domesticLiableRole (facts : NIRole) : Finding :=
  let primary := facts.producer.or
    (facts.heldOutAsProducerByNameOrMark.or facts.importedIntoUKForBusinessSupply)
  let supplier := List.foldl Finding.and .established [
    facts.suppliedProduct, facts.identificationRequestedWithinReasonablePeriod,
    facts.identifyingAllPrimaryPartiesNotReasonablyPracticable,
    facts.failedInReasonablePeriodToIdentifyPrimaryPartyOrOwnSupplier]
  primary.or supplier

inductive DomesticDamage where
  | deathOrPersonalInjury
  | property (amountApartFromInterestPence : Option Nat)
      (defectiveProductOrHostProduct ordinarilyPrivate mainlyPrivateForClaimant : Finding)
deriving DecidableEq, Repr

/-- Consumer Protection (Northern Ireland) Order 1987, Article 8(1)–(4).
    The figure is the award otherwise recoverable before interest. -/
def domesticDamageEligible : DomesticDamage → Finding
  | .deathOrPersonalInjury => .established
  | .property amount host ordinarilyPrivate claimantPrivate =>
    let distinctProperty := match host with
      | .established => Finding.ruledOut
      | .ruledOut => .established
      | .unverified => .unverified
    let threshold := match amount with
      | some pence => if pence > 27500 then Finding.established else .ruledOut
      | none => .unverified
    distinctProperty.and (ordinarilyPrivate.and (claimantPrivate.and threshold))

structure NIDefences where
  defectDueToMandatoryRequirement : Finding
  defendantNeverSuppliedProduct : Finding
  onlySupplyOutsideBusiness : Finding
  primaryRoleAbsentOrSolelyNonProfit : Finding
  noDefectAtRelevantTime : Finding
  thenDiscoverabilityDefence : Finding
  componentDefectWhollyDueToHostDesignOrInstructions : Finding

/-- Consumer Protection (Northern Ireland) Order 1987, Article 7(1). -/
def domesticDefence (facts : NIDefences) : Finding :=
  List.foldl Finding.or .ruledOut [
    facts.defectDueToMandatoryRequirement, facts.defendantNeverSuppliedProduct,
    facts.onlySupplyOutsideBusiness.and facts.primaryRoleAbsentOrSolelyNonProfit,
    facts.noDefectAtRelevantTime, facts.thenDiscoverabilityDefence,
    facts.componentDefectWhollyDueToHostDesignOrInstructions]

def domesticDefenceTime (electricity primaryRole : Bool)
    (generation ownSupply lastPrimarySupply : Option PlainDate) : Option PlainDate :=
  if electricity then generation else if primaryRole then ownSupply else lastPrimarySupply

structure NIClaim where
  liableRole : Finding
  damageEligible : Finding
  safetyBelowEntitledExpectation : Finding
  defectCausedDamageInWholeOrPart : Finding
  statutoryDefence : Finding

/-- Articles 5–8. The safety input is the objective evaluation under
    Article 6, including the circumstances at supply. Later safer products
    alone do not establish this input. -/
def domesticLiability (claim : NIClaim) : Finding :=
  let undefended := match claim.statutoryDefence with
    | .established => Finding.ruledOut
    | .ruledOut => .established
    | .unverified => .unverified
  List.foldl Finding.and .established [
    claim.liableRole, claim.damageEligible, claim.safetyBelowEntitledExpectation,
    claim.defectCausedDamageInWholeOrPart, undefended]

/-- Article 10 invalidates exclusion or limitation of liability under Part II. -/
def contractCanLimitPartIILiability : Finding := .ruledOut

structure DefectPresumptionFacts where
  requiredDisclosureNotMade : Finding
  breachedMandatorySafetyRuleAddressingTypeOfDamage : Finding
  obviousMalfunctionCausedDamageDuringForeseeableUseOrOrdinaryCircumstances : Finding
  excessiveProofDifficultyAfterConsideringDisclosure : Finding
  claimantShowsDefectLikely : Finding

structure CausationPresumptionFacts where
  defectEstablished : Finding
  damageTypicallyConsistentWithDefect : Finding
  excessiveProofDifficultyAfterConsideringDisclosure : Finding
  claimantShowsLinkLikely : Finding

/-- Directive 2024/2853, Article 10(2) and (4). These outputs identify a
    rebuttable presumption and require a verified implementing route
    before they can be used as domestic rules in a private claim. -/
def defectPresumption (facts : DefectPresumptionFacts) : Finding :=
  List.foldl Finding.or .ruledOut [
    facts.requiredDisclosureNotMade, facts.breachedMandatorySafetyRuleAddressingTypeOfDamage,
    facts.obviousMalfunctionCausedDamageDuringForeseeableUseOrOrdinaryCircumstances,
    facts.excessiveProofDifficultyAfterConsideringDisclosure.and facts.claimantShowsDefectLikely]

/-- Directive 2024/2853, Article 10(3)–(4). The requirement to show a
    likely link in the excessive-difficulty branch stays separate. -/
def causationPresumption (facts : CausationPresumptionFacts) : Finding :=
  (facts.defectEstablished.and facts.damageTypicallyConsistentWithDefect).or
    (facts.excessiveProofDifficultyAfterConsideringDisclosure.and facts.claimantShowsLinkLikely)

end UKLaw.ProductLiability
