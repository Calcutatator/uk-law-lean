import UKLaw.Core

/-!
Earlier Finance Act 2009 provisions activated for limited purposes by five later Acts.
The two dates on an authority answer different questions. A later Act can deem
a provision operative before that Act passed. Neither date alone establishes a tax.
-/
namespace UKLaw.Legislation.FinanceAppointments2009

open Std.Time

def before (a b : PlainDate) : Bool := (compare a b).isLT
def later (a b : PlainDate) : PlainDate := if before a b then b else a
def review : PlainDate := ⟨2026, 12, 11, by decide⟩

inductive Authority where
  | atedReturns | atedPayments | apprenticeship | penaltyInterest
  | landReturns | landPayments | landInterest | intermediary | protection
deriving DecidableEq, Repr

inductive Purpose where
  | ated | levy | specifiedPenalties | scheduleTwoReturns | scheduleTwoAmounts
  | recovery688AA | businessProtection
deriving DecidableEq, Repr

inductive Target where
  | section101 | section102 | section103 | schedule53 | schedule54
  | filing (paragraph : Nat) | payment (paragraph : Nat)
deriving DecidableEq, Repr

def passed : Authority → PlainDate
  | .atedReturns | .atedPayments => ⟨2013, 7, 17, by decide⟩
  | .apprenticeship => ⟨2016, 9, 15, by decide⟩
  | .penaltyInterest | .landInterest | .landReturns | .landPayments => ⟨2019, 2, 12, by decide⟩
  | .intermediary => ⟨2020, 7, 22, by decide⟩
  | .protection => ⟨2022, 2, 24, by decide⟩

def appointed : Authority → PlainDate
  | .penaltyInterest => ⟨2014, 5, 6, by decide⟩
  | .landInterest => ⟨2019, 4, 6, by decide⟩
  | .intermediary | .protection => ⟨2021, 4, 6, by decide⟩
  | a => passed a

def purpose : Authority → Purpose
  | .atedReturns | .atedPayments => .ated
  | .apprenticeship => .levy
  | .penaltyInterest => .specifiedPenalties
  | .landReturns | .landPayments => .scheduleTwoReturns
  | .landInterest => .scheduleTwoAmounts
  | .intermediary => .recovery688AA
  | .protection => .businessProtection

/-- Audit addresses are the original paragraph numbers only. Membership
does not state which amended words or inserted paragraphs are operative. -/
def reportedTargets : Authority → List Target
  | .atedReturns | .landReturns => (List.range 27).map (fun n => .filing (n + 1))
  | .atedPayments | .apprenticeship | .landPayments => (List.range 18).map (fun n => .payment (n + 1))
  | .penaltyInterest => [.section101]
  | .landInterest => [.section101, .section102, .section103]
  | .intermediary | .protection => [.section101, .section102, .section103, .schedule53, .schedule54]

inductive Evidence where
  | purposeOnly | associatedSchedule | noRecord | whole
deriving DecidableEq, Repr

/-- Ss.101(5), 102(4) refer to Schs.53–54. The 2020 and 2022 clauses
name the sections. This review records no independent day for the schedules. -/
def scope (a : Authority) (t : Target) (p : Purpose) : Evidence :=
  if purpose a != p || !(reportedTargets a).contains t then .noRecord
  else match t with
    | .schedule53 | .schedule54 => .associatedSchedule
    | _ => .purposeOnly

theorem no_other_purpose (a : Authority) (t : Target) (p : Purpose) (h : purpose a ≠ p) :
    scope a t p = .noRecord := by simp [scope, h]

theorem no_unqualified_start (a : Authority) (t : Target) (p : Purpose) : scope a t p ≠ .whole := by
  unfold scope
  split
  · decide
  · cases t <;> simp

theorem no_separate_schedule_day (a : Authority) (p : Purpose) :
    scope a .schedule53 p ≠ .purposeOnly ∧ scope a .schedule54 p ≠ .purposeOnly := by
  cases a <;> cases p <;> decide

/-- This particular route only. Absence of a record is not a negative
determination under other authorities. The last premise includes all applicable
transitions, amendments, geographical connections and purpose-specific facts. -/
def available (a : Authority) (t : Target) (p : Purpose) (asAt relevantDay : PlainDate)
    (qualifies : Finding) : Finding :=
  if before asAt (passed a) || before asAt relevantDay || before review asAt then .unverified
  else if scope a t p != .purposeOnly then .unverified
  else if before relevantDay (appointed a) then .ruledOut else qualifies

inductive Penalty where
  | filing55 (item : Nat) (paragraph6Bto6D : Finding)
  | payment56 (item paragraph : Nat)
  | finance2014 (sectionNumber : Nat) (incomeTaxPAYE : Finding)
  | other | unresolved
deriving DecidableEq, Repr

def found (b : Bool) : Finding := if b then .established else .ruledOut

/-- FA 2019 s.88(6) relates only to s.101, with these three alternatives. -/
def specified : Penalty → Finding
  | .filing55 item condition => (found (item == 4)).and condition
  | .payment56 item n => found ((item == 2 || item == 4) && 5 ≤ n && n ≤ 8)
  | .finance2014 n paye => (found (n == 208 || n == 226)).and paye
  | .other => .ruledOut
  | .unresolved => .unverified

/-- Ordinary FA 2019 Sch.2 para.1 disposal routes. Special returns, including
a loss return under para.9, require separate treatment. The caller supplies
an unexcluded disposal finding including para.1(2). -/
def landDisposal (day : PlainDate) (ukLand nonResidence direct residentialGain unexcluded : Finding) :
    Finding :=
  let nr := nonResidence.and (found (!before day (appointed .landInterest)))
  let residential := direct.and (residentialGain.and
    (found (!before day ⟨2020, 4, 6, by decide⟩)))
  ukLand.and (unexcluded.and (nr.or residential))

/-- The later amendments add table entries. This checks only their reach,
before any wider filing or payment exceptions. -/
def landFilingItem (returnedUnderPara9Or15 : Finding) : Finding :=
  match returnedUnderPara9Or15 with
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

def landPaymentItem (payablePara6 excludedFromTMA8or8A : Finding) : Finding :=
  payablePara6.and excludedFromTMA8or8A

def apprenticeshipYear (starts : PlainDate) : Bool :=
  starts.year ≥ 2017 && starts.month.val == 4 && starts.day.val == 6

/-- FA 2020 Sch.1 para.30. This is the Chapter 10 disregard only. For a
mixed payment, first apportion justly and reasonably under para.32. -/
def disregard (payment : PlainDate) (nonPublicClient chapterTen preAprilServices : Finding) : Finding :=
  (found (!before payment (appointed .intermediary))).and
    (nonPublicClient.and (chapterTen.and preAprilServices))

/-- FA 2009 s.103(1)–(3) and s.104(8)–(9). These are selected statutory
conditions. The policy choices, validity and regulatory rates are separate. -/
structure RateRegulation where
  madeByTreasury : Finding
  statutoryInstrument : Finding
  validRateSpecification : Finding
  CommonsAnnulled : Finding
deriving DecidableEq, Repr

def rateRoute (r : RateRegulation) : Finding :=
  r.madeByTreasury.and (r.statutoryInstrument.and
    (r.validRateSpecification.and (match r.CommonsAnnulled with
      | .established => .ruledOut
      | .ruledOut => .established
      | .unverified => .unverified)))

/-- FA 2009 s.101(3)–(9). For the ordinary route the non-business
character of a day does not itself postpone interest. A set-off uses
its effective date. The existence of interest after any relief, stronger
exclusion or special provision of Schedule 53 is a separate premise. -/
inductive Settlement where
  | payment (date : PlainDate)
  | setOff (effective : PlainDate)
  | unresolved
deriving DecidableEq, Repr

structure InterestFacts where
  eligibleOrdinaryPrincipal : Finding
  due : PlainDate
  nonBusinessDay : Bool
  alreadyLateInterest : Finding
  settlement : Settlement
deriving DecidableEq, Repr

def lateInterest (f : InterestFacts) : Finding :=
  let noCompounding := match f.alreadyLateInterest with
    | .established => Finding.ruledOut
    | .ruledOut => .established
    | .unverified => .unverified
  let unpaidAfter := match f.settlement with
    | .unresolved => Finding.unverified
    | .payment d | .setOff d => found (before f.due d)
  f.eligibleOrdinaryPrincipal.and (noCompounding.and unpaidAfter)

theorem nonbusiness_not_shifted (f : InterestFacts) :
    lateInterest {f with nonBusinessDay := true} = lateInterest {f with nonBusinessDay := false} := by rfl

theorem no_compound (f : InterestFacts) :
    lateInterest {f with alreadyLateInterest := .established} = .ruledOut := by
  cases f with
  | mk eligible due holiday already settlement =>
    cases eligible <;> rfl

theorem setoff_date (f : InterestFacts) (d : PlainDate) :
    lateInterest {f with settlement := .setOff d} = lateInterest {f with settlement := .payment d} := by rfl

/-- FA 2022 Sch.10 paras.1–3, 8, 29, 34 and 43.
The tax applies by reference to entry into special measures, not the
date of every step. The power was exercised on 13 December 2022. -/
def first : PlainDate := ⟨2022, 1, 28, by decide⟩
def oldEnd : PlainDate := ⟨2023, 1, 28, by decide⟩
def operative : PlainDate := ⟨2023, 1, 5, by decide⟩
def extendedEnd : PlainDate := ⟨2024, 4, 30, by decide⟩
def ceiling : PlainDate := ⟨2025, 1, 29, by decide⟩

def permittedExtension (made endDay newEnd : PlainDate) : Bool :=
  !before made (passed .protection) && before made endDay &&
    before endDay newEnd && before newEnd ceiling

def endAt (asAt : PlainDate) : PlainDate := if before asAt operative then oldEnd else extendedEnd

def inWindow (asAt entry : PlainDate) : Finding :=
  if before asAt (passed .protection) || before asAt entry || before review asAt then .unverified
  else found (!before entry first && before entry (endAt asAt))

structure Disqualification where
  energySupply : Finding
  prescribedBusiness : Finding
  specialAdministration : Finding
  insolvencyCustomerTransfer : Finding
  prescribedInsolvency : Finding
  heldForBusiness : Finding
  useOrAvailabilityLost : Finding
  materialToSpecialMeasures : Finding
  materialToSignificantCosts : Finding
  knewOrOught : Finding
  residentUK : Finding
deriving DecidableEq, Repr

def qualifyingSteps (x : Disqualification) : Finding :=
  let business := x.energySupply.or x.prescribedBusiness
  let measures := x.specialAdministration.or (x.insolvencyCustomerTransfer.or x.prescribedInsolvency)
  let effect := x.materialToSpecialMeasures.or x.materialToSignificantCosts
  business.and (measures.and (x.heldForBusiness.and (x.useOrAvailabilityLost.and (effect.and x.knewOrOught))))

theorem no_residence_requirement (x : Disqualification) (r : Finding) :
    qualifyingSteps {x with residentUK := r} = qualifyingSteps x := by rfl

/-- Whole pence inputs. The partial-use allocation must be a supplied
just and reasonable valuation. A figure above gross is not accepted. -/
structure Asset where
  fairImmediatelyBefore : Nat
  consideration : Nat
  useSharePence : Option Nat
deriving DecidableEq, Repr

def underlying (x : Asset) : Option Nat :=
  let gross := max x.fairImmediatelyBefore x.consideration
  match x.useSharePence with
  | none => some gross
  | some p => if p ≤ gross then some p else none

def threshold : Nat := 100000000 * 100

/-- 'other' contains the other disqualified underlying amounts for the
person and connected persons, without duplication. Use these only for the
strict threshold. The 10% reduction is applied afterwards to the asset. -/
def overThreshold (value : Nat) (other : List Nat) : Bool := value + other.sum > threshold

def principal (asAt entry : PlainDate) (x : Disqualification) (asset : Asset)
    (other : List Nat) (completeAggregate : Finding) : Finding :=
  match underlying asset with
  | none => .unverified
  | some value =>
    let amount := if completeAggregate == .established then found (overThreshold value other) else .unverified
    (inWindow asAt entry).and ((qualifyingSteps x).and amount)

/-- Exact fortieths of a penny before reliefs, assessments or adjustments.
75% of 90% equals 27/40. No monetary rounding rule is supplied. -/
def grossTax40 (value : Nat) : Nat := value * 27

theorem two_percentage_steps (v : Nat) : grossTax40 v * 10000 = v * 90 * 75 * 40 := by
  unfold grossTax40
  omega

theorem equal_threshold_excluded (v : Nat) (others : List Nat) (h : v + others.sum = threshold) :
    overThreshold v others = false := by simp [overThreshold, h]

def grossCharge40 (asAt entry : PlainDate) (x : Disqualification) (asset : Asset)
    (other : List Nat) (completeAggregate : Finding) : Option Nat :=
  if principal asAt entry x asset other completeAggregate == .established then
    (underlying asset).map grossTax40
  else none

theorem no_gross_charge_when_not_established (asAt entry : PlainDate) (x : Disqualification)
    (asset : Asset) (other : List Nat) (complete : Finding)
    (h : principal asAt entry x asset other complete ≠ .established) :
    grossCharge40 asAt entry x asset other complete = none := by
  simp [grossCharge40, h]

/-- Para.8. The step date is the legally effective first step including
any adjustments under para.1(6)–(7). The 4-year outer limit on delivery
is a separate check, not an extension of the 30 days. -/
structure ReturnDates where
  firstStep : PlainDate
  entered : PlainDate
  thresholdDay : PlainDate
deriving DecidableEq, Repr

def ReturnDates.anchor (d : ReturnDates) : PlainDate :=
  later (later d.firstStep d.entered) (later d.thresholdDay (passed .protection))

def ReturnDates.lastOrdinaryDay (d : ReturnDates) : PlainDate := d.anchor.addDays 29
def ReturnDates.paymentDay (d : ReturnDates) : PlainDate := d.lastOrdinaryDay.addDays 16

def deliveryPermitted (d : ReturnDates) (delivered : PlainDate) : Finding :=
  if before delivered d.anchor || (d.firstStep.month.val == 2 && d.firstStep.day.val == 29)
    then .unverified else found (before delivered (d.firstStep.addMonthsClip 48))

/-- Applies to a return under para.8 giving rise to an assessed amount,
assuming no overriding Schedule 53 rule, relief or other modification.
The 2021 statutory day cannot substitute for this later due date. -/
def ordinaryLateStart (d : ReturnDates) (asAt delivered : PlainDate)
    (para8Liability validReturn ordinarySection101 : Finding) : Option PlainDate :=
  let qualifies := (inWindow asAt d.entered).and (para8Liability.and
    (validReturn.and ((deliveryPermitted d delivered).and ordinarySection101)))
  if before asAt delivered then none
  else if available .protection .section101 .businessProtection asAt d.paymentDay qualifies == .established
    then some d.paymentDay else none

end UKLaw.Legislation.FinanceAppointments2009
