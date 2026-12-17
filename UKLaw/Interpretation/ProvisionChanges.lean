import UKLaw.Interpretation.ProvisionCommencement

namespace UKLaw.Interpretation.ProvisionChanges

open Std.Time ProvisionCommencement

inductive ChangeKind where
  | removal
  | replacement
  | wording
deriving DecidableEq, Repr

inductive TargetResolution where
  | exact
  | unresolved
deriving DecidableEq, Repr

inductive RecordedChange where
  | wordingChange
  | unresolvedTarget
  | conflictingDates
  | datedWholeChange
  | datedQualifiedChange
  | futureChange
  | prospectiveChange
  | noDatedChange
deriving DecidableEq, Repr

private def wholeDays (stages : List Stage) : List PlainDate :=
  (stages.filterMap fun stage =>
    if stage.qualification == .whole && !stage.additionalScope && !stage.prospective &&
        !stage.invalidDate then stage.day else none).eraseDups

/-- Read one publisher record for one unit of text. Dates and the extent of
    the recorded effect do not settle whether former wording has a saving
    or remains applicable to a different case. -/
def classify (asOf : PlainDate) (kind : ChangeKind) (target : TargetResolution)
    (stages : List Stage) : RecordedChange :=
  if kind == .wording then .wordingChange
  else if target == .unresolved then .unresolvedTarget
  else
    let readings := stages.map (recordedStageBy asOf)
    if (wholeDays stages).length > 1 || readings.contains .conflictingDate then .conflictingDates
    else if readings.contains .recordedWholeByDay then .datedWholeChange
    else if readings.any (fun reading =>
        [.recordedPartByDay, .recordedRemainderByDay, .datedQualifiedStage,
          .datedUnspecifiedScope].contains reading) then .datedQualifiedChange
    else if readings.contains .futureDatedStage then .futureChange
    else if readings.contains .undatedProspective then .prospectiveChange
    else .noDatedChange

theorem aWordEditDoesNotChangeTheWholeUnit (asOf : PlainDate) (target : TargetResolution)
    (stages : List Stage) :
    classify asOf .wording target stages = .wordingChange := rfl

theorem aWholeChangeRequiresAnExactTarget (asOf : PlainDate) (kind : ChangeKind)
    (target : TargetResolution) (stages : List Stage)
    (whole : classify asOf kind target stages = .datedWholeChange) :
    target = .exact := by
  cases target with
  | exact => rfl
  | unresolved => cases kind <;> simp [classify] at whole

inductive TextState where
  | visible
  | omitted
  | prospective
  | inactive
  | ambiguous
  | absentInWholeItem
  | notCaptured
deriving DecidableEq, Repr

structure EditionObservation where
  status : TextState
  fingerprint : Option String
  extents : List String
deriving DecidableEq, Repr

inductive EditionComparison where
  | sameText
  | textChanged
  | omissionShown
  | absentFromLaterItem
  | incomparable
deriving DecidableEq, Repr

/-- Compare the selected publication editions at the same address. This
    comparison does not reconstruct the controlling amendment or decide
    whether a printed change applies to a particular matter. -/
def compareEditions (before after : EditionObservation) : EditionComparison :=
  if before.status != .visible then .incomparable
  else if after.status == .absentInWholeItem then .absentFromLaterItem
  else if before.extents != after.extents || before.extents.isEmpty then .incomparable
  else if after.status == .omitted then .omissionShown
  else if after.status == .visible then
    match before.fingerprint, after.fingerprint with
    | some old, some new => if old == new then .sameText else .textChanged
    | _, _ => .incomparable
  else .incomparable

theorem anUncapturedFragmentDoesNotShowAnOmission (before after : EditionObservation)
    (missing : after.status = .notCaptured) : compareEditions before after = .incomparable := by
  cases before.status <;> simp [compareEditions, missing]

/-- The first coordinate is the date from which the amending Act is
    available as law. The second concerns the accounting period to which
    its wording applies. -/
structure PeriodGate where
  enactedBy : PlainDate
  firstPeriodStart : PlainDate
deriving DecidableEq, Repr

def onOrAfter (day threshold : PlainDate) : Bool := compare day threshold != .lt

def PeriodGate.applies (rule : PeriodGate) (asOf periodStart : PlainDate) : Bool :=
  onOrAfter asOf rule.enactedBy && onOrAfter periodStart rule.firstPeriodStart

theorem aRetrospectivePeriodDoesNotSupplyAnEnactment (rule : PeriodGate)
    (asOf periodStart : PlainDate) (prior : onOrAfter asOf rule.enactedBy = false) :
    rule.applies asOf periodStart = false := by simp [PeriodGate.applies, prior]

theorem sharedFirstPeriodLeavesNoEarlierCase (rule : PeriodGate) (asOf periodStart : PlainDate)
    (enacted : onOrAfter asOf rule.enactedBy = true)
    (inRegime : onOrAfter periodStart rule.firstPeriodStart = true) :
    rule.applies asOf periodStart = true := by simp [PeriodGate.applies, enacted, inRegime]

end UKLaw.Interpretation.ProvisionChanges
