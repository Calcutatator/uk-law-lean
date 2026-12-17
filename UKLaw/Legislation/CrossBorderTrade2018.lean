import UKLaw.Interpretation.ProvisionLifecycle

/-! Taxation (Cross-border Trade) Act 2018. Historical starts under s.57
and base import-duty triggers under ss.3–4. -/
namespace UKLaw.Legislation.CrossBorderTrade2018

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

inductive Subject
  | sectionNo (n : Nat)
  | scheduleNo (n p : Nat)
  | earlyCustoms | scopeConflict
  | postTransition | specialProcedures | vatClarification | referenceDocuments
  | tariffAndDischarge | tradeRemedies | safeguards | tariffs
deriving DecidableEq, Repr

inductive Rule
  | assent | vat14 | preference | dumping | remediesLast | remedies22
  | remediesComplete | customs16 | ip | vat2021 | finance22 | finance23
  | remedies23 | safeguards24 | finance26 | hold
deriving DecidableEq, Repr

/-- Only over the identified 2018 inventory. The source reader separately
identifies omissions coinciding with the appointment, renumberings and
the two early Schedule 7 subparagraphs before classifying general scopes.
A zero paragraph denotes a Schedule as a whole. -/
def rule : Subject → Rule
  | .sectionNo n =>
    if n = 0 ∨ n > 58 ∨ n = 25 ∨ n = 26 then .hold
    else if n = 10 ∨ n = 15 then .preference
    else if n = 13 then .dumping
    else if n = 39 ∨ n = 40 ∨ (44 ≤ n ∧ n ≤ 46) ∨ n = 48 ∨ n = 49 ∨ n ≥ 51 then .assent
    else .ip
  | .scheduleNo n p =>
    if n = 0 ∨ n > 9 ∨ (n = 7 ∧ (p = 0 ∨ p = 90)) then .hold
    else if n = 3 then .preference
    else if n = 4 ∨ n = 5 then
      if p = 0 then .remediesComplete
      else if p = 22 then .remedies22
      else if (n = 4 ∧ p = 30) ∨ (n = 5 ∧ p = 29) then .remediesLast
      else .dumping
    else if n = 8 ∧ p = 14 then .vat14
    else .ip
  | .earlyCustoms => .customs16
  | .scopeConflict => .hold
  | .postTransition | .specialProcedures => .ip
  | .vatClarification => .vat2021
  | .referenceDocuments => .finance22
  | .tariffAndDischarge => .finance23
  | .tradeRemedies => .remedies23
  | .safeguards => .safeguards24
  | .tariffs => .finance26

/-- A whole-start day records the calendar date. The two 2019 timed
appointments and IP completion day have specified times within the day. -/
def start : Rule → StartReading
  | .assent => .wholeStarted ⟨2018, 9, 13, by decide⟩
  | .vat14 => .wholeStarted ⟨2018, 12, 16, by decide⟩
  | .preference => .wholeStarted ⟨2019, 1, 23, by decide⟩
  | .dumping => .wholeStarted ⟨2019, 3, 4, by decide⟩
  | .customs16 => .fullyStartedBy ⟨2019, 4, 8, by decide⟩
  | .remediesLast => .wholeStarted ⟨2019, 5, 7, by decide⟩
  | .remedies22 => .wholeStarted ⟨2020, 1, 30, by decide⟩
  | .remediesComplete => .fullyStartedBy ⟨2020, 1, 30, by decide⟩
  | .ip => .fullyStartedBy ⟨2020, 12, 31, by decide⟩
  | .vat2021 => .fullyStartedBy ⟨2021, 6, 10, by decide⟩
  | .finance22 => .fullyStartedBy ⟨2022, 2, 24, by decide⟩
  | .finance23 => .fullyStartedBy ⟨2023, 7, 11, by decide⟩
  | .remedies23 => .fullyStartedBy ⟨2023, 8, 25, by decide⟩
  | .safeguards24 => .fullyStartedBy ⟨2024, 5, 13, by decide⟩
  | .finance26 => .fullyStartedBy ⟨2026, 3, 18, by decide⟩
  | .hold => .noWholeAuthorityLocated

theorem historicalOnly (day : PlainDate) (r : Rule) (ok : r ≠ .hold) :
    readOrdinary day (start r) none true = .laterEffectNeedsReview := by
  cases r <;> first | rfl | contradiction

namespace Liability

/-- Time is an ordered sequence of instants supplied by the fact finder. -/
inductive Procedure
  | free | storage | transit | inward | authorisedUse | temporaryAdmission
deriving DecidableEq, Repr

inductive Breach
  | declarationOrSch2 (instant : Nat) (whileInEffect : Bool)
  | otherOfficerRequirement (instant : Nat)
deriving DecidableEq, Repr

/-- Section 4(6). Each candidate already concerns the relevant goods and
the applicable terms or requirements. The two temporal tests differ. -/
def qualifies (declared : Nat) : Breach → Option Nat
  | .declarationOrSch2 time active => if active then some time else none
  | .otherOfficerRequirement time => if time > declared then some time else none

def firstBreach (d : Nat) : List Breach → Option Nat
  | [] => none
  | x :: xs =>
    match qualifies d x, firstBreach d xs with
    | none, b | b, none => b
    | some a, some b => some (min a b)

theorem firstIsEarliest (d u : Nat) (xs : List Breach) (b : Breach)
    (present : b ∈ xs) (qualifiesAt : qualifies d b = some u) :
    ∃ t, firstBreach d xs = some t ∧ t ≤ u := by
  induction xs with
  | nil => simp at present
  | cons a xs ih =>
    simp only [List.mem_cons] at present
    unfold firstBreach
    rcases present with rfl | later
    · rw [qualifiesAt]
      cases firstBreach d xs <;> simp <;> omega
    · obtain ⟨v, h, hle⟩ := ih later
      rw [h]
      cases qualifies d a <;> simp [hle] <;> omega

/-- Events, not debts to be summed. In particular two s.4(3) exceptions
can both be present in the record. The amount of credit under s.4(4)(d)
depends on an earlier liability and is left to a separate assessment. -/
inductive Trigger
  | freeAcceptance (t : Nat)
  | noEntitlement (t : Nat)
  | firstFailure (t : Nat)
  | reducedAcceptance (t : Nat)
  | normalAcceptance (t : Nat)
  | furtherWithCredit (t : Nat)
deriving DecidableEq, Repr

structure Facts where
  procedure : Procedure
  declared : Nat
  accepted : Option Nat
  entitled : Bool
  breaches : List Breach
deriving Repr

/-- Given chargeable goods, a declaration, known entitlement, acceptance
history and procedure-specific breaches through the observation time.
For s.4(4)(d) the supplied history is limited to one relevant breach. -/
def triggers (f : Facts) : List Trigger :=
  match f.procedure with
  | .free => f.accepted.toList.map .freeAcceptance
  | .storage | .transit | .inward =>
    (if f.entitled then [] else [.noEntitlement f.declared]) ++
      (firstBreach f.declared f.breaches).toList.map .firstFailure
  | .authorisedUse | .temporaryAdmission =>
    f.accepted.toList.map (if f.entitled then .reducedAcceptance else .normalAcceptance) ++
      (firstBreach f.declared f.breaches).toList.map .furtherWithCredit

/-- Require established facts, ordered events and the limited use-case.
An absent acceptance is a known absence so far, not missing evidence. -/
def review : Option Facts → Option (List Trigger)
  | none => none
  | some f =>
    if f.accepted.any (fun t => t < f.declared) then none
    else if f.breaches.any (fun b => (qualifies f.declared b).any (fun t => t < f.declared)) then none
    else if f.procedure = .temporaryAdmission ∨ f.procedure = .authorisedUse then
      let bs := f.breaches.filterMap (qualifies f.declared)
      if bs.length > 1 ∨ bs.any (fun t => !(f.accepted.any (· ≤ t))) then none
      else some (triggers f)
    else some (triggers f)

theorem suspensionDefault (p : Procedure) (h : p = .storage ∨ p = .transit ∨ p = .inward)
    (d : Nat) (a : Option Nat) (xs : List Breach) (clear : firstBreach d xs = none) :
    triggers ⟨p, d, a, true, xs⟩ = [] := by
  rcases h with rfl | rfl | rfl <;> simp [triggers, clear]

theorem lateOfficerBreach (d t : Nat) (h : d < t) (a : Option Nat) :
    triggers ⟨.transit, d, a, true, [.otherOfficerRequirement t]⟩ = [.firstFailure t] := by
  simp [triggers, firstBreach, qualifies, h]

/-- Section 19(5)(b) is a constraint on the regulations if they provide
partial relief. All monetary values are supplied in the same units. -/
def withinCap (withoutRelief : Nat) (additional : List Nat) : Bool :=
  decide (additional.sum ≤ withoutRelief)

theorem overCap (limit : Nat) (xs : List Nat) (h : limit < xs.sum) :
    withinCap limit xs = false := by simp [withinCap, Nat.not_le.mpr h]

end Liability
end UKLaw.Legislation.CrossBorderTrade2018
