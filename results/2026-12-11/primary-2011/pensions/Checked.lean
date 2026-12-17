import UKLaw.Core

open Std.Time UKLaw

private def section99 (confersPower : Finding) : Option PlainDate :=
  match confersPower with
  | .established => some ⟨2008, 11, 26, by decide +kernel⟩
  | .ruledOut => some ⟨2010, 7, 5, by decide +kernel⟩
  | .unverified => none

private def actual : PlainDate := ⟨2014, 7, 24, by decide +kernel⟩

/-- Subsections (7) and (8) attach to particular amendments. The substituted
    definition and its supplement do not themselves confer instrument powers.
    This supplies no decision about transitional regulations under s 30. -/
private def deemed (sub : Nat) : Option PlainDate :=
  match sub with
  | 1 | 2 => some ⟨1997, 1, 1, by decide +kernel⟩
  | 3 | 4 => section99 .ruledOut
  | _ => none

example : section99 .unverified = none ∧
    section99 .established ≠ section99 .ruledOut := by decide +kernel
example : [3, 4].map deemed = [some ⟨2010, 7, 5, by decide +kernel⟩, some ⟨2010, 7, 5, by decide +kernel⟩] ∧
    deemed 3 ≠ deemed 1 ∧ deemed 4 ≠ some actual ∧ deemed 8 = none := by decide +kernel
example : compare ⟨2010, 7, 5, by decide +kernel⟩ actual = .lt := by decide +kernel
