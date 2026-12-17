import UKLaw.Interpretation.Commencement
import UKLaw.Interpretation.CouncilSuccession

namespace UKLaw.Legislation.FilmingOnHighways2014

open Std.Time Interpretation Interpretation.CouncilSuccession

inductive LocalAct where
  | hertfordshire
  | buckinghamshire
deriving DecidableEq, Repr

def LocalAct.assent : LocalAct → PlainDate
  | .hertfordshire => ⟨2014, 1, 30, by decide +kernel⟩
  | .buckinghamshire => ⟨2014, 12, 17, by decide +kernel⟩

def LocalAct.startInstant (act : LocalAct) : Assessment CivilInstant :=
  commencement1978 .parliamentAct (some act.assent) .noProvision

def buckinghamshireChange : StructuralChange :=
  ⟨⟨2020, 4, 1, by decide +kernel⟩,
    ⟨"Buckinghamshire County Council", "county of Buckinghamshire"⟩,
    [⟨"Buckinghamshire Council", "non-metropolitan district of Buckinghamshire"⟩]⟩

/-- The council named by each 2014 Act, together with the verified
    Buckinghamshire structural change. The road-specific traffic or
    highway authority question remains a separate condition. -/
def namedCouncil (act : LocalAct) (day : PlainDate) : Assessment (List NamedReference) :=
  if compare day act.assent == .lt then .outsideRule else
  match act with
  | .hertfordshire => .established [.council "Hertfordshire County Council"]
  | .buckinghamshire => substituteName buckinghamshireChange day .established
      (.council "Buckinghamshire County Council")

/-- The evidence of geographic coverage is relative to the pre-change
    county and the particular road concerned. -/
def buckinghamshireContinuedArea (day : PlainDate) (withinPreChangeArea : Finding) : Assessment Bool :=
  continuedArea buckinghamshireChange day .established .established withinPreChangeArea

private def known (b : Bool) : Finding := if b then .established else .ruledOut

/-- Scope of the county-specific rules. The area finding concerns the
    original county. Naming a successor supplies no road-specific power. -/
def localFilmScope (act : LocalAct) (day : PlainDate) (council : String)
    (withinOriginalArea : Finding) : Finding :=
  match namedCouncil act day with
  | .established names => withinOriginalArea.and (known (names.contains (.council council)))
  | .outsideRule | .displaced => .ruledOut
  | .needsEvidence _ => .unverified

inductive RestrictionKind where
  | order
  | notice
deriving DecidableEq, Repr

inductive RoadAuthority where
  | councilRoad
  | anotherLocalAuthorityRoad (authorityForAnotherAffectedRoad otherAuthorityConsents : Finding)
  | nationalAuthorityRoad (isLocalAuthorityForRoadOrAnotherAffectedRoad nationalAuthorityConsents : Finding)
  | unverified
deriving DecidableEq, Repr

/-- The road's traffic authority is established under s. 121A. Local s. 3(4)
    extends s. 16A(7) to notices. The separate s. 16A(6) power concerns orders. -/
def councilRoadPower (kind : RestrictionKind) : RoadAuthority → Finding
  | .councilRoad => .established
  | .anotherLocalAuthorityRoad otherRoad consent => otherRoad.and consent
  | .nationalAuthorityRoad localRole consent =>
    match kind with
    | .order => localRole.and consent
    | .notice => .ruledOut
  | .unverified => .unverified

structure RoadRestrictionEvidence where
  localActScope : Finding
  roadAuthority : RoadAuthority
  makingAFilm : Finding
  satisfiedImpracticableAwayFromRoad : Finding
  consideredSafetyAndConvenienceOfAlternativeRoutes : Finding
  protectedPedestrianAccess : Finding
  compliedWithGeneralTrafficDuty : Finding
deriving DecidableEq, Repr

/-- Shared checks under the two local Acts and the relevant paragraphs
    of the 1984 Act. Facts are assessed from the authority's decision and
    the actual road, including any consent required under s. 16A. -/
def RoadRestrictionEvidence.commonConditions (f : RoadRestrictionEvidence) (kind : RestrictionKind) : Finding :=
  f.localActScope.and ((councilRoadPower kind f.roadAuthority).and
    (f.makingAFilm.and (f.satisfiedImpracticableAwayFromRoad.and
      (f.consideredSafetyAndConvenienceOfAlternativeRoutes.and
        (f.protectedPedestrianAccess.and f.compliedWithGeneralTrafficDuty)))))

structure FilmOrderPurpose where
  toFacilitateTheFilm : Finding
  toEnablePublicToWatch : Finding
  toReduceLikelyDisruptionToTraffic : Finding
deriving DecidableEq, Repr

/-- Section 16A(2), with films brought within the relevant event definition. -/
def FilmOrderPurpose.satisfied (p : FilmOrderPurpose) : Finding :=
  p.toFacilitateTheFilm.or (p.toEnablePublicToWatch.or p.toReduceLikelyDisruptionToTraffic)

structure RaceAndTrialEvidence where
  motorRaceOrTrialUnderSection12 : Finding
  hasSection12DOrder : Finding
  authorisedUnderSection12G : Finding
  motoringCompetitionOrTrialUnderSection13 : Finding
  authorisedUnderSection13 : Finding
  cycleRaceOrTrialUnderSection31 : Finding
  authorisedUnderSection31 : Finding
deriving DecidableEq, Repr

/-- Section 16A(4) restricts an order related to a qualifying race or trial. -/
def RaceAndTrialEvidence.permitsOrder (f : RaceAndTrialEvidence) : Finding :=
  let motorRace := f.motorRaceOrTrialUnderSection12.not.or (f.hasSection12DOrder.or f.authorisedUnderSection12G)
  let motoringEvent := f.motoringCompetitionOrTrialUnderSection13.not.or f.authorisedUnderSection13
  let cycleEvent := f.cycleRaceOrTrialUnderSection31.not.or f.authorisedUnderSection31
  motorRace.and (motoringEvent.and cycleEvent)

/-- The initial duration in modified s. 16B(1). A longer order needs the
    original national-authority exception, including agreement given
    before the order for the longer period in question. -/
def initialFilmOrderDuration (daysFromItsFirstDay : Nat) (nationalAuthorityException : Finding) : Finding :=
  (known (daysFromItsFirstDay ≤ 7)).or nationalAuthorityException

/-- The text of inserted s. 16B(6A) sets a limit of six film orders on
    the same length of road in the same calendar year. -/
def withinWrittenFilmOrderCap (previousFilmOrdersThisYearOnThisLength : Nat) : Bool :=
  previousFilmOrdersThisYearOnThisLength < 6

structure EarlierFilmOrder where
  madeOn : PlainDate
  restrictsOrProhibitsTrafficOnThisLength : Finding
  suspendsStatutoryProvisionForTrafficOnThisLength : Finding
deriving DecidableEq, Repr

/-- The calendar year is that of making. Section 16B(7) also counts an
    order that suspends a statutory traffic provision on the same length.
    For the making day itself, the input supplies the orders already made. -/
def checkWrittenFilmOrderCap (makingDay : PlainDate) (earlierOrders : List EarlierFilmOrder)
    (historyComplete : Finding) : Finding :=
  let thisYear := earlierOrders.filter
    (fun order => order.madeOn.year == makingDay.year && compare order.madeOn makingDay != .gt)
  let onThisLength := thisYear.map
    (fun order => order.restrictsOrProhibitsTrafficOnThisLength.or order.suspendsStatutoryProvisionForTrafficOnThisLength)
  let established := onThisLength.count .established
  let possible := established + onThisLength.count .unverified
  if !(withinWrittenFilmOrderCap established) then .ruledOut
  else if withinWrittenFilmOrderCap possible && historyComplete == .established then .established
  else .unverified

def checkedFilmOrderConditions (road : RoadRestrictionEvidence) (purpose : FilmOrderPurpose)
    (race : RaceAndTrialEvidence) (days : Nat)
    (nationalAuthorityDurationException withinWrittenCap : Finding) : Finding :=
  road.commonConditions .order |>.and (purpose.satisfied.and
    (race.permitsOrder.and ((initialFilmOrderDuration days nationalAuthorityDurationException).and withinWrittenCap)))

structure FilmOrderExtensionEvidence where
  orderStillInForce : Finding
  eventStillInProgress : Finding
  competentNationalAuthority : Finding
  relatesOnlyToRoadsOfOtherTrafficAuthorities : Finding
  requestedByRelevantTrafficAuthority : Finding
  includesRoadOfAnotherTrafficAuthority : Finding
  affectedTrafficAuthorityConsents : Finding
deriving DecidableEq, Repr

/-- The local Acts change the initial period in s. 16B(1). A direction
    under s. 16B(2) for an order has a separate three-day limit. Each
    direction needs the conditions in subsections (4) and (5) where applicable. -/
def checkedFilmOrderExtension (f : FilmOrderExtensionEvidence) (furtherDays : Nat) : Finding :=
  let request := f.relatesOnlyToRoadsOfOtherTrafficAuthorities.not.or f.requestedByRelevantTrafficAuthority
  let consent := f.includesRoadOfAnotherTrafficAuthority.not.or f.affectedTrafficAuthorityConsents
  f.orderStillInForce.and (f.eventStillInProgress.and
    (f.competentNationalAuthority.and ((known (furtherDays ≤ 3)).and (request.and consent))))

structure FilmNoticeEvidence where
  appearsExpedientForFilmToOperateWithoutDelay : Finding
  postedAsSoonAsReasonablyPracticable : Finding
  elapsedSecondsFromPostingAtOneEnd : Option Nat
  elapsedSecondsFromPostingAtOtherEnd : Option Nat
  effectiveDurationSeconds : Nat
deriving DecidableEq, Repr

private def hasFullDayOfNotice : Option Nat → Finding
  | none => .unverified
  | some seconds => known (86400 ≤ seconds)

/-- Inserted ss. 16A(2A) and 16B(6B)–(6C). Lead time is elapsed time
    before the notice comes into effect, measured separately at each end. -/
def checkedFilmNoticeConditions (road : RoadRestrictionEvidence) (f : FilmNoticeEvidence) : Finding :=
  road.commonConditions .notice |>.and (f.appearsExpedientForFilmToOperateWithoutDelay.and
    (f.postedAsSoonAsReasonablyPracticable.and
      ((hasFullDayOfNotice f.elapsedSecondsFromPostingAtOneEnd).and
        ((hasFullDayOfNotice f.elapsedSecondsFromPostingAtOtherEnd).and
          (known (f.effectiveDurationSeconds ≤ 86400))))))

/-- Modified s. 16C(1) applies to both an operative film notice and an
    operative film order. The facts distinguish personal contravention
    from using or permitting the use of a vehicle in contravention. -/
def filmRestrictionOffence (restrictionOperative contravened usedVehicleInBreach
    permittedVehicleUseInBreach : Finding) : Finding :=
  restrictionOperative.and (contravened.or (usedVehicleInBreach.or permittedVehicleUseInBreach))

structure SpecialForcesDrivingEvidence where
  navalMilitaryOrAirForceUse : Finding
  driverSubjectToOrdersOfMemberOfArmedForces : Finding
  driverIsMemberOfSpecialForces : Finding
  respondingOrPractisingResponseToNationalSecurityEmergency : Finding
  driverTrainedAtHighSpeed : Finding
  trainingSomeoneToDriveAtHighSpeed : Finding
deriving DecidableEq, Repr

/-- S.I. 2011/935 reg. 3(4)–(5) defines the use that an applicable
    speed-limit order must exempt. -/
def SpecialForcesDrivingEvidence.qualifies (f : SpecialForcesDrivingEvidence) : Finding :=
  let emergency := f.respondingOrPractisingResponseToNationalSecurityEmergency.and f.driverTrainedAtHighSpeed
  f.navalMilitaryOrAirForceUse.and (f.driverSubjectToOrdersOfMemberOfArmedForces.and
    (f.driverIsMemberOfSpecialForces.and (emergency.or f.trainingSomeoneToDriveAtHighSpeed)))

/-- Regulation 3(2) imposes an express drafting requirement for
    section 16A orders on roads in England or Scotland. This model uses
    the English road locations governed by the two local Acts. -/
def requiresSpecialForcesExemption (kind : RestrictionKind) (imposesSpeedLimit : Finding) : Finding :=
  match kind with
  | .order => imposesSpeedLimit
  | .notice => .ruledOut

structure EquipmentPermissionEvidence where
  localActScope : Finding
  highwayAuthorityForLocation : Finding
  temporaryEquipmentNeededForMakingFilm : Finding
  tookReasonablyPracticableTrafficProtectionSteps : Finding
  obstructsOrMakesProtectedAccessExitOrUseLessConvenient : Finding
deriving DecidableEq, Repr

/-- The power in local s. 6(1) and the duties in s. 6(4). An established
    finding describes the checked conditions for a discretionary grant. -/
def checkedEquipmentPermission (f : EquipmentPermissionEvidence) : Finding :=
  f.localActScope.and (f.highwayAuthorityForLocation.and (f.temporaryEquipmentNeededForMakingFilm.and
    (f.tookReasonablyPracticableTrafficProtectionSteps.and f.obstructsOrMakesProtectedAccessExitOrUseLessConvenient.not)))

/-- Local s. 6(2) authorises conditions, including a charge to reimburse
    reasonable expenses of granting the permission. Amounts use pence. -/
def chargeWithinReasonableGrantingExpenses (charge expenses : Nat) : Bool := charge ≤ expenses

/-- Local s. 6(3) separately requires the railway undertaker's consent for
    placing or using equipment on or around the specified railway bridges.
    The location finding uses the bridge categories and four-metre test. -/
def permittedEquipmentUse (permissionAndConditionsMet atRestrictedRailwayLocation
    railwayUndertakerConsents : Finding) : Finding :=
  permissionAndConditionsMet.and (atRestrictedRailwayLocation.not.or railwayUndertakerConsents)

end UKLaw.Legislation.FilmingOnHighways2014
