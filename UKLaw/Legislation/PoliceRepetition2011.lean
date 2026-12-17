import UKLaw.Core

/-! Initial appointments under SI 2011/3019, articles 2(c), 3 and
Schedule 1(ll). The transition in article 9(1),(3) is a separate question. -/
namespace UKLaw.Legislation.PoliceRepetition2011

open Std.Time

def december : PlainDate := ⟨2011, 12, 15, by decide⟩
def january : PlainDate := ⟨2012, 1, 16, by decide⟩
def november : PlainDate := ⟨2012, 11, 22, by decide⟩

/-- Subsection numbers of section 82 are one-based. -/
def article2 (n : Nat) : Bool := n == 1 || n == 12
def schedule1 (n : Nat) : Bool := decide (1 ≤ n ∧ n ≤ 11)

theorem overlap (n : Nat) : (article2 n = true ∧ schedule1 n = true) ↔ n = 1 := by
  simp [article2, schedule1]
  omega

/-- The order remains unchanged as to these two appointments. Count the
first occurrence only. This definition concerns section 82 alone. -/
def firstStart (n : Nat) : Option PlainDate :=
  if article2 n then some december
  else if schedule1 n then some january
  else none

/-- Keep the later appointment for subsections (2) to (11). -/
def distinctJanuary (n : Nat) : Bool := decide (2 ≤ n ∧ n ≤ 11)

theorem excludeOnlyEarlier (n : Nat) :
    distinctJanuary n = true ↔ schedule1 n = true ∧ article2 n = false := by
  simp [article2, schedule1, distinctJanuary]
  omega

theorem sameInitialStarts (n : Nat) :
    firstStart n =
      (if article2 n then some december else if distinctJanuary n then some january else none) := by
  unfold firstStart
  cases h : article2 n with
  | true => rfl
  | false =>
    have iff' := excludeOnlyEarlier n
    simp [h, iff'] at *

theorem earlier : compare december january = .lt := by decide +kernel
theorem transitionEndsLater : compare january november = .lt := by decide +kernel

/-- Section 82(12) inserts Police Act 1996 section 50(2A) and (2B).
This tests only arrival of that date. -/
def section50Reached (day : PlainDate) : Bool := compare day december != .lt

inductive Section42 where
  | beforeJanuaryAppointment
  | priorTextWithArticle9Modifications
  | article9Ended
  | missingSection1Evidence
deriving Repr, DecidableEq

/-- The January amendments to section 42 are subject to article 9(3)
until section 1 of the 2011 Act starts. No later legal status follows. -/
def section42 (day : PlainDate) (section1 : Option PlainDate) : Section42 :=
  if compare day january == .lt then .beforeJanuaryAppointment
  else match section1 with
  | none => .missingSection1Evidence
  | some endDay =>
    if compare day endDay == .lt then .priorTextWithArticle9Modifications else .article9Ended

theorem transition (day endDay : PlainDate) (started : compare day january ≠ .lt)
    (beforeEnd : compare day endDay = .lt) :
    section42 day (some endDay) = .priorTextWithArticle9Modifications := by
  simp [section42, started, beforeEnd]

theorem unknownEnd (day : PlainDate) (started : compare day january ≠ .lt) :
    section42 day none = .missingSection1Evidence := by
  simp [section42, started]

end UKLaw.Legislation.PoliceRepetition2011
