import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Legislation.CareCharging

open Std.Time Interpretation.ProvisionLifecycle

structure ChargingDates where
  regulationMaking : PlainDate
  ordinaryCharging : PlainDate
  capAppointment : Option PlainDate
  reviewedThrough : PlainDate
deriving DecidableEq, Repr

inductive ChargingRule where
  | ordinaryCharging
  | regulationsForOrdinaryRegime
  | capOnCareCosts
deriving DecidableEq, Repr

/-- Care Act 2014 s. 127 and S.I. 2014/2473 and 2015/993. The first
    appointment covers specified regulation-making purposes. The later
    order appoints the ordinary charging powers and excludes s. 14(2). -/
def reviewedStart (dates : ChargingDates) (rule : ChargingRule) (asOf : PlainDate) : StartReading :=
  if compare asOf dates.reviewedThrough == .gt then .noWholeAuthorityLocated else
  let days := match rule with
    | .ordinaryCharging => [dates.ordinaryCharging]
    | .regulationsForOrdinaryRegime => [dates.regulationMaking]
    | .capOnCareCosts => dates.capAppointment.toList
  readStart asOf .insidePublishedExtent days []

inductive ContributionScope where
  | careAndSupportCosts
  | dailyLivingCosts
deriving DecidableEq, Repr

/-- Care Act 2014 s. 17(8) and the transitory reading in S.I. 2014/2473
    art. 7(2). The caller establishes that the high-resources regulations
    apply. The result identifies the costs referred to by the subsection. -/
def contributionScope (dates : ChargingDates) (asOf : PlainDate)
    (accruedCostsExceedCap : Finding) : Assessment ContributionScope :=
  if compare asOf dates.reviewedThrough == .gt then .needsEvidence .documentDate
  else if compare asOf dates.ordinaryCharging == .lt then .outsideRule
  else match reviewedStart dates .capOnCareCosts asOf with
    | .wholeStarted _ => match accruedCostsExceedCap with
      | .established => .established .dailyLivingCosts
      | .ruledOut => .established .careAndSupportCosts
      | .unverified => .needsEvidence .accruedMatter
    | _ => .established .careAndSupportCosts

structure EmergencyDates where
  starts : PlainDate
  expiryDay : PlainDate
  reviewedThrough : PlainDate
deriving DecidableEq, Repr

private def coveredEmergencyDay (dates : EmergencyDates) (day : PlainDate) (coveredCare : Finding) : Finding :=
  if compare day dates.reviewedThrough == .gt then .unverified
  else if compare day dates.starts == .lt then .ruledOut
  else match (DayBoundary.onDay dates.expiryDay).hasEndedBy day with
    | .established => .ruledOut
    | .unverified => coveredCare.and .unverified
    | .ruledOut => coveredCare

/-- Coronavirus Act 2020 Sch. 12 para. 3(1). The dispensation from the
    ordinary financial-assessment duties is tied to the emergency period. -/
def generalDispensation (dates : EmergencyDates) (day : PlainDate) (englishAuthority : Finding) : Finding :=
  coveredEmergencyDay dates day englishAuthority

inductive AssessmentGate where
  | assessmentConditionSatisfied
  | chargePrecludedWithoutAssessment
deriving DecidableEq, Repr

/-- Sch. 12 para. 3(2)–(3), preserved by s. 89(2)(r). The service day
    supplies the temporal condition. The charge may be considered later.
    `coveredCare` concerns whether the relevant para. 4, 5, 6 or 9 applied. -/
def savedAssessmentGate (dates : EmergencyDates) (service charge : PlainDate)
    (coveredCare assessedUnderSection17 : Finding) : Assessment AssessmentGate :=
  if compare charge dates.reviewedThrough == .gt then .needsEvidence .documentDate
  else if compare charge service == .lt then .outsideRule
  else match coveredEmergencyDay dates service coveredCare with
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .applicableRegime
    | .established =>
      match assessedUnderSection17 with
      | .established => .established .assessmentConditionSatisfied
      | .ruledOut => .established .chargePrecludedWithoutAssessment
      | .unverified => .needsEvidence .subjectMatter

/-- Sch. 12 para. 10(1)–(2) saves the ability to assess later where the
    authority began meeting needs in the emergency, would otherwise have
    been entitled to charge then and decided to defer the assessment. -/
def mayAssessLater (dates : EmergencyDates) (began consideration : PlainDate)
    (coveredCare otherwiseEntitled choseToDefer : Finding) : Assessment Unit :=
  if compare consideration dates.reviewedThrough == .gt then .needsEvidence .documentDate
  else match compare began consideration with
    | .gt => .outsideRule
    | .eq => .needsEvidence .documentDate
    | .lt => match (coveredEmergencyDay dates began coveredCare).and (otherwiseEntitled.and choseToDefer) with
      | .established => .established ()
      | .ruledOut => .outsideRule
      | .unverified => .needsEvidence .applicableRegime

/-- S.I. 2014/2672 reg. 3(1)(b), for an already qualified reablement
    service. `elapsedDays` starts at zero on the first day of service. -/
def reablementMustBeFree (specifiedPeriodDays elapsedDays : Nat) : Bool :=
  elapsedDays < min specifiedPeriodDays (6 * 7)

structure PersonalExpensesAllowance where
  previousFrom : PlainDate
  previousPence : Nat
  changeDay : PlainDate
  revisedPence : Nat
  reviewedThrough : PlainDate
deriving DecidableEq, Repr

/-- S.I. 2014/2672 reg. 6 as amended for residents and temporary
    residents provided with care-home accommodation. -/
def weeklyAllowance (amounts : PersonalExpensesAllowance) (asOf : PlainDate) : Assessment Nat :=
  if compare asOf amounts.previousFrom == .lt || compare asOf amounts.reviewedThrough == .gt then
    .needsEvidence .documentDate
  else .established (if compare asOf amounts.changeDay == .lt then amounts.previousPence else amounts.revisedPence)

/-- Care Act 2014 s. 14(7). The caller establishes the applicable income
    calculation and floor. This checks only the retained-income condition. -/
def retainsIncomeFloor (assessedIncome charge floor : Nat) : Bool :=
  floor + charge <= assessedIncome

end UKLaw.Legislation.CareCharging
