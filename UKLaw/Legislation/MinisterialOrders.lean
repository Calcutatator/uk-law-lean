import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Legislation.MinisterialOrders

open Std.Time Interpretation.AppointedCommencement

inductive Operation where
  | insertInTrustClause (clause : Nat) (afterText insertedText : String)
  | designateFurtherEducationInstitution (sectionNumber : Nat)
deriving DecidableEq, Repr

structure OriginalOrder where
  subject : String
  startDay : PlainDate
  extent : List Territory
  operation : Operation
deriving DecidableEq, Repr

/-- Read the operation stated in the original order for the identified
    institution and jurisdiction. Later effects require separate evidence. -/
def statedOperation (order : OriginalOrder) (day : PlainDate) (territory : Territory)
    (institution : String) : Assessment Operation :=
  if !(order.extent.contains territory) || institution != order.subject || compare day order.startDay == .lt then
    .outsideRule
  else .established order.operation

private def occurrences (pattern : List Char) : List Char → List Char → List (List Char × List Char)
  | _, [] => []
  | before, char :: rest =>
    let remaining := occurrences pattern (char :: before) rest
    match pattern.isPrefixOf? (char :: rest) with
    | none => remaining
    | some after => (before.reverse, after) :: remaining

/-- Apply an insertion only to the named clause with a unique occurrence
    of the specified text. The supplied text must be the controlling copy. -/
def applyInsertion (operation : Operation) (clause : Nat) (text : String) : Assessment String :=
  match operation with
  | .insertInTrustClause target afterText insertedText =>
    if clause != target then .outsideRule else
    if afterText.isEmpty then .needsEvidence .referenceContext else
    let insert := insertedText.toList
    match occurrences afterText.toList [] text.toList with
    | [(left, right)] =>
      if insert.isPrefixOf right then .needsEvidence .replacement
      else .established (String.ofList (left ++ afterText.toList ++ insert ++ right))
    | _ => .needsEvidence .referenceContext
  | .designateFurtherEducationInstitution _ => .outsideRule

end UKLaw.Legislation.MinisterialOrders
