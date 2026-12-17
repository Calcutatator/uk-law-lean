import UKLaw.Core

/-! Justice Act (Northern Ireland) 2011 ss.109 and 111, Schedule 6 paragraph 5,
and S.R. 2011/224 article 2(b), (g) and (i). Historical scope only. -/
namespace UKLaw.Legislation.JusticeCommencement2011

open Std.Time

inductive Subject where
  | section109 | paragraph5 | section54
deriving Repr, DecidableEq

def assent : PlainDate := ⟨2011, 5, 4, by decide⟩
def appointedDay : PlainDate := ⟨2011, 7, 5, by decide⟩

/-- Within these three subjects, s.111(1)(e) covers the whole Schedule.
Section 54 is outside both statutory lists in s.111(1) and (2). -/
def direct : Subject → Option PlainDate
  | .section109 | .paragraph5 => some (assent.addDays 1)
  | .section54 => none

/-- The order under s.111(3) appoints the remaining provisions. The mere
repetition of a subject in the order supplies no second initial start. -/
def firstStart (subject : Subject) (order : Option PlainDate) :=
  (direct subject).or order

theorem repeatedParagraph (order : Option PlainDate) :
    firstStart .paragraph5 order = some (assent.addDays 1) := rfl

theorem repeatedIntroduction (order : Option PlainDate) :
    firstStart .section109 order = some (assent.addDays 1) := rfl

theorem section54DependsOnOrder (order : Option PlainDate) :
    firstStart .section54 order = order := rfl

inductive Transition where
  | earlierFailureExcluded
  | priorReleaseCovered
  | outsidePriorReleaseRule
  | insufficientEvidence
deriving DecidableEq, Repr

/-- Assume the licence falls under Article 26 of the 1996 Order and the
dates describe the relevant release and failure. This tests the temporal
condition alone. No conclusion on the elements or consequences of a breach. -/
def timing (release failure : Option PlainDate) : Transition :=
  match release, failure with
  | some r, some f =>
    if compare f r == .lt then .insufficientEvidence
    else if compare f appointedDay == .lt then .earlierFailureExcluded
    else if compare r appointedDay == .lt then .priorReleaseCovered
    else .outsidePriorReleaseRule
  | _, _ => .insufficientEvidence

theorem earlierFailure (r f : PlainDate) (ordered : compare f r ≠ .lt)
    (earlier : compare f appointedDay = .lt) :
    timing (some r) (some f) = .earlierFailureExcluded := by
  simp [timing, ordered, earlier]

theorem earlierRelease (r f : PlainDate) (ordered : compare f r ≠ .lt)
    (prior : compare r appointedDay = .lt) (later : compare f appointedDay ≠ .lt) :
    timing (some r) (some f) = .priorReleaseCovered := by
  simp [timing, ordered, prior, later]

end UKLaw.Legislation.JusticeCommencement2011
