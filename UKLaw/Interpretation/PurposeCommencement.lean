import UKLaw.Core

namespace UKLaw.Interpretation.PurposeCommencement

open Std.Time

/-- First applicable day within a reviewed series of appointments. An earlier
    unresolved purpose can change the answer even if a later day applies to
    all remaining purposes. -/
def firstApplicableDay (stages : List (PlainDate × Finding)) : Assessment PlainDate :=
  let applicable := stages.filterMap fun (day, scope) =>
    if scope == .established then some day else none
  let earliest := applicable.foldl (fun (found : Option PlainDate) day =>
    some (found.elim day fun old => if compare day old == .lt then day else old)) none
  let unresolved := stages.filter (·.2 == .unverified)
  match earliest with
  | none => if unresolved.isEmpty then .outsideRule else .needsEvidence .appointment
  | some day =>
    if unresolved.any (fun stage => compare stage.1 day == .lt) then .needsEvidence .earlierCommencement
    else .established day

theorem missingEarlierPurposeKeepsDateOpen (earlier later : PlainDate) (before : compare earlier later = .lt) :
    firstApplicableDay [(earlier, .unverified), (later, .established)] = .needsEvidence .earlierCommencement := by
  simp [firstApplicableDay, before]

end UKLaw.Interpretation.PurposeCommencement
