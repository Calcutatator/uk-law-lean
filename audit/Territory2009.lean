import UKLaw.Legislation.OriginalTiming2009
import UKLaw.Interpretation.ProvisionLifecycle

/-! Conditional projection onto a recorded extent. A matched identifier does
    not establish that the text survived. Even a strict match only compares
    the two endpoints. No rule here produces a finding of current force. -/
namespace Territory2009
open Std.Time UKLaw.Legislation.OriginalTiming2009 UKLaw.Interpretation.ProvisionLifecycle

inductive Origin
  | original | laterOnly | ambiguous | asMadeOnly
deriving DecidableEq, Repr

inductive Route
  | exact (day : PlainDate)
  | bound (day : PlainDate)
  | outside | extentOpen | identityOpen | laterOnly | asMadeOnly | never | startOpen
deriving DecidableEq, Repr

/-- Each item reflects one variant's extent for this particular territory.
    Missing and contradictory metadata cannot establish exclusion. -/
def extent (flags : List (Option Bool)) : TerritorialEvidence :=
  if flags.isEmpty then .unresolvedExtent
  else if flags.all (· == some true) then .insidePublishedExtent
  else if flags.all (· == some false) then .outsidePublishedExtent
  else .unresolvedExtent

def project (asOf : PlainDate) (flags : List (Option Bool)) (origin : Origin)
    (position : Position) : Route :=
  match extent flags with
  | .outsidePublishedExtent => .outside
  | .unresolvedExtent => .extentOpen
  | .insidePublishedExtent =>
    match origin with
    | .laterOnly => .laterOnly
    | .ambiguous => .identityOpen
    | .asMadeOnly => .asMadeOnly
    | .original =>
      match position with
      | .neverStarted => .never
      | .unresolved => .startOpen
      | .exactStart d =>
        match readStart asOf .insidePublishedExtent [d] [] with
        | .wholeStarted a => .exact a
        | _ => .startOpen
      | .startedBy d =>
        match readStart asOf .insidePublishedExtent [] [d] with
        | .fullyStartedBy a => .bound a
        | _ => .startOpen

inductive Comparison
  | pending | matching | different | review
deriving DecidableEq, Repr

inductive FollowUp
  | noDate | changeReview | displayReview | identityReview | different | matching
deriving DecidableEq, Repr

def follow (route : Route) (changed displayed : Bool) (comparison : Comparison) : FollowUp :=
  match route with
  | .exact _ | .bound _ =>
    if changed then .changeReview
    else if !displayed then .displayReview
    else match comparison with
    | .matching => .matching
    | .different => .different
    | _ => .identityReview
  | _ => .noDate

theorem noInheritedStart (asOf : PlainDate) (flags : List (Option Bool)) (p : Position)
    (changed displayed : Bool) (comparison : Comparison) :
    follow (project asOf flags .laterOnly p) changed displayed comparison = .noDate := by
  unfold project
  cases extent flags <;> rfl

theorem effectBlocksMatch (route : Route) (d : Bool) (c : Comparison) :
    follow route true d c ≠ .matching := by cases route <;> simp [follow]

theorem variantDisagreement :
    extent [some true, some false] = .unresolvedExtent ∧
    extent [none] = .unresolvedExtent ∧ extent [] = .unresolvedExtent := by decide

theorem mismatchCannotSupplyDate (asOf : PlainDate) (flags : List (Option Bool)) (p : Position) (d : PlainDate) :
    project asOf flags .ambiguous p ≠ .exact d ∧ project asOf flags .ambiguous p ≠ .bound d := by
  unfold project
  cases extent flags <;> simp
end Territory2009

namespace Territory2009
open Std.Time UKLaw.Legislation.OriginalTiming2009

inductive Label
  | exact | bound | outside | extentOpen | identityOpen | laterOnly | asMadeOnly | never | startOpen
deriving DecidableEq, Repr

def group : Route → Label × Option PlainDate
  | .exact d => (.exact, some d)
  | .bound d => (.bound, some d)
  | .outside => (.outside, none)
  | .extentOpen => (.extentOpen, none)
  | .identityOpen => (.identityOpen, none)
  | .laterOnly => (.laterOnly, none)
  | .asMadeOnly => (.asMadeOnly, none)
  | .never => (.never, none)
  | .startOpen => (.startOpen, none)

structure Row where
  flags : List (Option Bool)
  origin : Origin
  initial : Position
  changed : Bool
  displayed : Bool
  comparison : Comparison
  creditedDay : Option PlainDate
  count : Nat

def verify (asOf : PlainDate) (label : Label) (outcome : FollowUp) (rows : List Row) (total : Nat) : Bool :=
  rows.all (fun r =>
    let route := project asOf r.flags r.origin r.initial
    r.count > 0 && group route == (label, r.creditedDay) &&
    follow route r.changed r.displayed r.comparison == outcome) &&
  (rows.map Row.count).sum == total

end Territory2009
