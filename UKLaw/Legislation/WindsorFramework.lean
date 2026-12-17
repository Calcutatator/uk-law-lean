import UKLaw.Legislation.EUTransitionTiming

namespace UKLaw.WindsorFramework

open Std.Time AssimilatedLaw

inductive AnnexRoute where
  | nondiminution
  | goods
  | goodsVatAndExcise
  | wholesaleElectricity
  | tradeAffectingStateAid
  | outsideInventory
deriving DecidableEq, Repr

def annexRoute : Nat → AnnexRoute
  | 1 => .nondiminution
  | 2 => .goods
  | 3 => .goodsVatAndExcise
  | 4 => .wholesaleElectricity
  | 5 => .tradeAffectingStateAid
  | _ => .outsideInventory

inductive ListingKind where
  | namedAct
  | sourceClass
  | treatyProvision
  | guidanceOrNotice
  | identityNeedsReview
deriving DecidableEq, Repr

inductive ListingReading where
  | followsAssignedRoute
  | qualifiedRoute
  | requiresSourceSelection
  | treatyRule
  | listedGuidance
  | requiresIdentity
deriving DecidableEq, Repr

def readListing (annex : Nat) (kind : ListingKind) (hasScopeWording : Bool) : ListingReading :=
  if annexRoute annex == .outsideInventory then .requiresIdentity
  else match kind with
  | .identityNeedsReview => .requiresIdentity
  | .sourceClass => .requiresSourceSelection
  | .treatyProvision => .treatyRule
  | .guidanceOrNotice => .listedGuidance
  | .namedAct => if hasScopeWording || annex == 1 || annex ≥ 3 then .qualifiedRoute else .followsAssignedRoute

/-- Article 13(3a) names the first indent of heading 1, all of headings
    7–47 and the personal-property relief in Article 5(1), third subparagraph. -/
def brakeCoversAnnexItem (annex heading indent : Nat) : Bool :=
  annex == 2 && ((heading == 1 && indent == 1) || (7 ≤ heading && heading ≤ 47))

def brakeCoversPersonalPropertyRelief : Bool := true

structure AnnexConditions where
  rightProtectedBy1998Agreement : Finding
  diminutionCausedByWithdrawal : Finding
  northernIrelandGoods : Finding
  northernIrelandWholesaleElectricity : Finding
  affectsCoveredTrade : Finding
  exemptAgriculturalAid : Finding
  additionalConditionsMet : Finding

/-- This checks the listed route and its scope for a specific question. An
    Annex 1 claim can also need rights evidence outside the six directives. -/
def inAnnexScope (route : AnnexRoute) (facts : AnnexConditions) : Finding :=
  let scope := match route with
    | .nondiminution => facts.rightProtectedBy1998Agreement.and facts.diminutionCausedByWithdrawal
    | .goods | .goodsVatAndExcise => facts.northernIrelandGoods
    | .wholesaleElectricity => facts.northernIrelandWholesaleElectricity
    | .tradeAffectingStateAid => match facts.exemptAgriculturalAid with
      | .established => .ruledOut
      | .unverified => facts.affectsCoveredTrade.and .unverified
      | .ruledOut => facts.affectsCoveredTrade
    | .outsideInventory => .ruledOut
  scope.and facts.additionalConditionsMet

/-- Article 13(2) applies where the Framework refers to Union law or to its
    concepts or provisions, and the Court of Justice authority is relevant. -/
def requiresConformingInterpretation (unionLawReference relevantAuthority : Finding) : Finding :=
  unionLawReference.and relevantAuthority

/-- The 10 November 2026 declaration extends Article 5(1)'s treatment to
    the qualifying customs handling fee. The exemption is assessed per good. -/
def customsHandlingFeeApplies (saleWithinRule article5Exemption : Finding) : Finding :=
  let canCharge := match article5Exemption with
    | .established => Finding.ruledOut
    | .ruledOut => .established
    | .unverified => .unverified
  saleWithinRule.and canCharge

inductive VoteResult where
  | rejected
  | simpleConsent
  | crossCommunityConsent
deriving DecidableEq, Repr

structure ConsentVotes where
  ayes : Nat
  noes : Nat
  nationalistAyes : Nat
  nationalistPresent : Nat
  unionistAyes : Nat
  unionistPresent : Nat
deriving Repr

private def majority (ayes total : Nat) : Bool := ayes * 2 > total

def consentVote (votes : ConsentVotes) : VoteResult :=
  let total := votes.ayes + votes.noes
  let both := majority votes.nationalistAyes votes.nationalistPresent &&
    majority votes.unionistAyes votes.unionistPresent
  let weighted := votes.nationalistPresent > 0 && votes.unionistPresent > 0 &&
    votes.ayes * 100 ≥ total * 60 &&
    votes.nationalistAyes * 100 ≥ votes.nationalistPresent * 40 &&
    votes.unionistAyes * 100 ≥ votes.unionistPresent * 40
  if !majority votes.ayes total then .rejected
  else if both || weighted then .crossCommunityConsent
  else .simpleConsent

def initialConsentBoundary : CivilInstant := { ipCompletion with day := ipCompletion.day.addYearsClip 4 }

/-- Article 18(4)–(5). Rejection supplies the cessation boundary only for a
    valid outcome notified under Article 18. Consent supplies the next period. -/
def nextConsentBoundary (boundary : CivilInstant) (vote : VoteResult) : CivilInstant :=
  let years : Year.Offset := match vote with
    | .rejected => 2
    | .simpleConsent => 4
    | .crossCommunityConsent => 8
  { boundary with day := boundary.day.addYearsClip years }

def firstConsent : ConsentVotes := ⟨48, 36, 30, 30, 0, 36⟩

example : consentVote firstConsent = .simpleConsent := by decide +kernel

example : (nextConsentBoundary initialConsentBoundary (consentVote firstConsent)).day =
    ⟨2028, 12, 31, by decide +kernel⟩ := by decide +kernel

/-- The Assembly's notification to UK ministers and the United Kingdom's
    notification to the Union have distinct legal effects. -/
inductive BrakeNotice where
  | noUKNotice
  | acceptedUKNotice (notified : PlainDate)
  | acceptedAfterRequestedExplanation (provided : PlainDate)
  | evidenceMissing
deriving DecidableEq, Repr

def brakeDisapplication (day : PlainDate) (coveredPart : Selection) (notice : BrakeNotice) : Finding :=
  match coveredPart, notice with
  | .excludes, _ | _, .noUKNotice => .ruledOut
  | .includes, .acceptedUKNotice notified =>
    if compare day (notified.addDays 14) == .lt then .ruledOut else .established
  | .includes, .acceptedAfterRequestedExplanation provided =>
    if compare day (provided.addDays 3) == .lt then .ruledOut else .established
  | _, _ => .unverified

structure BrakeConditions where
  timelyUKNotice : Finding
  assemblyProcessFollowed : Finding
  significantDifference : Finding
  persistentLocalImpact : Finding
  severabilityScopeSupported : Finding

def brakeConditionsMet (facts : BrakeConditions) : Finding :=
  List.foldl Finding.and .established [facts.timelyUKNotice, facts.assemblyProcessFollowed,
    facts.significantDifference, facts.persistentLocalImpact, facts.severabilityScopeSupported]

/-- Schedule 6B paragraph 18 governs UK ministerial approval. A Joint
    Committee decision and the instrument's application date remain necessary
    to establish the Article 13(4) route for an ordinary new act. -/
def ministerMayAgreeToAddition
    (applicabilityMotion exceptionalCircumstances noNewRegulatoryBorder
      priorStatement february2023Proposal : Finding) : Finding :=
  february2023Proposal.or (applicabilityMotion.or
    (priorStatement.and (exceptionalCircumstances.or noNewRegulatoryBorder)))

inductive AnnexChange where
  | inAnnex
  | supplementOrImplementation (relevance : Finding)
  | amendedOrReplaced (relationship : Finding)
  | jointCommitteeAddition (decisionDay : PlainDate)
  | newActWithoutDecision
deriving DecidableEq, Repr

inductive RouteReading where
  | applicationDateReached
  | outsideReviewedScope
  | awaitingApplication
  | awaitingAddition
  | disappliedByBrake
  | needsEvidence
deriving DecidableEq, Repr

private def readStart (day : PlainDate) (starts : Option PlainDate) : RouteReading :=
  match starts with
  | none => .needsEvidence
  | some start =>
    if compare day start == Ordering.lt then .awaitingApplication else .applicationDateReached

/-- Read the route and start date for the selected provision. Continuing
    effect and ending events need separate evidence for the date of interest. -/
def readRoute (day : PlainDate) (change : AnnexChange) (supportedScope : Finding) (starts : Option PlainDate)
    (brake : Finding) : RouteReading :=
  match supportedScope with
  | .ruledOut => .outsideReviewedScope
  | .unverified => .needsEvidence
  | .established => match change with
    | .inAnnex => readStart day starts
    | .supplementOrImplementation .established => readStart day starts
    | .amendedOrReplaced .established =>
      match brake with
      | .ruledOut => readStart day starts
      | .established => .disappliedByBrake
      | .unverified => .needsEvidence
    | .supplementOrImplementation .ruledOut | .amendedOrReplaced .ruledOut => .outsideReviewedScope
    | .supplementOrImplementation .unverified | .amendedOrReplaced .unverified => .needsEvidence
    | .jointCommitteeAddition entry =>
      if compare day entry == Ordering.lt then .awaitingAddition else readStart day starts
    | .newActWithoutDecision => .awaitingAddition

def additionArticleScope (excluded : List Nat) (article : Nat) (activityInScope : Finding) : Finding :=
  if excluded.contains article then .ruledOut else activityInScope

inductive OfficeRelation where
  | amends
  | repeals
  | implicitlyRepeals
  | corrects
  | basedOn
deriving DecidableEq, Repr

inductive RelationLead where
  | amendment
  | replacementOrEnding
  | correction
  | possibleSupplementOrImplementation
  | otherLegalBasisWork
  | beyondCutoff
  | publicationUnresolved
  | inconsistentDates
deriving DecidableEq, Repr

/-- A Publications Office link can identify an instrument to inspect. A
    repeal link alone cannot prove replacement, legal scope or application. -/
def relationLead (cutoff : PlainDate) (relation : OfficeRelation)
    (adopted issuePublication actPublication : Option PlainDate) (numberedUnionInstrument : Bool) : RelationLead :=
  let published := actPublication.or issuePublication
  if (match issuePublication, actPublication with
    | some issue, some act => issue != act
    | _, _ => false) then .inconsistentDates
  else if (match adopted, published with
    | some a, some p => compare a p == Ordering.gt
    | _, _ => false) then .inconsistentDates
  else if [adopted, published].any (fun day => day.any (fun d => compare d cutoff == Ordering.gt)) then .beyondCutoff
  else if published.isNone then .publicationUnresolved
  else match relation with
    | .amends => .amendment
    | .repeals | .implicitlyRepeals => .replacementOrEnding
    | .corrects => .correction
    | .basedOn => if numberedUnionInstrument then .possibleSupplementOrImplementation else .otherLegalBasisWork

/-- Section 7A gives domestic recognition to effects required by the
    Agreement. A Framework classification alone does not determine direct
    enforceability of an individual provision. -/
def section7AEffect (reading : RouteReading) (continuingEffect effectRequiredByAgreement : Finding) : Finding :=
  match reading with
  | .applicationDateReached => continuingEffect.and effectRequiredByAgreement
  | .needsEvidence => .unverified
  | _ => .ruledOut

example : brakeCoversAnnexItem 2 1 1 = true := by decide +kernel
example : brakeCoversAnnexItem 2 1 2 = false := by decide +kernel
example : brakeCoversAnnexItem 2 6 1 = false := by decide +kernel
example : brakeCoversAnnexItem 2 7 1 = true := by decide +kernel

end UKLaw.WindsorFramework
