import UKLaw.Evidence

/-! Perpetuities and Accumulations Act 2009, England and Wales.
    The inputs are facts about the particular interest, right or power.
    A positive scope test does not determine the validity of the disposition. -/
namespace UKLaw.Legislation.Perpetuities2009
open Std.Time

def commencement : PlainDate := ⟨2010,4,6,by decide⟩

/-- Sections 19 and 20(6)–(7). A codicil counts as a will. For a will
    the execution date and the date of death play different roles. -/
inductive Instrument
  | will (executed death : PlainDate)
  | other (effect : PlainDate)
  | noInstrument (provisionMade : PlainDate)
deriving DecidableEq, Repr

def effect : Instrument → PlainDate
  | .will _ death => death
  | .other d | .noInstrument d => d

def before (d : PlainDate) : Bool := compare d commencement == .lt

def previousWill : Instrument → Bool
  | .will execution _ => before execution
  | _ => false

/-- Section 11. An inter vivos exercise includes a power also exercisable
    by will. A dual power has to pass both exceptions to avoid special status. -/
inductive Mode
  | will | otherwise | both
deriving DecidableEq, Repr

def special (mode : Mode) (soleHolder immediateWholeTransfer transferToPersonalRepresentatives : Finding) : Finding :=
  let test := match mode with
    | .will => transferToPersonalRepresentatives
    | .otherwise => immediateWholeTransfer
    | .both => immediateWholeTransfer.and transferToPersonalRepresentatives
  (soleHolder.and test).not

theorem dualPower (single now later : Finding) :
    special .both single now later =
    (special .will single now later).or (special .otherwise single now later) := by
  cases single <;> cases now <;> cases later <;> rfl

/-- A special power carries the date the instrument creating it took
    effect. This is separate from the date of its exercise. -/
inductive Exercise
  | noSpecialPower
  | special (created : PlainDate)
  | unknown
deriving DecidableEq, Repr

def oldPower : Exercise → Finding
  | .noSpecialPower => .ruledOut
  | .unknown => .unverified
  | .special d => if before d then .established else .ruledOut

/-- Section 15(1), for sections 1, 2, 4–11, 13 and 14.
    The Schedule expressly refers back to this application clause. -/
def ordinary (i : Instrument) (p : Exercise) : Finding :=
  if before (effect i) || previousWill i then .ruledOut else (oldPower p).not

/-- Section 16 inserts section 15(5A) of the 1964 Act. This only tests
    the new displacement. Subsection (5B) preserves sections 4(6) and 11(2). -/
def displaced1964 (i : Instrument) (p : Exercise) (preservedProvision : Bool) : Finding :=
  if preservedProvision then .ruledOut else ordinary i p

/-- Section 15(2)–(3). A post-commencement exercise of an old special
    power need not qualify for the deed route either. -/
def eligibleForDeed (i : Instrument) (exhaustedBefore finalCharitableDispositionBefore : Finding) : Finding :=
  let old := match i with
    | .will d _ => before d
    | .other d | .noInstrument d => before d
  if old then (exhaustedBefore.or finalCharitableDispositionBefore).not else .ruledOut

/-- Section 12. Belief includes the difficulty of determining whether
    the period has ended. The deed has to state the belief and election. -/
def deed (eligible livesInBeing trusteesBelieve executedWithStatements : Finding) :=
  eligible.and (livesInBeing.and (trusteesBelieve.and executedWithStatements))

structure ElectionEffect where
  years : Nat
  applySixToElevenThroughout : Bool
  displace1964OneToTwelveThroughout : Bool
  revocable : Bool
deriving Repr, DecidableEq

def electionEffect : Finding → Option ElectionEffect
  | .established => some ⟨100, true, true, false⟩
  | _ => none

theorem incompatibleRoutes (i : Instrument) (p : Exercise) (a b : Finding)
    (h : eligibleForDeed i a b = .established) : ordinary i p = .ruledOut := by
  cases i with
  | will d death =>
    cases hd : before d <;> simp [eligibleForDeed, ordinary, previousWill, hd] at *
  | other d | noInstrument d =>
    cases hd : before d <;> simp [eligibleForDeed, ordinary, effect, hd] at *

/-- Each address under section 1 must be classified for the particular
    interest. A condition subsequent here refers to the associated right
    of re-entry or equivalent, not every interest subject to that condition. -/
inductive Subject
  | successive | precedent | reentry | executoryBequest | appointmentPower | other
deriving Repr, DecidableEq

def trustSubject : Subject → Bool
  | .successive | .precedent | .reentry => true
  | _ => false

inductive Pension
  | unrelated | ordinaryInterest | nomination (memberSince : PlainDate)
  | advancement (memberSince : PlainDate) | unknown
deriving Repr, DecidableEq

def pensionException : Pension → Finding
  | .ordinaryInterest => .established
  | .unknown => .unverified
  | _ => .ruledOut

/-- Sections 1–3. The charity input is specific to s.2(2) or (3),
    including vesting in another charity immediately before the event.
    The Crown limitation in s.17 is a separate premise. -/
def applies (i : Instrument) (power : Exercise) (subject : Subject) (pension : Pension)
    (charityException orderException crownPermits : Finding) : Finding :=
  let covered := match subject, i with
    | .other, _ => false
    | .executoryBequest, .will .. => true
    | .executoryBequest, _ => false
    | _, _ => true
  if !covered then .ruledOut else
  (ordinary i power).and (crownPermits.and
    (charityException.or (orderException.or (pensionException pension))).not)

/-- Section 3(6), a necessary condition on making the order. -/
def parliamentaryCondition (laid approvedCommons approvedLords : Finding) :=
  laid.and (approvedCommons.and approvedLords)

/-- Section 6. Compute the anchor separately for reuse after a section 12
    election. The pension date has priority over the special power date. -/
def anchor (i : Instrument) (power : Exercise) (subject : Subject) (pension : Pension) :
    Option PlainDate :=
  if subject == .other then none else
  if !trustSubject subject then some (effect i) else
  match pension with
  | .nomination d | .advancement d => some d
  | .unknown => none
  | _ => match power with
    | .unknown => none
    | .special d => some d
    | .noSpecialPower => some (effect i)

/-- Section 5. A specification of another period cannot change the
    ordinary statutory period. No calendar endpoint is inferred. -/
def ordinaryPeriod (i : Instrument) (power : Exercise) (subject : Subject) (pension : Pension)
    (charityException orderException crownPermits : Finding) (_specifiedYears : Option Nat) :
    Option (PlainDate × Nat) :=
  if applies i power subject pension charityException orderException crownPermits == .established
  then (anchor i power subject pension).map (fun d => (d, 125))
  else none

theorem ineffectiveSpecification (i : Instrument) (p : Exercise) (s : Subject) (q : Pension)
    (a b c : Finding) (n m : Option Nat) :
    ordinaryPeriod i p s q a b c n = ordinaryPeriod i p s q a b c m := rfl

/-- Section 7(1)–(2). The possible remoteness finding assumes sections
    7 and 8 set aside. A later finding cannot invalidate previous acts
    on this ground alone. -/
def waitAndSee (possibleRemoteness establishedTooLate : Finding) :=
  possibleRemoteness.and establishedTooLate.not

def preservesPriorActs (ruleSevenApplies previouslyDone : Finding) :=
  ruleSevenApplies.and previouslyDone

/-- Section 8. The facts about class membership and the causal test are
    required at the time in question. Never exclude the entire class. -/
def exclude (apparent potentialOrQualifyingUnborn exhaustsClass : Finding) :=
  apparent.and (potentialOrQualifyingUnborn.and exhaustsClass.not)

theorem noEmptyClass (a b : Finding) : exclude a b .established = .ruledOut := by
  cases a <;> cases b <;> rfl

/-- Section 14. For a qualifying trust, the 21 years start on the first
    day the income must or may be accumulated. The settlor-death clause
    requires the particular mode specified in subsection (5). -/
def accumulationLimit (temporal charitable courtOrCommission dutyOrPower
    exceedsPeriod specifiedDeath : Finding) :=
  temporal.and (charitable.and (courtOrCommission.not.and
    (dutyOrPower.and (exceedsPeriod.and specifiedDeath.not))))

def accumulationPeriod (limitApplies : Finding) (firstDay : PlainDate) : Option (PlainDate × Nat) :=
  if limitApplies == .established then some (firstDay, 21) else none

theorem deathException (a b c d e : Finding) :
    accumulationLimit a b c d e .established = .ruledOut := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl

end UKLaw.Legislation.Perpetuities2009
