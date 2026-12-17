import UKLaw.Interpretation.Commencement

/-! Finance (No. 3) Act 2010 Schedules 10 and 11. The later Acts give
the amendments effect for particular taxes. An effect on FA 2009 does
not supply a general commencement of the amending Schedule. -/
namespace UKLaw.Legislation.Returns2010

open Std.Time UKLaw.Interpretation

inductive Schedule | returns | payments
deriving Repr, DecidableEq

inductive Purpose | softDrinks | plasticPackaging | other
deriving Repr, DecidableEq

/-- 2019 c.1 s.67(2), 2021 c.26 Sch.15 paras.3(2), 5(2).
The latter provisions have a separate regulation-making stage. -/
def deemedDay (schedule : Schedule) (purpose : Purpose) (regulationsOnly : Bool) :
    Option PlainDate :=
  match schedule, purpose with
  | .returns, .softDrinks => some ⟨2019, 2, 12, by decide⟩
  | _, .plasticPackaging =>
    if regulationsOnly then some ⟨2021, 12, 10, by decide⟩ else some ⟨2022, 4, 1, by decide⟩
  | _, _ => none

theorem no_general_start (s : Schedule) (r : Bool) : deemedDay s .other r = none := by
  cases s <;> rfl

theorem soft_drinks_limited (r : Bool) : deemedDay .payments .softDrinks r = none := rfl

/-- Finance Act 2013 Sch.50 paras.15–16. The year and filing date,
not the date a return happened to be submitted, control this condition. -/
def repealApplies (firstYear : Nat) (filingDate : PlainDate) : Bool :=
  firstYear ≥ 2014 && compare filingDate ⟨2014, 4, 6, by decide⟩ != .lt

theorem earlier_year (year : Nat) (date : PlainDate) (early : year < 2014) :
    repealApplies year date = false := by simp [repealApplies, show ¬year ≥ 2014 by omega]

/-- Check only the UK production or import date in 2021 c.26 s.85(1)(b).
No packaging classification or territorial status is inferred here. -/
def componentDate (d : PlainDate) := compare d ⟨2022, 4, 1, by decide⟩ != .lt

/-- Applies to the two inserted table entries only. 13A(2) excludes a
transitional item 7A return. Fractions of months require separate evidence. -/
def intervalTest (item : Purpose) (wholeMonths : Nat) : Option Bool :=
  match item with
  | .other => none
  | _ => some (2 < wholeMonths && wholeMonths < 6)

theorem qualifying_months (item : Purpose) (h : item ≠ .other) (n : Nat) :
    intervalTest item n = some true ↔ n = 3 ∨ n = 4 ∨ n = 5 := by
  cases item <;> simp_all [intervalTest] <;> omega

end UKLaw.Legislation.Returns2010
