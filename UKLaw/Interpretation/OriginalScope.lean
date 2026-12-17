import UKLaw.Core

/-! Initial commencement evidence for contiguous ranges of original provision
addresses. External readers order addresses by path component, split at every
reviewed root and retain any gaps. These are framework dates only. -/
namespace UKLaw.Interpretation.OriginalScope
open Std.Time

inductive Evidence where
  | enactedClause (day : PlainDate)
  | statutoryDefault (day : PlainDate)
  | instantUnknown
  | unresolved
deriving Repr, DecidableEq

def frameworkDay : Evidence → Option PlainDate
  | .enactedClause day | .statutoryDefault day => some day
  | .instantUnknown | .unresolved => none

theorem dated_iff (e : Evidence) (d : PlainDate) :
    frameworkDay e = some d ↔ e = .enactedClause d ∨ e = .statutoryDefault d := by
  cases e <;> simp [frameworkDay]

structure Band where
  first : Nat
  stop : Nat
  evidence : Evidence
deriving Repr, DecidableEq

/-- Zero-based half-open intervals. A gap must have its own explicit record. -/
def covers (start stop : Nat) : List Band → Bool
  | [] => start == stop
  | b :: rest => (b.first == start) && (start < b.stop) && covers b.stop stop rest

def hits (i : Nat) (bs : List Band) := bs.filter (fun b => b.first ≤ i && i < b.stop)

theorem one_hit (start stop i : Nat) (bs : List Band) (ok : covers start stop bs = true) :
    (hits i bs).length = (if start ≤ i ∧ i < stop then 1 else 0) ∧ start ≤ stop := by
  induction bs generalizing start with
  | nil =>
    simp [covers] at ok
    subst stop
    simp [hits]
  | cons b bs ih =>
    simp [covers] at ok
    obtain ⟨⟨he, hn⟩, hr⟩ := ok
    have ⟨hl, hu⟩ := ih b.stop hr
    unfold hits at *
    rw [List.filter_cons]
    split <;> simp only [Bool.and_eq_true, decide_eq_true_eq, List.length_cons] at * <;>
      rw [hl] <;> split <;> split <;> omega

end UKLaw.Interpretation.OriginalScope
