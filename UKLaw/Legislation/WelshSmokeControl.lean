import UKLaw.Evidence
import UKLaw.Legislation.EnvironmentActCommencement

namespace UKLaw.WelshSmokeControl

open Std.Time UKLaw.EnvironmentActCommencement
open UKLaw.Interpretation.AppointedCommencement (Territory)

inductive WelshRegime where
  | earlierCleanAirRules
  | environmentActFireplaceAndFuelAmendments
  | civilPenaltyAndWelshFuelOffences
deriving DecidableEq, Repr

/-- The two statutory changes are assessed on the day of the conduct.
    The operation of a pre-change liability is a separate savings question. -/
def regime (day : PlainDate) : WelshRegime :=
  if (compare day welshSmokeReplacementStart).isGE then .civilPenaltyAndWelshFuelOffences
  else if (compare day welshSmokeProvisionsStart).isGE then .environmentActFireplaceAndFuelAmendments
  else .earlierCleanAirRules

inductive Chimney where
  | building
  | fixedBoilerOrIndustrialPlant
  | mooredVessel
deriving DecidableEq, Repr

inductive LiablePerson where
  | buildingOccupier
  | boilerOrPlantPossessor
  | other
deriving DecidableEq, Repr

structure Emission where
  occurred : PlainDate
  chimney : Chimney
  candidate : LiablePerson
  orderAppliesToBuildingOrPlant : Finding
  smokeFoundOnBalanceOfProbabilities : Finding
  areaDeclaredByAuthority : Finding
  exemptionDisappliesPenalty : Finding
deriving DecidableEq, Repr

/-- Clean Air Act 1993 s. 19E and Sch. 1A paras 1–2. Current Welsh
    cases use the building or plant test. The vessel rule is for England. -/
def noticeOfIntentMayBeGiven (facts : Emission) : Finding :=
  if regime facts.occurred != .civilPenaltyAndWelshFuelOffences then .ruledOut else
  let properRecipient := match facts.chimney, facts.candidate with
    | .building, .buildingOccupier | .fixedBoilerOrIndustrialPlant, .boilerOrPlantPossessor => Finding.established
    | _, _ => .ruledOut
  properRecipient.and (facts.orderAppliesToBuildingOrPlant.and
    (facts.smokeFoundOnBalanceOfProbabilities.and
      (facts.areaDeclaredByAuthority.and facts.exemptionDisappliesPenalty.not)))

def minimumPenaltyPounds : Nat := 175
def maximumPenaltyPounds : Nat := 300

def penaltyWithinStatutoryRange (pounds : Nat) : Bool :=
  minimumPenaltyPounds ≤ pounds && pounds ≤ maximumPenaltyPounds

/-- Sch. 1A paras 4(1), 6(4) and 8(1) include the 28 days after giving
    the relevant notice. -/
def lastDayOfNoticePeriod (noticeGiven : PlainDate) : PlainDate := noticeGiven.addDays 28

def withinNoticePeriod (noticeGiven day : PlainDate) : Bool :=
  (compare day noticeGiven).isGT && (compare day (lastDayOfNoticePeriod noticeGiven)).isLE

inductive ObjectionGround where
  | noSmokeEmission
  | orderDidNotApplyToChimney
  | wrongLiablePerson
  | otherCompellingReason
deriving DecidableEq, Repr

structure Objection where
  made : PlainDate
  ground : ObjectionGround
  madeInWritingOnStatedGround : Finding
  liablePersonsIdentityAndAddressKnown : Finding
  knownNameAndAddressSupplied : Finding
deriving DecidableEq, Repr

/-- Sch. 1A para. 4(1)–(3). A person objecting on the wrong-person ground
    provides the actual liable person's name and address where known. -/
def objectionMeetsRequirements (noticeGiven : PlainDate) (objection : Objection) : Finding :=
  if !withinNoticePeriod noticeGiven objection.made then .ruledOut
  else
    let details := if objection.ground == .wrongLiablePerson then
        objection.liablePersonsIdentityAndAddressKnown.not.or objection.knownNameAndAddressSupplied
      else .established
    objection.madeInWritingOnStatedGround.and details

/-- Sch. 1A para. 5. The 56-day decision period includes the day of a
    qualifying objection, or starts after the objection period ends. -/
def decisionPeriodStart (noticeGiven : PlainDate) (qualifyingObjection : Option PlainDate) : PlainDate :=
  qualifyingObjection.getD ((lastDayOfNoticePeriod noticeGiven).addDays 1)

def lastDecisionDay (noticeGiven : PlainDate) (qualifyingObjection : Option PlainDate) : PlainDate :=
  (decisionPeriodStart noticeGiven qualifyingObjection).addDays 55

structure PenaltyDecision where
  noticeGiven : PlainDate
  qualifyingObjection : Option PlainDate
  decided : PlainDate
  pounds : Nat
  liabilityOnSpecifiedOccasionEstablished : Finding
  noticeOfIntentStillOperative : Finding
deriving DecidableEq, Repr

/-- Sch. 1A paras 2–7. The caller supplies the proper notice of intent,
    the verified objection date when one exists and the authority's decision. -/
def finalNoticeMayBeGiven (facts : PenaltyDecision) : Finding :=
  if facts.qualifyingObjection.any (fun day => !withinNoticePeriod facts.noticeGiven day) then .unverified
  else if !(penaltyWithinStatutoryRange facts.pounds) ||
      (compare facts.decided (decisionPeriodStart facts.noticeGiven facts.qualifyingObjection)).isLT ||
      (compare facts.decided (lastDecisionDay facts.noticeGiven facts.qualifyingObjection)).isGT then .ruledOut
  else facts.noticeOfIntentStillOperative.and facts.liabilityOnSpecifiedOccasionEstablished

inductive NoticeDelivery where
  | handedToPerson
  | leftAtAddress
  | postedToAddress
  | sentElectronically (consent : Finding)
  | other
deriving DecidableEq, Repr

/-- Sch. 1A para. 11 makes writing and a specified method distinct. -/
def permittedNoticeDelivery (inWriting : Finding) (delivery : NoticeDelivery) : Finding :=
  inWriting.and (match delivery with
    | .handedToPerson | .leftAtAddress | .postedToAddress => .established
    | .sentElectronically consent => consent
    | .other => .ruledOut)

inductive AppealStatus where
  | noAppeal
  | pending
  | withdrawn
  | finallyDetermined
  | unresolved
deriving DecidableEq, Repr

/-- Sch. 1A para. 8(3) suspends the final notice while a qualifying appeal
    remains pending. The tribunal's disposition has its own effect. -/
def finalNoticeSuspended : AppealStatus → Finding
  | .pending => .established
  | .noAppeal | .withdrawn | .finallyDetermined => .ruledOut
  | .unresolved => .unverified

inductive FuelConduct where
  | acquireForBuildingOrPlant (orderApplies : Finding)
  | acquireForFireplace (orderApplies exemptAtAcquisition : Finding)
  | sellByRetailInWales (deliveryByOrForSeller coveredDestination reasonableBeliefDefence : Finding)
  | other
deriving DecidableEq, Repr

/-- Sections 19F–19H. The acquisition exemption is measured at acquisition.
    For a retail sale the defence finding concerns the reasonable belief
    required by section 19F(5), including fireplace status at delivery. -/
def unauthorisedFuelOffence (day : PlainDate) (conduct : FuelConduct)
    (solidFuelAbsentFromAuthorisedList exemptionDisappliesOffence : Finding) : Finding :=
  if regime day != .civilPenaltyAndWelshFuelOffences then .ruledOut else
  let prohibited := match conduct with
    | .acquireForBuildingOrPlant orderApplies => orderApplies
    | .acquireForFireplace orderApplies exemptAtAcquisition => orderApplies.and exemptAtAcquisition.not
    | .sellByRetailInWales delivery destination defence => delivery.and (destination.and defence.not)
    | .other => .ruledOut
  prohibited.and (solidFuelAbsentFromAuthorisedList.and exemptionDisappliesOffence.not)

/-- Section 19H(1)–(2) permits relaxation or suspension for the whole or a
    part of a Welsh smoke control area when necessary or expedient. -/
def exemptionRegulationsPermitted (necessaryOrExpedient localAuthorityConsulted
    urgencyMakesConsultationImpracticable : Finding) : Finding :=
  necessaryOrExpedient.and (localAuthorityConsulted.or urgencyMakesConsultationImpracticable)

inductive NationalAuthority where
  | secretaryOfState
  | welshMinisters
deriving DecidableEq, Repr

def relevantNationalAuthority : Territory → Option NationalAuthority
  | .england => some .secretaryOfState
  | .wales => some .welshMinisters
  | _ => none

/-- Sch. 1A para. 4(4)–(7) requires consultation and approval of the draft
    by the legislature for the relevant national authority. -/
def amendmentToObjectionGroundsPermitted (territory : Territory) (maker : NationalAuthority)
    (interestedPeopleConsulted commonsApproved lordsApproved seneddApproved : Finding) : Finding :=
  if relevantNationalAuthority territory != some maker then .ruledOut else
  interestedPeopleConsulted.and (match maker with
    | .secretaryOfState => commonsApproved.and lordsApproved
    | .welshMinisters => seneddApproved)

end UKLaw.WelshSmokeControl
