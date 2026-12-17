import UKLaw.Core

/-! Regulation 1(3) of W.S.I. 2022/744 and the changes in Schedule 2
paragraph 11. The year group is assessed for the facts in question.
The model does not assume that a pupil stays in one group over time. -/
namespace UKLaw.Legislation.WelshCurriculum2009
open Std.Time

inductive Group where
  | nursery | reception | oneToSix | seven (relevantCurriculum : Finding)
  | eight | nine | ten | elevenToThirteen | unspecified
deriving DecidableEq, Repr

def d22 : PlainDate := ⟨2022, 9, 1, by decide +kernel⟩
def d23 : PlainDate := ⟨2023, 9, 1, by decide +kernel⟩
def d24 : PlainDate := ⟨2024, 9, 1, by decide +kernel⟩
def d25 : PlainDate := ⟨2025, 9, 1, by decide +kernel⟩
def d26 : PlainDate := ⟨2026, 9, 1, by decide +kernel⟩

def reached (today start : PlainDate) : Finding :=
  if compare today start == .lt then .ruledOut else .established

/-- Only the 2022 year 7 route depends on a relevant curriculum.
Missing group evidence cannot establish coverage of the subject. -/
def phase (today : PlainDate) : Group → Finding
  | .nursery | .reception | .oneToSix => reached today d22
  | .seven relevant => (reached today d23).or ((reached today d22).and relevant)
  | .eight => reached today d23
  | .nine => reached today d24
  | .ten => reached today d25
  | .elevenToThirteen => reached today d26
  | .unspecified => .unverified

theorem seven_first_year (today : PlainDate) (r : Finding)
    (first : reached today d22 = .established) (second : reached today d23 = .ruledOut) :
    phase today (.seven r) = r := by
  cases r <;> simp [phase, first, second, Finding.and, Finding.or]

theorem seven_later (today : PlainDate) (r : Finding)
    (second : reached today d23 = .established) :
    phase today (.seven r) = .established := by
  simp [phase, second, Finding.or]

theorem all_named_groups (today : PlainDate) (g : Group) (named : g ≠ .unspecified)
    (a : reached today d22 = .established) (b : reached today d23 = .established)
    (c : reached today d24 = .established) (d : reached today d25 = .established)
    (e : reached today d26 = .established) : phase today g = .established := by
  cases g <;> simp_all [phase, Finding.or]

/-- The paragraph 22(c) omission in 2025 is independent of the
class-specific omission of the entire paragraph in 2022/744. -/
inductive Target where
  | definition | reference | heading | paragraph21 | paragraph22 | paragraph22c | unrelated
deriving DecidableEq, Repr

def separateDay : PlainDate := ⟨2025, 9, 10, by decide +kernel⟩

def omittedByTheseChanges (today : PlainDate) (g : Group) : Target → Finding
  | .paragraph22c => (reached today separateDay).or (phase today g)
  | .unrelated => .ruledOut
  | _ => phase today g

theorem child_after_separate_change (today : PlainDate) (g : Group)
    (h : reached today separateDay = .established) :
    omittedByTheseChanges today g .paragraph22c = .established := by
  simp [omittedByTheseChanges, h, Finding.or]

theorem child_need_not_imply_parent :
    omittedByTheseChanges separateDay .elevenToThirteen .paragraph22c = .established ∧
    omittedByTheseChanges separateDay .elevenToThirteen .paragraph22 = .ruledOut := by
  decide +kernel

/-- An editorial display decision cannot settle a conditional omission. -/
theorem same_day_different_cases :
    omittedByTheseChanges d22 (.seven .established) .reference = .established ∧
    omittedByTheseChanges d22 (.seven .ruledOut) .reference = .ruledOut ∧
    omittedByTheseChanges d22 (.seven .unverified) .reference = .unverified := by
  decide +kernel

end UKLaw.Legislation.WelshCurriculum2009
