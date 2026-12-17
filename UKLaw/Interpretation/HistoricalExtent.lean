import UKLaw.Interpretation.ProvisionVersions

namespace UKLaw.Interpretation.HistoricalExtent

open AppointedCommencement (Territory)
open ProvisionVersions
open Std.Time

/-- An observation refers to a unique address in a dated, whole edition.
    The evidence reader compares the normalized clause with the original. -/
structure Observation where
  day : PlainDate
  variant : Variant
  matchingWords : Bool

/-- Only use extent for the wording displayed on the date of the edition.
    A statement of territorial extent does not itself imply commencement. -/
def observed (o : Observation) : Option (List Territory) :=
  if !o.matchingWords then none
  else
    let visible := territories.filter fun t => readIn o.variant o.day t == .displayedWording
    if !visible.isEmpty
        && territories.all (fun t => visible.contains t || readIn o.variant o.day t == .outsideExtent)
    then some visible else none

/-- Preserve every current-edition decision and discard conflicting observations. -/
def recover (hasCurrent : Bool) (observations : List Observation) : Option (List Territory) :=
  if hasCurrent then none
  else match (observations.filterMap observed).eraseDups with
    | [extent] => some extent
    | _ => none

theorem noOverride (xs : List Observation) : recover true xs = none := rfl

theorem differentWording (o : Observation) (h : o.matchingWords = false) :
    observed o = none := by simp [observed, h]

theorem conflict (a b : Observation) (x y : List Territory)
    (left : observed a = some x) (right : observed b = some y) (different : x ≠ y) :
    recover false [a, b] = none := by
  have ne : (y == x) = false := beq_eq_false_iff_ne.mpr (Ne.symm different)
  simp [recover, left, right, List.eraseDups, List.eraseDupsBy, List.eraseDupsBy.loop, ne]

theorem requiresDisplayedWording (o : Observation) (extent : List Territory)
    (h : observed o = some extent) (t : Territory) (member : t ∈ extent) :
    readIn o.variant o.day t = .displayedWording := by
  unfold observed at h
  split at h
  · contradiction
  · dsimp only at h
    split at h
    · cases h
      simpa using (List.mem_filter.mp member).2
    · contradiction

end UKLaw.Interpretation.HistoricalExtent
