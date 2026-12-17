import UKLaw.Interpretation.TransitoryPeriod

namespace UKLaw.Legislation.PensionSchemesSunsets

open Std.Time Interpretation.TransitoryPeriod

def assent : PlainDate := ⟨2026, 4, 29, by decide +kernel⟩
def earliestScaleAppointment : PlainDate := ⟨2030, 1, 1, by decide +kernel⟩
def assetAppointmentLastDay : PlainDate := ⟨2032, 12, 31, by decide +kernel⟩
def assetRepealLastDay : PlainDate := ⟨2035, 12, 31, by decide +kernel⟩
def reportMonths : Nat := 12

def consolidationReportLastDay : PlainDate :=
  (assent.addMonthsClip (Month.Offset.ofNat reportMonths)).addDays (-1)

/-- Sections 40(12) and 133(4)(c)(i) of the 2026 Act insert and commence
    Pensions Act 2008 section 28K. Its calendar period begins on that day. -/
def reportPublishedWithinPeriod (published : PlainDate) : Bool :=
  compare published assent != .lt && compare published consolidationReportLastDay != .gt

inductive SupportingRegulator where
  | pensionsRegulator
  | financialConductAuthority
deriving DecidableEq, Repr

/-- Section 28K(3) requires the named regulators to provide information or
    assistance required by the Secretary of State for the statutory report. -/
def dutyToAssistReport (asOf : PlainDate) (_regulator : SupportingRegulator)
    (requiredBySecretaryOfStateForReport : Finding) : Finding :=
  if compare asOf assent == .lt then .ruledOut else requiredBySecretaryOfStateForReport

inductive ScaleInsertion where
  | masterTrustConditionOne
  | groupPersonalPensionConditionUnder26_7A
  | otherRelatedProvision
deriving DecidableEq, Repr

/-- This checks the date restriction imposed by section 133(5). A permitted
    date still needs to be appointed under the enabling power. -/
def passesScaleDateLimit (insertion : ScaleInsertion) (appointed : PlainDate) : Bool :=
  match insertion with
  | .masterTrustConditionOne | .groupPersonalPensionConditionUnder26_7A =>
    compare appointed earliestScaleAppointment != .lt
  | .otherRelatedProvision => true

inductive AssetInsertionReading where
  | beforeEndOf2032
  | repealForTheTwoUncommencedInsertions
  | bothInsertionsCommencedByTheDeadline
  | commencementEvidenceIncomplete
  | partialCommencementNeedsConstruction
deriving DecidableEq, Repr

/-- Section 133(6) concerns two specified insertions. If only one of them
    began by the deadline, assessing the consequence requires a reading
    of the conjunction in the statutory condition. -/
def assetInsertionsAt2032End (asOf : PlainDate)
    (masterTrustAllocation groupPersonalAllocation : FullCommencement) : AssetInsertionReading :=
  if compare asOf assetAppointmentLastDay != .gt then .beforeEndOf2032
  else
    match masterTrustAllocation.occurredBy assetAppointmentLastDay,
          groupPersonalAllocation.occurredBy assetAppointmentLastDay with
    | .ruledOut, .ruledOut => .repealForTheTwoUncommencedInsertions
    | .established, .established => .bothInsertionsCommencedByTheDeadline
    | .established, .ruledOut | .ruledOut, .established => .partialCommencementNeedsConstruction
    | _, _ => .commencementEvidenceIncomplete

inductive NamedRepealReading where
  | beforeScheduledEnding
  | endedUnderReviewedRule
  | needsCommencementEvidence
  | commencementAfterEndingNeedsReview
deriving DecidableEq, Repr

/-- The specifically named words and provisions under section 40(17)–(19)
    use the end of 2035. The reader supplies the commencement of those
    provisions of section 40 and separately checks any savings. -/
def namedRepealAt2035End (asOf : PlainDate) (repealRuleAppointment : Option PlainDate) : NamedRepealReading :=
  if compare asOf assetRepealLastDay != .gt then .beforeScheduledEnding
  else match repealRuleAppointment with
  | none => .needsCommencementEvidence
  | some day =>
    if compare day assetRepealLastDay != .gt then .endedUnderReviewedRule
    else .commencementAfterEndingNeedsReview

inductive ReliefEnding where
  | firstDayAfterTerm (date : PlainDate)
  | commencementDatesNeedReview
  | differentDatesNeedConstruction
  | anniversaryNeedsReview
deriving DecidableEq, Repr

/-- Section 40(16) has a separate five-year term running from the
    commencement of the two named transition-pathway provisions. -/
def transitionPathwayEnding (masterTrustRelief groupPersonalRelief : Option PlainDate) : ReliefEnding :=
  match masterTrustRelief, groupPersonalRelief with
  | some first, some second =>
    if first != second then .differentDatesNeedConstruction
    else
      let endDate := first.addYearsClip 5
      if endDate.day == first.day then .firstDayAfterTerm endDate else .anniversaryNeedsReview
  | _, _ => .commencementDatesNeedReview

theorem publicationDeadlineBeginsWithAssentDay :
    consolidationReportLastDay = ⟨2027, 4, 28, by decide +kernel⟩ ∧
    reportPublishedWithinPeriod consolidationReportLastDay = true ∧
    reportPublishedWithinPeriod (consolidationReportLastDay.addDays 1) = false ∧
    dutyToAssistReport assent .financialConductAuthority .established = .established := by
  decide +kernel

theorem namedScaleInsertionUsesTheLaterLimit :
    passesScaleDateLimit .masterTrustConditionOne (earliestScaleAppointment.addDays (-1)) = false ∧
    passesScaleDateLimit .groupPersonalPensionConditionUnder26_7A earliestScaleAppointment = true ∧
    passesScaleDateLimit .otherRelatedProvision (earliestScaleAppointment.addDays (-1)) = true := by
  decide +kernel

theorem appointmentReportAndRepealUseDifferentTriggers :
    assetInsertionsAt2032End (assetAppointmentLastDay.addDays 1)
      (.incompleteThrough assetAppointmentLastDay) (.incompleteThrough assetAppointmentLastDay) =
        .repealForTheTwoUncommencedInsertions ∧
    assetInsertionsAt2032End (assetAppointmentLastDay.addDays 1)
      (.onDay assetAppointmentLastDay) (.incompleteThrough assetAppointmentLastDay) =
        .partialCommencementNeedsConstruction ∧
    namedRepealAt2035End (assetRepealLastDay.addDays 1) none = .needsCommencementEvidence ∧
    transitionPathwayEnding (some earliestScaleAppointment) (some earliestScaleAppointment) =
      .firstDayAfterTerm ⟨2035, 1, 1, by decide +kernel⟩ := by
  decide +kernel

end UKLaw.Legislation.PensionSchemesSunsets
