import UKLaw.Core

namespace UKLaw.Legislation.WelshPublicAudit2013

open Std.Time

/-- S.I. 2013/1466 articles 2(w)(ii), 2(x) and 3(1). The early limb of
    Schedule 4 paragraph 79(2) omits only paragraph 12 of Schedule 8.
    Section 2 of the 2013 Act is also in the residual appointment. -/
structure Days where
  early : PlainDate
  residual : PlainDate
deriving DecidableEq, Repr

def omission (days : Days) (paragraph : Nat) : Option PlainDate :=
  if paragraph = 12 then some days.early
  else if 1 ≤ paragraph ∧ paragraph ≤ 16 then some days.residual
  else none

/-- The sub-paragraph 13(2)(b) counterfactual concerns the very sum
    payable by the former Auditor General identified under (2)(a).
    Appointment date and payable status are independent evidence. -/
structure OldLiability where
  appointment : Option PlainDate
  payableByFormerAuditor : Finding
  chargeableUnderPreviousRule : Finding
deriving DecidableEq, Repr

def qualifies (days : Days) (facts : OldLiability) : Finding :=
  let earlier : Finding := match facts.appointment with
    | none => .unverified
    | some day => if compare day days.residual == .lt then .established else .ruledOut
  earlier.and (facts.payableByFormerAuditor.and facts.chargeableUnderPreviousRule)

inductive Stage where
  | beforeSaving | originalStillPresent | saved | outsideThisSaving | insufficientEvidence
deriving DecidableEq, Repr

/-- Track the specific Schedule 3 paragraph 13(3) saving. No decision is
    made under any other route to indemnification. -/
def position (days : Days) (query : PlainDate) (facts : OldLiability) : Stage :=
  if compare days.early days.residual != .lt then .insufficientEvidence
  else if compare query days.early == .lt then .beforeSaving
  else if compare query days.residual == .lt then .originalStillPresent
  else match qualifies days facts with
    | .established => .saved
    | .ruledOut => .outsideThisSaving
    | .unverified => .insufficientEvidence

theorem savedRequiresQualification (days : Days) (query : PlainDate) (facts : OldLiability)
    (h : position days query facts = .saved) : qualifies days facts = .established := by
  unfold position at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · contradiction
  split at h <;> first | assumption | contradiction

theorem noSavingForLateAppointment (days : Days) (query day : PlainDate) (p c : Finding)
    (late : compare day days.residual ≠ .lt) :
    position days query ⟨some day, p, c⟩ ≠ .saved := by
  intro h
  have required := savedRequiresQualification _ _ _ h
  simp [qualifies, late, Finding.and] at required

theorem missingCounterfactualIsInsufficient (days : Days) (query : PlainDate)
    (day : Option PlainDate) (p : Finding) :
    position days query ⟨day, p, .unverified⟩ ≠ .saved := by
  have no (x y : Finding) : x.and (y.and .unverified) ≠ .established := by
    cases x <;> cases y <;> decide +kernel
  intro h
  exact no _ _ (savedRequiresQualification _ _ _ h)

end UKLaw.Legislation.WelshPublicAudit2013
