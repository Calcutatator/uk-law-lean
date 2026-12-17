import UKLaw.Interpretation.PrimaryCommencement
import UKLaw.Interpretation.CommencementClock
import UKLaw.Interpretation.Wales
import UKLaw.Legislation.ExitDayCommencement

namespace UKLaw.Repeals2011

open Std.Time Interpretation Interpretation.PrimaryCommencement AssimilatedLaw ExitDayCommencement

def fullDay (event : CivilInstant) : PlainDate :=
  if event.secondOfDay == 0 then event.day else event.day.addDays 1

def fixedRepeal : CivilInstant := .beginningOfDay ⟨2022, 3, 24, by decide +kernel⟩
def welsh : CivilInstant := .beginningOfDay ⟨2025, 9, 10, by decide +kernel⟩
def early : CivilInstant := .beginningOfDay ⟨2018, 7, 4, by decide +kernel⟩

-- 2022 c. 11 ss. 1 and 6(3). A specific date engages s. 4(a).
example : commencement1978 .parliamentAct (some ⟨2022, 3, 24, by decide +kernel⟩)
    (.specifiedDay ⟨2022, 3, 24, by decide +kernel⟩) = .established fixedRepeal ∧
    fullDay fixedRepeal = ⟨2022, 3, 24, by decide +kernel⟩ := by decide +kernel

-- 2025 asc 3 s. 9(2)(d). The conditional exception concerns para. 22, not para. 26.
example : readTiming .welshAct ⟨2025, 7, 10, by decide +kernel⟩ .commencement
    (.monthsFromAssent 2) = .dated .commencement welsh.day ∧
    fullDay welsh = ⟨2025, 9, 10, by decide +kernel⟩ := by decide +kernel

-- The substitution in SI 2020/74 reg. 3(3) supplies the express IP completion reference.
example : madeBeforeExit ⟨2020, 1, 29, by decide +kernel⟩ = .established ∧
    ExitReference.boundary ⟨.ipCompletionDay, .on⟩ = .at ipCompletion ∧
    CommencementClock.secondsAfterStartOfDay .pm 11 0 = some 82800 ∧
    ipCompletion = ⟨⟨2020, 12, 31, by decide +kernel⟩, 82800⟩ ∧
    fullDay ipCompletion = ⟨2021, 1, 1, by decide +kernel⟩ := by decide +kernel

inductive Group where
  | section (number sub : Nat)
  | indent14 (second : Bool)
  | schedule (number : Nat)

-- SI 2018/808 reg. 3(i)(iii). The two original XML indents belong to s. 14(1).
def inFirstStage : Group → Bool
  | .section n sub => (1 ≤ n && n ≤ 13) || ((n == 14 || n == 15) && sub == 1)
  | .indent14 _ => true
  | .schedule n => n == 1

def removal (g : Group) : CivilInstant := if inFirstStage g then early else ipCompletion

structure Count where
  group : Group
  before : Nat
  after : Nat

def groups : List Count := [
  ⟨.schedule 1, 2, 0⟩,
  ⟨.schedule 2, 39, 39⟩,
  ⟨.section 1 0, 11, 0⟩,
  ⟨.section 10 0, 13, 0⟩,
  ⟨.section 11 0, 8, 0⟩,
  ⟨.section 12 0, 1, 0⟩,
  ⟨.section 13 0, 3, 0⟩,
  ⟨.section 14 1, 1, 0⟩,
  ⟨.section 14 2, 4, 4⟩,
  ⟨.section 14 3, 5, 5⟩,
  ⟨.indent14 false, 1, 0⟩,
  ⟨.indent14 true, 1, 0⟩,
  ⟨.section 15 1, 1, 0⟩,
  ⟨.section 15 2, 1, 1⟩,
  ⟨.section 16 0, 3, 3⟩,
  ⟨.section 17 0, 6, 6⟩,
  ⟨.section 18 0, 1, 1⟩,
  ⟨.section 19 0, 2, 2⟩,
  ⟨.section 2 0, 9, 0⟩,
  ⟨.section 20 0, 2, 2⟩,
  ⟨.section 21 0, 5, 5⟩,
  ⟨.section 22 0, 1, 1⟩,
  ⟨.section 3 0, 12, 0⟩,
  ⟨.section 4 0, 25, 0⟩,
  ⟨.section 5 0, 6, 0⟩,
  ⟨.section 6 0, 28, 0⟩,
  ⟨.section 7 0, 19, 0⟩,
  ⟨.section 8 0, 14, 0⟩,
  ⟨.section 9 0, 13, 0⟩]

-- Each group's observed count after 4 July agrees with its assigned stage.
example : groups.all (fun r => r.after == if inFirstStage r.group then 0 else r.before) = true ∧
    (groups.map Count.before).sum = 237 ∧
    (groups.map Count.after).sum = 69 ∧
    ((groups.filter (fun r => inFirstStage r.group)).map Count.before).sum =
      168 := by decide +kernel

example : removal (.section 14 1) = early ∧ removal (.section 14 2) = ipCompletion ∧
    removal (.section 15 1) = early ∧ removal (.section 15 2) = ipCompletion ∧
    removal (.schedule 1) = early ∧ removal (.schedule 2) = ipCompletion := by decide +kernel

-- Hypothetical accrued rights only, conditional on applicability and no contrary provision.
def beforeEleven : CivilInstant := ⟨ipCompletion.day, 82799⟩

example : savings1978 .established .ruledOut .repeal (removal (.schedule 2)) ipCompletion
    (.accruedMatter (.accrued .right (some beforeEleven))) = .established .accruedMatterUnaffected ∧
    savings1978 .established .ruledOut .repeal (removal (.schedule 1)) ipCompletion
    (.accruedMatter (.accrued .right (some beforeEleven))) = .outsideRule ∧
    savings1978 .established .ruledOut .repeal (removal (.schedule 2)) ipCompletion
    (.accruedMatter (.accrued .right (some ipCompletion))) = .outsideRule := by decide +kernel

example : Wales.savings .established .ruledOut .ruledOut .repealOrRevocation welsh welsh
    (.previousOperation (some ⟨welsh.day.addDays (-1), 86399⟩)) = .established .previousEffectUnaffected ∧
    Wales.savings .established .ruledOut .ruledOut .repealOrRevocation welsh welsh
    (.previousOperation (some welsh)) = .outsideRule := by decide +kernel

end UKLaw.Repeals2011
