import Init.Data.Rat
import UKLaw.Legislation.FireSafety

namespace UKLaw.ResidentialFireSafety

open Std.Time FireSafety
open UKLaw.Interpretation.AppointedCommencement (Territory)

def england2022Start : PlainDate := ⟨2023, 1, 23, by decide +kernel⟩
def evacuationPlansStart : PlainDate := ⟨2026, 4, 6, by decide +kernel⟩

inductive Storey where
  | partlyBelowAdjacentGroundAtCeiling
  | ordinaryAboveGround
  | mezzanineAboveGround (internalArea : Rat)
deriving DecidableEq, Repr

/-- S.I. 2022/547 reg. 3(2)(b) and S.I. 2025/797 reg. 3(2)(b).
    The denominator is the largest storey above ground measured by
    internal floor area. The measured areas are established facts. -/
def Storey.counts (largestAboveGroundArea : Rat) : Storey → Bool
  | .partlyBelowAdjacentGroundAtCeiling => false
  | .ordinaryAboveGround => true
  | .mezzanineAboveGround area => decide (largestAboveGroundArea ≤ 2 * area)

def qualifyingStoreyCount (largestAboveGroundArea : Rat) (storeys : List Storey) : Nat :=
  (storeys.filter (Storey.counts largestAboveGroundArea)).length

structure Building where
  territory : Territory
  multipleDomesticPremises : Finding
  commonPartsUsedToEvacuate : Finding
  topStoreyMetresUnderApprovedDocumentB : Option Rat
  qualifyingStoreys : Option Nat
  simultaneousEvacuationStrategy : Finding
  militaryPremises : Finding
  domesticPremisesInHouseOfCommonsOrLords : Finding
  domesticPremisesInPalaceOfWestminster : Finding
deriving DecidableEq, Repr

private def atLeastEighteen (height : Option Rat) : Finding :=
  match height with
  | some h => if 18 ≤ h then .established else .ruledOut
  | none => .unverified

def aboveEleven (height : Option Rat) : Finding :=
  match height with
  | some h => if 11 < h then .established else .ruledOut
  | none => .unverified

private def atLeastSeven (storeys : Option Nat) : Finding :=
  match storeys with
  | some n => if 7 ≤ n then .established else .ruledOut
  | none => .unverified

private def highRiseThreshold (building : Building) : Finding :=
  (atLeastEighteen building.topStoreyMetresUnderApprovedDocumentB).or (atLeastSeven building.qualifyingStoreys)

def highRise2022 (building : Building) : Finding :=
  building.multipleDomesticPremises.and (highRiseThreshold building)

/-- The 2025 definition adds buildings above 11 metres with a simultaneous
    strategy to those satisfying either high-rise threshold. -/
def specifiedResidentialBuilding (building : Building) : Finding :=
  let simultaneous := (aboveEleven building.topStoreyMetresUnderApprovedDocumentB).and
    building.simultaneousEvacuationStrategy
  building.multipleDomesticPremises.and ((highRiseThreshold building).or simultaneous)

private def englandInstrumentScope (building : Building) (day start : PlainDate)
    (parliamentaryPremises : Finding) : Finding :=
  if building.territory == .england then
    [onOrAfter day start, building.militaryPremises.not, parliamentaryPremises.not].foldr Finding.and .established
  else .ruledOut

inductive England2022Duty where
  | secureBox
  | externalWallRecord
  | plans
  | monthlyEquipmentChecks
  | wayfinding
  | sendWallRecordAndPlans
  | instructions
  | doorInformation
  | flatEntranceDoorChecks
  | communalDoorChecks
deriving DecidableEq, Repr

def england2022Applies (building : Building) (day : PlainDate) (duty : England2022Duty) : Finding :=
  let scope := englandInstrumentScope building day england2022Start building.domesticPremisesInHouseOfCommonsOrLords
  let requirement := match duty with
    | .instructions | .doorInformation => building.multipleDomesticPremises.and building.commonPartsUsedToEvacuate
    | .flatEntranceDoorChecks | .communalDoorChecks =>
      building.multipleDomesticPremises.and (aboveEleven building.topStoreyMetresUnderApprovedDocumentB)
    | _ => highRise2022 building
  scope.and requirement

/-- Regulations 9(3)(b) and 10(3)(b) anchor the recurring delivery windows
    to the commencement date. The result is the last day of the given window. -/
def residentsAnnualInformationLastDay (periodIndex : Nat) : PlainDate :=
  (england2022Start.addYearsClip (Year.Offset.ofNat (periodIndex + 1))).addDays (-1)

/-- A flat entrance check is a best-endeavours obligation. The responsible
    person also records access attempts and checks the self-closing device. -/
def doorCheckIntervalMonths (duty : England2022Duty) : Option Nat :=
  match duty with
  | .flatEntranceDoorChecks => some 12
  | .communalDoorChecks => some 3
  | _ => none

def reportEquipmentFault (building : Building) (day : PlainDate) (faultIdentified canRectifyWithin24Hours : Finding) :
    Finding :=
  [(england2022Applies building day .monthlyEquipmentChecks), faultIdentified, canRectifyWithin24Hours.not]
    |>.foldr Finding.and .established

def evacuationPlansApply (building : Building) (day : PlainDate) : Finding :=
  let scope := englandInstrumentScope building day evacuationPlansStart building.domesticPremisesInPalaceOfWestminster
  scope.and (specifiedResidentialBuilding building)

structure Resident where
  relevantPersonUnderFireSafetyOrder : Finding
  onlyOrPrincipalResidenceInBuilding : Finding
  impairmentOrConditionCompromisesEvacuationWithoutAssistance : Finding
deriving DecidableEq, Repr

def relevantResident (facts : Resident) : Finding :=
  [facts.relevantPersonUnderFireSafetyOrder, facts.onlyOrPrincipalResidenceInBuilding,
    facts.impairmentOrConditionCompromisesEvacuationWithoutAssistance].foldr Finding.and .established

inductive Representative where
  | parentalResponsibility
  | attorneyUnderRegisteredEnduringPower
  | doneeOfLastingPower
  | courtOfProtectionDeputy
  | other
  | unverified
deriving DecidableEq, Repr

def representativeForMatter (representative : Representative) (lacksCapacityForMatter : Finding) : Finding :=
  match representative with
  | .parentalResponsibility => .established
  | .attorneyUnderRegisteredEnduringPower | .doneeOfLastingPower | .courtOfProtectionDeputy =>
    lacksCapacityForMatter
  | .other => .ruledOut
  | .unverified => .unverified

inductive RepresentativeAct where
  | requestAssessment
  | mitigationDiscussion
  | agreeApproachOrReceiveStatement
  | requestReview
  | consentToDisclosure
  | other
deriving DecidableEq, Repr

inductive ResidentActor where
  | personally
  | represented (kind : Representative) (lacksCapacityForMatter : Finding)
deriving DecidableEq, Repr

/-- This actor check is for the particular actions listed in regulation
    11(2). Residence and impairment are facts about the resident. -/
def residentActEstablished (actor : ResidentActor) (action : RepresentativeAct) (happened : Finding) : Finding :=
  happened.and (match actor with
    | .personally => .established
    | .represented kind lacksCapacity =>
      if action == .other then .ruledOut else representativeForMatter kind lacksCapacity)

def offerAssessment (applies relevant identified : Finding) : Finding :=
  [applies, relevant, identified].foldr Finding.and .established

def undertakeRequestedAssessment (applies relevant asked : Finding) : Finding :=
  [applies, relevant, asked].foldr Finding.and .established

inductive Payer where
  | responsiblePerson
  | buildingResidents (benefitsMajority : Finding)
  | resident (costPaid : Finding)
deriving DecidableEq, Repr

/-- Regulation 7. The assessed risk and the proportionality for the
    stated cost basis need separate evidence. Discussion precedes the
    implementation of the measure. -/
def mustImplementMitigation (applies assessmentCarriedOut reasonableAndProportionate : Finding)
    (payer : Payer) : Finding :=
  let payerCondition := match payer with
    | .responsiblePerson => Finding.established
    | .buildingResidents benefitsMajority => benefitsMajority
    | .resident paid => paid
  [applies, assessmentCarriedOut, reasonableAndProportionate, payerCondition].foldr Finding.and .established

structure StatementDuties where
  reasonableEndeavoursToAgree : Finding
  recordAgreedApproach : Finding
  giveResidentACopy : Finding
deriving DecidableEq, Repr

def statementDuties (applies assessmentCarriedOut approachAgreed : Finding) : StatementDuties :=
  let pursue := applies.and assessmentCarriedOut
  let record := pursue.and approachAgreed
  ⟨pursue, record, record⟩

inductive ResidentReviewAnchor where
  | firstStatementRecorded (day : PlainDate)
  | noApproachAgreed (assessmentCompleted : PlainDate)
  | unverified
deriving DecidableEq, Repr

def ResidentReviewAnchor.day : ResidentReviewAnchor → Option PlainDate
  | .firstStatementRecorded day | .noApproachAgreed day => some day
  | .unverified => none

/-- The periodic deadline under regulation 9(3) or 13(3), with the
    verified initial or replacement anchor. Extra review requests are
    duties in their own right. -/
def annualReviewDeadline (anchor : PlainDate) (periodIndex : Nat) : Option PlainDate :=
  let anniversary := anchor.addYearsClip (Year.Offset.ofNat (periodIndex + 1))
  if anniversary.day == anchor.day then some anniversary else none

def additionalResidentReview (assessmentOrStatementMayNeedChange reasonableRequest : Finding) : Finding :=
  assessmentOrStatementMayNeedChange.or reasonableRequest

/-- Regulation 9(5) and 13(5) use the date of the completed extra review
    when it takes place before the ordinary review is due. Evidence of
    the timing condition is required for a same-day boundary. -/
def reviewAnchorAfterExtraReview (prior reviewedOn : PlainDate) (completedBeforeDue : Finding) : Option PlainDate :=
  match completedBeforeDue with
  | .established => some reviewedOn
  | .ruledOut => some prior
  | .unverified => none

inductive SupplyRoute where
  | electronic
  | hardCopyInSecureInformationBox
deriving DecidableEq, Repr

inductive ResidentInformationDuty where
  | outsideDuty
  | withholdingRequired
  | evidenceNeeded
  | provideBy (route : SupplyRoute)
deriving DecidableEq, Repr

/-- Regulation 10(1) allows the four specified items about location,
    assistance and whether a statement exists. Regulations 10(2) and
    12 separately require explicit consent and lawful processing. -/
def residentInformation (applies resident consent lawfulProcessing : Finding) (route : Option SupplyRoute) :
    ResidentInformationDuty :=
  match applies.and resident with
  | .ruledOut => .outsideDuty
  | .unverified => .evidenceNeeded
  | .established =>
    match consent.and lawfulProcessing, route with
    | .ruledOut, _ => .withholdingRequired
    | .established, some method => .provideBy method
    | _, _ => .evidenceNeeded

def mustInstallBoxForChosenRoute (applies existingBox : Finding) (route : Option SupplyRoute) : Finding :=
  let paper := match route with
    | some .hardCopyInSecureInformationBox => Finding.established
    | some .electronic => .ruledOut
    | none => .unverified
  [applies, paper, existingBox.not].foldr Finding.and .established

structure BuildingPlanDuties where
  prepareAndSend : Finding
  placeInBox : Finding
  sendAmendedPlanAfterReview : Finding
  putAmendedPlanInBoxAfterReview : Finding
deriving DecidableEq, Repr

/-- Regulation 13 requires the plan for the building independently of
    the presence of a resident who qualifies for an individual plan. -/
def buildingPlanDuties (applies existingBox amendedAfterStatutoryReview : Finding) : BuildingPlanDuties :=
  let withBox := applies.and existingBox
  ⟨applies, withBox, applies.and amendedAfterStatutoryReview, withBox.and amendedAfterStatutoryReview⟩

end UKLaw.ResidentialFireSafety
