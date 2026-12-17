import UKLaw.Interpretation.Commencement
import UKLaw.Interpretation.Periods

namespace UKLaw.Interpretation.PrimaryCommencement

open Std.Time

inductive Timing where
  | statutoryDefault
  | daysFromAssent (days : Nat)
  | monthsFromAssent (months : Nat)
  | monthsAndDaysBeginningFromAssent (offset months days : Nat)
  | namedDay (day : PlainDate)
  | byAppointment
  | statutoryEvent (day : Option PlainDate)
  | unresolved
deriving DecidableEq, Repr

inductive Role where
  | commencement
  | fallback
  | limitOnFallback
  | earliestAppointment
  | latestAppointment
  | deadlineToMakeInstrument
  | deemedCommencement
  | temporalApplication
  | conditionalExpiry
deriving DecidableEq, Repr

inductive Reading where
  | dated (role : Role) (day : PlainDate)
  | delegatedAppointment
  | eventUnobserved
  | uncertainCalendarBoundary
  | assentConditionNotMet
  | unresolvedWording
deriving DecidableEq, Repr

private def defaultDay (maker : LegislativeKind) (assent : PlainDate) : Reading :=
  match commencementFor maker .established (some assent) .noProvision with
  | .established instant => .dated .commencement instant.day
  | _ => .unresolvedWording

/-- Read the timing condition established by a particular clause. The role
    carries limits on delegated powers and temporal application separately
    from dates on which a provision itself comes into force. -/
def readTiming (maker : LegislativeKind) (assent : PlainDate) (role : Role) : Timing → Reading
  | .statutoryDefault => defaultDay maker assent
  | .daysFromAssent days => .dated role (assent.addDays (Day.Offset.ofNat days))
  | .monthsFromAssent months =>
    let target := assent.addMonthsClip (Month.Offset.ofNat months)
    if target.day == assent.day then .dated role target else .uncertainCalendarBoundary
  | .monthsAndDaysBeginningFromAssent offset months days =>
    let firstDay := assent.addDays (Day.Offset.ofNat offset)
    let lastMonthDay := Periods.lastDayBeginningWith firstDay months
    .dated role (lastMonthDay.addDays (Day.Offset.ofNat (days + 1)))
  | .namedDay day => .dated role day
  | .byAppointment => .delegatedAppointment
  | .statutoryEvent (some day) => .dated role day
  | .statutoryEvent none => .eventUnobserved
  | .unresolved => .unresolvedWording

inductive AssentCondition where
  | unconditional
  | onOrBefore (day : PlainDate)
  | after (day : PlainDate)
deriving DecidableEq, Repr

def AssentCondition.applies (condition : AssentCondition) (assent : PlainDate) : Bool :=
  match condition with
  | .unconditional => true
  | .onOrBefore day => compare assent day != .gt
  | .after day => compare assent day == .gt

def readClause (maker : LegislativeKind) (assent : PlainDate) (role : Role)
    (timing : Timing) (condition : AssentCondition) : Reading :=
  if condition.applies assent then readTiming maker assent role timing
  else .assentConditionNotMet

def Reading.isDueBy (reading : Reading) (day : PlainDate) : Option Bool :=
  match reading with
  | .dated .commencement start => some (compare start day != .gt)
  | _ => none

structure AppointmentLimits where
  earliest : Option PlainDate := none
  latest : Option PlainDate := none
deriving Repr

def AppointmentLimits.permits (limits : AppointmentLimits) (appointed : PlainDate) : Bool :=
  limits.earliest.all (fun first => compare first appointed != .gt) &&
    limits.latest.all (fun last => compare appointed last != .gt)

/-- An automatic fallback day takes effect for the part of the provision
    that has had no earlier commencement. The earlier-commencement finding
    must concern that part, purpose and territory. -/
def fallbackDay (day : PlainDate) (alreadyCommenced : Finding) : Assessment PlainDate :=
  match alreadyCommenced with
  | .established => .outsideRule
  | .ruledOut => .established day
  | .unverified => .needsEvidence .earlierCommencement

/-- As of a given day, a deemed commencement clause can regulate earlier
    matters once the deeming enactment exists as law. -/
def deemedApplies (enacted deemed asOf matter : PlainDate) : Bool :=
  compare enacted asOf != .gt && compare deemed matter != .gt

theorem aDeadlineForMakingAnInstrumentDoesNotSupplyACommencementDay (day query : PlainDate) :
    (Reading.dated .deadlineToMakeInstrument day).isDueBy query = none := rfl

theorem aFallbackNeedsEvidenceAboutEarlierCommencement (day : PlainDate) :
    fallbackDay day .unverified = .needsEvidence .earlierCommencement := rfl

theorem aDeemedDateNeedsAnEnactment (enacted deemed asOf matter : PlainDate)
    (prior : compare enacted asOf = .gt) :
    deemedApplies enacted deemed asOf matter = false := by
  simp [deemedApplies, prior]

end UKLaw.Interpretation.PrimaryCommencement
