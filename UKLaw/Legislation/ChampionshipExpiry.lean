import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Legislation.ScottishExpirySources

namespace UKLaw.Legislation.ChampionshipExpiry

open Std.Time ScottishExpirySources Interpretation.ProvisionLifecycle

structure EnforcementPurpose where
  enforcingSections2To5 : Finding
  enforcingOffencesUnderSections2To5 : Finding
deriving DecidableEq, Repr

inductive StartAuthority where
  | automatic (day : PlainDate)
  | appointed (day : PlainDate)
  | purposeUnresolved
  | needsReviewedAppointment
deriving DecidableEq, Repr

private def finalSections : List Nat := [36, 37, 38, 39, 40, 41]

/-- Section 39 and the rows in S.S.I. 2026/257. The purposes specified
    in the table restrict the appointment of sections 17 to 34. -/
def sectionStartUnderReviewedSources (sectionNumber : Nat) (purpose : EnforcementPurpose) : StartAuthority :=
  if finalSections.contains sectionNumber then .automatic (championshipAssent.addDays 1)
  else if 1 ≤ sectionNumber && sectionNumber ≤ 5 then .appointed championshipFirstOrder
  else
    let relevant :=
      if 17 ≤ sectionNumber && sectionNumber ≤ 32 then purpose.enforcingSections2To5
      else if 33 ≤ sectionNumber && sectionNumber ≤ 34 then purpose.enforcingOffencesUnderSections2To5
      else .ruledOut
    match relevant with
    | .established => .appointed championshipFirstOrder
    | .ruledOut => .needsReviewedAppointment
    | .unverified => .purposeUnresolved

def scheduleOneStart : PlainDate := championshipFirstOrder

def ordinaryEnding : DayBoundary := .onDay championshipRepealDay

inductive PublicationEvidence where
  | published (day : PlainDate)
  | unpublishedThrough (day : PlainDate)
  | unresolved
deriving DecidableEq, Repr

def PublicationEvidence.endReachedBy (evidence : PublicationEvidence) (asOf : PlainDate) : Finding :=
  match evidence with
  | .published day => (DayBoundary.endsDay day).hasEndedBy asOf
  | .unpublishedThrough day => if compare asOf day == .gt then .unverified else .ruledOut
  | .unresolved => .unverified

inductive ReviewDutyStatus where
  | needsAppointmentEvidence
  | beforeAppointment
  | ordinaryDuty
  | repealDayBoundary
  | savedDuty
  | dutyEnded
  | needsSavingEvidence
deriving DecidableEq, Repr

/-- Section 40 preserves only the section 35 duties in the stated cases.
    The completion evidence concerns all duties required by section 35;
    publication independently controls the earlier end of the saving. -/
def reviewDutyStatus (asOf : PlainDate) (section35Appointment : Option PlainDate)
    (completedByRepealDay : Finding) (publication : PublicationEvidence) : ReviewDutyStatus :=
  match section35Appointment with
  | none => .needsAppointmentEvidence
  | some day =>
    if compare day championshipRepealDay != .lt then .needsAppointmentEvidence
    else if compare asOf day == .lt then .beforeAppointment
    else match ordinaryEnding.hasEndedBy asOf with
    | .ruledOut => .ordinaryDuty
    | .unverified => .repealDayBoundary
    | .established =>
      let endReached := ((DayBoundary.onDay championshipReportDeadline).hasEndedBy asOf).or
        (publication.endReachedBy asOf)
      match completedByRepealDay.or endReached with
      | .established => .dutyEnded
      | .unverified => .needsSavingEvidence
      | .ruledOut => .savedDuty

inductive Requirement where
  | reviewOperationAndEffectiveness
  | prepareReport
  | consultChiefConstable
  | consultGlasgowCityCouncil
  | consultOthersMinistersConsiderAppropriate
  | layReportBeforeParliament
  | publishReport
deriving DecidableEq, Repr

inductive ReviewEvent where
  | championshipPeriodHasEnded
  | ministersAreUndertakingTheReview
  | reportHasBeenPrepared
deriving DecidableEq, Repr

/-- Section 35's triggers. A finding that an act is reasonably practicable
    is separate from the event that gives rise to the duty. -/
def requirementsAfter (status : ReviewDutyStatus) (event : ReviewEvent) : Assessment (List Requirement) :=
  match status with
  | .ordinaryDuty | .savedDuty =>
    .established <| match event with
    | .championshipPeriodHasEnded => [.reviewOperationAndEffectiveness, .prepareReport]
    | .ministersAreUndertakingTheReview =>
      [.consultChiefConstable, .consultGlasgowCityCouncil, .consultOthersMinistersConsiderAppropriate]
    | .reportHasBeenPrepared => [.layReportBeforeParliament, .publishReport]
  | .needsAppointmentEvidence => .needsEvidence .appointment
  | .repealDayBoundary => .needsEvidence .endingDate
  | .needsSavingEvidence => .needsEvidence .accruedMatter
  | .beforeAppointment | .dutyEnded => .outsideRule

def reportWithinCalendarDeadline (day : PlainDate) : Bool :=
  compare day championshipReportDeadline != .gt

theorem orderHasLimitedEnforcementScope :
    sectionStartUnderReviewedSources 2 ⟨.ruledOut, .ruledOut⟩ = .appointed championshipFirstOrder ∧
    sectionStartUnderReviewedSources 23 ⟨.established, .unverified⟩ = .appointed championshipFirstOrder ∧
    sectionStartUnderReviewedSources 34 ⟨.established, .unverified⟩ = .purposeUnresolved ∧
    sectionStartUnderReviewedSources 34 ⟨.established, .established⟩ = .appointed championshipFirstOrder ∧
    sectionStartUnderReviewedSources 23 ⟨.ruledOut, .ruledOut⟩ = .needsReviewedAppointment ∧
    sectionStartUnderReviewedSources 35 ⟨.established, .established⟩ = .needsReviewedAppointment ∧
    sectionStartUnderReviewedSources 40 ⟨.ruledOut, .ruledOut⟩ = .automatic ⟨2026, 2, 28, by decide +kernel⟩ := by
  decide +kernel

private def sampleAppointment := championshipRepealDay.addDays (-90)
private def samplePublication := championshipRepealDay.addDays 90

theorem savedDutyContinuesThroughDayOfPublication :
    reviewDutyStatus samplePublication (some sampleAppointment) .ruledOut (.published samplePublication) = .savedDuty ∧
    reviewDutyStatus (samplePublication.addDays 1) (some sampleAppointment) .ruledOut
      (.published samplePublication) = .dutyEnded ∧
    reviewDutyStatus (championshipReportDeadline.addDays 1) (some sampleAppointment) .unverified .unresolved =
      .dutyEnded := by
  decide +kernel

theorem repealRequiresSeparateEvidenceForTheSavedDuty :
    reviewDutyStatus championshipRepealDay (some sampleAppointment) .ruledOut .unresolved = .repealDayBoundary ∧
    reviewDutyStatus samplePublication none .ruledOut (.unpublishedThrough samplePublication) =
      .needsAppointmentEvidence ∧
    reviewDutyStatus samplePublication (some sampleAppointment) .unverified
      (.unpublishedThrough samplePublication) = .needsSavingEvidence ∧
    requirementsAfter .savedDuty .reportHasBeenPrepared =
      .established [.layReportBeforeParliament, .publishReport] ∧
    requirementsAfter .needsSavingEvidence .reportHasBeenPrepared = .needsEvidence .accruedMatter := by
  decide +kernel

end UKLaw.Legislation.ChampionshipExpiry
