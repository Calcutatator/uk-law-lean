import UKLaw.Legislation.LateTiming2009

/-! Initial timing for the enacted Health Act 2009, with bounded readings
for split powers and separate territorial dates. No current-force conclusions. -/
namespace UKLaw.Legislation.HealthAppointments2009
open Std.Time UKLaw.Interpretation.ProvisionLifecycle

inductive Subject
  | body (n sub limb : Nat)
  | schedule (n paragraph sub limb : Nat)
deriving DecidableEq, Repr

/-- Zero means a subdivision was not selected. Letters are one-based. -/
def prior : Subject → UKLaw.Legislation.LateTiming2009.Clock
  | .body n sub _ => UKLaw.Legislation.LateTiming2009.health (.body n sub)
  | .schedule n p sub _ => UKLaw.Legislation.LateTiming2009.health (.schedule n p sub)

inductive Stage
  | previous | reserved | january | february | quality | qualityBound
  | pharmacyBound | october | northernBound | september | welsh | welshLater | vending | advertising
deriving DecidableEq, Repr

def partialEighteen (sub limb : Nat) : Bool :=
  [1,2,3,4,6,7,10,11].contains sub || (sub == 8 && limb == 1)

def appointment : Subject → Stage
  | .body n sub limb =>
    if (1 ≤ n && n ≤ 7) || [11,12,13,33,36].contains n then .january
    else if n == 16 || n == 17 || (n == 18 && partialEighteen sub limb) then .february
    else if n == 8 || n == 10 || (n == 9 && (sub == 0 || sub == 5)) then .qualityBound
    else if n == 9 then .quality
    else if n == 20 then .advertising
    else if n == 22 then .vending
    else if n == 23 then .northernBound
    else if n == 25 then .pharmacyBound
    else if 26 ≤ n && n ≤ 29 then .september
    else if n == 31 && sub == 2 then .welshLater
    else if n == 35 then .october else .reserved
  | .schedule 1 _ _ _ => .january
  | .schedule 3 p sub limb =>
    if (1 ≤ p && p ≤ 13) || (p == 18 && sub == 1 && limb == 1) then .january
    else if 14 ≤ p && p ≤ 17 then .welsh else .reserved
  | .schedule 5 _ _ _ => .october
  | _ => .reserved

def stage (s : Subject) : Stage :=
  match prior s with
    | .pending | .limited => appointment s
    | _ => .previous

def qualityDay : PlainDate := ⟨2010,4,1,by decide⟩
def assent : PlainDate := ⟨2009,11,12,by decide⟩
def firstPower : PlainDate := ⟨2010,3,18,by decide⟩
def pharmacy : PlainDate := ⟨2010,5,24,by decide⟩
def northern : PlainDate := ⟨2012,3,1,by decide⟩
def wales : PlainDate := ⟨2012,2,1,by decide⟩
def generalDisplay : PlainDate := ⟨2015,4,6,by decide⟩

def reading : Stage → Option StartReading
  | .previous | .reserved => none
  | .january => some (.wholeStarted ⟨2010,1,19,by decide⟩)
  | .february => some (.wholeStarted ⟨2010,2,15,by decide⟩)
  | .quality => some (.wholeStarted qualityDay)
  | .qualityBound => some (.fullyStartedBy qualityDay)
  | .pharmacyBound => some (.fullyStartedBy pharmacy)
  | .october => some (.wholeStarted ⟨2010,10,1,by decide⟩)
  | .northernBound => some (.fullyStartedBy northern)
  | .september => some (.wholeStarted ⟨2012,9,1,by decide⟩)
  | .welsh => some (.wholeStarted qualityDay)
  | .welshLater => some (.wholeStarted ⟨2023,9,26,by decide⟩)
  | .vending => some (.fullyStartedBy wales)
  | .advertising => some (.fullyStartedBy generalDisplay)

theorem no_duplicate (s : Subject) (h : prior s ≠ .pending) (h' : prior s ≠ .limited) :
    reading (stage s) = none := by
  cases hs : prior s <;> simp [stage,hs,reading] at h h' ⊢

/-- Only the purposes expressly referred to in s.40(6) and SI 2010/779.
The early purpose does not determine the date for a whole provision. -/
def initialPower (n sub : Nat) : Option PlainDate :=
  if n == 25 then some firstPower
  else if [8,10,20,21,22,23].contains n || (n == 9 && sub == 5) then some assent
  else none

def completed (power balance : Option PlainDate) : Option StartReading := do
  let a ← power
  let b ← balance
  return .fullyStartedBy (if (compare a b).isLT then b else a)

theorem remainder_clocks :
    completed (initialPower 8 0) (some qualityDay) = reading (stage (.body 8 0 0)) ∧
    completed (initialPower 9 5) (some qualityDay) = reading (stage (.body 9 5 0)) ∧
    completed (initialPower 10 0) (some qualityDay) = reading (stage (.body 10 0 0)) ∧
    completed (initialPower 25 0) (some pharmacy) = reading (stage (.body 25 0 0)) ∧
    completed (initialPower 23 0) (some northern) = reading (stage (.body 23 0 0)) ∧
    completed (initialPower 20 0) none = none := by decide +kernel

/-- Section 9(2) fixes the first reporting interval. It can precede
general commencement under art.4. No inference about the reporting entity. -/
def reportingStart : PlainDate := ⟨2009,4,1,by decide⟩

theorem earlier_reporting_period : reportingStart.addMonthsClip 12 = qualityDay ∧
    reading (stage (.body 9 2 1)) = some (.wholeStarted qualityDay) := by decide +kernel

/-- Selected remaining stages for sections 20–22. This considers only
the specified inserted provisions (ss.7A–7C in the case of s.21).
The earlier limited power to make regulations stands separately. -/
inductive Area | england | wales | northernIreland
deriving DecidableEq

inductive Shop | qualifyingLarge | other | unresolved
deriving DecidableEq

def remainingDay (area : Area) (n : Nat) (shop : Shop) : Option PlainDate :=
  let late := generalDisplay
  match area, n with
    | .england, 22 => some ⟨2011,10,1,by decide⟩
    | .wales, 22 => some wales
    | _, 20 => some late
    | _, 21 =>
      match shop with
        | .other => some late
        | .unresolved => none
        | .qualifyingLarge => some (match area with
             | .england => ⟨2012,4,6,by decide⟩
             | .wales => ⟨2012,12,3,by decide⟩
             | .northernIreland => ⟨2012,10,31,by decide⟩)
    | _, _ => none

theorem territorial_limits :
    completed (remainingDay .england 22 .other) (remainingDay .wales 22 .other) =
      reading (stage (.body 22 0 0)) ∧
    remainingDay .england 20 .other = some generalDisplay ∧
    remainingDay .wales 20 .other = some generalDisplay ∧
    remainingDay .northernIreland 20 .other = some generalDisplay ∧
    reading (stage (.body 21 0 0)) = none := by decide +kernel

/-- In the English text of WSI 2010/930 article 2(b), the exception
negates the very condition for s.40(2)(a) jurisdiction. This proves
the literal mismatch only. A court's construction is reserved. -/
theorem welsh_exception (relatesToWelshAct : Bool) :
    (relatesToWelshAct && !relatesToWelshAct) = false := by cases relatesToWelshAct <;> rfl

theorem no_completion_from_duplicate_exception :
    reading (stage (.body 19 0 0)) = none ∧
    reading (stage (.schedule 3 0 0 0)) = none ∧
    reading (stage (.schedule 3 18 1 2)) = none ∧
    reading (stage (.schedule 3 19 0 0)) = none := by decide +kernel

end UKLaw.Legislation.HealthAppointments2009
