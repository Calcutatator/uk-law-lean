import UKLaw.Interpretation.ProvisionLifecycle

/-! Composition of the scope checks with the commencement clock.
The selected scope results, publication identity and legal interpretation
are evidence supplied to this model. -/
namespace UKLaw.Interpretation.AuthorityEvidence

open Std.Time ProvisionAssessment ProvisionLifecycle

structure Claim where
  day : PlainDate
  quality : ScopeQuality
  covers : Bool
deriving DecidableEq, Repr

/-- Only use dates of the requested quality. Qualified fragments do not
supply a whole date or a latest day of commencement. -/
def dates (original : Bool) (extent : TerritorialEvidence)
    (quality : ScopeQuality) (claims : List Claim) : List PlainDate :=
  if original && extent == .insidePublishedExtent && quality != .qualified then
    (claims.filterMap fun c =>
      if c.covers && c.quality == quality then some c.day else none).eraseDups
  else []

def start (cutoff : PlainDate) (original : Bool) (extent : TerritorialEvidence)
    (claims : List Claim) : StartReading :=
  readStart cutoff extent (dates original extent .whole claims)
    (dates original extent .remainder claims)

theorem noInheritedStart (cutoff : PlainDate) (claims : List Claim) :
    start cutoff false .insidePublishedExtent claims = .noWholeAuthorityLocated := rfl

theorem excludedByExtent (cutoff : PlainDate) (original : Bool) (claims : List Claim) :
    start cutoff original .outsidePublishedExtent claims = .outsidePublishedExtent := rfl

theorem noPromotion (cutoff : PlainDate) (original : Bool) (extent : TerritorialEvidence)
    (day : PlainDate) (b : Bool) (claims : List Claim) :
    start cutoff original extent (⟨day, .qualified, b⟩ :: claims) =
      start cutoff original extent claims := by
  simp [start, dates]

theorem uncovered (cutoff : PlainDate) (original : Bool) (extent : TerritorialEvidence)
    (day : PlainDate) (q : ScopeQuality) (claims : List Claim) :
    start cutoff original extent (⟨day, q, false⟩ :: claims) =
      start cutoff original extent claims := by
  simp [start, dates]

structure Comparison where
  original : Bool
  extent : TerritorialEvidence
  claims : List Claim
  whole : List PlainDate
  remainder : List PlainDate
  result : StartReading
  occurrences : Nat

def Comparison.matchesEvidence (cutoff : PlainDate) (c : Comparison) : Bool :=
  dates c.original c.extent .whole c.claims == c.whole &&
  dates c.original c.extent .remainder c.claims == c.remainder &&
  start cutoff c.original c.extent c.claims == c.result

end UKLaw.Interpretation.AuthorityEvidence
