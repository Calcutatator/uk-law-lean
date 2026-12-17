import UKLaw.Core

namespace UKLaw.Interpretation.ProvisionCommencement

open Std.Time

inductive Qualification where
  | whole
  | partly
  | remainder
  | qualified
  | unspecified
deriving DecidableEq, Repr

/-- A commencement stage recorded by the official publisher. Dates represent
    days of recorded commencement. A time on that day and the continuing legal
    effect of the provision require separate evidence. -/
structure Stage where
  day : Option PlainDate
  invalidDate : Bool
  prospective : Bool
  qualification : Qualification
  additionalScope : Bool
deriving DecidableEq, Repr

inductive RecordedStage where
  | conflictingDate
  | undatedProspective
  | missingDate
  | futureDatedStage
  | recordedWholeByDay
  | recordedPartByDay
  | recordedRemainderByDay
  | datedQualifiedStage
  | datedUnspecifiedScope
deriving DecidableEq, Repr

/-- Interpret the structured date and qualification of a single record.
    A publisher's `Applied` flag is deliberately absent. A commencement record
    and an edition's incorporation of the editorial effect are separate facts.
    A whole stage concerns only the unit described by the source record. -/
def recordedStageBy (asOf : PlainDate) (stage : Stage) : RecordedStage :=
  if stage.invalidDate || (stage.prospective && stage.day.isSome) then .conflictingDate
  else match stage.day with
  | none => if stage.prospective then .undatedProspective else .missingDate
  | some day =>
    if compare day asOf == .gt then .futureDatedStage
    else if stage.additionalScope then .datedQualifiedStage
    else match stage.qualification with
      | .whole => .recordedWholeByDay
      | .partly => .recordedPartByDay
      | .remainder => .recordedRemainderByDay
      | .qualified => .datedQualifiedStage
      | .unspecified => .datedUnspecifiedScope

theorem undatedStageCannotBeRecordedWhole (asOf : PlainDate) (stage : Stage)
    (missing : stage.day = none) : recordedStageBy asOf stage ≠ .recordedWholeByDay := by
  cases stage with
  | mk day invalid prospective qualification scope =>
    change day = none at missing
    subst day
    cases invalid <;> cases prospective <;> simp [recordedStageBy]

end UKLaw.Interpretation.ProvisionCommencement
