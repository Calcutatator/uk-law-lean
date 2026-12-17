import UKLaw.Interpretation.HistoricalRuleTables

namespace UKLaw.Interpretation.HistoricalRuleRegister

open HistoricalRuleTables

structure RuleNumber where
  year : Nat
  number : String
deriving DecidableEq, BEq, Repr

inductive YearRelation where
  | sameRule | earlierYear | sameYear | laterYear
deriving DecidableEq, Repr

/-- Year and rule number can identify an editorial self-reference.
    Comparing years leaves the sequence of different rules within a
    year open, as does the table's omission of operative dates. -/
def yearRelation (subject cited : RuleNumber) : YearRelation :=
  if subject.year == cited.year && subject.number == cited.number then .sameRule
  else
    match compare cited.year subject.year with
    | .lt => .earlierYear
    | .eq => .sameYear
    | .gt => .laterYear

/-- Determine whether the cited numbers appear in a captured annual
    register. Both input lists must be in strictly increasing order. -/
def annualMembership (numbers queries : List String) : List Bool :=
  let entries := numbers.map fun number => Entry.mk number "" false []
  (orderedReadings (some entries) queries).map (· != .unmatchedNumber)

theorem differentNumbersInSameYear (first second : String) (different : (first == second) = false) :
    yearRelation ⟨1996, first⟩ ⟨1996, second⟩ = .sameYear := by
  simp [yearRelation, different]

end UKLaw.Interpretation.HistoricalRuleRegister
