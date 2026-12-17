import UKLaw.Legislation.PortsmouthHarbourSources

namespace UKLaw.PortsmouthHarbour

open Std.Time Interpretation.AppointedCommencement PortsmouthHarbourSources

private def operative (asOf : PlainDate) : Bool := (compare starts asOf).isLE

/-- The effect directed by article 69 for an identified enactment or division.
    Scope is assessed within the Order's extent. Prior force is separate. -/
def schedule2Removal (asOf : PlainDate) (item path : String) : Assessment Operation :=
  if !operative asOf then .outsideRule
  else match schedule2.find? (·.item == item) with
  | none => .outsideRule
  | some entry => match entry.scope.coverage path with
    | .entire => .established entry.operation
    | .part => .needsEvidence .subjectMatter
    | .outside => .outsideRule

inductive CouncilInstrument where
  | direction
  | byelaw
  | regulation
  | licence
  | lease
  | consent
  | otherAgreement
deriving DecidableEq, Repr

structure ExistingPortInstrument where
  kind : CouncilInstrument
  madeIssuedEnteredOrGrantedByCouncil : Finding
  relatesToPortUndertaking : Finding
  inForceImmediatelyBeforeStart : Finding
  inForceOnStartDay : Finding
deriving DecidableEq, Repr

/-- Article 31 preserves the listed classes of Council instruments
    notwithstanding the specified amendments, repeals and revocations. -/
def savedUnderArticle31 (asOf : PlainDate) (instrument : ExistingPortInstrument) : Finding :=
  if operative asOf then
    (instrument.madeIssuedEnteredOrGrantedByCouncil.and instrument.relatesToPortUndertaking).and
      (instrument.inForceImmediatelyBeforeStart.or instrument.inForceOnStartDay)
  else .ruledOut

inductive DirectionConflict where
  | councilDirectionAgainstKingsHarbourMaster
  | councilDirectionAgainstDockyardRegulation
  | kingsHarbourMasterAgainstDockyardRegulation
deriving DecidableEq, Repr

inductive DirectionPriority where
  | kingsHarbourMaster
  | dockyardRegulation
deriving DecidableEq, Repr

/-- Article 27 ranks a Council direction against the specified Dockyard
    direction or regulation. A conflict internal to the Dockyard needs
    the relevant Dockyard rules. -/
def priorityUnderArticle27 (asOf : PlainDate) (conflict : DirectionConflict) : Assessment DirectionPriority :=
  if !operative asOf then .outsideRule
  else match conflict with
  | .councilDirectionAgainstKingsHarbourMaster => .established .kingsHarbourMaster
  | .councilDirectionAgainstDockyardRegulation => .established .dockyardRegulation
  | .kingsHarbourMasterAgainstDockyardRegulation => .needsEvidence .conflictingRules

/-- The date issue in article 52(2) on the Department's reading. The further
    conditions on the exercise of section 252, expenses, liability and notice
    are case facts. Previous expenses require separate authority. -/
def wreckExpenseUnderDepartmentReading (asOf expenseIncurred : PlainDate)
    (otherArticle52Conditions : Finding) : Finding :=
  if operative expenseIncurred && (compare expenseIncurred asOf).isLE then otherArticle52Conditions else .ruledOut

theorem checkedSchedule2Coverage :
    schedule2.length = 21 ∧ (schedule2.map (·.item)).eraseDups.length = 21 ∧
    schedule2Removal (starts.addDays (-1)) "ukla/1978/7" "ukla/1978/7" = .outsideRule ∧
    schedule2Removal starts "ukla/1978/7" "ukla/1978/7" = .established .repeal ∧
    schedule2Removal starts "ukla/Eliz2/7-8/45" "ukla/Eliz2/7-8/45/section/86" = .established .repeal ∧
    schedule2Removal starts "ukla/Eliz2/7-8/45" "ukla/Eliz2/7-8/45/section/94" = .outsideRule ∧
    schedule2Removal starts "uksi/1981/1632" "uksi/1981/1632/article/1" = .needsEvidence .subjectMatter ∧
    schedule2Removal starts "uksi/1981/1632" "uksi/1981/1632/article/1/1" = .outsideRule ∧
    schedule2Removal starts "uksi/1981/1632" "uksi/1981/1632/article/3" = .established .revocation ∧
    schedule2Removal starts "ukla/Geo5/1-2/158"
      "ukla/Geo5/1-2/158/order/Portsmouth Camber Dock and Flathouse Wharf Order 1911/article/3" = .outsideRule ∧
    schedule2Removal starts "ukla/Geo5/1-2/158"
      "ukla/Geo5/1-2/158/order/Portsmouth Camber Dock and Flathouse Wharf Order 1911/article/4" = .established .repeal := by
  decide +kernel

theorem theSavingHasTwoWaysToMeetTheCutoff :
    savedUnderArticle31 starts ⟨.licence, .established, .established, .established, .ruledOut⟩ = .established ∧
    savedUnderArticle31 starts ⟨.lease, .established, .established, .ruledOut, .established⟩ = .established ∧
    savedUnderArticle31 starts ⟨.lease, .established, .established, .ruledOut, .unverified⟩ = .unverified ∧
    savedUnderArticle31 starts ⟨.lease, .established, .ruledOut, .established, .established⟩ = .ruledOut := by
  decide +kernel

theorem theDirectionAndExpenseRulesHaveDistinctScope :
    priorityUnderArticle27 starts .councilDirectionAgainstKingsHarbourMaster = .established .kingsHarbourMaster ∧
    priorityUnderArticle27 starts .councilDirectionAgainstDockyardRegulation = .established .dockyardRegulation ∧
    priorityUnderArticle27 starts .kingsHarbourMasterAgainstDockyardRegulation = .needsEvidence .conflictingRules ∧
    wreckExpenseUnderDepartmentReading starts (starts.addDays (-1)) .established = .ruledOut ∧
    wreckExpenseUnderDepartmentReading starts starts .established = .established ∧
    wreckExpenseUnderDepartmentReading starts starts .unverified = .unverified := by
  decide +kernel

end UKLaw.PortsmouthHarbour
