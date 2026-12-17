import UKLaw.Core

namespace UKLaw.Interpretation.ParliamentaryScrutiny

open Std.Time

inductive House where
  | commons | lords
deriving DecidableEq, Repr

structure LayingDays where
  commons : Option PlainDate
  lords : Option PlainDate
deriving DecidableEq, Repr

def LayingDays.inHouse (lays : LayingDays) : House → Option PlainDate
  | .commons => lays.commons
  | .lords => lays.lords

def LayingDays.later (lays : LayingDays) : Option PlainDate := do
  let commons ← lays.commons
  let lords ← lays.lords
  return if compare commons lords == .lt then lords else commons

inductive LayingRequirement where
  | bothHouses | commonsOnly
deriving DecidableEq, Repr

private def includesHouse (requirement : LayingRequirement) (house : House) : Bool :=
  requirement == .bothHouses || house == .commons

private def finalLayingDay (requirement : LayingRequirement) (lays : LayingDays) : Option PlainDate :=
  match requirement with
  | .bothHouses => lays.later
  | .commonsOnly => lays.commons

inductive BreakReason where
  | dissolution | prorogation | bothHousesAdjourned | oneHouseAdjourned (house : House)
deriving DecidableEq, Repr

/-- Date intervals for which the source establishes the relevant parliamentary status.
    The first day is included and the first subsequent day is excluded. -/
structure ParliamentaryBreak where
  first : PlainDate
  endExclusive : PlainDate
  reason : BreakReason
deriving DecidableEq, Repr

structure CalendarEvidence where
  breaks : List ParliamentaryBreak
  checkedRange : Option (PlainDate × PlainDate)
deriving DecidableEq, Repr

private def dayGap (earlier later : PlainDate) : Nat :=
  (later.toEpochDay.val - earlier.toEpochDay.val).toNat

private def eligibleBreak (pause : ParliamentaryBreak) : Bool :=
  match pause.reason with
  | .dissolution | .prorogation => true
  | .bothHousesAdjourned => dayGap pause.first pause.endExclusive > 4
  | .oneHouseAdjourned _ => false

def excludedDay (pauses : List ParliamentaryBreak) (day : PlainDate) : Bool :=
  pauses.any fun pause => eligibleBreak pause &&
    compare pause.first day != .gt && compare day pause.endExclusive == .lt

private def countDays (pauses : List ParliamentaryBreak) (day : PlainDate) (remaining cap : Nat) : Nat :=
  match remaining, cap with
  | 0, _ | _, 0 => 0
  | n + 1, limit + 1 =>
    let tomorrow := day.addDays 1
    if excludedDay pauses day then countDays pauses tomorrow n (limit + 1)
    else 1 + countDays pauses tomorrow n limit

private def covers (calendar : CalendarEvidence) (first last : PlainDate) : Bool :=
  match calendar.checkedRange with
  | some (start, finish) => compare start first != .gt && compare last finish != .gt
  | none => false

/-- The laying or making day is included. Known exclusions can only extend the window.
    A finding of lateness needs a calendar verified for the entire interval. -/
def eventWithinPeriod (calendar : CalendarEvidence) (period : Nat) (first event : PlainDate) : Finding :=
  if compare event first == .lt || excludedDay calendar.breaks event then .ruledOut
  else if countDays calendar.breaks first (dayGap first event + 1) (period + 1) ≤ period then .established
  else if covers calendar first event then .ruledOut
  else .unverified

/-- Whether the complete prescribed period has elapsed strictly before the queried day. -/
def periodExpiredBefore (calendar : CalendarEvidence) (period : Nat) (first day : PlainDate) : Finding :=
  let elapsed := countDays calendar.breaks first (dayGap first day) period
  if elapsed < period then .ruledOut
  else if covers calendar first (day.addDays (-1)) then .established
  else .unverified

/-- Sections 5 and 7 of the Statutory Instruments Act 1946. Each House's period
    runs from the date on which the made instrument was laid before that House. -/
def madeNegativeResolutionInTime (required : LayingRequirement) (lays : LayingDays) (house : House)
    (resolution : PlainDate) (calendar : CalendarEvidence) : Finding :=
  if includesHouse required house then
    match lays.inHouse house with
    | some first => eventWithinPeriod calendar 40 first resolution
    | none => .unverified
  else .ruledOut

/-- Section 5(1) bars further proceedings after the date of the agreed address.
    The input is the date of an agreed prayer, as established by the House's record. -/
def madeNegativeBarOn (required : LayingRequirement) (lays : LayingDays) (house : House) (resolution query : PlainDate)
    (calendar : CalendarEvidence) : Finding :=
  if compare query resolution == .gt then madeNegativeResolutionInTime required lays house resolution calendar
  else .ruledOut

/-- Sections 6 and 7. A draft subject to the negative procedure uses the later
    laying date when the draft was laid on different days. -/
def draftNegativeResolutionInTime (required : LayingRequirement) (lays : LayingDays) (house : House) (resolution : PlainDate)
    (calendar : CalendarEvidence) : Finding :=
  if includesHouse required house then
    match finalLayingDay required lays with
    | some first => eventWithinPeriod calendar 40 first resolution
    | none => .unverified
  else .ruledOut

def draftNegativeWaitingPeriodElapsed (required : LayingRequirement) (lays : LayingDays) (action : PlainDate)
    (calendar : CalendarEvidence) : Finding :=
  match finalLayingDay required lays with
  | some first => periodExpiredBefore calendar 40 first action
  | none => .unverified

/-- The approved draft procedure continues to depend on a visible record of
    each required approval before making. Date-only records need chronology
    evidence when an approval and making occurred on the same calendar day. -/
def precedingApproval (approval : Option CivilInstant) (making : CivilInstant) : Finding :=
  match approval with
  | none => .unverified
  | some moment => if compare moment making == .lt then .established else .ruledOut

def bothDraftApprovalsPrecedeMaking (commons lords : Option CivilInstant) (making : CivilInstant) : Finding :=
  (precedingApproval commons making).and (precedingApproval lords making)

/-- Section 4(1) requires the copies to be laid before operation, with an
    essential-start exception and an immediate explanatory notification duty. -/
def madeLayingBeforeOperation (required : LayingRequirement) (commons lords : Option CivilInstant)
    (operation : CivilInstant) : Finding :=
  match required with
  | .commonsOnly => precedingApproval commons operation
  | .bothHouses => (precedingApproval commons operation).and (precedingApproval lords operation)

def section4LayingRequirementMet (laidBefore : Finding) (essential : Finding) (immediateNotice : Finding) : Finding :=
  laidBefore.or (essential.and immediateNotice)

/-- Section 7(3), for the application of sections 4 and 5 to a made instrument. -/
def section7DisplacesMadeProcedure (specialParliamentaryProcedure minimumLayingPeriod : Bool) : Bool :=
  specialParliamentaryProcedure || minimumLayingPeriod

/-- Public Health (Control of Disease) Act 1984, section 45R. Both Houses
    must approve an urgent English instrument within the period beginning with making. -/
def urgentEnglishHealthApprovalsInTime (made commons lords : PlainDate) (calendar : CalendarEvidence) : Finding :=
  (eventWithinPeriod calendar 28 made commons).and (eventWithinPeriod calendar 28 made lords)

/-- Section 45R(5) ends the regulations at the end of the day of a qualifying rejection. -/
def urgentEnglishHealthRejectionEndsBefore (made rejection query : PlainDate) (calendar : CalendarEvidence) : Finding :=
  if compare query rejection == .gt then eventWithinPeriod calendar 28 made rejection else .ruledOut

end UKLaw.Interpretation.ParliamentaryScrutiny
