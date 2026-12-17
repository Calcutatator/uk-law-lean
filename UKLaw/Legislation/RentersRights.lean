import UKLaw.Legislation.HolidayPayClaims
import UKLaw.Legislation.RentersRightsSources

namespace UKLaw.RentersRights

open Std.Time RentersRightsSources

inductive AssuredTenancyClass where
  | nonSocialHousing
  | socialHousing (appointment : Option PlainDate)
  | unresolved
deriving DecidableEq, Repr

/-- Sections 145(8) and 146(3), with S.I. 2026/421 regulation 2.
    Regulation 2 covers Chapter 1 and Schedules 1 and 2, subject to the
    exclusion of section 25(3). -/
def tenancyReformDay : AssuredTenancyClass → Assessment PlainDate
  | .nonSocialHousing => .established privateTenancyStart
  | .socialHousing (some day) => .established day
  | .socialHousing none => .needsEvidence .appointment
  | .unresolved => .needsEvidence .applicableRegime

inductive Section21Window where
  | ordinary
  | longerPeriodicNotice (dateSpecifiedInNotice : PlainDate)
deriving DecidableEq, Repr

/-- The substituted section 21(4DA) and (4EA) in Schedule 6 paragraph 4(2).
    The form and validity of the notice are case evidence. -/
def lastDayForSection21Request (commencement noticeGiven : PlainDate) (window : Section21Window) : PlainDate :=
  let threeMonthCap := HolidayPayClaims.lastDayBeginningWith commencement section21TransitionMonths
  let normalLast := match window with
    | .ordinary => HolidayPayClaims.lastDayBeginningWith noticeGiven section21OrdinaryMonths
    | .longerPeriodicNotice statedDay => HolidayPayClaims.lastDayBeginningWith statedDay section21PeriodicMonths
  if compare threeMonthCap normalLast == .lt then threeMonthCap else normalLast

inductive IssuanceRequest where
  | noneByQuery
  | on (day : PlainDate)
  | unresolved
deriving DecidableEq, Repr

inductive Section21Saving where
  | noticeStillValid
  | savingEnded
deriving DecidableEq, Repr

private def untilProceedingsConclude (concluded : Finding) : Assessment Section21Saving :=
  match concluded with
  | .ruledOut => .established .noticeStillValid
  | .established => .established .savingEnded
  | .unverified => .needsEvidence .proceedingsCommencement

/-- Schedule 6 paragraphs 3 and 4. Query-day findings concern the instant
    under assessment. An earlier request requires evidence that proceedings
    were yet to begin or remained unfinished immediately before commencement. -/
def section21Saving (commencement query noticeGiven : PlainDate) (window : Section21Window)
    (validNotice : Finding) (request : IssuanceRequest) (incompleteAtStart concluded : Finding) : Assessment Section21Saving :=
  if compare query commencement == .lt || compare noticeGiven commencement != .lt then .outsideRule
  else match validNotice with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established =>
    let lastDay := lastDayForSection21Request commencement noticeGiven window
    match request with
    | .unresolved => .needsEvidence .requestForNotice
    | .noneByQuery =>
      .established (if compare query lastDay == .gt then .savingEnded else .noticeStillValid)
    | .on day =>
      if compare day noticeGiven == .lt || compare day query == .gt then .needsEvidence .conflictingRules
      else if compare day commencement == .lt then
        match incompleteAtStart with
        | .established => untilProceedingsConclude concluded
        | .ruledOut => .outsideRule
        | .unverified => .needsEvidence .proceedingsCommencement
      else if compare day lastDay != .gt then untilProceedingsConclude concluded
      else .established .savingEnded

/-- S.I. 2026/421 regulation 6. The evidence finding concerns a qualifying
    section 8(2) notice specifying Ground 4A from an existing landlord. -/
def ground4ATransitionalMonths (servedOn : PlainDate) (qualifies : Finding) : Assessment Nat :=
  if compare servedOn privateTenancyStart == .lt || compare servedOn ground4ALastDay == .gt then .outsideRule
  else match qualifies with
  | .established => .established ground4AShortMonths
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .noticeStartDay

/-- Regulation 7 supplies an earliest possible day under the 52-week limit.
    The finding combines Schedule 6 paragraph 6 with the low-cost exception. -/
def priorIncreaseLimit (nextNotice priorIncrease : PlainDate) (qualifies : Finding) : Assessment PlainDate :=
  if compare nextNotice privateTenancyStart == .lt then .outsideRule
  else match qualifies with
  | .established => .established (priorIncrease.addDays (Day.Offset.ofNat (rentIncreaseWeeks * 7)))
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .applicableRegime

inductive DatabaseActivity where
  | currentLandlordEntry
  | existingDwellingEntry
  | intendedLandlordEntry
  | intendedDwellingEntry
  | restrictionOnLetting
  | housingAuthorityDuty
  | relevantAuthorityAccess
  | initialAdministration
deriving DecidableEq, Repr

/-- A named area is the statutory local authority area as it existed on
    the mapping date in both instruments' Schedule 1. -/
def regionFor (authority : String) : Option Region :=
  (regionalStarts.find? fun row => row.areas.contains authority).map (·.region)

def regionalDay (region : Region) (activity : DatabaseActivity) : Option PlainDate :=
  let schedule := regionalStarts.find? (·.region == region)
  match activity with
  | .initialAdministration => some administrationStart
  | .intendedLandlordEntry | .intendedDwellingEntry => some intendedEntryStart
  | .currentLandlordEntry | .existingDwellingEntry => schedule.map (·.entryDay)
  | .restrictionOnLetting | .housingAuthorityDuty | .relevantAuthorityAccess => schedule.map (·.dutyDay)

/-- S.I. 2026/1231 regulations 2–4. A landlord entry, the letting
    restriction and two authority functions have separate commencement tests.
    The authority name is supplied only for activities with a regional clock. -/
def databaseDay (activity : DatabaseActivity) (authority : Option String) (qualifies : Finding) : Assessment PlainDate :=
  match qualifies with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established =>
    match activity with
    | .initialAdministration => .established administrationStart
    | .intendedLandlordEntry | .intendedDwellingEntry => .established intendedEntryStart
    | _ =>
      match (authority.bind regionFor).bind (regionalDay · activity) with
      | some day => .established day
      | none => .needsEvidence .territorialApplication

inductive DatabaseRegulationsPurpose where
  | initialProvisions
  | entryOfCurrentLandlord (region : Region)
  | entryOfLetDwelling (region : Region)
  | other
deriving DecidableEq, Repr

/-- S.I. 2026/1246 regulation 1 activates regulations 1 and 3 first,
    then region-specific entry requirements and the remaining purposes. -/
def databaseRegulationsDay : DatabaseRegulationsPurpose → Option PlainDate
  | .initialProvisions => some databaseRegulationsStart
  | .entryOfCurrentLandlord region | .entryOfLetDwelling region =>
    (regulationsEntryDates.find? (·.1 == region)).map Prod.snd
  | .other => some databaseRegulationsOtherStart

/-- Section 63(3A), inserted on the initial regulations' start day, limits
    the definition of relevant tenancy for Chapter 3 of Part 2. -/
def supportedAccommodationExcluded (day : PlainDate) (chapterThree : Bool) (supportedExempt : Finding) : Finding :=
  if chapterThree && compare day databaseRegulationsStart != .lt then supportedExempt else .ruledOut

def appliesBy (query day : PlainDate) : Bool := compare query day != .lt

theorem aSocialHousingAppointmentRemainsSeparate :
    tenancyReformDay .nonSocialHousing = .established ⟨2026, 5, 1, by decide +kernel⟩ ∧
    tenancyReformDay (.socialHousing none) = .needsEvidence .appointment := by decide +kernel

theorem theSection21CapUsesTheLastDayOfJuly :
    lastDayForSection21Request privateTenancyStart ⟨2026, 4, 10, by decide +kernel⟩ .ordinary =
      ⟨2026, 7, 31, by decide +kernel⟩ ∧
    section21Saving privateTenancyStart ⟨2026, 8, 1, by decide +kernel⟩ ⟨2026, 4, 10, by decide +kernel⟩
      .ordinary .established .noneByQuery .unverified .ruledOut = .established .savingEnded ∧
    section21Saving privateTenancyStart ⟨2026, 8, 1, by decide +kernel⟩ ⟨2026, 4, 10, by decide +kernel⟩
      .ordinary .established (.on ⟨2026, 7, 31, by decide +kernel⟩) .unverified .ruledOut = .established .noticeStillValid :=
  by decide +kernel

theorem shorterNoticeWindowAndThePendingEarlierClaim :
    lastDayForSection21Request privateTenancyStart ⟨2026, 1, 21, by decide +kernel⟩ .ordinary =
      ⟨2026, 7, 20, by decide +kernel⟩ ∧
    lastDayForSection21Request privateTenancyStart ⟨2025, 11, 1, by decide +kernel⟩
      (.longerPeriodicNotice ⟨2026, 2, 15, by decide +kernel⟩) = ⟨2026, 6, 14, by decide +kernel⟩ ∧
    section21Saving privateTenancyStart ⟨2026, 8, 1, by decide +kernel⟩ ⟨2026, 4, 10, by decide +kernel⟩
      .ordinary .established (.on ⟨2026, 4, 30, by decide +kernel⟩) .established .ruledOut = .established .noticeStillValid :=
  by decide +kernel

theorem ground4AAndEarlierRentIncreaseUseDifferentClocks :
    ground4ATransitionalMonths ⟨2026, 7, 30, by decide +kernel⟩ .established = .established 2 ∧
    ground4ATransitionalMonths ⟨2026, 7, 31, by decide +kernel⟩ .established = .outsideRule ∧
    priorIncreaseLimit privateTenancyStart ⟨2026, 3, 1, by decide +kernel⟩ .established =
      .established ⟨2027, 2, 28, by decide +kernel⟩ := by decide +kernel

theorem databaseEntriesAndLettingRestrictionsStartSeparately :
    databaseDay .currentLandlordEntry (some "Birmingham City Council") .established = .established administrationStart ∧
    databaseDay .restrictionOnLetting (some "Birmingham City Council") .established =
      .established ⟨2027, 3, 15, by decide +kernel⟩ ∧
    databaseDay .relevantAuthorityAccess (some "City of London") .established =
      .established ⟨2027, 10, 15, by decide +kernel⟩ ∧
    databaseDay .currentLandlordEntry none .established = .needsEvidence .territorialApplication ∧
    appliesBy ⟨2026, 12, 11, by decide +kernel⟩ administrationStart = false := by decide +kernel

theorem exemptionStartsWithTheFirstRegulationsAndIsLimitedToChapterThree :
    databaseRegulationsDay .initialProvisions = some administrationStart ∧
    databaseRegulationsDay .other = some intendedEntryStart ∧
    supportedAccommodationExcluded ⟨2026, 12, 14, by decide +kernel⟩ true .established = .ruledOut ∧
    supportedAccommodationExcluded administrationStart true .established = .established ∧
    supportedAccommodationExcluded administrationStart false .established = .ruledOut := by decide +kernel

theorem theTwoRegionalEntrySchedulesAgreeAndPrecedeTheRegionalDuties :
    regionalStarts.all (fun row =>
      databaseRegulationsDay (.entryOfCurrentLandlord row.region) == some row.entryDay &&
      databaseRegulationsDay (.entryOfLetDwelling row.region) == some row.entryDay &&
      compare row.entryDay row.dutyDay == .lt &&
      row.areas.all (fun area => regionFor area == some row.region)) = true := by decide +kernel

end UKLaw.RentersRights
