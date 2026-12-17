import UKLaw.Core

namespace UKLaw.NationalityPastPractice

open Std.Time

def nationalityActStart : PlainDate := ⟨1983, 1, 1, by decide +kernel⟩
def regularisationAssent : PlainDate := ⟨2023, 6, 29, by decide +kernel⟩

inductive ResidencePlace where
  | greatBritainOrNorthernIreland
  | guernsey
  | jersey
  | isleOfMan
deriving DecidableEq, Repr

def remedialPeriod : ResidencePlace → PlainDate × PlainDate
  | .greatBritainOrNorthernIreland => (nationalityActStart, ⟨2000, 10, 1, by decide +kernel⟩)
  | .guernsey => (⟨1993, 8, 1, by decide +kernel⟩, ⟨2004, 9, 30, by decide +kernel⟩)
  | .jersey => (nationalityActStart, ⟨2004, 2, 8, by decide +kernel⟩)
  | .isleOfMan => (⟨1994, 10, 1, by decide +kernel⟩, ⟨2000, 10, 1, by decide +kernel⟩)

inductive ResidenceRightSource where
  | europeanCommunitiesActSectionTwo
  | enactmentOperatingForEuropeanCommunitiesActPurpose
  | correspondingIslandRight
  | other
  | unknown
deriving DecidableEq, Repr

structure ResidenceRight where
  place : ResidencePlace
  source : ResidenceRightSource
  exercisedAtRelevantTime : Finding
deriving DecidableEq, Repr

/-- This describes the source of the right in section 50B(2). The evidence
    of exercise concerns the person and the particular historical day. -/
def qualifyingRightSource (place : ResidencePlace) (source : ResidenceRightSource) : Finding :=
  match place, source with
  | .greatBritainOrNorthernIreland, .europeanCommunitiesActSectionTwo
  | .greatBritainOrNorthernIreland, .enactmentOperatingForEuropeanCommunitiesActPurpose => .established
  | .greatBritainOrNorthernIreland, .correspondingIslandRight => .ruledOut
  | _, .correspondingIslandRight => .established
  | _, .unknown => .unverified
  | _, _ => .ruledOut

/-- Section 50B applies to both endpoints of the relevant period.
    Section 1(2) of the 2023 Act gives the insertion retrospective effect. -/
def disregardsRestriction (reviewDate relevantDate : PlainDate) (right : ResidenceRight) : Finding :=
  let (first, last) := remedialPeriod right.place
  if compare reviewDate regularisationAssent == .lt ||
      compare relevantDate first == .lt || compare relevantDate last == .gt then .ruledOut
  else (qualifyingRightSource right.place right.source).and right.exercisedAtRelevantTime

private def opposite : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

structure ParentAtBirth where
  britishCitizen : Finding
  ordinarilyResidentInUK : Finding
  right : ResidenceRight
  noTimeRestrictionUnderOtherLaw : Finding
  excludedBySection50_3 : Finding
  deemedSettledBySection50_4 : Finding
deriving DecidableEq, Repr

/-- This is settlement for section 1(1) of the 1981 Act. The evidence about
    section 50(4) includes the condition about diplomatic immunity. -/
def parentSettledAtBirth (reviewDate birthDate : PlainDate) (parent : ParentAtBirth) : Finding :=
  let unrestricted := parent.noTimeRestrictionUnderOtherLaw.or (disregardsRestriction reviewDate birthDate parent.right)
  let ordinarySettlement := (parent.ordinarilyResidentInUK.and unrestricted).and (opposite parent.excludedBySection50_3)
  parent.deemedSettledBySection50_4.or ordinarySettlement

def section1_1UKBirthRoute (reviewDate birthDate : PlainDate) (bornInUnitedKingdom : Finding)
    (firstParent secondParent : ParentAtBirth) : Finding :=
  if compare birthDate nationalityActStart == .lt then .ruledOut
  else
    let firstQualifies := firstParent.britishCitizen.or (parentSettledAtBirth reviewDate birthDate firstParent)
    let secondQualifies := secondParent.britishCitizen.or (parentSettledAtBirth reviewDate birthDate secondParent)
    bornInUnitedKingdom.and (firstQualifies.or secondQualifies)

theorem ordinaryResidenceRemainsRequiredForOrdinarySettlement
    (reviewDate birthDate : PlainDate) (parent : ParentAtBirth)
    (nonresident : parent.ordinarilyResidentInUK = .ruledOut) (deeming : parent.deemedSettledBySection50_4 = .ruledOut) :
    parentSettledAtBirth reviewDate birthDate parent = .ruledOut := by
  simp [parentSettledAtBirth, nonresident, deeming, Finding.and, Finding.or]

private def ukRight : ResidenceRight :=
  ⟨.greatBritainOrNorthernIreland, .europeanCommunitiesActSectionTwo, .established⟩

theorem lastUKDayAndFollowingDayHaveDifferentResults :
    disregardsRestriction regularisationAssent ⟨2000, 10, 1, by decide +kernel⟩ ukRight = .established ∧
    disregardsRestriction regularisationAssent ⟨2000, 10, 2, by decide +kernel⟩ ukRight = .ruledOut ∧
    disregardsRestriction (regularisationAssent.addDays (-1)) nationalityActStart ukRight = .ruledOut ∧
    disregardsRestriction regularisationAssent nationalityActStart ukRight = .established := by decide +kernel

theorem islandRemedialPeriodsDependOnThePlaceAndSource :
    disregardsRestriction regularisationAssent ⟨1993, 7, 31, by decide +kernel⟩
      ⟨.guernsey, .correspondingIslandRight, .established⟩ = .ruledOut ∧
    disregardsRestriction regularisationAssent ⟨2004, 9, 30, by decide +kernel⟩
      ⟨.guernsey, .correspondingIslandRight, .established⟩ = .established ∧
    disregardsRestriction regularisationAssent ⟨2004, 2, 8, by decide +kernel⟩
      ⟨.jersey, .correspondingIslandRight, .established⟩ = .established ∧
    disregardsRestriction regularisationAssent ⟨2004, 2, 9, by decide +kernel⟩
      ⟨.jersey, .correspondingIslandRight, .established⟩ = .ruledOut ∧
    disregardsRestriction regularisationAssent ⟨1994, 10, 1, by decide +kernel⟩
      ⟨.isleOfMan, .correspondingIslandRight, .established⟩ = .established ∧
    disregardsRestriction regularisationAssent ⟨2000, 10, 2, by decide +kernel⟩
      ⟨.isleOfMan, .correspondingIslandRight, .established⟩ = .ruledOut ∧
    disregardsRestriction regularisationAssent ⟨1999, 1, 1, by decide +kernel⟩
      ⟨.isleOfMan, .europeanCommunitiesActSectionTwo, .established⟩ = .ruledOut := by decide +kernel

end UKLaw.NationalityPastPractice
