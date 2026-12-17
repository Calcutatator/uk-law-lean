import UKLaw.Legislation.ExitDayCommencement

namespace UKLaw.ExitDayInstrumentStarts

open Std.Time AssimilatedLaw ExitDayCommencement

inductive DateEvidence where
  | exact (day : PlainDate)
  | noLaterThan (day : PlainDate)
  | unknown
deriving DecidableEq, Repr

inductive DateBasis where
  | making
  | laying
deriving DecidableEq, Repr

inductive Formula where
  | atEvent (anchor : Anchor) (relation : Relation)
  | immediatelyAfter (anchor : Anchor)
  | calendarDaysBefore (anchor : Anchor) (days : Nat)
  | calendarDaysAfter (anchor : Anchor) (days : Nat)
  | calendarYearsAfter (anchor : Anchor) (years : Nat)
  | laterOfEventAndDaysAfter (anchor : Anchor) (basis : DateBasis) (days : Nat)
  | exitUnlessMadeLater
  | otherTrigger
  | unresolved
deriving DecidableEq, Repr

inductive StartMoment where
  | civilDay (day : PlainDate)
  | atEvent (instant : CivilInstant)
  | beforeEvent (instant : CivilInstant)
  | afterEvent (instant : CivilInstant)
deriving DecidableEq, Repr

def StartMoment.calendarDay : StartMoment → PlainDate
  | .civilDay day => day
  | .atEvent instant | .beforeEvent instant | .afterEvent instant => instant.day

structure Facts where
  making : DateEvidence
  laying : DateEvidence
  madeBeforeExit : Finding
  underEnactment : Finding
  disappliedForThisScope : Finding
deriving Repr

def Facts.dateFor (facts : Facts) : DateBasis → DateEvidence
  | .making => facts.making
  | .laying => facts.laying

def anchorInstant : Anchor → CivilInstant
  | .exitDay => exitInstant
  | .ipCompletionDay => ipCompletion

def readAnchor (facts : Facts) (anchor : Anchor) : Assessment CivilInstant :=
  if anchor == .exitDay && facts.madeBeforeExit == .unverified && facts.underEnactment == .established &&
      facts.disappliedForThisScope == .ruledOut then
    .needsEvidence .instrumentMakingTime
  else
    (readReference ⟨anchor, .on⟩ (facts.madeBeforeExit.and facts.underEnactment) facts.disappliedForThisScope).map
      (fun reference => anchorInstant reference.anchor)

def laterThanEvent (event : CivilInstant) (evidence : DateEvidence) (days : Nat) : Assessment StartMoment :=
  match evidence with
  | .exact day =>
    let other := day.addDays (Day.Offset.ofNat days)
    if compare event.day other == .lt then .established (.civilDay other) else .established (.atEvent event)
  | .noLaterThan bound =>
    if compare (bound.addDays (Day.Offset.ofNat days)) event.day != .gt then .established (.atEvent event)
    else .needsEvidence .instrumentMakingTime
  | .unknown => .needsEvidence .instrumentMakingTime

/-- The calendar day before the day containing an event already precedes
    the event. The statutory deferral starts with the immediately-before
    formula and covers the on-event and after-event formulas. -/
def readFormula (formula : Formula) (facts : Facts) : Assessment StartMoment :=
  match formula with
  | .atEvent anchor .on => (readAnchor facts anchor).map StartMoment.atEvent
  | .atEvent anchor .immediatelyBefore => (readAnchor facts anchor).map StartMoment.beforeEvent
  | .atEvent _ .afterAsSpecified => .needsEvidence .commencementText
  | .immediatelyAfter anchor => (readAnchor facts anchor).map StartMoment.afterEvent
  | .calendarDaysBefore anchor days =>
    .established (.civilDay ((anchorInstant anchor).day.addDays (Day.Offset.ofInt (-(Int.ofNat days)))))
  | .calendarDaysAfter anchor days =>
    (readAnchor facts anchor).map (fun event => .civilDay (event.day.addDays (Day.Offset.ofNat days)))
  | .calendarYearsAfter anchor years =>
    (readAnchor facts anchor).map (fun event => .civilDay (event.day.addYearsClip (Year.Offset.ofNat years)))
  | .laterOfEventAndDaysAfter anchor basis days =>
    (readAnchor facts anchor).andThen (fun event => laterThanEvent event (facts.dateFor basis) days)
  | .exitUnlessMadeLater =>
    match facts.madeBeforeExit, facts.making with
    | .established, _ => (readAnchor facts .exitDay).map StartMoment.atEvent
    | .ruledOut, .exact day => .established (.civilDay (day.addDays 1))
    | _, _ => .needsEvidence .instrumentMakingTime
  | .otherTrigger => .outsideRule
  | .unresolved => .needsEvidence .commencementText

private def beforeExitYear : Facts :=
  ⟨.noLaterThan ⟨2019, 12, 31, by decide +kernel⟩, .unknown, .established, .established, .ruledOut⟩

example : readFormula (.laterOfEventAndDaysAfter .exitDay .making 1) beforeExitYear =
    .established (.atEvent ipCompletion) := by decide +kernel

example : readFormula (.calendarDaysBefore .exitDay 1) beforeExitYear =
    .established (.civilDay ⟨2020, 1, 30, by decide +kernel⟩) := by decide +kernel

example : readFormula (.atEvent .exitDay .immediatelyBefore)
    { beforeExitYear with disappliedForThisScope := .established } =
    .established (.beforeEvent exitInstant) := by decide +kernel

example : readFormula (.calendarDaysAfter .exitDay 20) beforeExitYear =
    .established (.civilDay ⟨2021, 1, 20, by decide +kernel⟩) := by decide +kernel

/-- S.I. 2020/87 reg. 2 appoints only the two VAT paragraphs and the
    associated extent of the interpretation rule. Reg. 3 preserves exit day
    for that appointment. -/
def vatAppointmentCovers (regulation : String) (interpretationForThoseParagraphs : Finding) : Finding :=
  if regulation == "4/1" || regulation == "4/2" then .established
  else if regulation == "2" then interpretationForThoseParagraphs else .ruledOut

example : vatAppointmentCovers "4/1" .unverified = .established := by decide +kernel
example : vatAppointmentCovers "2" .unverified = .unverified := by decide +kernel
example : vatAppointmentCovers "4/3" .established = .ruledOut := by decide +kernel

/-- S.I. 2020/1573 (W. 330), regs. 1(2)(b) and 2(2), (4). -/
def seedPotatoOmission : StartMoment := .beforeEvent ipCompletion

example : readFormula (.calendarYearsAfter .exitDay 1) beforeExitYear =
    .established (.civilDay ⟨2021, 12, 31, by decide +kernel⟩) := by decide +kernel

end UKLaw.ExitDayInstrumentStarts
