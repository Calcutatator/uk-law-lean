import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.BuildingDefects

open Std.Time
open UKLaw.Interpretation.AppointedCommencement (Territory)

def buildingSafetyAssent : PlainDate := ⟨2022, 4, 28, by decide +kernel⟩

/-- Building Safety Act 2022 ss. 170(3)(b) and (c). -/
def reformDay : PlainDate := buildingSafetyAssent.addMonthsClip 2
def initialLastDay : PlainDate := (reformDay.addYearsClip 1).addDays (-1)

private def withinExtent : Territory → Finding
  | .england | .wales => .established
  | .scotland | .northernIreland => .ruledOut

structure NewDwellingWork where
  tookOnWorkToProvideDwelling : Finding
  arrangedProvisionWorkInRelevantBusiness : Finding
  arrangedProvisionWorkUnderStatutoryPower : Finding
  providedDwellingToClaimantOrder : Finding
  claimantAcquiredLegalOrEquitableInterest : Finding
deriving DecidableEq, Repr

/-- Defective Premises Act 1972 s. 1(1) and (4). A developer can commission
    work and also owe duties to others. See URS v BDW at [139]–[143] and [159].
    The separate substitution of duty-holder on compulsory acquisition is
    governed by s. 2(7). -/
def newDwellingDuty (territory : Territory) (facts : NewDwellingWork) : Finding :=
  let undertook := facts.tookOnWorkToProvideDwelling.or
    (facts.arrangedProvisionWorkInRelevantBusiness.or facts.arrangedProvisionWorkUnderStatutoryPower)
  let owedTo := facts.providedDwellingToClaimantOrder.or facts.claimantAcquiredLegalOrEquitableInterest
  (withinExtent territory).and (undertook.and owedTo)

structure ExistingBuildingWork where
  buildingContainsDwelling : Finding
  tookOnRelevantWorkInBusiness : Finding
  arrangedRelevantWorkInQualifyingBusiness : Finding
  claimantIsPersonForWhomWorkWasDone : Finding
  claimantHoldsOrAcquiresLegalOrEquitableInterestInDwelling : Finding
  workProvidesThisDwelling : Finding
  dwellingExpectedToCeaseOnCompletion : Finding
  completedAt : Option CivilInstant
deriving DecidableEq, Repr

/-- DPA s. 2A(1)–(4) and (7), with the BSA s. 134(2) transition. The
    completion evidence refers to the work giving rise to the alleged breach. -/
def existingDwellingDuty (territory : Territory) (facts : ExistingBuildingWork) : Finding :=
  let afterReform := match facts.completedAt with
    | none => Finding.unverified
    | some completed =>
      if (compare (CivilInstant.beginningOfDay reformDay) completed).isLT then .established else .ruledOut
  let undertook := facts.tookOnRelevantWorkInBusiness.or facts.arrangedRelevantWorkInQualifyingBusiness
  let owedTo := facts.claimantIsPersonForWhomWorkWasDone.or
    facts.claimantHoldsOrAcquiresLegalOrEquitableInterestInDwelling
  [withinExtent territory, afterReform, facts.buildingContainsDwelling, undertook, owedTo,
    facts.workProvidesThisDwelling.not, facts.dwellingExpectedToCeaseOnCompletion.not]
    |>.foldr Finding.and .established

structure WorkPerformance where
  workmanlikeOrProfessional : Finding
  usedProperMaterials : Finding
  fitForHabitationSoFarAsWorkIsConcerned : Finding
  underTermsRequiringInstructionsFromOrForClient : Finding
  receivedInstructionsBeyondAgreementToSpecification : Finding
  properlyFollowedInstructionsForThisWork : Finding
  breachedDutyToWarnClient : Finding
deriving DecidableEq, Repr

/-- DPA ss. 1(1)–(3) and 2A(3), (5) and (6). The instructions route discharges
    the obligation only to the extent the work was done properly under it. -/
def compliedWithDuty (facts : WorkPerformance) : Finding :=
  let satisfactory := facts.workmanlikeOrProfessional.and
    (facts.usedProperMaterials.and facts.fitForHabitationSoFarAsWorkIsConcerned)
  let followedInstructions := [facts.underTermsRequiringInstructionsFromOrForClient,
    facts.receivedInstructionsBeyondAgreementToSpecification, facts.properlyFollowedInstructionsForThisWork,
    facts.breachedDutyToWarnClient.not].foldr Finding.and .established
  satisfactory.or followedInstructions

inductive WorkCompletion where
  | originalWork (completion : CivilInstant)
  | claimAboutLaterRectificationBySameWorker (originalCompletion rectificationCompletion : CivilInstant)
  | unverified
deriving DecidableEq, Repr

/-- DPA ss. 1(5) and 2A(8). For section 1 the original completion is of the
    dwelling. For section 2A it is of the work. The new date applies to the
    cause of action in respect of the further work. -/
def deemedAccrual : WorkCompletion → Option CivilInstant
  | .originalWork completed => some completed
  | .claimAboutLaterRectificationBySameWorker original repaired =>
    if (compare original repaired).isLT then some repaired else none
  | .unverified => none

inductive Basis where
  | newDwelling
  | existingDwelling
  | buildingRegulationsBreach
deriving DecidableEq, Repr

inductive Question where
  | direct (basis : Basis)
  | underlyingSection1TimeBarInRepairCostProceedings
  | independentTimeBarForRelatedAction
  | reasonablenessOfEarlierConduct
deriving DecidableEq, Repr

def Question.relevantBasis : Question → Option Basis
  | .direct basis => some basis
  | .underlyingSection1TimeBarInRepairCostProceedings => some .newDwelling
  | .independentTimeBarForRelatedAction | .reasonablenessOfEarlierConduct => none

/-- Limitation Act 1980 s. 4B(1), (3) and (4). The date the claimant became
    entitled is an input separate from the deemed accrual used for the clock. -/
def yearsAllowed (basis : Basis) (entitledOn : PlainDate) : Nat :=
  if basis == .newDwelling && (compare entitledOn reformDay).isLT then 30 else 15

/-- An ordinary part-day of accrual is excluded. An undivided first day
    counts under Matthew v Sedman at [34]–[47]. A missing corresponding
    calendar day remains open for calendar evidence. -/
def ordinaryLastDay (accruedAt : CivilInstant) (years : Nat) : Option PlainDate :=
  let anniversary := accruedAt.day.addYearsClip (Year.Offset.ofNat years)
  if anniversary.day != accruedAt.day.day then none
  else some (if accruedAt.secondOfDay.val == 0 then anniversary.addDays (-1) else anniversary)

/-- BSA s. 135(4) and (7). The one-year period affects an ordinary
    thirty-year deadline that would fall during that period. -/
def unadjustedLastDay (basis : Basis) (entitledOn : PlainDate) (accruedAt : CivilInstant) : Option PlainDate :=
  let years := yearsAllowed basis entitledOn
  (ordinaryLastDay accruedAt years).map fun last =>
    if years == 30 && (compare last reformDay).isGE && (compare last initialLastDay).isLT
    then initialLastDay else last

inductive StatutoryAdjustment where
  | noneApplies
  | reviewedLastDay (day : PlainDate)
  | unverified
deriving DecidableEq, Repr

structure LimitationEvidence where
  entitledOn : PlainDate
  accruedAt : CivilInstant
  dateToTest : PlainDate
  settledOrFinallyDeterminedBeforeReform : Finding
  barredButForRetrospectivity : Finding
  courtFindsDismissalNecessaryForDefendantRights : Finding
  adjustment : StatutoryAdjustment
  buildingActActionableProvisionInForce : Finding := .unverified
deriving DecidableEq, Repr

inductive LimitResult where
  | outsideSection4BQuestion
  | noOperativeBuildingActActionEstablished (finding : Finding)
  | earlierSettlementOrDeterminationPreserved
  | priorDisposalNeedsReview
  | calendarOrAdjustmentNeedsReview
  | withinPeriod (lastDay : PlainDate)
  | periodExpired (lastDay : PlainDate)
  | dismissToProtectConventionRights
  | conventionRightsNeedReview
deriving DecidableEq, Repr

/-- Read section 4B with BSA s. 135(3)–(6) and URS v BDW [120]–[125].
    This tests the applicable time limit for the legal issue specified.
    Section 4B(2) retains LA ss. 1, 28, 32, 35, 37 and 38. A case that
    relies on their operation needs the independently reviewed adjustment. -/
def limitation (question : Question) (evidence : LimitationEvidence) : LimitResult := Id.run do
  let some basis := question.relevantBasis | return .outsideSection4BQuestion
  if basis == .buildingRegulationsBreach && evidence.buildingActActionableProvisionInForce != .established then
    return .noOperativeBuildingActActionEstablished evidence.buildingActActionableProvisionInForce
  match evidence.settledOrFinallyDeterminedBeforeReform with
  | .established => return .earlierSettlementOrDeterminationPreserved
  | .unverified => return .priorDisposalNeedsReview
  | .ruledOut => pure ()
  let lastDay := match evidence.adjustment with
    | .noneApplies => unadjustedLastDay basis evidence.entitledOn evidence.accruedAt
    | .reviewedLastDay day => some day
    | .unverified => none
  let some last := lastDay | return .calendarOrAdjustmentNeedsReview
  if (compare evidence.dateToTest last).isGT then return .periodExpired last
  if question == .direct .newDwelling then
    match evidence.barredButForRetrospectivity.and evidence.courtFindsDismissalNecessaryForDefendantRights with
    | .established => return .dismissToProtectConventionRights
    | .unverified => return .conventionRightsNeedReview
    | .ruledOut => pure ()
  return .withinPeriod last

inductive ContributionPayment where
  | quantifiedJudgmentOrAward (givenAt : CivilInstant)
  | amountAgreed (firstAgreedAt : CivilInstant)
  | compensationWithoutPriorAgreement (paidAt : CivilInstant)
  | compensatoryRepairInKind (performedAt : CivilInstant)
  | noPaymentMadeOrderedOrAgreed
  | unverified
deriving DecidableEq, Repr

/-- Contribution Act 1978 s. 1 and Limitation Act 1980 s. 10, read together in
    URS v BDW [225]–[237], [263]–[266] and [289]–[294]. The date of an appeal
    that merely varies the award does not replace the first quantified award. -/
def contributionAccrual : ContributionPayment → Option CivilInstant
  | .quantifiedJudgmentOrAward day | .amountAgreed day | .compensationWithoutPriorAgreement day
  | .compensatoryRepairInKind day => some day
  | .noPaymentMadeOrderedOrAgreed | .unverified => none

def ordinaryContributionLastDay (payment : ContributionPayment) : Option PlainDate :=
  (contributionAccrual payment).bind (ordinaryLastDay · 2)

structure ContributionFacts where
  payment : ContributionPayment
  payingPartyLiableImmediatelyBeforePaymentTrigger : Finding
  paymentMadeOrAgreedInBonaFideSettlement : Finding
  payingPartyWouldBeLiableOnAllegedFacts : Finding
  otherPartyIsOrWasLiableForSameDamage : Finding
  rightAgainstOtherPartyExtinguishedByLimitationOrPrescription : Finding
deriving DecidableEq, Repr

/-- Contribution Act s. 1(1)–(4) on the routes considered in URS v BDW.
    The recipient's underlying right against the other party can survive
    a procedural time bar. In a bona fide settlement case, the claimant
    still has to establish the legal consequence of the alleged facts. -/
def contributionPrerequisites (facts : ContributionFacts) : Finding :=
  let triggered := match facts.payment with
    | .unverified => Finding.unverified
    | .noPaymentMadeOrderedOrAgreed => .ruledOut
    | _ => .established
  let payingParty := facts.payingPartyLiableImmediatelyBeforePaymentTrigger.or
    (facts.paymentMadeOrAgreedInBonaFideSettlement.and facts.payingPartyWouldBeLiableOnAllegedFacts)
  let otherParty := facts.otherPartyIsOrWasLiableForSameDamage.and
    facts.rightAgainstOtherPartyExtinguishedByLimitationOrPrescription.not
  triggered.and (payingParty.and otherParty)

theorem existingDwellingOriginalPeriodIsFifteen (entitledOn : PlainDate) :
    yearsAllowed .existingDwelling entitledOn = 15 := rfl

theorem noAccrualFromDamageAlone :
    contributionAccrual .noPaymentMadeOrderedOrAgreed = none := rfl

end UKLaw.BuildingDefects
