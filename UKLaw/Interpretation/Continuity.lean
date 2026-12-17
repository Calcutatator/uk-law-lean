import UKLaw.Interpretation.ProvisionLifecycle

/-! Evidence for comparing two snapshots after a historical start.
There is no conclusion of continuing force. The comparison cannot see
intermediate text, individual savings or a change outside the inputs. -/
namespace UKLaw.Interpretation.Continuity

open ProvisionLifecycle

inductive Passage where
  | absent | ambiguous | different | matching
deriving DecidableEq, Repr

structure Evidence where
  displayed : Bool
  changeWithoutGeographicFilter : Bool
  passage : Passage
deriving DecidableEq, Repr

inductive Reading where
  | notSelected | changeNeedsReview | displayNeedsReview
  | passageNeedsReview | changedPassage | matchingPassages
deriving DecidableEq, Repr

def compareEvidence (ordinary : OrdinaryReading) (e : Evidence) : Reading :=
  if ordinary != .startedWithNoApplicableEndingLocated then .notSelected
  else if e.changeWithoutGeographicFilter then .changeNeedsReview
  else if !e.displayed then .displayNeedsReview
  else match e.passage with
    | .matching => .matchingPassages
    | .different => .changedPassage
    | _ => .passageNeedsReview

theorem matchingRequiresAll (o : OrdinaryReading) (e : Evidence) :
    compareEvidence o e = .matchingPassages ↔
      o = .startedWithNoApplicableEndingLocated ∧
      e.changeWithoutGeographicFilter = false ∧ e.displayed = true ∧ e.passage = .matching := by
  rcases e with ⟨d, c, p⟩
  simp only [compareEvidence]
  split
  · simp_all
  · simp_all
    cases c <;> cases d <;> cases p <;> simp

theorem omissionBlocksMatching (o : OrdinaryReading) (p : Passage) (c : Bool) :
    compareEvidence o ⟨false, c, p⟩ ≠ .matchingPassages := by
  simp [matchingRequiresAll]

theorem unfilteredChangeBlocksMatching (o : OrdinaryReading) (p : Passage) (d : Bool) :
    compareEvidence o ⟨d, true, p⟩ ≠ .matchingPassages := by
  simp [matchingRequiresAll]

end UKLaw.Interpretation.Continuity
