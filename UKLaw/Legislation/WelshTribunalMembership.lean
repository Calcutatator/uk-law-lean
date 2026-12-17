import UKLaw.Legislation.EntryAndTribunalSources
import UKLaw.Evidence

namespace UKLaw.Legislation.WelshTribunalMembership

open Std.Time EntryAndTribunalSources

def starts : PlainDate := welshTribunalAssent.addDays 1

def reportLastDay : PlainDate := starts.addMonthsClip (Month.Offset.ofNat reportDueMonths)

def titles : List String := [tribunalEnglishTitle, tribunalWelshTitle]

/-- The new definition in Schedule 2 paragraph 1(2) of the 1983 Act.
    The input is full registration within the meaning of the Medical Act 1983. -/
def registeredPractitionerForMedicalMembership (day : PlainDate) (fullyRegistered : Finding) : Finding :=
  if compare day starts == .lt then .unverified else fullyRegistered

def meetsRegistrationAndAppointmentRequirements (day : PlainDate)
    (fullyRegistered appointedByLordChancellor : Finding) : Finding :=
  (registeredPractitionerForMedicalMembership day fullyRegistered).and appointedByLordChancellor

/-- Paragraph 1(3) removes the absence of a licence as a ground of invalidity
    for an earlier appointment or membership during the period in question. -/
def priorAbsenceOfLicenceProtected (asOf absentOn : PlainDate)
    (appointedAsMedicalMember lackedLicenceOnThatDay : Finding) : Finding :=
  if compare asOf starts == .lt || compare absentOn starts != .lt then .ruledOut
  else appointedAsMedicalMember.and lackedLicenceOnThatDay

/-- Section 2(1) concerns the President's training arrangements for medical
    members of this tribunal who lack a licence to practise. -/
def reviewSubject (medicalMember holdsLicence : Finding) : Finding :=
  medicalMember.and holdsLicence.not

inductive WelshMinistersDuty where
  | reviewPresidentsTrainingArrangements
  | publishReviewReportBy (day : PlainDate)
deriving DecidableEq, Repr

def dutiesOn (day : PlainDate) : List WelshMinistersDuty :=
  if compare day starts == .lt then []
  else [.reviewPresidentsTrainingArrangements, .publishReviewReportBy reportLastDay]

inductive Publication where
  | unknown
  | confirmedUnpublishedByReviewDay
  | reportPublished (day : PlainDate)
deriving DecidableEq, Repr

inductive ReportReading where
  | dutyNotCommenced
  | withinPublicationWindow
  | timelyPublication
  | latePublication
  | missedDeadline
  | publicationUnverified
  | dateNeedsReview
deriving DecidableEq, Repr

/-- Section 2(2) requires the Welsh Ministers to publish the report of the
    statutory review. The evidence identifies publication of that report. -/
def assessReport (asOf : PlainDate) (publication : Publication) : ReportReading :=
  if compare asOf starts == .lt then .dutyNotCommenced
  else match publication with
  | .unknown => .publicationUnverified
  | .confirmedUnpublishedByReviewDay =>
    if compare asOf reportLastDay == .gt then .missedDeadline else .withinPublicationWindow
  | .reportPublished day =>
    if compare day starts == .lt || compare day asOf == .gt then .dateNeedsReview
    else if compare day reportLastDay == .gt then .latePublication else .timelyPublication

theorem commencementAndReportDeadline :
    starts = ⟨2026, 1, 22, by decide +kernel⟩ ∧
    reportLastDay = ⟨2027, 1, 22, by decide +kernel⟩ := by
  decide +kernel

theorem registrationAppointmentAndEarlierLicence :
    meetsRegistrationAndAppointmentRequirements starts .established .established = .established ∧
    meetsRegistrationAndAppointmentRequirements starts .ruledOut .established = .ruledOut ∧
    meetsRegistrationAndAppointmentRequirements starts .established .unverified = .unverified ∧
    priorAbsenceOfLicenceProtected starts (starts.addDays (-1)) .established .established = .established ∧
    priorAbsenceOfLicenceProtected starts starts .established .established = .ruledOut := by
  decide +kernel

theorem reviewCohortAndReportBoundaries :
    reviewSubject .established .ruledOut = .established ∧
    reviewSubject .established .unverified = .unverified ∧
    dutiesOn (starts.addDays (-1)) = [] ∧
    dutiesOn starts = [.reviewPresidentsTrainingArrangements, .publishReviewReportBy reportLastDay] ∧
    assessReport reportLastDay (.reportPublished reportLastDay) = .timelyPublication ∧
    assessReport (reportLastDay.addDays 1) (.reportPublished (reportLastDay.addDays 1)) = .latePublication ∧
    assessReport (reportLastDay.addDays 1) .confirmedUnpublishedByReviewDay = .missedDeadline ∧
    assessReport (reportLastDay.addDays 1) .unknown = .publicationUnverified := by
  decide +kernel

end UKLaw.Legislation.WelshTribunalMembership
