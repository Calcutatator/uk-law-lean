import UKLaw.Interpretation.HistoricalRuleTables

namespace UKLaw.Interpretation.HistoricalRuleIdentity

open HistoricalRuleTables

structure Registration where
  year : Nat
  number : String
  reviewedTableTitles : List String
deriving DecidableEq, Repr

inductive SubjectAssessment where
  | differentNumberOrYear
  | verifiedHeading (reading : EditorialReading)
  | titleAmongNotes
  | unverifiedHeading
deriving DecidableEq, Repr

/-- A list of reviewed spellings or abbreviations ties the original rule's
    subject to the table heading. A mixed entry needs review of its notes. -/
def assess (source : Registration) (tableYear : Nat) (entry : Entry) : SubjectAssessment :=
  if source.year != tableYear || source.number != entry.number then .differentNumberOrYear
  else if source.reviewedTableTitles.contains entry.title then .verifiedHeading (annotate entry)
  else if entry.notes.any source.reviewedTableTitles.contains then .titleAmongNotes
  else .unverifiedHeading

def attributedReading : SubjectAssessment → Option EditorialReading
  | .verifiedHeading reading => some reading
  | _ => none

theorem mixedEntryNeedsNoteReview : attributedReading .titleAmongNotes = none := rfl

theorem unverifiedHeadingSuppliesNoReading : attributedReading .unverifiedHeading = none := rfl

end UKLaw.Interpretation.HistoricalRuleIdentity
