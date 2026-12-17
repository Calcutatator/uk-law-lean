import UKLaw.Interpretation.Periods
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Legislation.EnterpriseAppointments2013

open Std.Time Interpretation.AppointedCommencement

/- Historical reading of 2013 c.24 ss.102–103 and SI 2013/1648 art.2.
   A scope discrepancy is a referral for review. It does not decide the
   validity of an instrument or any employment claim. -/
def assent : PlainDate := ⟨2013, 4, 25, by decide +kernel⟩
def months : Nat := 2
def remainderDay : PlainDate :=
  (Interpretation.Periods.lastDayBeginningWith assent months).addDays 1
def orderMade : PlainDate := ⟨2013, 7, 4, by decide +kernel⟩
def orderDay : PlainDate := ⟨2013, 7, 29, by decide +kernel⟩

/-- Only the three entries in this order. The letter corresponds to art.2. -/
inductive Entry where
  | a | b | c
deriving DecidableEq, Repr

def sectionNumber : Entry → Nat
  | .a => 14
  | .b => 15
  | .c => 23

def subsection : Entry → Option Nat
  | .b => some 10
  | _ => none

def twoMonthList : List Nat := [12, 13, 15, 17, 18, 20, 21, 22]

/-- These three entries are in Part 2. None appears in the express list in
    s.103(1)(a)–(h) or another limb of s.103(2). Subsection (1)(i) is
    purpose-specific. Necessity for exercising a statutory instrument power
    is supplied for the purpose under examination. -/
def withinResidualPower (entry : Entry) (necessary : Finding) : Finding :=
  if sectionNumber entry ∈ twoMonthList then .ruledOut
  else match necessary with
    | .established => .ruledOut
    | .ruledOut => .established
    | .unverified => .unverified

/-- Section 103(4) permits different days for different purposes. It does
    not remove the exclusions at the start of subsection (3). -/
theorem noResidualPurposeForB (necessary : Finding) :
    withinResidualPower .b necessary = .ruledOut := by
  simp [withinResidualPower, sectionNumber, twoMonthList]

theorem onlyBExcludedForOrdinaryPurposes (entry : Entry) :
    withinResidualPower entry .ruledOut = .ruledOut ↔ entry = .b := by
  cases entry <;> decide +kernel

/-- Section 102(2). None of the three Northern Ireland exceptions names s.15. -/
def extent15 : Option Territory → Finding
  | none => .unverified
  | some .northernIreland => .ruledOut
  | some _ => .established

/-- For an identified purpose of s.15(10), the direct Act supplies the
    start irrespective of the later date printed in the instrument. -/
def started15 (day : PlainDate) (territory : Option Territory) (necessary : Finding) : Finding :=
  let timing := if (compare day assent).isLT then Finding.ruledOut
    else if (compare day remainderDay).isLT then necessary else .established
  (extent15 territory).and timing

theorem remainderSettlesTiming (day : PlainDate) (territory : Option Territory) (necessary : Finding)
    (afterAssent : compare day assent ≠ .lt) (afterPeriod : compare day remainderDay ≠ .lt) :
    started15 day territory necessary = extent15 territory := by
  unfold started15
  cases extent15 territory <;> simp [Ordering.isLT, Finding.and]

theorem alreadyStartedWhenOrderMade (necessary : Finding) :
    started15 orderMade (some .england) necessary = .established ∧
    started15 orderMade (some .wales) necessary = .established ∧
    started15 orderMade (some .scotland) necessary = .established := by
  cases necessary <;> decide +kernel

/-- Section 15(1) and (8) concern a separate power to vary the compensatory
    award limit. A commencement order invoking s.103(3) is not evidence
    of such a variation. -/
inductive Power where
  | varyLimit | appointDay
deriving DecidableEq, Repr

def variationProcedure (power : Power) (laidBeforeBoth approvedByBoth : Finding) : Finding :=
  match power with
  | .appointDay => .ruledOut
  | .varyLimit => laidBeforeBoth.and approvedByBoth

/-- Section 15(2)–(5). One specified amount, for one description of
    employer if differentiated. Amounts use a common unit. The median
    determined under subsection (9) is a separate input. -/
inductive Limit where
  | amount (specified : Nat)
  | lowerOf (specified weeks : Nat)
deriving DecidableEq, Repr

def amountBand (median : Option Nat) (specified : Nat) : Finding :=
  match median with
  | none => .unverified
  | some m => if m ≤ specified ∧ specified ≤ 3 * m then .established else .ruledOut

def numericalConditions (median : Option Nat) : Limit → Finding
  | .amount specified => amountBand median specified
  | .lowerOf specified weeks =>
    if weeks < 52 then .ruledOut else amountBand median specified

theorem lowerOfTest (median specified weeks : Nat) :
    numericalConditions (some median) (.lowerOf specified weeks) = .established ↔
      52 ≤ weeks ∧ median ≤ specified ∧ specified ≤ 3 * median := by
  by_cases h : weeks < 52
  · simp [numericalConditions, h, Nat.not_le.mpr h]
  · simp [numericalConditions, h, amountBand, Nat.le_of_not_lt h]

/-- Inserted Employment Relations Act 1999 s.34(4A) and (4B). Conditional
    on application of the inserted text. The input describes a s.124(1)
    component. For the money sum one must establish a qualifying s.15(1)
    variation effective within 12 months before the 6 April in question. -/
inductive Component where
  | specifiedAmount | weeklyPayMultiple
deriving DecidableEq, Repr

inductive Indexation where
  | excludedFromSum | dutyDisapplied | noDisapplicationUnder4B | unresolved
deriving DecidableEq, Repr

def indexation : Option Component → Finding → Indexation
  | none, _ => .unresolved
  | some .weeklyPayMultiple, _ => .excludedFromSum
  | some .specifiedAmount, .established => .dutyDisapplied
  | some .specifiedAmount, .ruledOut => .noDisapplicationUnder4B
  | some .specifiedAmount, .unverified => .unresolved

theorem noVariationFromCommencement (laid approved : Finding) :
    variationProcedure .appointDay laid approved = .ruledOut := rfl

theorem disapplicationRequiresVariation (component : Option Component) (variation : Finding) :
    indexation component variation = .dutyDisapplied ↔
      component = some .specifiedAmount ∧ variation = .established := by
  cases component with
  | none => cases variation <;> decide
  | some c => cases c <;> cases variation <;> decide

end UKLaw.Legislation.EnterpriseAppointments2013
