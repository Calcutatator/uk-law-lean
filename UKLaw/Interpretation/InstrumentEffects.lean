import UKLaw.Interpretation.ProvisionChanges
import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Interpretation.InstrumentEffects

open Std.Time ProvisionCommencement ProvisionChanges ProvisionLifecycle

inductive RemovalTarget where
  | wholeInstrument
  | individualProvision
  | unresolved
deriving DecidableEq, Repr

inductive RecordedRemoval where
  | wholeRemovalRecordedByDay
  | futureOrProspectiveRecord
  | wholeRecordNeedsReview
  | provisionRemoval
  | targetNeedsReview
deriving DecidableEq, Repr

/-- This reading concerns a recorded effect. The instrument and any savings
    still govern what the removal does to an individual legal question. -/
def readRemoval (asOf : PlainDate) (target : RemovalTarget)
    (stages : List Stage) : RecordedRemoval :=
  match target with
  | .individualProvision => .provisionRemoval
  | .unresolved => .targetNeedsReview
  | .wholeInstrument =>
    match classify asOf .removal .exact stages with
    | .datedWholeChange => .wholeRemovalRecordedByDay
    | .futureChange | .prospectiveChange => .futureOrProspectiveRecord
    | _ => .wholeRecordNeedsReview

structure ItemEvidence where
  effectsSearched : Bool
  incomingCount : Nat
  removals : List RecordedRemoval
  originalStartDay : Option PlainDate
  originalCessation : Option DayBoundary
deriving Repr

structure ItemReading where
  noIncomingRecord : Bool
  wholeRemovalRecordNeedsReview : Bool
  wholeRemovalRecorded : Bool
  originalStartAlreadyNamed : Bool
  originalCessationPassed : Finding
deriving DecidableEq, Repr

/-- This compares the specified original dates with the audit day and
    classifies the captured feed. Legal force depends on the controlling
    edition, effect authority, territory, application and savings. -/
def readItem (asOf : PlainDate) (evidence : ItemEvidence) : ItemReading :=
  { noIncomingRecord := evidence.effectsSearched && evidence.incomingCount == 0
    wholeRemovalRecordNeedsReview := evidence.removals.any
      (fun result => result == .wholeRecordNeedsReview || result == .targetNeedsReview)
    wholeRemovalRecorded := evidence.removals.contains .wholeRemovalRecordedByDay
    originalStartAlreadyNamed := evidence.originalStartDay.any (fun day => compare day asOf != .gt)
    originalCessationPassed := (evidence.originalCessation.map (·.hasEndedBy asOf)).getD .unverified }

theorem aMissingFeedDoesNotSupplyAnEmptySearch (day : PlainDate) :
    (readItem day ⟨false, 0, [], none, none⟩).noIncomingRecord = false := rfl

theorem aProvisionRemovalDoesNotEstablishWholeRemoval (day : PlainDate) (stages : List Stage) :
    readRemoval day .individualProvision stages = .provisionRemoval := rfl

theorem noCessationDayLeavesItsPassingUnverified (day : PlainDate) (searched : Bool)
    (count : Nat) (removals : List RecordedRemoval) (start : Option PlainDate) :
    (readItem day ⟨searched, count, removals, start, none⟩).originalCessationPassed = .unverified := rfl

end UKLaw.Interpretation.InstrumentEffects
