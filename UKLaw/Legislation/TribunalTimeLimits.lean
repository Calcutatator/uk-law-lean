import UKLaw.Legislation.HolidayPaySources
import UKLaw.Core

namespace UKLaw.TribunalTimeLimits

open Std.Time

inductive Event where
  | unionDetermination | wagesPaid | employerReceivedPayment | emolumentsPaid
  | offerMade | dismissalTookEffect | remunerationDueDay | governmentDecisionCommunicated
  | timeOffTaken | timeOffDue | paymentDue | appointment | refusal
  | studyApplicationDateUnderSection63I | flexibleWorkingDateUnderSection80H
  | suspensionBegan | supplyEndedOnMaternityGrounds | employmentTerminated
  | failureOrThreat | discriminatoryAct | continuingConductEnded | failureDecidedOrDeemed
  | exerciseOfRightDue | multiDayRestOrLeaveDueToBegin | transferOccurred | transferCompleted
  | tribunalOrderMade | agencyInfringementDetrimentOrBreach | otherPersonInformedOfVacancy
  | actConductOrFailure | cessationOfEmploymentUnderSection11
deriving DecidableEq, BEq, Repr

inductive Trigger where
  | onDay (event : Event)
  | lastDayOf (event : Event)
  | minimumWageRecordsNotice
deriving DecidableEq, BEq, Repr

structure TableRow where
  table : Nat
  row : Nat
  admitted : List Trigger
deriving DecidableEq, Repr

inductive NoticeAgreement where
  | ordinaryPeriod
  | laterAgreedDay (day : PlainDate)
  | unknown

inductive Dates where
  | forOne (event : Event) (day : PlainDate)
  | forLastOf (event : Event) (dates : List PlainDate) (completeRelevantDates : Finding)
  | minimumWageNotice (received : PlainDate) (agreement : NoticeAgreement)

private def last (day : PlainDate) (others : List PlainDate) : PlainDate :=
  others.foldl (fun latest next => if (compare latest next).isLT then next else latest) day

/-- Regulation 4(2)(a) and the Schedule to S.I. 2026/954. The type of
    the complaint fixes the relevant event. A series input concerns dates
    established as relevant under the wording of that row. -/
def relevantDay (row : TableRow) : Dates → Assessment PlainDate
  | .forOne event day =>
    if row.admitted.contains (.onDay event) then .established day else .outsideRule
  | .forLastOf event dates complete =>
    if !row.admitted.contains (.lastDayOf event) then .outsideRule else
    match dates, complete with
    | first :: rest, .established => .established (last first rest)
    | _, .ruledOut => .outsideRule
    | _, _ => .needsEvidence .proceedingsCommencement
  | .minimumWageNotice received agreement =>
    if !row.admitted.contains .minimumWageRecordsNotice then .outsideRule else
    let ordinary := received.addDays 14
    match agreement with
    | .ordinaryPeriod => .established ordinary
    | .laterAgreedDay day =>
      if (compare ordinary day).isLT then .established day else .needsEvidence .proceedingsCommencement
    | .unknown => .needsEvidence .proceedingsCommencement

inductive LimitVersion where
  | earlierEnactment
  | schedule12
deriving DecidableEq, Repr

/-- Regulation 4(1). The comparison is made to the legally relevant date
    for the claim, even when the proceedings are presented later. -/
def usesSchedule12 (day : PlainDate) : Bool :=
  !(compare day HolidayPaySources.gbDeadlineChange).isLT

def limitVersion (day : PlainDate) : LimitVersion :=
  if usesSchedule12 day then .schedule12 else .earlierEnactment

def versionFor (row : TableRow) (dates : Dates) : Assessment LimitVersion :=
  (relevantDay row dates).map limitVersion

/-- Regulation 4(2)(b)–(c). The dismissal or contract history needed for a
    section 11 reference and the facts joining a series must be assessed first. -/
def otherwiseRelevantDay (section11ReferenceAfterEmploymentCeased : Bool) (dates : Dates) : Assessment PlainDate :=
  let admitted : List Trigger := if section11ReferenceAfterEmploymentCeased then
    [.onDay .cessationOfEmploymentUnderSection11]
    else [.onDay .actConductOrFailure, .lastDayOf .actConductOrFailure]
  relevantDay ⟨0, 0, admitted⟩ dates

end UKLaw.TribunalTimeLimits
