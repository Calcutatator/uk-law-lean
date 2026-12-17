import UKLaw.Legislation.NorthernIrelandFireServices
import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.NorthernIrelandHMOs

open Std.Time
open UKLaw.Interpretation.AppointedCommencement (Territory)
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def commencement : PlainDate := ⟨2019, 4, 1, by decide +kernel⟩

/-- Section 2. Single ownership and amenity sharing are assessed for
    the building or group concerned, including the statutory ownership attribution. -/
def livingAccommodation (separateDwellingOrCapable singleOwnership sharesBasicAmenity : Finding) : Finding :=
  separateDwellingOrCapable.or (singleOwnership.and sharesBasicAmenity)

structure ResidenceFacts where
  occupiesAccommodation : Finding
  actuallyOnlyOrMainResidence : Finding
  termTimeForFullTimeFurtherOrHigherEducation : Finding
  forSeasonalWork : Finding
  voluntaryOrganisationManages : Finding
  premisesMainlyUsedForRefugeFromAbuseOrThreats : Finding
deriving DecidableEq, Repr

inductive ResidenceRegulation where
  | statutoryDefault | counts | excluded | unverified
deriving DecidableEq, Repr

/-- Section 3, including regulations made under subsection (5).
    The refuge tests concern the management and use of the accommodation. -/
def mainResident (facts : ResidenceFacts) (rule : ResidenceRegulation) : Finding :=
  let treatment := match rule with
    | .counts => Finding.established
    | .excluded => .ruledOut
    | .unverified => .unverified
    | .statutoryDefault =>
      let refuge := facts.voluntaryOrganisationManages.and facts.premisesMainlyUsedForRefugeFromAbuseOrThreats
      facts.actuallyOnlyOrMainResidence.or
        (facts.termTimeForFullTimeFurtherOrHigherEducation.or (facts.forSeasonalWork.or refuge))
  facts.occupiesAccommodation.and treatment

/-- Section 4(2) and (3), for the worker and the person receiving help or
    care, or a member of that person's family who occupies the accommodation. -/
def carerInHousehold (engagedForDomesticHelpOrPersonalCare requiredToShareAccommodation
    isRecipientOrResidentFamilyMember : Finding) : Finding :=
  engagedForDomesticHelpOrPersonalCare.and (requiredToShareAccommodation.and isRecipientOrResidentFamilyMember)

structure ScheduleOneFacts where
  managedOrControlledBySpecifiedPublicBody : Finding
  managedByHousingExecutiveOrRegisteredAssociation : Finding
  registeredCareEstablishmentSubjectToRequirements : Finding
  otherRegulatedOccupationOfSpecifiedDescription : Finding
  mainlyFullTimeStudentsAtSpecifiedEstablishment : Finding
  managedOrControlledByEstablishmentOrSpecifiedPerson : Finding
  qualifyingReligiousCommunity : Finding
  crownOwnedAndOnlyArmedForcesHouseholds : Finding
  prisonOrOtherSpecifiedCustodyCentre : Finding
  freeholderOrLongLeaseHouseholdsWithPermittedOthers : Finding
deriving DecidableEq, Repr

def scheduleOneExclusion (facts : ScheduleOneFacts) : Finding :=
  let education := facts.mainlyFullTimeStudentsAtSpecifiedEstablishment.and
    facts.managedOrControlledByEstablishmentOrSpecifiedPerson
  [facts.managedOrControlledBySpecifiedPublicBody, facts.managedByHousingExecutiveOrRegisteredAssociation,
   facts.registeredCareEstablishmentSubjectToRequirements, facts.otherRegulatedOccupationOfSpecifiedDescription,
   education, facts.qualifyingReligiousCommunity, facts.crownOwnedAndOnlyArmedForcesHouseholds,
   facts.prisonOrOtherSpecifiedCustodyCentre, facts.freeholderOrLongLeaseHouseholdsWithPermittedOthers]
    |>.foldr Finding.or .ruledOut

structure ClassificationFacts where
  livingAccommodation : Finding
  mainResidents : Option Nat
  householdsAmongMainResidents : Option Nat
  considerationForOccupationByAtLeastOneSuchResident : Finding
  excludedByScheduleOne : Finding
deriving DecidableEq, Repr

inductive ClassificationRegulation where
  | statutoryDefault | includedForThisPurpose | excludedForThisPurpose | unverified
deriving DecidableEq, Repr

private def atLeast (threshold : Nat) (count : Option Nat) : Finding :=
  match count with
  | some count => if count ≥ threshold then .established else .ruledOut
  | none => .unverified

/-- The classification under section 1 for the purpose in the question.
    A regulation changing the classification needs an identified scope. -/
def sectionOneClassification (facts : ClassificationFacts) (rule : ClassificationRegulation) : Finding :=
  match rule with
  | .includedForThisPurpose => .established
  | .excludedForThisPurpose => .ruledOut
  | .unverified => .unverified
  | .statutoryDefault =>
    [facts.livingAccommodation, atLeast 3 facts.mainResidents,
     atLeast 3 facts.householdsAmongMainResidents, facts.considerationForOccupationByAtLeastOneSuchResident,
     facts.excludedByScheduleOne.not].foldr Finding.and .established

/-- Sections 5(2)(c) and 6(6) include the day of service in the 28 days. -/
def lastDayToSupplyEvidence (served : PlainDate) : PlainDate := served.addDays 27

/-- Section 5(5)–(7), for a lawfully served household notice. The special
    treatment ends if the council ceases to hold the specified belief. -/
def householdNoticeTreatment (day served : PlainDate) (properlyServed councilStillHoldsBelief : Finding) : Finding :=
  if compare day served == .lt then .ruledOut else properlyServed.and councilStillHoldsBelief

private def excludedContinuationSection (sectionNumber : Nat) : Bool :=
  sectionNumber == 5 || (15 ≤ sectionNumber && sectionNumber ≤ 17) ||
    (44 ≤ sectionNumber && sectionNumber ≤ 48) || (50 ≤ sectionNumber && sectionNumber ≤ 53)

/-- Section 6(4), (5) and (10), for purposes of the 2016 Act. Cancellation
    and the council's continuing belief are checked separately from service. -/
def continuationNoticeTreatment (sectionNumber : Nat) (day served : PlainDate)
    (properlyServed noticeStillInEffect councilStillHoldsBelief : Finding) : Finding :=
  if excludedContinuationSection sectionNumber || compare day served == .lt ||
      compare day (lastDayBeginningWith served 4) == .gt then .ruledOut
  else properlyServed.and (noticeStillInEffect.and councilStillHoldsBelief)

structure PriorRegistration where
  expiry : PlainDate
  conditions : List String
deriving DecidableEq, Repr

structure DeemedLicence where
  startDay : PlainDate
  expiry : PlainDate
  conditions : List String
deriving DecidableEq, Repr

/-- S.R. 2019 No. 39 article 3(1) and (2). The evidence identifies a
    registration in effect immediately before the appointed day. -/
def licenceFromRegistration (registeredImmediatelyBefore : PriorRegistration) : DeemedLicence :=
  ⟨commencement, registeredImmediatelyBefore.expiry, registeredImmediatelyBefore.conditions⟩

def licenceDuty (isHMOForSectionSeven temporaryExemptionInForce : Finding) : Finding :=
  isHMOForSectionSeven.and temporaryExemptionInForce.not

/-- The current Fire and Rescue Services Order cross-refers to section 1.
    The separate continuation treatment in section 6 is confined to the
    purposes of the 2016 Act. The earlier definition requires earlier-law evidence. -/
def fireSafetyPremises (day : PlainDate) (territory : Territory)
    (premises : NorthernIrelandFireServices.PremisesFacts) (facts : ClassificationFacts)
    (rule : ClassificationRegulation) : Finding :=
  let hmo := if compare day commencement == .lt then Finding.unverified else sectionOneClassification facts rule
  (NorthernIrelandFireServices.fireSafetyRegimeOn day territory).and
    (NorthernIrelandFireServices.relevantPremises { premises with houseInMultipleOccupation := hmo })

end UKLaw.Legislation.NorthernIrelandHMOs
