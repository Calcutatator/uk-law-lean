import UKLaw.Core

/-! Tobacco and Primary Medical Services (Scotland) Act 2010 s.14(4).
An address can identify multiple limbs. Keep each occurrence in document
order and require a unique match before inferring a target from a label. -/
namespace UKLaw.Legislation.RegisterScotland2010
open Std.Time

structure Limb where
  label : String
  wording : String
deriving Repr, DecidableEq

def resolve (xs : List Limb) (label : String) : Option Limb :=
  match xs.filter (fun x => x.label == label) with
  | [x] => some x
  | _ => none

theorem unique_label (xs : List Limb) (k : String) (x : Limb)
    (h : resolve xs k = some x) :
    (xs.filter fun y => y.label == k) = [x] := by
  unfold resolve at h
  split at h
  · rename_i y hy
    cases h
    exact hy
  · contradiction

theorem repeated_is_ambiguous (k v w : String) :
    resolve [⟨k, v⟩, ⟨k, w⟩] k = none := by simp [resolve]

/-- Section 14(4) applies where Ministers correct, amend or remove an entry
under s.14. Notice is due as soon as reasonably practicable. A revised
certificate must issue at the same time if appropriate. -/
structure Duties where
  notifyPromptly : Finding
  issueAtSameTime : Finding
deriving Repr, DecidableEq

def duties (actionUnderSection14 appropriate : Finding) : Duties :=
  ⟨actionUnderSection14, actionUnderSection14.and appropriate⟩

theorem prompt_notice_independent (action a b : Finding) :
    (duties action a).notifyPromptly = (duties action b).notifyPromptly := by rfl

theorem conditional_certificate (a : Finding) :
    duties .established a = ⟨.established, a⟩ := by cases a <;> rfl

/-- S.14(5). A qualifying notice is an input. Where a reference to
(4)(a) is disputed its validity is left to the fact finder. -/
def reinstatement (removalUnder3b validNotice timelyNotificationStillTrading : Finding) :=
  (removalUnder3b.and validNotice).and timelyNotificationStillTrading

theorem uncertain_reference :
    reinstatement .established .unverified .established = .unverified := by rfl

/-- SSI 2010/345 art.2 and Schedule. The final column limits purposes. -/
def wholeStart (sectionNo : Nat) (appointed : PlainDate) (purpose : String) : Option PlainDate :=
  if sectionNo = 14 ∧ purpose = "" then some appointed else none

theorem limited_is_not_whole (d : PlainDate) (p : String) (limited : p ≠ "") :
    wholeStart 14 d p = none := by simp [wholeStart, limited]

end UKLaw.Legislation.RegisterScotland2010
