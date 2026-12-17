import UKLaw.Core

namespace UKLaw.Interpretation.TransitoryPeriod

open Std.Time

/-- Evidence of commencement in full, for the identity and scope that the
    transitory provision specifies. A review of incomplete commencement has
    an explicit last day. -/
inductive FullCommencement where
  | onDay (day : PlainDate)
  | incompleteThrough (day : PlainDate)
  | unresolved
deriving DecidableEq, Repr

def FullCommencement.occurredBy (evidence : FullCommencement) (queried : PlainDate) : Finding :=
  match evidence with
  | .onDay day => if (compare day queried).isLE then .established else .ruledOut
  | .incompleteThrough day => if (compare queried day).isLE then .ruledOut else .unverified
  | .unresolved => .unverified

inductive End (Trigger : Type) where
  | endOfDay (day : PlainDate)
  | fullCommencement (trigger : Trigger)
deriving DecidableEq, Repr

structure Period (Trigger : Type) where
  begins : PlainDate
  ends : End Trigger
deriving DecidableEq, Repr

inductive Reading where
  | beforeStart
  | applies
  | ended
  | needsEndEvidence
deriving DecidableEq, Repr

/-- A date expressed as the period ending with a named day includes that
    day. A period ending immediately before full commencement excludes
    the date of that event at day-level resolution. -/
def Period.read (period : Period Trigger) (evidence : Trigger → FullCommencement)
    (queried : PlainDate) : Reading :=
  if compare queried period.begins == .lt then .beforeStart else
  match period.ends with
  | .endOfDay day => if compare queried day == .gt then .ended else .applies
  | .fullCommencement trigger =>
    match (evidence trigger).occurredBy queried with
    | .established => .ended
    | .ruledOut => .applies
    | .unverified => .needsEndEvidence

def Reading.isOperative : Reading → Finding
  | .applies => .established
  | .beforeStart | .ended => .ruledOut
  | .needsEndEvidence => .unverified

theorem fullEndRequiresEvidence (begins queried : PlainDate) (trigger : Trigger)
    (started : compare queried begins ≠ .lt) :
    (Period.mk begins (.fullCommencement trigger)).read (fun _ => .unresolved) queried = .needsEndEvidence := by
  simp [Period.read, FullCommencement.occurredBy, started]

end UKLaw.Interpretation.TransitoryPeriod
