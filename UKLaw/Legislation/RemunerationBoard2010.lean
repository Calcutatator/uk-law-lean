import UKLaw.Core

/-! National Assembly for Wales (Remuneration) Measure 2010 as approved.
These rules concern the original text. The counts, the legal character of
a resolution, and the Board's opinion require separate factual evidence. -/
namespace UKLaw.Legislation.RemunerationBoard2010
open Std.Time

/-- Section 20. The numbers here denote sections, never schedule paragraphs. -/
def initial : List Nat := [1, 4, 5, 6, 7, 8, 9, 12, 17, 18, 20]

structure Notice where
  laid : PlainDate
  clerkBeforeAssembly : Finding
  firstAppointmentsReported : Finding
  chairAndFourOthersNamed : Finding
  explainsFollowingDay : Finding
deriving DecidableEq, Repr

def Notice.adequate (n : Notice) : Finding :=
  (n.clerkBeforeAssembly.and n.firstAppointmentsReported).and
    (n.chairAndFourOthersNamed.and n.explainsFollowingDay)

/-- Partial evidence leaves a date open. A defective record cannot establish
that no triggering event occurred. -/
def start (approval : PlainDate) (notice : Option Notice) (sectionNo : Nat) : Option PlainDate :=
  if sectionNo = 0 ∨ sectionNo > 20 then none
  else if sectionNo ∈ initial then some (approval.addDays 1)
  else do
    let n ← notice
    guard (n.adequate = .established ∧ compare n.laid approval = .gt)
    return n.laid.addDays 1

theorem late_requires_evidence {a : PlainDate} {n : Option Notice} {s : Nat} {d : PlainDate}
    (late : s ∉ initial) (h : start a n s = some d) :
    ∃ r, n = some r ∧ r.adequate = .established ∧ compare r.laid a = .gt ∧ d = r.laid.addDays 1 := by
  unfold start at h
  split at h
  · contradiction
  cases n with
  | none => contradiction
  | some r =>
    by_cases ok : r.adequate = .established ∧ compare r.laid a = .gt
    · exact ⟨r, rfl, ok.1, ok.2, by simpa [guard, ok, eq_comm] using h⟩
    · simp [guard, ok] at h
      contradiction

/-- Section 6(2) alone. Clearance of this bar leaves Schedule 1 to be checked. -/
def repeatBar : Option Nat → Finding
  | none => .unverified
  | some count => if count ≥ 2 then .established else .ruledOut

/-- Section 7(d). The resolution must have passed and the motion must
have been made on behalf of the Commission by one of its members. -/
inductive Procedure
  | withoutVote
  | voted (yes cast : Nat)
  | unknown
deriving Repr, DecidableEq

def threshold : Procedure → Finding
  | .unknown => .unverified
  | .withoutVote => .established
  | .voted yes cast =>
    if cast = 0 ∨ yes > cast then .unverified
    else if 3 * yes ≥ 2 * cast then .established else .ruledOut

def removal (passed properMotion : Finding) (p : Procedure) :=
  (passed.and properMotion).and (threshold p)

theorem minimum_votes (yes cast : Nat) (pos : 0 < cast) (bound : yes ≤ cast) :
    removal .established .established (.voted yes cast) = .established ↔
      (2 * cast + 2) / 3 ≤ yes := by
  simp [removal, Finding.and, threshold, Nat.ne_of_gt pos, Nat.not_lt_of_ge bound]
  split <;> simp_all <;> omega

/-- Section 13(3)–(8). Count determinations effective during the same
statutory term separately under Government of Wales Act ss.20(1) and 53(1).
An exception removes the cap, leaving the two positive duties in place. -/
inductive SalaryClass | members | ministers
deriving Repr, DecidableEq

structure Record where
  effective : Nat
  fromBeginning : Nat
  consistent : fromBeginning ≤ effective

def withinCap (r : Record) (exceptionalOpinion : Finding) : Finding :=
  if r.effective ≤ 1 then .established else exceptionalOpinion

def termDuty (r : Record) : Finding :=
  if 0 < r.fromBeginning then .established else .ruledOut

def bothDuties (records : SalaryClass → Record) : Finding :=
  (termDuty (records .members)).and (termDuty (records .ministers))

theorem ordinary_term (r : Record) :
    withinCap r .ruledOut = .established ∧ termDuty r = .established ↔
      r.effective = 1 ∧ r.fromBeginning = 1 := by
  have := r.consistent
  simp [withinCap, termDuty]
  omega

/-- Whether a conditional duty has arisen, independently of its discharge.
Section 13(5) and (6) use different events and different recipients. -/
def conditionalCompliance (trigger performance : Finding) : Finding :=
  match trigger, performance with
  | .ruledOut, _ | _, .established => .established
  | .established, .ruledOut => .ruledOut
  | _, _ => .unverified

def boardCompliance (opinion reasonsWritten communicatedWithDetermination : Finding) :=
  conditionalCompliance opinion (reasonsWritten.and communicatedWithDetermination)

def commissionCompliance (statementReceivedUnderSubsection5 laidWithDetermination : Finding) :=
  conditionalCompliance statementReceivedUnderSubsection5 laidWithDetermination

theorem exception_requires_both (written simultaneous : Finding) :
    boardCompliance .established written simultaneous = .established ↔
      written = .established ∧ simultaneous = .established := by
  cases written <;> cases simultaneous <;> decide

example : withinCap ⟨2, 1, by decide⟩ .established = .established ∧
    boardCompliance .established .established .ruledOut = .ruledOut ∧
    commissionCompliance .established .unverified = .unverified := by decide

/-- Section 13(9), for the relevant payment stream after the prior term.
When the required determination is late, interim payments use the prior
determination. A subsequent adjustment corrects the difference. -/
inductive PaymentStep
  | priorRate
  | adjust (delta : Int)
  | noInterimDuty
  | unresolved
deriving DecidableEq, Repr

def payment (missedDeadline madeSince : Finding) (paid due : Nat) : PaymentStep :=
  match missedDeadline, madeSince with
  | .ruledOut, _ => .noInterimDuty
  | .established, .ruledOut => .priorRate
  | .established, .established => .adjust ((due : Int) - paid)
  | _, _ => .unresolved

theorem adjustment_restores_entitlement (paid due : Nat) (delta : Int)
    (h : payment .established .established paid due = .adjust delta) :
    (paid : Int) + delta = due := by
  simp [payment] at h
  omega

example : removal .established .established (.voted 2 3) = .established ∧
    removal .established .established (.voted 3 5) = .ruledOut ∧
    removal .established .unverified (.voted 5 5) = .unverified ∧
    removal .established .established (.voted 0 0) = .unverified ∧
    repeatBar (some 2) = .established ∧ repeatBar none = .unverified ∧
    bothDuties (fun c => match c with
      | .members => ⟨2, 1, by decide⟩
      | .ministers => ⟨0, 0, by decide⟩) = .ruledOut ∧
    withinCap ⟨2, 1, by decide⟩ .unverified = .unverified ∧
    payment .established .ruledOut 90 100 = .priorRate ∧
    payment .established .established 130 100 = .adjust (-30) := by decide +kernel

end UKLaw.Legislation.RemunerationBoard2010
