-- A finding concerns the literal citation and the recorded omission date.
-- Whether the reference still takes effect is a separate legal question.

structure Citation where
  act : String
  sectionNumber : String
  subsection : Nat
  deriving DecidableEq

structure Omission where
  act : String
  sectionNumber : String
  effectiveOn : Nat

-- Dates are encoded as YYYYMMDD, so natural-number order is chronological.
def citationsToOmittedSection (onDate : Nat) (omission : Omission)
    (citations : List Citation) : List Citation :=
  citations.filter fun citation =>
    citation.act == omission.act && citation.sectionNumber == omission.sectionNumber &&
      decide (omission.effectiveOn ≤ onDate)
