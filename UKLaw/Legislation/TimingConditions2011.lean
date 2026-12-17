import UKLaw.Core

/-! Conditions in the 2011 Acts that do not by themselves determine
a commencement date. The relevant statutory power, text and case facts
are inputs to these rules. -/
namespace UKLaw.Legislation.TimingConditions2011
open Std.Time

/-- Forth Crossing Act 2011 s.80(3) and (4)(b). One comparison for a
specified purpose. Index zero denotes section 1 and index six section 7.
A conflict already rules out a common day even if other dates are missing. -/
def commonDay (appointments : Fin 7 → Option PlainDate) : Finding :=
  let dates := List.ofFn appointments
  let observed := dates.filterMap id
  if observed.any (fun d => observed.any (· != d)) then .ruledOut
  else if dates.all Option.isSome then .established
  else .unverified

/-- Budget Responsibility and National Audit Act 2011 Sch.4 para.7(1).
The input concerns a duty of the Comptroller and Auditor General to supply
these services at the instant Sch.3 para.3 commenced. Only this exclusion
is determined. -/
def servicesExcluded (start : Option CivilInstant) (service : Nat)
    (contractualDuty : Nat → CivilInstant → Finding) : Finding :=
  match start with
  | none => .unverified
  | some t => contractualDuty service t

theorem serviceSpecific (t : CivilInstant) (service : Nat)
    (left right : Nat → CivilInstant → Finding) (h : left service t = right service t) :
    servicesExcluded (some t) service left = servicesExcluded (some t) service right := h

/-- The state of one specified Courts Act 2003 amendment at the relevant
cutoff. Missing evidence is distinct from verified non-commencement. -/
inductive EarlierAmendment where
  | started (when : CivilInstant)
  | verifiedNotStartedBeforeCutoff
  | unknown
deriving DecidableEq, Repr

/-- Armed Forces Act 2011 Sch.2 paras.8(1) and 10(1). The cutoff is the
commencement of Sch.2 para.1. Simultaneous commencement is not earlier. -/
def condition (cutoff : Option CivilInstant) (amendment : EarlierAmendment) : Finding :=
  match cutoff, amendment with
  | none, _ | _, .unknown => .unverified
  | some _, .verifiedNotStartedBeforeCutoff => .established
  | some t, .started d => if compare d t == .lt then .ruledOut else .established

structure Application where
  evidence1967 : Finding
  juries1974 : Finding
deriving DecidableEq, Repr

def assess (cutoff : Option CivilInstant) (paragraph1 paragraph3 : EarlierAmendment) : Application :=
  ⟨condition cutoff paragraph1, condition cutoff paragraph3⟩

theorem noCutoff (a b : EarlierAmendment) :
    assess none a b = ⟨.unverified, .unverified⟩ := rfl

theorem missingIsNotAbsence (t : CivilInstant) :
    assess (some t) .unknown .verifiedNotStartedBeforeCutoff =
      ⟨.unverified, .established⟩ := rfl

private def d : PlainDate := ⟨2011, 7, 1, by decide⟩

/-- Illustrations use hypothetical facts, including two instants one second apart. -/
theorem examples :
    commonDay (fun _ => some d) = .established ∧
    commonDay (fun i => if i == 6 then none else some d) = .unverified ∧
    commonDay (fun i => if i == 0 then none else if i == 1 then some (d.addDays 1) else some d) =
      .ruledOut ∧
    servicesExcluded none 10 (fun _ _ => .established) = .unverified ∧
    servicesExcluded (some ⟨d, 0⟩) 10
      (fun s t => if s == 10 && t.secondOfDay.val > 0 then .established else .ruledOut) = .ruledOut ∧
    assess (some ⟨d, 1⟩) (.started ⟨d, 0⟩) (.started ⟨d, 1⟩) =
      ⟨.ruledOut, .established⟩ := by decide +kernel

end UKLaw.Legislation.TimingConditions2011
