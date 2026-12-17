import UKLaw.Legislation.WelshTiming2010

namespace UKLaw.Legislation.WelshOrders2010
open Std.Time WelshTiming2010

/-- An appointment stage identifies the dated article, never all the effects
of the instrument that made the appointment. -/
inductive Stage where
  | firstAreas | childCare | childPoverty
  | regulationRemainder | section12 | cardiffVale | west
  | playAssessment | swanseaArea | julyRemainder | julyAreas | lastAreas
  | guidance | playDuty | interpretation
  | charges | levyPowers | levyRemainder | carerEarly | carerLater
  | advocates | informal | schemes | care | primaryCare | waste
deriving Repr, DecidableEq

def parent : Stage → Measure
  | .charges => .socialCare
  | .levyPowers | .levyRemainder => .redMeat
  | .carerEarly | .carerLater => .carers
  | .advocates | .informal | .schemes | .care | .primaryCare => .mentalHealth
  | .waste => .waste
  | _ => .children

def instrument : Stage → Nat × Nat
  | .firstAreas => (2010, 1699)
  | .childCare => (2010, 2582)
  | .childPoverty => (2010, 2994)
  | .regulationRemainder | .section12 | .cardiffVale | .west => (2012, 191)
  | .playAssessment => (2012, 2453)
  | .swanseaArea => (2013, 18)
  | .julyRemainder | .julyAreas => (2013, 1830)
  | .lastAreas => (2014, 373)
  | .guidance | .playDuty => (2014, 1606)
  | .interpretation => (2025, 1193)
  | .charges => (2011, 849)
  | .levyPowers | .levyRemainder => (2011, 2802)
  | .carerEarly | .carerLater => (2011, 2842)
  | .advocates | .informal | .schemes => (2011, 3046)
  | .care => (2012, 1397)
  | .primaryCare => (2012, 2411)
  | .waste => (2011, 476)

def day (made : PlainDate) : Stage → PlainDate
  | .firstAreas => ⟨2010, 9, 1, by decide +kernel⟩
  | .childCare => ⟨2011, 4, 1, by decide +kernel⟩
  | .childPoverty => ⟨2011, 1, 10, by decide +kernel⟩
  | .regulationRemainder | .carerEarly => made.addDays 1
  | .section12 => ⟨2012, 1, 31, by decide +kernel⟩
  | .cardiffVale => ⟨2012, 2, 28, by decide +kernel⟩
  | .west => ⟨2012, 3, 31, by decide +kernel⟩
  | .playAssessment => ⟨2012, 11, 1, by decide +kernel⟩
  | .swanseaArea => ⟨2013, 2, 1, by decide +kernel⟩
  | .julyRemainder => made.addDays 1
  | .julyAreas => ⟨2013, 7, 31, by decide +kernel⟩
  | .lastAreas => ⟨2014, 2, 28, by decide +kernel⟩
  | .guidance => ⟨2014, 6, 30, by decide +kernel⟩
  | .playDuty => ⟨2014, 7, 1, by decide +kernel⟩
  | .interpretation => ⟨2025, 11, 19, by decide +kernel⟩
  | .charges => ⟨2011, 3, 18, by decide +kernel⟩
  | .levyPowers => ⟨2011, 11, 28, by decide +kernel⟩
  | .levyRemainder => ⟨2012, 4, 1, by decide +kernel⟩
  | .carerLater => ⟨2012, 1, 1, by decide +kernel⟩
  | .advocates => ⟨2012, 1, 3, by decide +kernel⟩
  | .informal => ⟨2012, 4, 2, by decide +kernel⟩
  | .schemes => ⟨2012, 5, 8, by decide +kernel⟩
  | .care => ⟨2012, 6, 6, by decide +kernel⟩
  | .primaryCare => ⟨2012, 10, 1, by decide +kernel⟩
  | .waste => ⟨2011, 3, 4, by decide +kernel⟩

inductive Scope where
  | whole | remainder | qualified | absent
deriving Repr, DecidableEq

private def included (condition : Bool) (quality : Scope := .whole) : Scope :=
  if condition then quality else .absent

/-- Whole days, dates limited to a remainder, and local or purpose-limited
appointments stay distinct. The schedule interpretation in the levy Order
is reserved because article 2(2) expressly refers to remaining sections. -/
def scope : Stage → Root → Scope
  | .firstAreas, .sec n => included (57 ≤ n && n ≤ 65) .qualified
  | .cardiffVale, .sec n | .west, .sec n | .swanseaArea, .sec n
  | .julyAreas, .sec n | .lastAreas, .sec n =>
    included (57 ≤ n && n ≤ 65 && n != 63) .qualified
  | .childCare, .sec n =>
    if n == 72 || n == 73 then .qualified else included (19 ≤ n && n ≤ 56)
  | .childCare, .para 1 n => included (1 ≤ n && n ≤ 28 && n != 19 && n != 20)
  | .childCare, .schedule 2 => .qualified
  | .childPoverty, .sec 2 => .qualified
  | .childPoverty, .sec n => included ([4, 5, 6, 17, 18].contains n)
  | .regulationRemainder, .sub 58 2 | .regulationRemainder, .sub 60 1
  | .regulationRemainder, .sub 62 2 | .regulationRemainder, .sec 63 => .remainder
  | .section12, .sec 12 => .whole
  | .playAssessment, .sub 11 n => included ([1, 2, 5, 6].contains n)
  | .julyRemainder, .sub 58 10 | .julyRemainder, .sub 59 2 => .remainder
  | .guidance, .sec 70 | .playDuty, .sub 11 3 | .playDuty, .sub 11 4
  | .interpretation, .sec 71 => .whole
  | .charges, .sec n => included (1 ≤ n && n ≤ 16)
  | .levyPowers, .sub 4 3 | .levyPowers, .sub 5 4 => .whole
  | .levyRemainder, .sec n => included (1 ≤ n && n ≤ 16 && n != 4 && n != 5)
  | .levyRemainder, .sub 4 n => included ([1, 2, 4, 5, 6].contains n)
  | .levyRemainder, .sub 5 n => included ([1, 2, 3, 5].contains n)
  | .levyRemainder, .schedule 1 | .levyRemainder, .schedule 2 => .qualified
  | .carerEarly, .sec n => included ([1, 4, 5, 8, 10, 11, 12].contains n)
  | .carerEarly, .sub 2 n => included ([1, 3, 4, 5].contains n)
  | .carerEarly, .sub 3 n => included (n == 1 || n == 2)
  | .carerEarly, .sub 6 4 | .carerLater, .sub 2 2 | .carerLater, .sub 3 3
  | .carerLater, .sec 7 | .carerLater, .sec 9 => .whole
  | .carerLater, .sub 6 n => included (1 ≤ n && n ≤ 3)
  | .advocates, .sec 32 | .informal, .sec 33 => .remainder
  | .advocates, .sec 35 | .advocates, .sec 37 | .advocates, .sec 44
  | .informal, .sec 36 | .informal, .sec 38 => .whole
  | .advocates, .sec n => included ([31, 34, 39, 40, 54].contains n) .qualified
  | .informal, .sec n => included ([31, 34, 39, 40, 54].contains n) .remainder
  | .advocates, .sub 53 1 | .advocates, .schedule 1 | .advocates, .schedule 2 => .qualified
  | .informal, .sub 53 1 | .informal, .schedule 1 | .informal, .schedule 2 => .remainder
  | .schemes, .sec 43 => .qualified
  | .schemes, .sec 45 => .remainder
  | .schemes, .sec n => included ([1, 2, 4, 5, 11].contains n)
  | .care, .sec n =>
    if [17, 18, 41, 42, 43, 47].contains n then .qualified
    else if [15, 16, 23, 26, 29, 46].contains n then .remainder
    else included (12 ≤ n && n ≤ 30)
  | .primaryCare, .sec n =>
    if [7, 17, 18, 41, 42, 43, 47].contains n then .remainder
    else included ([3, 6, 8, 9, 10, 48].contains n)
  | .waste, .sec 3 => .whole
  | _, _ => .absent

def originalStart (made : PlainDate) (measure : Measure) (stage : Stage)
    (root : Root) (changesChecked : Finding) : Option PlainDate :=
  if parent stage = measure ∧ scope stage root = .whole ∧ changesChecked = .established
  then some (day made stage) else none

theorem noDateFromLimitedScope {stage : Stage} {root : Root} (h : scope stage root ≠ .whole)
    (made : PlainDate) (m : Measure) (check : Finding) :
    originalStart made m stage root check = none := by simp [originalStart, h]

theorem noDateBeforeControl (made : PlainDate) (m : Measure) (stage : Stage) (root : Root) :
    originalStart made m stage root .unverified = none := by simp [originalStart]

theorem noCrossMeasureTransfer {m : Measure} {stage : Stage} (h : parent stage ≠ m)
    (made : PlainDate) (r : Root) :
    originalStart made m stage r .established = none := by simp [originalStart, h]

/-- S.11 of the Children and Families Measure is split across two
instruments. A single whole-section start is unsupported. -/
theorem playSplit (made : PlainDate) :
    originalStart made .children .playAssessment (.sec 11) .established = none ∧
    originalStart made .children .playDuty (.sec 11) .established = none := by constructor <;> rfl

/-- The area-limited roll-out cannot establish a Wales-wide start by itself. -/
theorem localOnly (n : Nat) : scope .west (.sec n) ≠ .whole := by
  simp [scope, included]
  split <;> decide

end UKLaw.Legislation.WelshOrders2010
