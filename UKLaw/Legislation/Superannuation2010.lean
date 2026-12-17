import UKLaw.Core

/-! Initial compensation limits, general repeal and two separate savings.
The question is whether s.3 supplies this limit, not entitlement under a
scheme. The inputs refer to one severance and a single scheme provision.
Later revival and any exercise of the power to increase limits are separate
premises. -/
namespace UKLaw.Legislation.Superannuation2010
open Std.Time

def first : CivilInstant := .beginningOfDay ⟨2010, 12, 16, by decide⟩
def repeal : CivilInstant := .beginningOfDay ⟨2010, 12, 21, by decide⟩

def before (t : Option CivilInstant) (bound : CivilInstant) : Finding :=
  match t with
  | none => .unverified
  | some d => if compare d bound = .lt then .established else .ruledOut

def afterStart (t : Option CivilInstant) : Finding :=
  match t with
  | none => .unverified
  | some d => if compare d first = .gt then .established else .ruledOut

/-- S.4(7) saves connected benefits for pre-repeal losses.
Article 2(2) saves an earlier scheme provision only to the extent
it does not have effect by virtue of a later scheme. -/
def saving (loss schemeMade : Option CivilInstant) (independentOfLater : Finding) :=
  (before loss repeal).or ((before schemeMade first).and independentOfLater)

theorem loss_independent (loss scheme : Option CivilInstant) (h : before loss repeal = .established)
    (later : Finding) : saving loss scheme later = .established := by
  simp [saving, h, Finding.or]

theorem later_scheme_only (loss scheme : Option CivilInstant)
    (h : before loss repeal = .ruledOut) :
    saving loss scheme .ruledOut = .ruledOut := by
  unfold saving
  rw [h]
  cases before scheme first <;> rfl

inductive Severance
  | compulsory (dismissalNotice : Option CivilInstant)
  | voluntary (agreement : Option CivilInstant)
deriving Repr, DecidableEq

def trigger : Severance → Option CivilInstant
  | .compulsory n | .voluntary n => n

def months : Severance → Nat
  | .compulsory _ => 12
  | .voluntary _ => 15

/-- Assumes a coherent chronology, the causal dismissal notice or
agreement, and a covered benefit under ss.3(9)–(10). The conclusion
concerns this repeal and these savings only. -/
def applies (s : Severance) (loss scheme : Option CivilInstant)
    (independentOfLater covered : Finding) : Finding :=
  ((afterStart (trigger s)).and covered).and (saving loss scheme independentOfLater)

theorem strict_boundary (loss scheme : Option CivilInstant) (i c : Finding) :
    applies (.voluntary (some first)) loss scheme i c = .ruledOut ∧
    applies (.compulsory (some first)) loss scheme i c = .ruledOut := by
  have h : afterStart (some first) = .ruledOut := by decide +kernel
  simp [applies, trigger, h, Finding.and]

/-- Monthly pensionable earnings must already disregard the specified
post-1989 limit. Use the normal rate for unpaid or lower-paid employees. -/
def earnings (actual normal : Nat) : Nat := max actual normal

/-- Cost determined under the ministerial guidance is a supplied fact.
Only an excess that would otherwise be paid in another form triggers
the single lump sum rule. No entitlement or rounding is computed. -/
def limit (s : Severance) (covered unchangedMonths : Finding)
    (monthly cost : Nat) (alreadyLump : Bool) : Option (Nat × Bool) :=
  if covered = .established ∧ unchangedMonths = .established then
    let ceiling := monthly * months s
    some (min cost ceiling, cost > ceiling && !alreadyLump)
  else none

theorem cap_never_increases (s : Severance) (monthly cost result : Nat) (already must : Bool)
    (h : limit s .established .established monthly cost already = some (result, must)) :
    result ≤ cost ∧ result ≤ monthly * months s := by
  simp [limit] at h
  rw [← h.1]
  exact ⟨Nat.min_le_left .., Nat.min_le_right ..⟩

end UKLaw.Legislation.Superannuation2010
