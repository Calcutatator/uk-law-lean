import UKLaw.Evidence

namespace UKLaw.ScottishDomesticAbuseHousing

open Std.Time

def royalAssent : PlainDate := ⟨2021, 5, 5, by decide +kernel⟩
def housingStart : PlainDate := ⟨2026, 8, 1, by decide +kernel⟩
def newFormsStart : PlainDate := ⟨2026, 10, 5, by decide +kernel⟩

inductive Purpose where
  | partTwoHousing
  | other
deriving DecidableEq, Repr

/-- Sections 21 and 23–25 use section 24(1). S.S.I. 2025/400 reg. 2 starts
    section 22 generally, and sections 2–3 for Part 2 alone. -/
def commencementThroughSnapshot (sectionNumber : Nat) (purpose : Purpose) : Option PlainDate :=
  if [21, 23, 24, 25].contains sectionNumber then some (royalAssent.addDays 1)
  else if sectionNumber == 22 || ([2, 3].contains sectionNumber && purpose == .partTwoHousing) then
    some housingStart
  else none

def housingInForce (day : PlainDate) : Bool := (compare day housingStart).isGE

structure Behaviour where
  reasonablePersonLikelyToFindPhysicalOrPsychologicalHarm : Finding
  violenceThreatOrIntimidationDirectedAtProtectedPerson : Finding
  relevantBehaviourDirectedAtProtectedPersonChildOrAnother : Finding
  purposeOfRelevantEffect : Finding
  reasonablePersonLikelyToFindRelevantEffect : Finding
deriving DecidableEq, Repr

/-- Sections 2–3 of the 2021 Act as read for paragraph 15A(3)(b). A single
    incident can qualify. The findings cover the section 3(3) effects and the
    section 2 rules on indirect conduct, intentional omissions and distress. -/
def abusiveBehaviour (facts : Behaviour) : Finding :=
  facts.reasonablePersonLikelyToFindPhysicalOrPsychologicalHarm.or
    (facts.violenceThreatOrIntimidationDirectedAtProtectedPerson.or
      (facts.relevantBehaviourDirectedAtProtectedPersonChildOrAnother.and
        (facts.purposeOfRelevantEffect.or facts.reasonablePersonLikelyToFindRelevantEffect)))

inductive Tenancy where
  | soleTenant
  | jointTenantsIncludingProtectedPerson
  | differentArrangement
deriving DecidableEq, Repr

inductive Relationship where
  | spouseOrCivilPartner
  | formerSpouseOrCivilPartner
  | cohabitationAsSpouses (atLeastSixMonthsInTheHouseDuringLastTwelve : Finding)
  | other
deriving DecidableEq, Repr

def partnerOrFormerPartner : Relationship → Finding
  | .spouseOrCivilPartner | .formerSpouseOrCivilPartner => .established
  | .cohabitationAsSpouses qualifies => qualifies
  | .other => .ruledOut

inductive Proceeding where
  | recoverPossession
  | terminateJointTenantsInterest
deriving DecidableEq, Repr

structure Ground where
  scottishSecureTenancy : Finding
  tenancy : Tenancy
  relationship : Relationship
  abuse : Finding
  protectedPersonsOnlyOrPrincipalHome : Finding
  protectedPersonWishesToRemain : Finding
  landlordSeeksPossessionToGrantTenancyToProtectedPerson : Finding
  landlordSeeksEndOfAbusiveJointTenantsInterest : Finding
deriving DecidableEq, Repr

/-- Housing (Scotland) Act 2001 s. 14(1)–(1B) and Sch. 2 para. 15A.
    The operative test uses the housing definition of a partner. -/
def groundAvailable (onDay : PlainDate) (proceeding : Proceeding) (facts : Ground) : Finding :=
  if !housingInForce onDay then .ruledOut else
  let tenancy := match facts.tenancy, proceeding with
    | .soleTenant, .recoverPossession => facts.landlordSeeksPossessionToGrantTenancyToProtectedPerson
    | .jointTenantsIncludingProtectedPerson, .terminateJointTenantsInterest =>
      facts.landlordSeeksEndOfAbusiveJointTenantsInterest
    | _, _ => .ruledOut
  [tenancy, facts.scottishSecureTenancy, partnerOrFormerPartner facts.relationship,
    facts.abuse, facts.protectedPersonsOnlyOrPrincipalHome,
    facts.protectedPersonWishesToRemain].foldr Finding.and .established

structure Occupier where
  onlyOrPrincipalHome : Finding
  personPInParagraph15AProceedings : Finding
  memberOfTenantsFamilyAgedAtLeast16 : Finding
  qualifyingAssignmentSubtenancyOrPossessionWithConsent : Finding
  lodgerWithConsent : Finding
deriving DecidableEq, Repr

/-- Section 14(6), including the addition made by S.S.I. 2026/133 reg. 5. -/
def qualifyingOccupier (onDay : PlainDate) (facts : Occupier) : Finding :=
  let protectedPerson := if housingInForce onDay then facts.personPInParagraph15AProceedings else .ruledOut
  let occupier := [protectedPerson, facts.memberOfTenantsFamilyAgedAtLeast16,
    facts.qualifyingAssignmentSubtenancyOrPossessionWithConsent, facts.lodgerWithConsent].foldr Finding.or .ruledOut
  facts.onlyOrPrincipalHome.and occupier

structure LandlordNotice where
  served : PlainDate
  firstDaySpecified : PlainDate
  dateTenancyCouldOtherwiseEndByNoticeToQuit : PlainDate
  prescribedFormAndGround : Finding
  servedOnTenantAndAllQualifyingOccupiers : Finding
  stillInForceAtRaising : Finding
deriving DecidableEq, Repr

/-- Section 14(2), (4) and (5). The in-force finding includes the six-month
    limit and earlier withdrawal. The notice cannot specify an earlier date
    than either statutory minimum, even if proceedings are raised much later. -/
def noticeSupportsRaising (raised : PlainDate) (notice : LandlordNotice) : Finding :=
  if (compare notice.firstDaySpecified (notice.served.addDays 28)).isLT ||
      (compare notice.firstDaySpecified notice.dateTenancyCouldOtherwiseEndByNoticeToQuit).isLT ||
      (compare raised notice.firstDaySpecified).isLT then .ruledOut
  else notice.prescribedFormAndGround.and
    (notice.servedOnTenantAndAllQualifyingOccupiers.and notice.stillInForceAtRaising)

inductive AppealStatus where
  | noAppeal (convicted : PlainDate)
  | dismissedOrAbandoned (lastDay : PlainDate)
  | pendingOrUnresolved
  | convictionSetAside
deriving DecidableEq, Repr

/-- In both conviction limbs of section 16, service must be strictly before
    the day twelve months after the applicable conviction or appeal date. -/
def servedInConvictionWindow (served : PlainDate) (appeal : AppealStatus) : Finding :=
  match appeal with
  | .pendingOrUnresolved => .unverified
  | .convictionSetAside => .ruledOut
  | .noAppeal day | .dismissedOrAbandoned day =>
    if (compare served (day.addMonthsClip 12)).isLT then .established else .ruledOut

structure OrderConditions where
  groundSpecifiedInRequiredNoticeAndProved : Finding
  caseCanProceedAfterAdjournmentAndOtherApplicableRights : Finding
  reasonableInLightOfRiskOfFurtherAbuse : Finding
  imprisonableConvictionForTheAbusiveBehaviour : Finding
  appeal : AppealStatus
deriving DecidableEq, Repr

/-- Section 16(2)(d)–(e) and (3ZA)–(3ZB). The conviction limb is an
    alternative to reasonableness. Both limbs are subject to section 16(1)
    and the preservation of other rights in section 16(3A). -/
def orderRequired (proceedingGround : Finding) (served : PlainDate) (facts : OrderConditions) : Finding :=
  let conviction := facts.imprisonableConvictionForTheAbusiveBehaviour.and
    (servedInConvictionWindow served facts.appeal)
  proceedingGround.and (facts.groundSpecifiedInRequiredNoticeAndProved.and
    (facts.caseCanProceedAfterAdjournmentAndOtherApplicableRights.and
      (facts.reasonableInLightOfRiskOfFurtherAbuse.or conviction)))

/-- Section 16(7)–(10) applies to termination of the tenancy on the ground.
    An order ending one tenant's interest under section 16(5C) is a different
    event. Where the duty applies, the offered tenancy must begin as soon as
    reasonably practicable. -/
def tenancyOfferRequired (wholeTenancyEndedOnGround impossibleOrInappropriateBecauseOfPersonP : Finding) : Finding :=
  wholeTenancyEndedOnGround.and impossibleOrInappropriateBecauseOfPersonP.not

def lastDayToOfferTenancy (ended : PlainDate) : PlainDate := ended.addDays 28

def summaryCauseMaximumPence : Nat := 500000

/-- S.S.I. 2026/133 reg. 2 and the inserted Sheriff Courts (Scotland) Act
    1971 s. 35(1)(e). The amount excludes interest and expenses. Zero may
    represent a claim without an additional or alternative money decree. -/
def includedByAddedSummaryCauseRule (onDay : PlainDate) (proceeding : Proceeding)
    (moneyClaimExcludingInterestAndExpensesPence : Nat) : Bool :=
  housingInForce onDay && proceeding == .terminateJointTenantsInterest &&
    moneyClaimExcludingInterestAndExpensesPence ≤ summaryCauseMaximumPence

inductive ClaimForm where
  | possession3za
  | termination3zb
deriving DecidableEq, Repr

/-- S.S.I. 2026/253 rules 1–2 and schedules 1–2. The new forms and extract
    decree 28l belong to the separate October procedural commencement. -/
def newClaimForm (onDay : PlainDate) (proceeding : Proceeding) : Option ClaimForm :=
  if (compare onDay newFormsStart).isLT then none else
  some (match proceeding with
    | .recoverPossession => .possession3za
    | .terminateJointTenantsInterest => .termination3zb)

structure Removal where
  relevantPossessionOrderOrEjectionWarrant : Finding
  isPersonP : Finding
  isMemberOfPersonPsFamily : Finding
  familyMemberIdentifiedInOrderOrWarrant : Finding
  orderOrWarrantAuthorisesRemovingFamilyMember : Finding
deriving DecidableEq, Repr

/-- S.S.I. 2026/133 reg. 4, inserting section 216(2C)–(2D) into the
    Bankruptcy and Diligence etc. (Scotland) Act 2007. This disapplication
    covers the protected occupant and the occupant's effects. -/
def removalPowerDisapplied (onDay : PlainDate) (facts : Removal) : Finding :=
  if !housingInForce onDay then .ruledOut else
  let targetedFamilyMember := facts.familyMemberIdentifiedInOrderOrWarrant.and
    facts.orderOrWarrantAuthorisesRemovingFamilyMember
  let protectedOccupant := facts.isPersonP.or (facts.isMemberOfPersonPsFamily.and targetedFamilyMember.not)
  facts.relevantPossessionOrderOrEjectionWarrant.and protectedOccupant

end UKLaw.ScottishDomesticAbuseHousing
