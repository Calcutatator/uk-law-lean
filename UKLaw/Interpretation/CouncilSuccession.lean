import UKLaw.Evidence

namespace UKLaw.Interpretation.CouncilSuccession

open Std.Time

structure Council where
  name : String
  areaName : String
deriving DecidableEq, Repr

structure StructuralChange where
  day : PlainDate
  predecessor : Council
  relatedSingleTierCouncils : List Council
deriving DecidableEq, Repr

inductive NamedReference where
  | council (name : String)
  | area (name : String)
deriving DecidableEq, Repr

private def NamedReference.names (r : NamedReference) (c : Council) : Bool :=
  match r with
  | .council name => name == c.name
  | .area name => name == c.areaName

private def NamedReference.forCouncil (r : NamedReference) (c : Council) : NamedReference :=
  match r with
  | .council _ => .council c.name
  | .area _ => .area c.areaName

/-- S.I. 2008/2867 reg. 3(3). The caller establishes the section 7 order,
    the relevant category of enactment and the related councils under reg. 2(2).
    The result gives the reading under this named-reference provision. -/
def substituteName (change : StructuralChange) (onDay : PlainDate)
    (coveredEnactment : Finding) (reference : NamedReference) : Assessment (List NamedReference) :=
  if compare onDay change.day == .lt || !reference.names change.predecessor then .established [reference]
  else
    match coveredEnactment with
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .applicableRegime
    | .established =>
      match change.relatedSingleTierCouncils with
      | [] => .needsEvidence .successorAuthority
      | councils => .established (councils.map reference.forCouncil)

/-- Reg. 3(4). The area of prior application remains the test even where
    the related council is responsible for a larger area. -/
def continuedArea (change : StructuralChange) (onDay : PlainDate)
    (coveredEnactment affectedByOrder appliedImmediatelyBefore : Finding) : Assessment Bool :=
  if compare onDay change.day == .lt then .outsideRule else
  match coveredEnactment.and affectedByOrder with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .applicableRegime
  | .established =>
    match appliedImmediatelyBefore with
    | .unverified => .needsEvidence .territorialApplication
    | .established => .established true
    | .ruledOut => .established false

theorem substituteNameBeforeChange (change : StructuralChange) (day : PlainDate)
    (covered : Finding) (reference : NamedReference) (earlier : compare day change.day = .lt) :
    substituteName change day covered reference = .established [reference] := by
  simp [substituteName, earlier]

theorem changeCannotExtendCoverage (change : StructuralChange) (day : PlainDate)
    (applies : (compare day change.day == .lt) = false) :
    continuedArea change day .established .established .ruledOut = .established false := by
  simp [continuedArea, applies, Finding.and]

end UKLaw.Interpretation.CouncilSuccession
