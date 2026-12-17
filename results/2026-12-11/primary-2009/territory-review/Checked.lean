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

open Std.Time Territory2009
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

example : verify snapshot .asMadeOnly .noDate [
  ⟨[some true], .asMadeOnly, .startedBy ⟨2011, 1, 31, by decide +kernel⟩, true, true, .pending, none, 122⟩,
  ⟨[some true], .asMadeOnly, .unresolved, true, true, .pending, none, 1⟩,
  ⟨[some true], .asMadeOnly, .unresolved, true, false, .pending, none, 4⟩,
  ⟨[some true], .asMadeOnly, .startedBy ⟨2011, 1, 31, by decide +kernel⟩, true, false, .pending, none, 17⟩,
  ⟨[some true], .asMadeOnly, .exactStart ⟨2009, 7, 1, by decide +kernel⟩, true, true, .pending, none, 27⟩,
  ⟨[some true], .asMadeOnly, .exactStart ⟨2010, 9, 27, by decide +kernel⟩, true, true, .pending, none, 5⟩,
  ⟨[some true], .asMadeOnly, .exactStart ⟨2009, 11, 24, by decide +kernel⟩, true, true, .pending, none, 8⟩
] 184 = true := by decide +kernel

example : verify snapshot .bound .changeReview [
  ⟨[some true], .original, .startedBy ⟨2009, 9, 1, by decide +kernel⟩, true, true, .pending, some ⟨2009, 9, 1, by decide +kernel⟩, 81⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 12, 24, by decide +kernel⟩, true, true, .pending, some ⟨2010, 12, 24, by decide +kernel⟩, 165⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 6, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 6, 1, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 11, 14, by decide +kernel⟩, true, true, .pending, some ⟨2010, 11, 14, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 12, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 12, 1, by decide +kernel⟩, 746⟩,
  ⟨[some true], .original, .startedBy ⟨2013, 12, 16, by decide +kernel⟩, true, true, .pending, some ⟨2013, 12, 16, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 1, 19, by decide +kernel⟩, true, true, .pending, some ⟨2011, 1, 19, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 1, 1, by decide +kernel⟩, true, false, .pending, some ⟨2010, 1, 1, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 2, 14, by decide +kernel⟩, true, true, .pending, some ⟨2011, 2, 14, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 4, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 4, 1, by decide +kernel⟩, 1828⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, some ⟨2010, 4, 1, by decide +kernel⟩, 62⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 4, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 4, 1, by decide +kernel⟩, 558⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 4, 1, by decide +kernel⟩, true, true, .pending, some ⟨2009, 4, 1, by decide +kernel⟩, 727⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, some ⟨2009, 4, 1, by decide +kernel⟩, 56⟩,
  ⟨[some true], .original, .startedBy ⟨2015, 5, 1, by decide +kernel⟩, true, true, .pending, some ⟨2015, 5, 1, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 11, 9, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 9, by decide +kernel⟩, 148⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 10, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 2, 21, by decide +kernel⟩, true, true, .pending, some ⟨2009, 2, 21, by decide +kernel⟩, 8004⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 2, 21, by decide +kernel⟩, true, false, .pending, some ⟨2009, 2, 21, by decide +kernel⟩, 524⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 12, 31, by decide +kernel⟩, true, true, .pending, some ⟨2009, 12, 31, by decide +kernel⟩, 612⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 12, 31, by decide +kernel⟩, true, false, .pending, some ⟨2009, 12, 31, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 11, 23, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 23, by decide +kernel⟩, 632⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 11, 23, by decide +kernel⟩, true, false, .pending, some ⟨2009, 11, 23, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 12, 1, by decide +kernel⟩, true, true, .pending, some ⟨2009, 12, 1, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 7, 21, by decide +kernel⟩, true, true, .pending, some ⟨2009, 7, 21, by decide +kernel⟩, 704⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 7, 21, by decide +kernel⟩, true, false, .pending, some ⟨2009, 7, 21, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 1, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 1, by decide +kernel⟩, 56⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 4, 1, by decide +kernel⟩, true, false, .pending, some ⟨2011, 4, 1, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 10, 31, by decide +kernel⟩, true, true, .pending, some ⟨2011, 10, 31, by decide +kernel⟩, 49⟩,
  ⟨[some true], .original, .startedBy ⟨2014, 1, 1, by decide +kernel⟩, true, false, .pending, some ⟨2014, 1, 1, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .startedBy ⟨2012, 7, 6, by decide +kernel⟩, true, true, .pending, some ⟨2012, 7, 6, by decide +kernel⟩, 9⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 11, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 11, 1, by decide +kernel⟩, 68⟩,
  ⟨[some true], .original, .startedBy ⟨2015, 4, 6, by decide +kernel⟩, true, true, .pending, some ⟨2015, 4, 6, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2012, 2, 1, by decide +kernel⟩, true, false, .pending, some ⟨2012, 2, 1, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2012, 3, 1, by decide +kernel⟩, true, false, .pending, some ⟨2012, 3, 1, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 5, 24, by decide +kernel⟩, true, true, .pending, some ⟨2010, 5, 24, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 9, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 9, 1, by decide +kernel⟩, 24⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 9, 1, by decide +kernel⟩, true, false, .pending, some ⟨2010, 9, 1, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 2, 28, by decide +kernel⟩, true, true, .pending, some ⟨2011, 2, 28, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 8, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 8, 1, by decide +kernel⟩, 92⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 8, 1, by decide +kernel⟩, true, false, .pending, some ⟨2011, 8, 1, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 1, 12, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 12, by decide +kernel⟩, 5173⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 1, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 1, 1, by decide +kernel⟩, 226⟩,
  ⟨[some true], .original, .startedBy ⟨2014, 3, 31, by decide +kernel⟩, true, true, .pending, some ⟨2014, 3, 31, by decide +kernel⟩, 132⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 1, 12, by decide +kernel⟩, true, false, .pending, some ⟨2010, 1, 12, by decide +kernel⟩, 33⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 4, 6, by decide +kernel⟩, true, true, .pending, some ⟨2011, 4, 6, by decide +kernel⟩, 3830⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 4, 6, by decide +kernel⟩, true, false, .pending, some ⟨2011, 4, 6, by decide +kernel⟩, 16⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 10, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 10, 1, by decide +kernel⟩, 78⟩
] 24713 = true := by decide +kernel

example : verify snapshot .bound .changeReview [
  ⟨[some true], .original, .startedBy ⟨2012, 5, 28, by decide +kernel⟩, true, true, .pending, some ⟨2012, 5, 28, by decide +kernel⟩, 28⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 11, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 11, 1, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 4, 11, by decide +kernel⟩, true, true, .pending, some ⟨2011, 4, 11, by decide +kernel⟩, 18⟩,
  ⟨[some true], .original, .startedBy ⟨2011, 10, 31, by decide +kernel⟩, true, false, .pending, some ⟨2011, 10, 31, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 4, 6, by decide +kernel⟩, true, false, .pending, some ⟨2010, 4, 6, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .startedBy ⟨2012, 10, 8, by decide +kernel⟩, true, true, .pending, some ⟨2012, 10, 8, by decide +kernel⟩, 63⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 4, 6, by decide +kernel⟩, true, true, .pending, some ⟨2010, 4, 6, by decide +kernel⟩, 36⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 4, 12, by decide +kernel⟩, true, true, .pending, some ⟨2010, 4, 12, by decide +kernel⟩, 1360⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 4, 12, by decide +kernel⟩, true, false, .pending, some ⟨2010, 4, 12, by decide +kernel⟩, 48⟩
] 1562 = true := by decide +kernel

example : verify snapshot .bound .different [
  ⟨[some true], .original, .startedBy ⟨2010, 4, 30, by decide +kernel⟩, false, true, .different, some ⟨2010, 4, 30, by decide +kernel⟩, 16⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 11, 14, by decide +kernel⟩, false, true, .different, some ⟨2010, 11, 14, by decide +kernel⟩, 74⟩,
  ⟨[some true], .original, .startedBy ⟨2012, 10, 31, by decide +kernel⟩, false, true, .different, some ⟨2012, 10, 31, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .startedBy ⟨2015, 4, 1, by decide +kernel⟩, false, true, .different, some ⟨2015, 4, 1, by decide +kernel⟩, 1⟩
] 92 = true := by decide +kernel

example : verify snapshot .bound .matching [
  ⟨[some true], .original, .startedBy ⟨2010, 4, 30, by decide +kernel⟩, false, true, .matching, some ⟨2010, 4, 30, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .startedBy ⟨2009, 6, 17, by decide +kernel⟩, false, true, .matching, some ⟨2009, 6, 17, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .startedBy ⟨2010, 11, 14, by decide +kernel⟩, false, true, .matching, some ⟨2010, 11, 14, by decide +kernel⟩, 7⟩
] 11 = true := by decide +kernel

example : verify snapshot .exact .changeReview [
  ⟨[some true], .original, .exactStart ⟨2009, 9, 1, by decide +kernel⟩, true, true, .pending, some ⟨2009, 9, 1, by decide +kernel⟩, 729⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 2, 25, by decide +kernel⟩, true, true, .pending, some ⟨2009, 2, 25, by decide +kernel⟩, 65⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 9, 1, by decide +kernel⟩, true, false, .pending, some ⟨2009, 9, 1, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 24, by decide +kernel⟩, true, false, .pending, some ⟨2009, 7, 24, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 10, 31, by decide +kernel⟩, true, true, .pending, some ⟨2009, 10, 31, by decide +kernel⟩, 593⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 10, 31, by decide +kernel⟩, true, false, .pending, some ⟨2009, 10, 31, by decide +kernel⟩, 27⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 8, 4, by decide +kernel⟩, true, true, .pending, some ⟨2009, 8, 4, by decide +kernel⟩, 322⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 1, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 1, 1, by decide +kernel⟩, 86⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 4, 1, by decide +kernel⟩, 4294⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 8, 5, by decide +kernel⟩, true, true, .pending, some ⟨2009, 8, 5, by decide +kernel⟩, 10⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, some ⟨2010, 4, 1, by decide +kernel⟩, 2328⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 8, 4, by decide +kernel⟩, true, false, .pending, some ⟨2009, 8, 4, by decide +kernel⟩, 25⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 3, 10, by decide +kernel⟩, true, true, .pending, some ⟨2009, 3, 10, by decide +kernel⟩, 9⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 3, 10, by decide +kernel⟩, true, false, .pending, some ⟨2009, 3, 10, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 8, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 8, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 22, by decide +kernel⟩, true, true, .pending, some ⟨2009, 4, 22, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 22, by decide +kernel⟩, true, false, .pending, some ⟨2009, 4, 22, by decide +kernel⟩, 5⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 26, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 26, by decide +kernel⟩, 860⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 11, 29, by decide +kernel⟩, true, true, .pending, some ⟨2010, 11, 29, by decide +kernel⟩, 24⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 6, 16, by decide +kernel⟩, true, true, .pending, some ⟨2009, 6, 16, by decide +kernel⟩, 34⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 12, 24, by decide +kernel⟩, true, true, .pending, some ⟨2010, 12, 24, by decide +kernel⟩, 87⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 6, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 6, 1, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 26, by decide +kernel⟩, true, false, .pending, some ⟨2009, 11, 26, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 8, by decide +kernel⟩, true, false, .pending, some ⟨2009, 7, 8, by decide +kernel⟩, 11⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 14, by decide +kernel⟩, true, true, .pending, some ⟨2009, 7, 14, by decide +kernel⟩, 24⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 12, 16, by decide +kernel⟩, true, true, .pending, some ⟨2013, 12, 16, by decide +kernel⟩, 11⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 1, 19, by decide +kernel⟩, true, true, .pending, some ⟨2011, 1, 19, by decide +kernel⟩, 44⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 7, by decide +kernel⟩, true, false, .pending, some ⟨2009, 12, 7, by decide +kernel⟩, 36⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 1, 19, by decide +kernel⟩, true, false, .pending, some ⟨2011, 1, 19, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 1, by decide +kernel⟩, true, false, .pending, some ⟨2010, 1, 1, by decide +kernel⟩, 94⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 2, 14, by decide +kernel⟩, true, false, .pending, some ⟨2011, 2, 14, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 2, 14, by decide +kernel⟩, true, true, .pending, some ⟨2011, 2, 14, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 7, by decide +kernel⟩, true, true, .pending, some ⟨2009, 12, 7, by decide +kernel⟩, 114⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 13, by decide +kernel⟩, true, true, .pending, some ⟨2009, 7, 13, by decide +kernel⟩, 76⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 1, by decide +kernel⟩, 924⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 17, by decide +kernel⟩, true, true, .pending, some ⟨2009, 7, 17, by decide +kernel⟩, 304⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 17, by decide +kernel⟩, true, false, .pending, some ⟨2009, 7, 17, by decide +kernel⟩, 26⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 6, 10, by decide +kernel⟩, true, true, .pending, some ⟨2009, 6, 10, by decide +kernel⟩, 78⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 6, 10, by decide +kernel⟩, true, false, .pending, some ⟨2009, 6, 10, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 9, 2, by decide +kernel⟩, true, true, .pending, some ⟨2013, 9, 2, by decide +kernel⟩, 18⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 10, by decide +kernel⟩, true, true, .pending, some ⟨2009, 12, 10, by decide +kernel⟩, 140⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 10, by decide +kernel⟩, true, false, .pending, some ⟨2009, 12, 10, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 9, by decide +kernel⟩, true, true, .pending, some ⟨2009, 12, 9, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 3, 6, by decide +kernel⟩, true, true, .pending, some ⟨2012, 3, 6, by decide +kernel⟩, 50⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 2, 10, by decide +kernel⟩, true, false, .pending, some ⟨2012, 2, 10, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 6, 11, by decide +kernel⟩, true, true, .pending, some ⟨2011, 6, 11, by decide +kernel⟩, 16⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 9, 1, by decide +kernel⟩, true, false, .pending, some ⟨2011, 9, 1, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 9, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 9, 1, by decide +kernel⟩, 8⟩
] 11536 = true := by decide +kernel

example : verify snapshot .exact .changeReview [
  ⟨[some true], .original, .exactStart ⟨2010, 2, 9, by decide +kernel⟩, true, true, .pending, some ⟨2010, 2, 9, by decide +kernel⟩, 24⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 2, 9, by decide +kernel⟩, true, false, .pending, some ⟨2010, 2, 9, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 2, 10, by decide +kernel⟩, true, true, .pending, some ⟨2012, 2, 10, by decide +kernel⟩, 26⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 1, 21, by decide +kernel⟩, true, true, .pending, some ⟨2009, 1, 21, by decide +kernel⟩, 133⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 2, 5, by decide +kernel⟩, true, true, .pending, some ⟨2009, 2, 5, by decide +kernel⟩, 53⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 6, 1, by decide +kernel⟩, true, true, .pending, some ⟨2009, 6, 1, by decide +kernel⟩, 264⟩,
  ⟨[some true], .original, .exactStart ⟨2015, 5, 1, by decide +kernel⟩, true, true, .pending, some ⟨2015, 5, 1, by decide +kernel⟩, 23⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 2, 16, by decide +kernel⟩, true, true, .pending, some ⟨2009, 2, 16, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 3, 6, by decide +kernel⟩, true, false, .pending, some ⟨2009, 3, 6, by decide +kernel⟩, 11⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 8, 3, by decide +kernel⟩, true, true, .pending, some ⟨2009, 8, 3, by decide +kernel⟩, 54⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 3, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 3, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 15, by decide +kernel⟩, true, true, .pending, some ⟨2009, 12, 15, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 2, by decide +kernel⟩, true, false, .pending, some ⟨2009, 4, 2, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 2, by decide +kernel⟩, true, true, .pending, some ⟨2009, 7, 2, by decide +kernel⟩, 96⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 6, 1, by decide +kernel⟩, true, false, .pending, some ⟨2009, 6, 1, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 12, by decide +kernel⟩, true, true, .pending, some ⟨2009, 4, 12, by decide +kernel⟩, 10⟩,
  ⟨[some true], .original, .exactStart ⟨2016, 5, 25, by decide +kernel⟩, true, true, .pending, some ⟨2016, 5, 25, by decide +kernel⟩, 92⟩,
  ⟨[some true], .original, .exactStart ⟨2016, 5, 25, by decide +kernel⟩, true, false, .pending, some ⟨2016, 5, 25, by decide +kernel⟩, 52⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 2, 12, by decide +kernel⟩, true, true, .pending, some ⟨2009, 2, 12, by decide +kernel⟩, 72⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 21, by decide +kernel⟩, true, true, .pending, some ⟨2009, 7, 21, by decide +kernel⟩, 14466⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 21, by decide +kernel⟩, true, false, .pending, some ⟨2009, 7, 21, by decide +kernel⟩, 2291⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 13, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 13, by decide +kernel⟩, 227⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 10, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 10, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 10, by decide +kernel⟩, true, false, .pending, some ⟨2009, 11, 10, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .exactStart ⟨2014, 10, 27, by decide +kernel⟩, true, true, .pending, some ⟨2014, 10, 27, by decide +kernel⟩, 16⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 8, 8, by decide +kernel⟩, true, false, .pending, some ⟨2011, 8, 8, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 2, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 2, by decide +kernel⟩, 68⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 12, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 12, 1, by decide +kernel⟩, 60⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 9, 4, by decide +kernel⟩, true, true, .pending, some ⟨2009, 9, 4, by decide +kernel⟩, 156⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 25, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 25, by decide +kernel⟩, 56⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 12, 1, by decide +kernel⟩, true, false, .pending, some ⟨2010, 12, 1, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 9, 4, by decide +kernel⟩, true, false, .pending, some ⟨2009, 9, 4, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 3, 26, by decide +kernel⟩, true, true, .pending, some ⟨2010, 3, 26, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 1, 22, by decide +kernel⟩, true, false, .pending, some ⟨2013, 1, 22, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2014, 1, 1, by decide +kernel⟩, true, false, .pending, some ⟨2014, 1, 1, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 1, 1, by decide +kernel⟩, true, false, .pending, some ⟨2011, 1, 1, by decide +kernel⟩, 200⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 10, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 10, 1, by decide +kernel⟩, 167⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 10, 26, by decide +kernel⟩, true, true, .pending, some ⟨2009, 10, 26, by decide +kernel⟩, 244⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 10, 12, by decide +kernel⟩, true, false, .pending, some ⟨2009, 10, 12, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 10, 12, by decide +kernel⟩, true, true, .pending, some ⟨2009, 10, 12, by decide +kernel⟩, 474⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 5, 7, by decide +kernel⟩, true, true, .pending, some ⟨2010, 5, 7, by decide +kernel⟩, 112⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 5, 7, by decide +kernel⟩, true, false, .pending, some ⟨2010, 5, 7, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 3, 29, by decide +kernel⟩, true, true, .pending, some ⟨2010, 3, 29, by decide +kernel⟩, 140⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 3, 29, by decide +kernel⟩, true, false, .pending, some ⟨2010, 3, 29, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 12, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 12, by decide +kernel⟩, 4740⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 12, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 12, by decide +kernel⟩, 2925⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 12, by decide +kernel⟩, true, false, .pending, some ⟨2009, 11, 12, by decide +kernel⟩, 146⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 7, 6, by decide +kernel⟩, true, true, .pending, some ⟨2012, 7, 6, by decide +kernel⟩, 27⟩
] 27528 = true := by decide +kernel

example : verify snapshot .exact .changeReview [
  ⟨[some true], .original, .exactStart ⟨2009, 3, 12, by decide +kernel⟩, true, true, .pending, some ⟨2009, 3, 12, by decide +kernel⟩, 876⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 17, by decide +kernel⟩, true, true, .pending, some ⟨2009, 12, 17, by decide +kernel⟩, 960⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 17, by decide +kernel⟩, true, false, .pending, some ⟨2009, 12, 17, by decide +kernel⟩, 174⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 12, by decide +kernel⟩, true, false, .pending, some ⟨2010, 1, 12, by decide +kernel⟩, 795⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 25, by decide +kernel⟩, true, false, .pending, some ⟨2009, 11, 25, by decide +kernel⟩, 60⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 19, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 19, by decide +kernel⟩, 274⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 19, by decide +kernel⟩, true, false, .pending, some ⟨2010, 1, 19, by decide +kernel⟩, 34⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 2, 15, by decide +kernel⟩, true, true, .pending, some ⟨2010, 2, 15, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 2, 15, by decide +kernel⟩, true, false, .pending, some ⟨2010, 2, 15, by decide +kernel⟩, 10⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 9, 1, by decide +kernel⟩, true, true, .pending, some ⟨2012, 9, 1, by decide +kernel⟩, 58⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 9, 1, by decide +kernel⟩, true, false, .pending, some ⟨2012, 9, 1, by decide +kernel⟩, 14⟩,
  ⟨[some true], .original, .exactStart ⟨2023, 9, 26, by decide +kernel⟩, true, true, .pending, some ⟨2023, 9, 26, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 4, 6, by decide +kernel⟩, true, false, .pending, some ⟨2011, 4, 6, by decide +kernel⟩, 114⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 3, 1, by decide +kernel⟩, true, false, .pending, some ⟨2011, 3, 1, by decide +kernel⟩, 56⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 2, 28, by decide +kernel⟩, true, true, .pending, some ⟨2011, 2, 28, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 9, 30, by decide +kernel⟩, true, false, .pending, some ⟨2010, 9, 30, by decide +kernel⟩, 98⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 9, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 9, 1, by decide +kernel⟩, 44⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 4, 6, by decide +kernel⟩, true, true, .pending, some ⟨2011, 4, 6, by decide +kernel⟩, 416⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 3, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 3, 1, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 4, 1, by decide +kernel⟩, true, true, .pending, some ⟨2011, 4, 1, by decide +kernel⟩, 448⟩,
  ⟨[some true], .original, .exactStart ⟨2016, 9, 19, by decide +kernel⟩, true, true, .pending, some ⟨2016, 9, 19, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 2, 10, by decide +kernel⟩, true, false, .pending, some ⟨2010, 2, 10, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 11, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 11, 1, by decide +kernel⟩, 15⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 11, 29, by decide +kernel⟩, true, true, .pending, some ⟨2011, 11, 29, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 1, 19, by decide +kernel⟩, true, false, .pending, some ⟨2012, 1, 19, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 10, 31, by decide +kernel⟩, true, false, .pending, some ⟨2011, 10, 31, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 14, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 14, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 7, 25, by decide +kernel⟩, true, true, .pending, some ⟨2013, 7, 25, by decide +kernel⟩, 1224⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 2, 1, by decide +kernel⟩, true, true, .pending, some ⟨2010, 2, 1, by decide +kernel⟩, 673⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 2, 1, by decide +kernel⟩, true, false, .pending, some ⟨2010, 2, 1, by decide +kernel⟩, 117⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 6, by decide +kernel⟩, true, true, .pending, some ⟨2010, 4, 6, by decide +kernel⟩, 2092⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 6, by decide +kernel⟩, true, false, .pending, some ⟨2010, 4, 6, by decide +kernel⟩, 200⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 6, 27, by decide +kernel⟩, true, true, .pending, some ⟨2011, 6, 27, by decide +kernel⟩, 120⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 8, 15, by decide +kernel⟩, true, true, .pending, some ⟨2010, 8, 15, by decide +kernel⟩, 62⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 8, 15, by decide +kernel⟩, true, false, .pending, some ⟨2010, 8, 15, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 5, 28, by decide +kernel⟩, true, true, .pending, some ⟨2013, 5, 28, by decide +kernel⟩, 16⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 10, 4, by decide +kernel⟩, true, false, .pending, some ⟨2010, 10, 4, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 6, 27, by decide +kernel⟩, true, false, .pending, some ⟨2011, 6, 27, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 8, 2, by decide +kernel⟩, true, false, .pending, some ⟨2010, 8, 2, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 14, by decide +kernel⟩, true, true, .pending, some ⟨2009, 12, 14, by decide +kernel⟩, 36⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 9, 24, by decide +kernel⟩, true, true, .pending, some ⟨2012, 9, 24, by decide +kernel⟩, 30⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 11, 18, by decide +kernel⟩, true, true, .pending, some ⟨2013, 11, 18, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 9, 24, by decide +kernel⟩, true, false, .pending, some ⟨2012, 9, 24, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 10, 4, by decide +kernel⟩, true, true, .pending, some ⟨2010, 10, 4, by decide +kernel⟩, 25⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 29, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 29, by decide +kernel⟩, 389⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 1, 31, by decide +kernel⟩, true, true, .pending, some ⟨2011, 1, 31, by decide +kernel⟩, 328⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 3, 12, by decide +kernel⟩, true, true, .pending, some ⟨2010, 3, 12, by decide +kernel⟩, 56⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 25, by decide +kernel⟩, true, true, .pending, some ⟨2010, 1, 25, by decide +kernel⟩, 536⟩
] 10431 = true := by decide +kernel

example : verify snapshot .exact .changeReview [
  ⟨[some true], .original, .exactStart ⟨2010, 1, 25, by decide +kernel⟩, true, false, .pending, some ⟨2010, 1, 25, by decide +kernel⟩, 16⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 3, 15, by decide +kernel⟩, true, true, .pending, some ⟨2010, 3, 15, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 11, 6, by decide +kernel⟩, true, true, .pending, some ⟨2010, 11, 6, by decide +kernel⟩, 12⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 19, by decide +kernel⟩, true, true, .pending, some ⟨2010, 4, 19, by decide +kernel⟩, 24⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 29, by decide +kernel⟩, true, false, .pending, some ⟨2010, 1, 29, by decide +kernel⟩, 16⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 1, 31, by decide +kernel⟩, true, false, .pending, some ⟨2011, 1, 31, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 30, by decide +kernel⟩, true, true, .pending, some ⟨2009, 11, 30, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 1, by decide +kernel⟩, true, true, .pending, some ⟨2009, 4, 1, by decide +kernel⟩, 48760⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, some ⟨2009, 4, 1, by decide +kernel⟩, 8240⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 3, 26, by decide +kernel⟩, true, true, .pending, some ⟨2009, 3, 26, by decide +kernel⟩, 200⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 3, 26, by decide +kernel⟩, true, false, .pending, some ⟨2009, 3, 26, by decide +kernel⟩, 28⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 5, by decide +kernel⟩, true, true, .pending, some ⟨2010, 4, 5, by decide +kernel⟩, 36⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 7, 28, by decide +kernel⟩, true, true, .pending, some ⟨2010, 7, 28, by decide +kernel⟩, 32⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 2, by decide +kernel⟩, true, false, .pending, some ⟨2009, 7, 2, by decide +kernel⟩, 16⟩
] 57408 = true := by decide +kernel

example : verify snapshot .exact .different [
  ⟨[some true], .original, .exactStart ⟨2009, 3, 10, by decide +kernel⟩, false, true, .different, some ⟨2009, 3, 10, by decide +kernel⟩, 11⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 10, 1, by decide +kernel⟩, false, true, .different, some ⟨2009, 10, 1, by decide +kernel⟩, 33⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 6, 17, by decide +kernel⟩, false, true, .different, some ⟨2009, 6, 17, by decide +kernel⟩, 5⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 17, by decide +kernel⟩, false, true, .different, some ⟨2009, 4, 17, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 2, by decide +kernel⟩, false, true, .different, some ⟨2010, 4, 2, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 11, 14, by decide +kernel⟩, false, true, .different, some ⟨2010, 11, 14, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 9, 2, by decide +kernel⟩, false, true, .different, some ⟨2013, 9, 2, by decide +kernel⟩, 20⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 8, 8, by decide +kernel⟩, false, true, .different, some ⟨2013, 8, 8, by decide +kernel⟩, 8⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 8, 31, by decide +kernel⟩, false, true, .different, some ⟨2009, 8, 31, by decide +kernel⟩, 10⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 10, 31, by decide +kernel⟩, false, true, .different, some ⟨2012, 10, 31, by decide +kernel⟩, 6⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 3, 2, by decide +kernel⟩, false, true, .different, some ⟨2009, 3, 2, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 5, 15, by decide +kernel⟩, false, true, .different, some ⟨2012, 5, 15, by decide +kernel⟩, 36⟩,
  ⟨[some true], .original, .exactStart ⟨2015, 4, 1, by decide +kernel⟩, false, true, .different, some ⟨2015, 4, 1, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 10, 1, by decide +kernel⟩, false, true, .different, some ⟨2011, 10, 1, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 23, by decide +kernel⟩, false, true, .different, some ⟨2009, 11, 23, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 2, 10, by decide +kernel⟩, false, true, .different, some ⟨2011, 2, 10, by decide +kernel⟩, 10⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 14, by decide +kernel⟩, false, true, .different, some ⟨2009, 12, 14, by decide +kernel⟩, 30⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 3, by decide +kernel⟩, false, true, .different, some ⟨2009, 11, 3, by decide +kernel⟩, 11⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 15, by decide +kernel⟩, false, true, .different, some ⟨2009, 12, 15, by decide +kernel⟩, 9⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 2, by decide +kernel⟩, false, true, .different, some ⟨2009, 7, 2, by decide +kernel⟩, 128⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 12, by decide +kernel⟩, false, true, .different, some ⟨2010, 1, 12, by decide +kernel⟩, 54⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 12, by decide +kernel⟩, false, true, .different, some ⟨2009, 11, 12, by decide +kernel⟩, 21⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 6, by decide +kernel⟩, false, true, .different, some ⟨2010, 4, 6, by decide +kernel⟩, 108⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 5, 21, by decide +kernel⟩, false, true, .different, some ⟨2009, 5, 21, by decide +kernel⟩, 24⟩
] 546 = true := by decide +kernel

example : verify snapshot .exact .displayReview [
  ⟨[some true], .original, .exactStart ⟨2010, 4, 6, by decide +kernel⟩, false, false, .pending, some ⟨2010, 4, 6, by decide +kernel⟩, 2⟩
] 2 = true := by decide +kernel

example : verify snapshot .exact .matching [
  ⟨[some true], .original, .exactStart ⟨2009, 7, 21, by decide +kernel⟩, false, true, .matching, some ⟨2009, 7, 21, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 3, 10, by decide +kernel⟩, false, true, .matching, some ⟨2009, 3, 10, by decide +kernel⟩, 31⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 10, 1, by decide +kernel⟩, false, true, .matching, some ⟨2009, 10, 1, by decide +kernel⟩, 140⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 1, by decide +kernel⟩, false, true, .matching, some ⟨2009, 4, 1, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 6, 17, by decide +kernel⟩, false, true, .matching, some ⟨2009, 6, 17, by decide +kernel⟩, 19⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 4, 17, by decide +kernel⟩, false, true, .matching, some ⟨2009, 4, 17, by decide +kernel⟩, 2⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 6, 25, by decide +kernel⟩, false, true, .matching, some ⟨2009, 6, 25, by decide +kernel⟩, 13⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 9, 2, by decide +kernel⟩, false, true, .matching, some ⟨2013, 9, 2, by decide +kernel⟩, 38⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 10, 15, by decide +kernel⟩, false, true, .matching, some ⟨2009, 10, 15, by decide +kernel⟩, 10⟩,
  ⟨[some true], .original, .exactStart ⟨2013, 8, 8, by decide +kernel⟩, false, true, .matching, some ⟨2013, 8, 8, by decide +kernel⟩, 54⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 10, 31, by decide +kernel⟩, false, true, .matching, some ⟨2012, 10, 31, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 3, 2, by decide +kernel⟩, false, true, .matching, some ⟨2009, 3, 2, by decide +kernel⟩, 4⟩,
  ⟨[some true], .original, .exactStart ⟨2012, 5, 15, by decide +kernel⟩, false, true, .matching, some ⟨2012, 5, 15, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 14, by decide +kernel⟩, false, true, .matching, some ⟨2009, 12, 14, by decide +kernel⟩, 34⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 3, by decide +kernel⟩, false, true, .matching, some ⟨2009, 11, 3, by decide +kernel⟩, 3⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 2, 10, by decide +kernel⟩, false, true, .matching, some ⟨2011, 2, 10, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2011, 10, 1, by decide +kernel⟩, false, true, .matching, some ⟨2011, 10, 1, by decide +kernel⟩, 1⟩,
  ⟨[some true], .original, .exactStart ⟨2015, 4, 1, by decide +kernel⟩, false, true, .matching, some ⟨2015, 4, 1, by decide +kernel⟩, 5⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 15, by decide +kernel⟩, false, true, .matching, some ⟨2009, 12, 15, by decide +kernel⟩, 17⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 7, 2, by decide +kernel⟩, false, true, .matching, some ⟨2009, 7, 2, by decide +kernel⟩, 656⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 1, 12, by decide +kernel⟩, false, true, .matching, some ⟨2010, 1, 12, by decide +kernel⟩, 152⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 11, 12, by decide +kernel⟩, false, true, .matching, some ⟨2009, 11, 12, by decide +kernel⟩, 40⟩,
  ⟨[some true], .original, .exactStart ⟨2010, 4, 6, by decide +kernel⟩, false, true, .matching, some ⟨2010, 4, 6, by decide +kernel⟩, 184⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 12, 16, by decide +kernel⟩, false, true, .matching, some ⟨2009, 12, 16, by decide +kernel⟩, 20⟩,
  ⟨[some true], .original, .exactStart ⟨2009, 5, 21, by decide +kernel⟩, false, true, .matching, some ⟨2009, 5, 21, by decide +kernel⟩, 16⟩
] 1449 = true := by decide +kernel

example : verify snapshot .extentOpen .noDate [
  ⟨[none], .original, .exactStart ⟨2009, 9, 1, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[none], .original, .exactStart ⟨2009, 7, 24, by decide +kernel⟩, true, false, .pending, none, 20⟩,
  ⟨[none], .original, .exactStart ⟨2009, 10, 31, by decide +kernel⟩, true, false, .pending, none, 984⟩,
  ⟨[none], .original, .unresolved, true, false, .pending, none, 1795⟩,
  ⟨[none], .original, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, none, 803⟩,
  ⟨[none], .original, .exactStart ⟨2009, 3, 10, by decide +kernel⟩, true, false, .pending, none, 32⟩,
  ⟨[none], .original, .exactStart ⟨2009, 4, 22, by decide +kernel⟩, true, false, .pending, none, 180⟩,
  ⟨[none], .original, .exactStart ⟨2009, 7, 8, by decide +kernel⟩, true, false, .pending, none, 72⟩,
  ⟨[none], .original, .exactStart ⟨2009, 12, 7, by decide +kernel⟩, true, false, .pending, none, 76⟩,
  ⟨[none], .original, .exactStart ⟨2011, 1, 19, by decide +kernel⟩, true, false, .pending, none, 72⟩,
  ⟨[none], .original, .exactStart ⟨2010, 1, 1, by decide +kernel⟩, true, false, .pending, none, 352⟩,
  ⟨[none], .original, .exactStart ⟨2011, 2, 14, by decide +kernel⟩, true, false, .pending, none, 20⟩,
  ⟨[none], .original, .startedBy ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, none, 96⟩,
  ⟨[none], .original, .exactStart ⟨2009, 7, 17, by decide +kernel⟩, true, false, .pending, none, 128⟩,
  ⟨[none], .original, .exactStart ⟨2012, 2, 10, by decide +kernel⟩, true, false, .pending, none, 152⟩,
  ⟨[none], .original, .exactStart ⟨2011, 9, 1, by decide +kernel⟩, true, false, .pending, none, 52⟩,
  ⟨[none], .original, .exactStart ⟨2010, 2, 9, by decide +kernel⟩, true, false, .pending, none, 52⟩,
  ⟨[none], .original, .startedBy ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, none, 536⟩,
  ⟨[none], .original, .exactStart ⟨2009, 6, 1, by decide +kernel⟩, true, false, .pending, none, 32⟩,
  ⟨[none], .original, .exactStart ⟨2009, 3, 6, by decide +kernel⟩, true, false, .pending, none, 124⟩,
  ⟨[none], .asMadeOnly, .startedBy ⟨2011, 1, 31, by decide +kernel⟩, true, false, .pending, none, 64⟩,
  ⟨[none], .original, .exactStart ⟨2009, 4, 2, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[none], .original, .startedBy ⟨2009, 2, 21, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[none], .original, .startedBy ⟨2009, 12, 31, by decide +kernel⟩, true, false, .pending, none, 12⟩,
  ⟨[none], .original, .exactStart ⟨2009, 7, 21, by decide +kernel⟩, true, false, .pending, none, 4880⟩,
  ⟨[none], .original, .exactStart ⟨2009, 11, 10, by decide +kernel⟩, true, false, .pending, none, 12⟩,
  ⟨[none], .original, .exactStart ⟨2011, 8, 8, by decide +kernel⟩, true, false, .pending, none, 36⟩,
  ⟨[none], .original, .exactStart ⟨2010, 3, 29, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[none], .original, .exactStart ⟨2010, 1, 12, by decide +kernel⟩, true, false, .pending, none, 62⟩,
  ⟨[none], .original, .startedBy ⟨2011, 11, 1, by decide +kernel⟩, true, false, .pending, none, 34⟩,
  ⟨[none], .original, .exactStart ⟨2009, 11, 12, by decide +kernel⟩, true, false, .pending, none, 639⟩,
  ⟨[none], .original, .exactStart ⟨2010, 1, 19, by decide +kernel⟩, true, false, .pending, none, 108⟩,
  ⟨[none], .original, .startedBy ⟨2012, 2, 1, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[none], .ambiguous, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[none], .original, .startedBy ⟨2010, 1, 12, by decide +kernel⟩, true, false, .pending, none, 28⟩,
  ⟨[none], .original, .exactStart ⟨2012, 1, 19, by decide +kernel⟩, true, false, .pending, none, 8⟩,
  ⟨[none], .original, .startedBy ⟨2010, 4, 6, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[none], .original, .exactStart ⟨2010, 2, 10, by decide +kernel⟩, true, false, .pending, none, 36⟩,
  ⟨[none], .original, .exactStart ⟨2010, 8, 15, by decide +kernel⟩, true, false, .pending, none, 120⟩,
  ⟨[none], .original, .exactStart ⟨2010, 2, 1, by decide +kernel⟩, true, false, .pending, none, 56⟩,
  ⟨[none], .original, .exactStart ⟨2010, 10, 4, by decide +kernel⟩, true, false, .pending, none, 8⟩,
  ⟨[none], .original, .exactStart ⟨2011, 6, 27, by decide +kernel⟩, true, false, .pending, none, 12⟩,
  ⟨[none], .original, .exactStart ⟨2010, 4, 6, by decide +kernel⟩, true, false, .pending, none, 40⟩,
  ⟨[none], .original, .exactStart ⟨2010, 8, 2, by decide +kernel⟩, true, false, .pending, none, 100⟩,
  ⟨[none], .original, .exactStart ⟨2012, 9, 24, by decide +kernel⟩, true, false, .pending, none, 20⟩,
  ⟨[none], .original, .exactStart ⟨2010, 1, 29, by decide +kernel⟩, true, false, .pending, none, 20⟩,
  ⟨[none], .original, .exactStart ⟨2010, 1, 25, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[none], .original, .startedBy ⟨2010, 4, 12, by decide +kernel⟩, true, false, .pending, none, 20⟩
] 12007 = true := by decide +kernel

example : verify snapshot .extentOpen .noDate [
  ⟨[none], .original, .exactStart ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, none, 2672⟩
] 2672 = true := by decide +kernel

example : verify snapshot .identityOpen .noDate [
  ⟨[some true], .ambiguous, .unresolved, true, true, .pending, none, 16⟩,
  ⟨[some true, some true], .ambiguous, .startedBy ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, none, 1⟩,
  ⟨[some true, some true], .ambiguous, .startedBy ⟨2009, 2, 21, by decide +kernel⟩, true, false, .pending, none, 4⟩,
  ⟨[some true, some true], .ambiguous, .exactStart ⟨2009, 7, 21, by decide +kernel⟩, true, false, .pending, none, 8⟩,
  ⟨[some true, some true], .ambiguous, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some true, some true], .ambiguous, .exactStart ⟨2009, 12, 17, by decide +kernel⟩, true, false, .pending, none, 26⟩,
  ⟨[some true], .ambiguous, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, true, .pending, none, 4⟩,
  ⟨[some true], .ambiguous, .startedBy ⟨2011, 4, 6, by decide +kernel⟩, true, true, .pending, none, 4⟩,
  ⟨[some true, some true], .ambiguous, .startedBy ⟨2011, 4, 6, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[some true], .ambiguous, .exactStart ⟨2009, 4, 1, by decide +kernel⟩, true, true, .pending, none, 4⟩,
  ⟨[some true], .ambiguous, .exactStart ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, none, 4⟩,
  ⟨[some true, some true], .ambiguous, .exactStart ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, none, 4⟩,
  ⟨[some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true], .ambiguous, .exactStart ⟨2009, 7, 21, by decide +kernel⟩, true, false, .pending, none, 12⟩
] 105 = true := by decide +kernel

example : verify snapshot .laterOnly .noDate [
  ⟨[some true], .laterOnly, .unresolved, true, true, .pending, none, 47473⟩,
  ⟨[some true], .laterOnly, .unresolved, true, false, .pending, none, 1546⟩,
  ⟨[some true], .laterOnly, .unresolved, false, true, .pending, none, 4⟩,
  ⟨[some true, some true, some true, some true, some true, some true, some true], .laterOnly, .unresolved, true, false, .pending, none, 8⟩,
  ⟨[some true, some true, some true], .laterOnly, .unresolved, true, false, .pending, none, 28⟩,
  ⟨[some true, some true, some true, some true, some true], .laterOnly, .unresolved, true, false, .pending, none, 8⟩,
  ⟨[some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true, some true], .laterOnly, .unresolved, true, false, .pending, none, 8⟩,
  ⟨[some true, some true, some true, some true, some true, some true], .laterOnly, .unresolved, true, false, .pending, none, 4⟩,
  ⟨[some true, some true], .laterOnly, .unresolved, true, false, .pending, none, 102⟩
] 49181 = true := by decide +kernel

example : verify snapshot .never .noDate [
  ⟨[some true], .original, .neverStarted, true, false, .pending, none, 56⟩
] 56 = true := by decide +kernel

example : verify snapshot .outside .noDate [
  ⟨[some false], .original, .startedBy ⟨2009, 9, 1, by decide +kernel⟩, true, false, .pending, none, 15⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 9, 1, by decide +kernel⟩, true, false, .pending, none, 2190⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 2, 25, by decide +kernel⟩, true, false, .pending, none, 195⟩,
  ⟨[some false], .laterOnly, .unresolved, true, false, .pending, none, 7661⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 4, 30, by decide +kernel⟩, false, false, .pending, none, 57⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 7, 21, by decide +kernel⟩, false, false, .pending, none, 12⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 7, 24, by decide +kernel⟩, true, false, .pending, none, 6⟩,
  ⟨[some false], .original, .unresolved, true, false, .pending, none, 6423⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 10, 31, by decide +kernel⟩, true, false, .pending, none, 1860⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 8, 4, by decide +kernel⟩, true, false, .pending, none, 81⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 1, 1, by decide +kernel⟩, true, false, .pending, none, 246⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, none, 5111⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 8, 5, by decide +kernel⟩, true, false, .pending, none, 30⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 3, 10, by decide +kernel⟩, true, false, .pending, none, 30⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 3, 10, by decide +kernel⟩, false, false, .pending, none, 126⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 10, 1, by decide +kernel⟩, false, false, .pending, none, 519⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 4, 1, by decide +kernel⟩, false, false, .pending, none, 9⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 6, 17, by decide +kernel⟩, false, false, .pending, none, 72⟩,
  ⟨[some false], .original, .startedBy ⟨2009, 6, 17, by decide +kernel⟩, false, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 4, 17, by decide +kernel⟩, false, false, .pending, none, 12⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 1, 8, by decide +kernel⟩, true, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 4, 22, by decide +kernel⟩, true, false, .pending, none, 51⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 11, 26, by decide +kernel⟩, true, false, .pending, none, 2583⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 12, 24, by decide +kernel⟩, true, false, .pending, none, 495⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 11, 29, by decide +kernel⟩, true, false, .pending, none, 72⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 6, 16, by decide +kernel⟩, true, false, .pending, none, 102⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 12, 24, by decide +kernel⟩, true, false, .pending, none, 261⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 6, 1, by decide +kernel⟩, true, false, .pending, none, 12⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 6, 1, by decide +kernel⟩, true, false, .pending, none, 6⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 11, 14, by decide +kernel⟩, false, false, .pending, none, 243⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 4, 2, by decide +kernel⟩, false, false, .pending, none, 18⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 11, 14, by decide +kernel⟩, false, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 6, 25, by decide +kernel⟩, false, false, .pending, none, 39⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 11, 14, by decide +kernel⟩, true, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 7, 8, by decide +kernel⟩, true, false, .pending, none, 33⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 12, 1, by decide +kernel⟩, true, false, .pending, none, 2226⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 7, 14, by decide +kernel⟩, true, false, .pending, none, 72⟩,
  ⟨[some false], .original, .exactStart ⟨2013, 12, 16, by decide +kernel⟩, true, false, .pending, none, 33⟩,
  ⟨[some false], .original, .startedBy ⟨2013, 12, 16, by decide +kernel⟩, true, false, .pending, none, 6⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 1, 19, by decide +kernel⟩, true, false, .pending, none, 4⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 1, 19, by decide +kernel⟩, true, false, .pending, none, 56⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 12, 7, by decide +kernel⟩, true, false, .pending, none, 150⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 1, 1, by decide +kernel⟩, true, false, .pending, none, 74⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 1, 1, by decide +kernel⟩, true, false, .pending, none, 8⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 2, 14, by decide +kernel⟩, true, false, .pending, none, 10⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 2, 14, by decide +kernel⟩, true, false, .pending, none, 4⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 7, 13, by decide +kernel⟩, true, false, .pending, none, 76⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, none, 758⟩
] 32059 = true := by decide +kernel

example : verify snapshot .outside .noDate [
  ⟨[some false], .original, .exactStart ⟨2009, 7, 17, by decide +kernel⟩, true, false, .pending, none, 330⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 4, 1, by decide +kernel⟩, true, false, .pending, none, 224⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 6, 10, by decide +kernel⟩, true, false, .pending, none, 82⟩,
  ⟨[some false], .original, .exactStart ⟨2013, 9, 2, by decide +kernel⟩, false, false, .pending, none, 58⟩,
  ⟨[some false], .original, .exactStart ⟨2013, 9, 2, by decide +kernel⟩, true, false, .pending, none, 18⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 10, 15, by decide +kernel⟩, false, false, .pending, none, 10⟩,
  ⟨[some false], .original, .exactStart ⟨2013, 8, 8, by decide +kernel⟩, false, false, .pending, none, 62⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 12, 10, by decide +kernel⟩, true, false, .pending, none, 142⟩,
  ⟨[some false], .ambiguous, .unresolved, true, false, .pending, none, 12⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 12, 9, by decide +kernel⟩, true, false, .pending, none, 6⟩,
  ⟨[some false], .original, .exactStart ⟨2012, 3, 6, by decide +kernel⟩, true, false, .pending, none, 50⟩,
  ⟨[some false], .original, .exactStart ⟨2012, 2, 10, by decide +kernel⟩, true, false, .pending, none, 32⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 6, 11, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 9, 1, by decide +kernel⟩, true, false, .pending, none, 10⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 2, 9, by decide +kernel⟩, true, false, .pending, none, 28⟩,
  ⟨[some false], .original, .startedBy ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, none, 2349⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 1, 21, by decide +kernel⟩, true, false, .pending, none, 399⟩,
  ⟨[some false, some false], .ambiguous, .startedBy ⟨2009, 4, 1, by decide +kernel⟩, true, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 2, 5, by decide +kernel⟩, true, false, .pending, none, 159⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 6, 1, by decide +kernel⟩, true, false, .pending, none, 444⟩,
  ⟨[some false], .original, .exactStart ⟨2015, 5, 1, by decide +kernel⟩, true, false, .pending, none, 69⟩,
  ⟨[some false], .original, .startedBy ⟨2015, 5, 1, by decide +kernel⟩, true, false, .pending, none, 6⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 2, 16, by decide +kernel⟩, true, false, .pending, none, 12⟩,
  ⟨[some false], .original, .unresolved, false, false, .pending, none, 412⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 8, 31, by decide +kernel⟩, false, false, .pending, none, 30⟩,
  ⟨[some false], .original, .exactStart ⟨2012, 10, 31, by decide +kernel⟩, false, false, .pending, none, 21⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 3, 2, by decide +kernel⟩, false, false, .pending, none, 24⟩,
  ⟨[some false], .original, .exactStart ⟨2012, 5, 15, by decide +kernel⟩, false, false, .pending, none, 111⟩,
  ⟨[some false], .original, .startedBy ⟨2012, 10, 31, by decide +kernel⟩, false, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 3, 6, by decide +kernel⟩, true, false, .pending, none, 33⟩,
  ⟨[some false], .original, .startedBy ⟨2009, 11, 9, by decide +kernel⟩, true, false, .pending, none, 444⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 8, 3, by decide +kernel⟩, true, false, .pending, none, 162⟩,
  ⟨[some false], .original, .exactStart ⟨2015, 4, 1, by decide +kernel⟩, false, false, .pending, none, 27⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 10, 1, by decide +kernel⟩, false, false, .pending, none, 12⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 11, 23, by decide +kernel⟩, false, false, .pending, none, 6⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 2, 10, by decide +kernel⟩, false, false, .pending, none, 33⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 12, 14, by decide +kernel⟩, false, false, .pending, none, 192⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 11, 3, by decide +kernel⟩, false, false, .pending, none, 42⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 10, 1, by decide +kernel⟩, true, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 11, 3, by decide +kernel⟩, true, false, .pending, none, 3⟩,
  ⟨[some false], .original, .startedBy ⟨2015, 4, 1, by decide +kernel⟩, false, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 12, 15, by decide +kernel⟩, false, false, .pending, none, 78⟩,
  ⟨[some false], .laterOnly, .unresolved, false, false, .pending, none, 8⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 12, 15, by decide +kernel⟩, true, false, .pending, none, 24⟩,
  ⟨[some false], .asMadeOnly, .startedBy ⟨2011, 1, 31, by decide +kernel⟩, true, false, .pending, none, 417⟩,
  ⟨[some false], .asMadeOnly, .unresolved, true, false, .pending, none, 15⟩,
  ⟨[some false], .asMadeOnly, .exactStart ⟨2009, 7, 1, by decide +kernel⟩, true, false, .pending, none, 81⟩,
  ⟨[some false], .asMadeOnly, .exactStart ⟨2010, 9, 27, by decide +kernel⟩, true, false, .pending, none, 15⟩
] 6720 = true := by decide +kernel

example : verify snapshot .outside .noDate [
  ⟨[some false], .asMadeOnly, .exactStart ⟨2009, 11, 24, by decide +kernel⟩, true, false, .pending, none, 24⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 4, 2, by decide +kernel⟩, true, false, .pending, none, 6⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 7, 2, by decide +kernel⟩, false, false, .pending, none, 752⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 7, 2, by decide +kernel⟩, true, false, .pending, none, 96⟩,
  ⟨[some false], .original, .startedBy ⟨2009, 2, 21, by decide +kernel⟩, true, false, .pending, none, 36⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 4, 12, by decide +kernel⟩, true, false, .pending, none, 30⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 7, 21, by decide +kernel⟩, true, false, .pending, none, 63⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 10, 12, by decide +kernel⟩, true, false, .pending, none, 6⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 1, 12, by decide +kernel⟩, false, false, .pending, none, 186⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 1, 12, by decide +kernel⟩, true, false, .pending, none, 1427⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 1, 13, by decide +kernel⟩, true, false, .pending, none, 17⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 11, 12, by decide +kernel⟩, true, false, .pending, none, 350⟩,
  ⟨[some false], .original, .startedBy ⟨2012, 7, 6, by decide +kernel⟩, true, false, .pending, none, 3⟩,
  ⟨[some false], .original, .exactStart ⟨2012, 7, 6, by decide +kernel⟩, true, false, .pending, none, 9⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 11, 12, by decide +kernel⟩, false, false, .pending, none, 27⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 4, 6, by decide +kernel⟩, false, false, .pending, none, 294⟩,
  ⟨[some false, some false], .ambiguous, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 12, 17, by decide +kernel⟩, true, false, .pending, none, 1134⟩,
  ⟨[some false, some false], .laterOnly, .unresolved, true, false, .pending, none, 26⟩,
  ⟨[some false, some false], .ambiguous, .exactStart ⟨2009, 12, 17, by decide +kernel⟩, true, false, .pending, none, 26⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 11, 1, by decide +kernel⟩, true, false, .pending, none, 34⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 11, 25, by decide +kernel⟩, true, false, .pending, none, 88⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 1, 19, by decide +kernel⟩, true, false, .pending, none, 264⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 10, 1, by decide +kernel⟩, true, false, .pending, none, 149⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 2, 15, by decide +kernel⟩, true, false, .pending, none, 22⟩,
  ⟨[some false], .original, .startedBy ⟨2015, 4, 6, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .startedBy ⟨2012, 2, 1, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .startedBy ⟨2012, 3, 1, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 5, 24, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .exactStart ⟨2012, 9, 1, by decide +kernel⟩, true, false, .pending, none, 72⟩,
  ⟨[some false], .original, .exactStart ⟨2023, 9, 26, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 9, 1, by decide +kernel⟩, true, false, .pending, none, 26⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 4, 6, by decide +kernel⟩, true, false, .pending, none, 126⟩,
  ⟨[some false], .ambiguous, .exactStart ⟨2010, 4, 1, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 3, 1, by decide +kernel⟩, true, false, .pending, none, 62⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 2, 28, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 2, 28, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 9, 30, by decide +kernel⟩, true, false, .pending, none, 98⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 9, 1, by decide +kernel⟩, true, false, .pending, none, 40⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 8, 1, by decide +kernel⟩, true, false, .pending, none, 94⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 1, 12, by decide +kernel⟩, true, false, .pending, none, 1358⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 1, 1, by decide +kernel⟩, true, false, .pending, none, 226⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 4, 6, by decide +kernel⟩, true, false, .pending, none, 14⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 10, 1, by decide +kernel⟩, true, false, .pending, none, 78⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 4, 1, by decide +kernel⟩, true, false, .pending, none, 448⟩,
  ⟨[some false], .original, .exactStart ⟨2016, 9, 19, by decide +kernel⟩, true, false, .pending, none, 4⟩,
  ⟨[some false], .original, .startedBy ⟨2012, 5, 28, by decide +kernel⟩, true, false, .pending, none, 28⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 2, 10, by decide +kernel⟩, true, false, .pending, none, 2⟩
] 7763 = true := by decide +kernel

example : verify snapshot .outside .noDate [
  ⟨[some false], .original, .exactStart ⟨2010, 11, 1, by decide +kernel⟩, true, false, .pending, none, 5⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 11, 1, by decide +kernel⟩, true, false, .pending, none, 1⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 11, 29, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 4, 11, by decide +kernel⟩, true, false, .pending, none, 6⟩,
  ⟨[some false], .original, .exactStart ⟨2012, 1, 19, by decide +kernel⟩, true, false, .pending, none, 1⟩,
  ⟨[some false], .original, .startedBy ⟨2011, 10, 31, by decide +kernel⟩, true, false, .pending, none, 4⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 10, 31, by decide +kernel⟩, true, false, .pending, none, 1⟩,
  ⟨[some false], .original, .startedBy ⟨2010, 4, 6, by decide +kernel⟩, true, false, .pending, none, 37⟩,
  ⟨[some false], .original, .startedBy ⟨2012, 10, 8, by decide +kernel⟩, true, false, .pending, none, 49⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 1, 14, by decide +kernel⟩, true, false, .pending, none, 1⟩,
  ⟨[some false], .original, .exactStart ⟨2013, 7, 25, by decide +kernel⟩, true, false, .pending, none, 1000⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 2, 1, by decide +kernel⟩, true, false, .pending, none, 386⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 4, 6, by decide +kernel⟩, true, false, .pending, none, 828⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 6, 27, by decide +kernel⟩, true, false, .pending, none, 84⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 8, 15, by decide +kernel⟩, true, false, .pending, none, 68⟩,
  ⟨[some false], .original, .exactStart ⟨2013, 5, 28, by decide +kernel⟩, true, false, .pending, none, 16⟩,
  ⟨[some false], .original, .exactStart ⟨2009, 12, 14, by decide +kernel⟩, true, false, .pending, none, 36⟩,
  ⟨[some false], .original, .exactStart ⟨2012, 9, 24, by decide +kernel⟩, true, false, .pending, none, 32⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 8, 2, by decide +kernel⟩, true, false, .pending, none, 2⟩,
  ⟨[some false], .original, .exactStart ⟨2013, 11, 18, by decide +kernel⟩, true, false, .pending, none, 12⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 10, 4, by decide +kernel⟩, true, false, .pending, none, 23⟩,
  ⟨[some false], .original, .exactStart ⟨2011, 1, 31, by decide +kernel⟩, true, false, .pending, none, 336⟩,
  ⟨[some false], .original, .exactStart ⟨2010, 1, 29, by decide +kernel⟩, true, false, .pending, none, 27⟩
] 2957 = true := by decide +kernel

example : verify snapshot .startOpen .noDate [
  ⟨[some true], .original, .unresolved, true, false, .pending, none, 6414⟩,
  ⟨[some true], .original, .unresolved, true, true, .pending, none, 9368⟩,
  ⟨[some true], .original, .unresolved, false, true, .pending, none, 388⟩,
  ⟨[some true], .original, .unresolved, false, false, .pending, none, 28⟩
] 16198 = true := by decide +kernel

-- starts asMadeOnly
example : ([184] : List Nat).sum = 184 := by decide +kernel
-- starts bound
example : ([24713, 1562, 92, 11] : List Nat).sum = 26378 := by decide +kernel
-- starts exact
example : ([11536, 27528, 10431, 57408, 546, 2, 1449] : List Nat).sum = 108900 := by decide +kernel
-- starts extentOpen
example : ([12007, 2672] : List Nat).sum = 14679 := by decide +kernel
-- starts identityOpen
example : ([105] : List Nat).sum = 105 := by decide +kernel
-- starts laterOnly
example : ([49181] : List Nat).sum = 49181 := by decide +kernel
-- starts never
example : ([56] : List Nat).sum = 56 := by decide +kernel
-- starts outside
example : ([32059, 6720, 7763, 2957] : List Nat).sum = 49499 := by decide +kernel
-- starts startOpen
example : ([16198] : List Nat).sum = 16198 := by decide +kernel
-- starts
example : ([49499, 26378, 108900, 14679, 49181, 16198, 105, 184, 56] : List Nat).sum = 265180 := by decide +kernel
-- follow_up changeReview
example : ([24713, 1562, 11536, 27528, 10431, 57408] : List Nat).sum = 133178 := by decide +kernel
-- follow_up different
example : ([92, 546] : List Nat).sum = 638 := by decide +kernel
-- follow_up displayReview
example : ([2] : List Nat).sum = 2 := by decide +kernel
-- follow_up matching
example : ([11, 1449] : List Nat).sum = 1460 := by decide +kernel
-- follow_up noDate
example : ([184, 12007, 2672, 105, 49181, 56, 32059, 6720, 7763, 2957, 16198] : List Nat).sum = 129902 := by decide +kernel
-- follow_up
example : ([129902, 133178, 638, 1460, 2] : List Nat).sum = 265180 := by decide +kernel
-- england
example : ([6639, 3478, 6853, 30131, 13448, 5511, 37, 184, 14] : List Nat).sum = 66295 := by decide +kernel
-- wales
example : ([6847, 3478, 6853, 30129, 13426, 5511, 37, 14] : List Nat).sum = 66295 := by decide +kernel
-- scotland
example : ([6433, 25531, 3593, 11735, 2753, 16221, 15, 14] : List Nat).sum = 66295 := by decide +kernel
-- northernIreland
example : ([19792, 4130, 6239, 10572, 23109, 16, 2423, 14] : List Nat).sum = 66295 := by decide +kernel
example : 66295 * 4 = 265180 := by decide
example : 4892 + 8223 = 13115 := by decide
