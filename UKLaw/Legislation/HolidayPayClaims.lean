import UKLaw.Legislation.HolidayPaySources
import UKLaw.Legislation.TribunalTimeLimits
import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.HolidayPayClaims

open Std.Time HolidayPaySources

inductive Route where
  | gbDeduction
  | niDeduction
  | gbWorkingTime (armedForcesServiceCase : Bool)
  | niWorkingTime (armedForcesServiceCase : Bool)
deriving DecidableEq, Repr

structure WagePayment where
  day : PlainDate
  unlawfulDeduction : Finding
deriving DecidableEq, Repr

structure SeriesEvidence where
  sufficientSimilarity : Finding
  temporalConnection : Finding

/-- *Agnew* [2023] UKSC 33 [126]–[130] and *De Mello* [2024] EAT 53
    [80]–[85]. The tribunal considers the timing and circumstances when deciding
    whether these deductions form a series. A correct intervening payment is
    skipped when finding the last deduction. -/
def lastDeduction (payments : List WagePayment) (evidence : SeriesEvidence) : Assessment PlainDate :=
  match evidence.sufficientSimilarity.and evidence.temporalConnection with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .referenceContext
  | .established =>
    if payments.any (·.unlawfulDeduction == .unverified) then .needsEvidence .subjectMatter
    else
      let deductions := payments.filter (·.unlawfulDeduction == .established)
      match deductions with
      | first :: second :: rest =>
        .established ((second :: rest).foldl (fun day payment =>
          if (compare day payment.day).isLT then payment.day else day) first.day)
      | _ => .outsideRule

/-- An established deduction takes the date of the payment from which it was
    made. The working-time route uses the date due for the particular right
    or payment in the complaint. -/
inductive Claim where
  | deductions (inNorthernIreland : Bool) (payments : List WagePayment) (series : SeriesEvidence)
  | deduction (inNorthernIreland : Bool) (payment : WagePayment)
  | gbWorkingTime (due : PlainDate) (armedForcesServiceCase : Bool)
  | niWorkingTime (due : PlainDate) (armedForcesServiceCase : Bool)

def Claim.timing : Claim → Assessment (Route × PlainDate)
  | .deductions inNI payments evidence =>
    (lastDeduction payments evidence).map (fun day => (if inNI then .niDeduction else .gbDeduction, day))
  | .deduction inNI payment =>
    match payment.unlawfulDeduction with
    | .established => .established (if inNI then .niDeduction else .gbDeduction, payment.day)
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .subjectMatter
  | .gbWorkingTime due armed => .established (.gbWorkingTime armed, due)
  | .niWorkingTime due armed => .established (.niWorkingTime armed, due)

/-- Schedule 12 to the 2025 Act, commenced with the transitional rule in
    S.I. 2026/954 regulations 3–4 and Schedule tables 1 and 2. -/
def primaryMonths (route : Route) (relevantDay : PlainDate) : Nat :=
  match route with
  | .gbDeduction => if TribunalTimeLimits.usesSchedule12 relevantDay then longMonths else shortMonths
  | .niDeduction => shortMonths
  | .gbWorkingTime armed =>
    if armed || TribunalTimeLimits.usesSchedule12 relevantDay then longMonths else shortMonths
  | .niWorkingTime armed => if armed then longMonths else shortMonths

/-- A period beginning with the relevant date includes that date. Where the
    last month has no corresponding day, use its last day. -/
def lastDayBeginningWith (day : PlainDate) (months : Nat) : PlainDate :=
  Interpretation.Periods.lastDayBeginningWith day months

inductive Conciliation where
  | noApplicableExtension
  | establishedDates (dayA dayB : PlainDate)
  | unresolved
deriving DecidableEq, Repr

/-- The first qualifying notification and certificate are taken as evidence.
    For a notification during the primary period, first stop the clock, then
    apply the one-month minimum. See *Haque* UKEAT/0180/17/JOJ, ERA s. 207B,
    WTR reg. 30B, ERO art. 249B and NI WTR reg. 44A. -/
def adjustedLastDay (start ordinaryLastDay : PlainDate) : Conciliation → Assessment PlainDate
  | .noApplicableExtension => .established ordinaryLastDay
  | .unresolved => .needsEvidence .proceedingsCommencement
  | .establishedDates dayA dayB =>
    if (compare dayA start).isLT || (compare dayB dayA).isLT then .needsEvidence .proceedingsCommencement
    else if (compare ordinaryLastDay dayA).isLT then .established ordinaryLastDay
    else
      let paused := Day.Offset.ofInt (dayB.toEpochDay.val - dayA.toEpochDay.val)
      let stoppedClock := ordinaryLastDay.addDays paused
      let minimum := dayB.addMonthsClip 1
      .established (if (compare stoppedClock minimum).isLT then minimum else stoppedClock)

def Claim.lastDay (claim : Claim) (conciliation : Conciliation) : Assessment PlainDate :=
  claim.timing.andThen fun (route, day) =>
    adjustedLastDay day (lastDayBeginningWith day (primaryMonths route day)) conciliation

inductive Filing where
  | withinTime
  | mayConsiderLate
  | outOfTime
  | lateDiscretionUnresolved
deriving DecidableEq, Repr

/-- The reasonable-practicability exception concerns the deadline as extended
    by conciliation. The tribunal's discretion and other filing conditions
    remain distinct from the ordinary date comparison. -/
def assessFiling (claim : Claim) (filed : PlainDate) (conciliation : Conciliation)
    (inTimeNotReasonablyPracticable furtherDelayReasonable : Finding) : Assessment Filing :=
  claim.timing.andThen fun (_, start) =>
    if (compare filed start).isLT then .needsEvidence .proceedingsCommencement else
    (claim.lastDay conciliation).map fun deadline =>
      if !(compare deadline filed).isLT then .withinTime
      else match inTimeNotReasonablyPracticable.and furtherDelayReasonable with
        | .established => .mayConsiderLate
        | .ruledOut => .outOfTime
        | .unverified => .lateDiscretionUnresolved

/-- The two-year backstop applies to deduction claims under ERA s. 23
    presented on or after 1 July 2015, subject to s. 23(4B). A deduction at
    the calendar boundary uses the reviewed reading of the inclusive period. -/
def passesTwoYearBackstop (route : Route) (filed paid : PlainDate)
    (excludedKindOfWages boundaryInPeriod : Finding) : Finding :=
  if (compare filed paid).isLT then .ruledOut
  else if route != .gbDeduction || (compare filed backstopAppliesToClaimsFrom).isLT then .established
  else
    let boundary := filed.addYearsClip (-2)
    let within := match compare paid boundary with
      | .lt => Finding.ruledOut
      | .eq => boundaryInPeriod
      | .gt => Finding.established
    excludedKindOfWages.or within

private def sept30 : PlainDate := ⟨2026, 9, 30, by decide +kernel⟩
private def oct1 : PlainDate := ⟨2026, 10, 1, by decide +kernel⟩
private def goodSeries : SeriesEvidence := ⟨.established, .established⟩
private def may1 : PlainDate := ⟨2026, 5, 1, by decide +kernel⟩
private def nov1 : PlainDate := ⟨2026, 11, 1, by decide +kernel⟩

theorem aLinkedSeriesCrossingOctoberUsesItsLastDeduction :
    let pre := Claim.deductions false [⟨may1, .established⟩, ⟨sept30, .established⟩, ⟨oct1, .ruledOut⟩] goodSeries
    let post := Claim.deductions false [⟨may1, .established⟩, ⟨oct1, .established⟩, ⟨nov1, .ruledOut⟩] goodSeries
    pre.lastDay .noApplicableExtension = .established ⟨2026, 12, 29, by decide +kernel⟩ ∧
    post.lastDay .noApplicableExtension = .established ⟨2027, 3, 31, by decide +kernel⟩ := by
  decide +kernel

theorem northernIrelandAndSeparateWorkingTimeComplaints :
    (Claim.deductions true [⟨oct1, .established⟩, ⟨may1, .established⟩] goodSeries).lastDay .noApplicableExtension =
      .established ⟨2026, 12, 31, by decide +kernel⟩ ∧
    primaryMonths (.gbWorkingTime false) sept30 = 3 ∧ primaryMonths (.gbWorkingTime true) sept30 = 6 ∧
    primaryMonths (.gbWorkingTime false) oct1 = 6 ∧ primaryMonths (.niWorkingTime false) oct1 = 3 := by
  decide +kernel

theorem reviewOfTheConnectionRemainsNecessary :
    lastDeduction [⟨may1, .established⟩, ⟨oct1, .established⟩] ⟨.established, .unverified⟩ =
      .needsEvidence .referenceContext ∧
    lastDeduction [⟨may1, .established⟩, ⟨oct1, .ruledOut⟩] goodSeries = .outsideRule := by
  decide +kernel

theorem aShortFinalMonthAndAThreeMonthCalendarPeriod :
    lastDayBeginningWith ⟨2026, 1, 31, by decide +kernel⟩ 3 = ⟨2026, 4, 30, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2026, 4, 30, by decide +kernel⟩ 3 = ⟨2026, 7, 29, by decide +kernel⟩ := by
  decide +kernel

theorem stopClockAndMinimumMonthDoNotReviveAnExpiredLimit :
    let endDay : PlainDate := ⟨2026, 12, 31, by decide +kernel⟩
    let january10 : PlainDate := ⟨2027, 1, 10, by decide +kernel⟩
    let january1 : PlainDate := ⟨2027, 1, 1, by decide +kernel⟩
    adjustedLastDay oct1 endDay (.establishedDates endDay january10) =
      .established ⟨2027, 2, 10, by decide +kernel⟩ ∧
    adjustedLastDay oct1 endDay (.establishedDates january1 january10) = .established endDay ∧
    adjustedLastDay oct1 endDay (.establishedDates nov1 ⟨2026, 11, 11, by decide +kernel⟩) =
      .established january10 := by
  decide +kernel

theorem deadlineAndLookbackApplySeparately :
    let filed : PlainDate := ⟨2027, 2, 1, by decide +kernel⟩
    let oldPay : PlainDate := ⟨2024, 3, 1, by decide +kernel⟩
    let claim := Claim.deductions false [⟨oldPay, .established⟩, ⟨oct1, .established⟩] goodSeries
    assessFiling claim filed .noApplicableExtension .unverified .unverified = .established .withinTime ∧
    passesTwoYearBackstop .gbDeduction filed oldPay .ruledOut .unverified = .ruledOut ∧
    passesTwoYearBackstop .niDeduction filed oldPay .ruledOut .unverified = .established ∧
    passesTwoYearBackstop .gbDeduction filed oldPay .established .unverified = .established := by
  decide +kernel

end UKLaw.HolidayPayClaims
