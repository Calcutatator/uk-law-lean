import UKLaw.Evidence
import UKLaw.Legislation.HolidayPayClaims

namespace UKLaw.GroundRent

open Std.Time

def generalStart : PlainDate := ⟨2022, 6, 30, by decide +kernel⟩
def retirementHomesStart : PlainDate := ⟨2023, 4, 1, by decide +kernel⟩
def newCommunityTrustDefinition : PlainDate := ⟨2023, 9, 20, by decide +kernel⟩

inductive OccupancyTerm where
  | noAgeRestriction
  | minimumAge (years : Nat)
  | unverified
deriving DecidableEq, Repr

/-- Section 25(5) and S.I. 2022/694 regulations 3 and 4. The age is
    the minimum in the lease's occupancy term. -/
def relevantCommencementDay : OccupancyTerm → Option PlainDate
  | .noAgeRestriction => some generalStart
  | .minimumAge years => some (if years ≥ 55 then retirementHomesStart else generalStart)
  | .unverified => none

structure LongLeaseFacts where
  termCertainExceedsTwentyOneYears : Finding
  termFixedByLawUnderPerpetualRenewal : Finding
  subDemiseOfLeaseThatIsNotLong : Finding
  takesEffectUnder1925ActSection149_6 : Finding
deriving DecidableEq, Repr

/-- Section 22(1)(a) measures the term granted even if the lease
    could end earlier. -/
def isLongLease (facts : LongLeaseFacts) : Finding :=
  facts.termCertainExceedsTwentyOneYears.or
    ((facts.termFixedByLawUnderPerpetualRenewal.and facts.subDemiseOfLeaseThatIsNotLong.not).or
      facts.takesEffectUnder1925ActSection149_6)

structure LandTrustFacts where
  bodyCorporate : Finding
  establishedForLocalSocialEconomicEnvironmentalInterestsByManagingAssets : Finding
  assetsProvideBenefitToCommunity : Finding
  disposalOrDevelopmentOnlyAsMembersJudgeBenefitsCommunity : Finding
  designedForCommunityUseOfProfitsWithoutDirectDistributions : Finding
  designedToOfferMembershipToPeopleWhoLiveOrWorkLocally : Finding
  designedForMemberControl : Finding
deriving DecidableEq, Repr

/-- Section 2(7A) and (7B) apply under the amended text. Previously the Act
    referred to section 79 of the Housing and Regeneration Act 2008. -/
def communityLandTrust (grantedOn : PlainDate) (qualifiedUnderSection79 : Finding) (facts : LandTrustFacts) : Finding :=
  if (compare grantedOn newCommunityTrustDefinition).isLT then qualifiedUnderSection79
  else [facts.bodyCorporate, facts.establishedForLocalSocialEconomicEnvironmentalInterestsByManagingAssets,
    facts.assetsProvideBenefitToCommunity, facts.disposalOrDevelopmentOnlyAsMembersJudgeBenefitsCommunity,
    facts.designedForCommunityUseOfProfitsWithoutDirectDistributions,
    facts.designedToOfferMembershipToPeopleWhoLiveOrWorkLocally,
    facts.designedForMemberControl].foldr Finding.and .established

inductive LandlordTrustEvidence where
  | facts (qualifiedUnderSection79 : Finding) (reviewed : LandTrustFacts)
  | nonCorporate
  | unverified
deriving DecidableEq, Repr

structure Exceptions where
  permitsBusinessUseWithoutFurtherConsent : Finding
  dwellingUseContributesSignificantlyToThatBusiness : Finding
  landlordAndTenantExchangedWrittenNoticesInTime : Finding
  homeBusiness : Finding
  grantedUnder1967ActExtension : Finding
  grantedUnder1993ActExtension : Finding
  landlordTrust : LandlordTrustEvidence
  qualifyingCooperativeBuilding : Finding
  communityHousingRegulationConditionsMet : Finding
  regulatedHomeReversion : Finding
  grantByFinanceProviderToBuyer : Finding
  providerBoughtQualifyingInterestOrShare : Finding
  buyerBoundToAcquireThatInterestInSpecifiedPeriod : Finding
  homeFinanceRegulationConditionsMet : Finding
deriving DecidableEq, Repr

/-- The additional conditions refer to any requirements actually imposed
    under section 2(6)(b) or (8)(b). The two extension facts refer to the
    particular statutory grant routes in section 2(4) and (5). -/
def exceptedLease (grantedOn : PlainDate) (facts : Exceptions) : Finding :=
  let business := [facts.permitsBusinessUseWithoutFurtherConsent, facts.dwellingUseContributesSignificantlyToThatBusiness,
    facts.landlordAndTenantExchangedWrittenNoticesInTime, facts.homeBusiness.not].foldr Finding.and .established
  let landTrust := match facts.landlordTrust with
    | .facts earlier reviewed => communityLandTrust grantedOn earlier reviewed
    | .nonCorporate => Finding.ruledOut
    | .unverified => .unverified
  let community := (landTrust.or facts.qualifyingCooperativeBuilding).and
    facts.communityHousingRegulationConditionsMet
  let rentToBuy := facts.grantByFinanceProviderToBuyer.and
    (facts.providerBoughtQualifyingInterestOrShare.and facts.buyerBoundToAcquireThatInterestInSpecifiedPeriod)
  let homeFinance := (facts.regulatedHomeReversion.or rentToBuy).and facts.homeFinanceRegulationConditionsMet
  [business, facts.grantedUnder1967ActExtension, facts.grantedUnder1993ActExtension, community, homeFinance]
    |>.foldr Finding.or .ruledOut

inductive ContractForGrant where
  | bindingContract (madeOn : PlainDate)
  | optionOrFirstRefusalOnly
  | none
  | unverified
deriving DecidableEq, Repr

inductive Grant where
  | direct
  | deemedSurrenderAndRegrant (previousRegulated : Finding) (previousGrantedOn : Option PlainDate)
  | unverified
deriving DecidableEq, Repr

structure LeaseFacts where
  inEnglandOrWales : Finding
  leaseAtLawOrEquityOutsideMortgageTerm : Finding
  term : LongLeaseFacts
  singleDwelling : Finding
  premiumBesidesRent : Finding
  grantedOn : PlainDate
  occupancyTerm : OccupancyTerm
  pursuantTo : ContractForGrant
  grant : Grant
  exceptions : Exceptions
deriving DecidableEq, Repr

private def before (day stop : PlainDate) : Finding :=
  if (compare day stop).isLT then .established else .ruledOut

private def excludedByPriorContract (start : PlainDate) : ContractForGrant → Finding
  | .bindingContract made => before made start
  | .optionOrFirstRefusalOnly | .none => .ruledOut
  | .unverified => .unverified

private def premiumCondition (start : PlainDate) (lease : LeaseFacts) : Finding :=
  match lease.grant with
  | .direct => lease.premiumBesidesRent
  | .deemedSurrenderAndRegrant previousRegulated previousGrantedOn =>
    let beforeStart := match previousGrantedOn with
      | some day => before day start
      | none => Finding.unverified
    lease.premiumBesidesRent.or (previousRegulated.or beforeStart)
  | .unverified => lease.premiumBesidesRent.or .unverified

/-- Sections 1, 2, 22 and 24. A grant after the relevant day can still
    fall outside the rule when made pursuant to an earlier binding contract. -/
def regulatedLease (lease : LeaseFacts) : Finding :=
  let basic := [lease.inEnglandOrWales, lease.leaseAtLawOrEquityOutsideMortgageTerm,
    isLongLease lease.term, lease.singleDwelling, (exceptedLease lease.grantedOn lease.exceptions).not].foldr Finding.and .established
  basic.and (match relevantCommencementDay lease.occupancyTerm with
    | none => .unverified
    | some start => ((before lease.grantedOn start).not.and (excludedByPriorContract start lease.pursuantTo).not).and
        (premiumCondition start lease))

structure SharedOwnershipFacts where
  premiumUsesPercentageOfValueOrCost : Finding
  tenantMayReceiveSumCalculatedFromValue : Finding
  tenantShareLessThanWhole : Finding
deriving DecidableEq, Repr

def relevantSharedOwnership (lease : SharedOwnershipFacts) : Finding :=
  (lease.premiumUsesPercentageOfValueOrCost.or lease.tenantMayReceiveSumCalculatedFromValue).and
    lease.tenantShareLessThanWhole

inductive ChargedShare where
  | tenant
  | landlord
  | undividedRent
deriving DecidableEq, Repr

structure ReplacementFacts where
  sameTenant : Finding
  includesPremisesFromPreviousLease : Finding
  beginsBeforeOriginalEndOnSameDay : Finding
  priorIsLongLeaseOfDwellingBeforeRelevantDayOrEarlierSection6Replacement : Finding
  originalLastDayWithoutReplacement : PlainDate
  originalRelevantSharedOwnership : Finding
deriving DecidableEq, Repr

def section6Conditions (firstDay : PlainDate) (facts : ReplacementFacts) : Finding :=
  let beforeEnd := match compare firstDay facts.originalLastDayWithoutReplacement with
    | .lt => Finding.established
    | .eq => facts.beginsBeforeOriginalEndOnSameDay
    | .gt => .ruledOut
  [facts.sameTenant, facts.includesPremisesFromPreviousLease, beforeEnd,
    facts.priorIsLongLeaseOfDwellingBeforeRelevantDayOrEarlierSection6Replacement].foldr Finding.and .established

inductive LeaseHistory where
  | independent
  | replacement (facts : ReplacementFacts)
  | unverified
deriving DecidableEq, Repr

inductive PermittedRent where
  | annualPeppercorn
  | rentPayableUnderOriginalLeaseForPeriod
  | tenantShareRentPayableUnderOriginalLeaseForPeriod
  | anyRent
deriving DecidableEq, Repr

private def tenantOrOrdinaryCap (firstDay onDay : PlainDate) : LeaseHistory → Assessment PermittedRent
  | .independent => .established .annualPeppercorn
  | .unverified => .needsEvidence .predecessorAuthority
  | .replacement facts => match section6Conditions firstDay facts with
      | .ruledOut => .established .annualPeppercorn
      | .unverified => .needsEvidence .predecessorAuthority
      | .established =>
        if (compare onDay facts.originalLastDayWithoutReplacement).isGT then .established .annualPeppercorn
        else match facts.originalRelevantSharedOwnership with
          | .established => .established .tenantShareRentPayableUnderOriginalLeaseForPeriod
          | .ruledOut => .established .rentPayableUnderOriginalLeaseForPeriod
          | .unverified => .needsEvidence .predecessorAuthority

/-- Sections 4 to 6. The day is in the current term. For a relevant shared
    ownership lease, a single undivided rent is attributed to the landlord's
    share. The ceiling during a qualifying replacement's excepted period
    refers to the amount that would have been payable for that period. -/
def permittedRent (lease : LeaseFacts) (share : SharedOwnershipFacts) (history : LeaseHistory)
    (charged : ChargedShare) (termFirstDay termLastDay onDay : PlainDate) : Assessment PermittedRent :=
  match regulatedLease lease with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .applicableRegime
  | .established =>
    if (compare onDay termFirstDay).isLT || (compare onDay termLastDay).isGT then .outsideRule
    else if charged == .tenant then tenantOrOrdinaryCap termFirstDay onDay history
    else match relevantSharedOwnership share with
      | .established => .established .anyRent
      | .ruledOut => tenantOrOrdinaryCap termFirstDay onDay history
      | .unverified => .needsEvidence .applicableRegime

inductive RefundEvidence where
  | refundedOn (day : PlainDate)
  | noneByReview
  | unverified
deriving DecidableEq, Repr

inductive Receipt where
  | none
  | paid (receivedOn : PlainDate) (refund : RefundEvidence)
  | unverified
deriving DecidableEq, Repr

/-- Section 3(2)(b) allows the whole twenty-eighth day after receipt. -/
def failedToRefundInTime (reviewDay : PlainDate) : Receipt → Finding
  | .none => .ruledOut
  | .unverified => .unverified
  | .paid received refund =>
    let deadline := received.addDays 28
    if (compare reviewDay deadline).isLE then .ruledOut
    else match refund with
      | .refundedOn day =>
        if (compare day received).isLT then .unverified
        else if (compare day deadline).isGT then .established else .ruledOut
      | .noneByReview => .established
      | .unverified => .unverified

/-- The demand and receipt facts include the former parties, authorised
    representatives and guarantors in section 3(3). A sum exceeds the limit
    only to the extent it is rent under section 22(2) and (3). -/
def section3Breach (ceiling : Assessment PermittedRent) (rentExceedsLimit landlordOrAgentAsked : Finding)
    (payment : Receipt) (reviewDay : PlainDate) : Finding :=
  let prohibited := match ceiling with
    | .established .anyRent | .outsideRule => Finding.ruledOut
    | .established _ => rentExceedsLimit
    | .displaced | .needsEvidence _ => .unverified
  prohibited.and (landlordOrAgentAsked.or (failedToRefundInTime reviewDay payment))

structure ProposedPenaltyBreach where
  leaseIdentifier : Nat
  provedBeyondReasonableDoubt : Finding
  occurredBeforeProposedPenaltyAndAfterAnyPriorPenaltyForSameLease : Finding
  alreadyPenalisedByAnotherAuthority : Finding
deriving DecidableEq, Repr

structure PenaltyLimits where
  minimumPounds : Nat
  maximumPounds : Nat
deriving DecidableEq, Repr

/-- Section 9(1)–(8). The proposal concerns one person. Each distinct
    lease counts once even when several covered breaches concern it. -/
def penaltyLimits : List ProposedPenaltyBreach → Assessment PenaltyLimits
  | [] => .outsideRule
  | breaches@(_ :: _) =>
    let findings := breaches.map fun b => b.provedBeyondReasonableDoubt.and
      (b.occurredBeforeProposedPenaltyAndAfterAnyPriorPenaltyForSameLease.and b.alreadyPenalisedByAnotherAuthority.not)
    match findings.foldr Finding.and .established with
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .applicableRegime
    | .established =>
      let leases := (breaches.map (·.leaseIdentifier)).eraseDups.length
      .established ⟨500 * leases, 30000 * leases⟩

/-- Schedule paragraph 3 uses the earlier limit. For a failure to refund
    without a request, the breach instant is the end of the refund period. -/
def lastDayForNoticeOfIntent (breachDay evidenceKnowledgeDay : PlainDate) : PlainDate :=
  let long := HolidayPayClaims.lastDayBeginningWith breachDay 72
  let short := HolidayPayClaims.lastDayBeginningWith evidenceKnowledgeDay 6
  if (compare long short).isGT then short else long

def lastDayForRepresentations (noticeOfIntentServed : PlainDate) : PlainDate :=
  noticeOfIntentServed.addDays 27

def firstDayForFinalDecision (noticeOfIntentServed : PlainDate) : PlainDate :=
  (lastDayForRepresentations noticeOfIntentServed).addDays 1

def lastDayForCompliance (finalNoticeServed : PlainDate) : PlainDate :=
  finalNoticeServed.addDays 28

inductive RecoveryRoute where
  | authority
  | tribunal
deriving DecidableEq, Repr

structure RecoveryFacts where
  paidProhibitedRentAndFailureToRefundEstablished : Finding
  respondentWithinRoute : Finding
  amountStillUnrefundedPence : Nat
  priorAuthorityOrder : Finding
  tribunalApplicationMade : Finding
deriving DecidableEq, Repr

/-- Sections 10 and 13. The facts about payment and breach include the
    balance-of-probabilities test for an authority order. The respondent
    may be the landlord at payment, the landlord at the route's relevant
    later date, or the agent who received the payment. -/
def recoveryPrincipal (route : RecoveryRoute) (facts : RecoveryFacts) : Assessment Nat :=
  let barred := match route with
    | .authority => facts.priorAuthorityOrder.or facts.tribunalApplicationMade
    | .tribunal => facts.priorAuthorityOrder
  if facts.amountStillUnrefundedPence == 0 then .outsideRule
  else match (facts.paidProhibitedRentAndFailureToRefundEstablished.and facts.respondentWithinRoute).and barred.not with
    | .established => .established facts.amountStillUnrefundedPence
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .applicableRegime

/-- Sections 11 and 14 cap the total interest at the principal. The
    calculation before this cap uses each payment's own dates and the
    applicable Judgments Act 1838 section 17 rate. -/
def cappedRecoveryInterest (principal calculatedInterest : Nat) : Nat :=
  min principal calculatedInterest

end UKLaw.GroundRent
