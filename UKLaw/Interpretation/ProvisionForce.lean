import UKLaw.Interpretation.ProvisionVersions

namespace UKLaw.Interpretation.ProvisionForce

open AppointedCommencement (Territory)

structure TerritorialEnding where
  instant : CivilInstant
  extent : List Territory
deriving Repr

/-- Source review establishes the commencement, extent and applicable ending
    events through the stated instant. This period concerns general operation.
    Savings and the application of present or former rules to particular
    matters have their own conditions. -/
structure Period where
  commencement : CivilInstant
  extent : List Territory
  endings : List TerritorialEnding
  reviewedThrough : CivilInstant
deriving Repr

inductive Status where
  | beforeCommencement
  | operative
  | ended
deriving DecidableEq, Repr

def Period.statusAt (period : Period) (territory : Territory) (instant : CivilInstant) : Assessment Status :=
  if !period.extent.contains territory then .outsideRule
  else if compare instant period.reviewedThrough == .gt then .needsEvidence .documentDate
  else
    let endings := period.endings.filter fun ending => ending.extent.contains territory
    if endings.any (fun ending => compare ending.instant period.commencement == .lt) then
      .needsEvidence .conflictingRules
    else if compare instant period.commencement == .lt then .established .beforeCommencement
    else if endings.any (fun ending => compare ending.instant instant != .gt) then .established .ended
    else .established .operative

theorem aReviewDoesNotSettleAQueryBeyondItsDate (period : Period) (territory : Territory)
    (instant : CivilInstant) (within : territory ∈ period.extent)
    (later : compare instant period.reviewedThrough = .gt) :
    period.statusAt territory instant = .needsEvidence .documentDate := by
  simp [Period.statusAt, within, later]

end UKLaw.Interpretation.ProvisionForce
