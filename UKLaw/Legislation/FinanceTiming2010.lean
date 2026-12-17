import UKLaw.Interpretation.PrimaryCommencement

namespace UKLaw.Legislation.FinanceTiming2010

open Std.Time UKLaw.Interpretation

/-- Only the as-enacted chapters checked by the reader. -/
inductive Finance where
  | april | july | december
deriving DecidableEq, Repr

def assent : Finance → PlainDate
  | .april => ⟨2010, 4, 8, by decide +kernel⟩
  | .july => ⟨2010, 7, 27, by decide +kernel⟩
  | .december => ⟨2010, 12, 16, by decide +kernel⟩

inductive Root where
  | sec (n : Nat)
  | sub (n part : Nat)
  | sch (n : Nat)
  | para (n p : Nat)
  | limb (n p i : Nat)
deriving DecidableEq, Repr

inductive Basis where
  | statutoryDefault | enactedClause | withheld
deriving DecidableEq, Repr

private def included (b : Bool) : Basis :=
  if b then .statutoryDefault else .withheld

/-- A positive, bounded selection of original roots. No start propagates
from a section to a separately addressed schedule. Mixed roots have no
whole binding, even if some children have dates. -/
def basis : Finance → Root → Basis
  | .april, .sec n =>
    included (1 ≤ n && n ≤ 70 && ![9, 10, 12, 33, 39, 58].contains n)
  | .april, .sub 9 n => included ([1, 7, 8].contains n)
  | .april, .sub 10 n => included (n == 2)
  | .april, .sub 12 n => included (n == 12)
  | .april, .sub 33 n => included (n == 4)
  | .april, .sub 39 n => included (3 ≤ n && n ≤ 9)
  | .april, .sub 58 n => included (n == 1 || (6 ≤ n && n ≤ 20))
  | .april, .sch n => included (1 ≤ n && n ≤ 20 && ![6, 10, 12, 17].contains n)
  | .april, .para 6 n => included ([29, 33, 34, 35].contains n)
  | .april, .para 12 n => included (2 ≤ n && n ≤ 15 && ![6, 14].contains n)
  | .april, .para 17 n => included (n == 11)
  | .july, .sec n => included (1 ≤ n && n ≤ 11)
  | .july, .sch n => included (1 ≤ n && n ≤ 5)
  | .december, .sec n => included (1 ≤ n && n ≤ 33 && n != 23)
  | .december, .sch n => included (1 ≤ n && n ≤ 14 && ![2, 8, 9, 10, 11, 13, 14].contains n)
  | .december, .para 2 n => included ([1, 2, 3, 4, 5, 8].contains n)
  | .december, .para 8 2 => .statutoryDefault
  | .december, .para 8 3 => .enactedClause
  | .december, .limb 8 1 n => included ([1, 3, 5, 6, 8, 9].contains n)
  | .december, .para 14 3 => .statutoryDefault
  | .december, .limb 14 p n => included ([1, 2].contains p && [1, 4].contains n)
  | _, _ => .withheld

def january : PlainDate := ⟨2011, 1, 1, by decide +kernel⟩

def wholeStart (act : Finance) (root : Root) : Option CivilInstant :=
  match basis act root with
  | .withheld => none
  | .enactedClause => some (.beginningOfDay january)
  | .statutoryDefault =>
    match commencement1978 .parliamentAct (some (assent act)) .noProvision with
    | .established atTime => some atTime
    | _ => none

theorem noDateWhenWithheld {act : Finance} {root : Root} (h : basis act root = .withheld) :
    wholeStart act root = none := by simp [wholeStart, h]

theorem defaultFollowsAssent {act : Finance} {root : Root} (h : basis act root = .statutoryDefault) :
    wholeStart act root = some (.beginningOfDay (assent act)) := by
  unfold wholeStart
  rw [h]
  cases act <;> decide +kernel

/-- Separate clock for the effect identified by a clause. A deemed date may
describe a period preceding enactment but cannot establish a prior enactment. -/
inductive Effect where
  | alcoholFirst | alcoholSecond | tobacco | fuel | remittance | options
  | charityPartOne | charityPartThree | incomeParagraph6 | repealsParagraph14
  | cigarettes | vatSpecified | asbestosSettlements
deriving DecidableEq, Repr

def Effect.act : Effect → Finance
  | .cigarettes | .vatSpecified | .asbestosSettlements => .december
  | _ => .april

def Effect.boundary : Effect → CivilInstant
  | .alcoholFirst => .beginningOfDay ⟨2010, 3, 29, by decide +kernel⟩
  | .alcoholSecond => .beginningOfDay ⟨2010, 6, 30, by decide +kernel⟩
  | .tobacco => ⟨⟨2010, 3, 24, by decide +kernel⟩, 18 * 3600⟩
  | .fuel | .repealsParagraph14 => .beginningOfDay ⟨2010, 4, 1, by decide +kernel⟩
  | .remittance | .charityPartOne | .charityPartThree => .beginningOfDay ⟨2010, 4, 6, by decide +kernel⟩
  | .options => .beginningOfDay ⟨2010, 9, 24, by decide +kernel⟩
  | .incomeParagraph6 => .beginningOfDay ⟨2009, 4, 1, by decide +kernel⟩
  | .cigarettes | .vatSpecified => .beginningOfDay january
  | .asbestosSettlements => .beginningOfDay ⟨2006, 4, 6, by decide +kernel⟩

def boundaryReached (effect : Effect) (asOf matter : CivilInstant) : Bool :=
  compare asOf (.beginningOfDay (assent effect.act)) != .lt &&
  compare matter asOf != .gt && compare matter effect.boundary != .lt

theorem noPreAssentInference (effect : Effect) (asOf matter : CivilInstant)
    (h : compare asOf (.beginningOfDay (assent effect.act)) = .lt) :
    boundaryReached effect asOf matter = false := by simp [boundaryReached, h]

/-- Schedule 6 paragraph 33(2). This filter handles the specified definitions
only. A positive result resolves this limitation alone. -/
def charityDefinitionBarrier (otherDefinitionApplies ceasedUnderPartTwo : Finding) : Finding :=
  match otherDefinitionApplies, ceasedUnderPartTwo with
  | .ruledOut, _ | _, .established => .ruledOut
  | .established, .ruledOut => .established
  | _, _ => .unverified

/-- Chapter 31 s.4(2). The input is the statutory deemed-receipt day of a qualifying
premium. It need not equal the date a payment was actually received. -/
def premiumFilter (receipt : Option PlainDate) : Finding :=
  match receipt with
  | none => .unverified
  | some day => if compare day ⟨2011, 1, 4, by decide +kernel⟩ == .lt then .ruledOut else .established

/-- Chapter 33 Sch.8 para.3(3). A prior VAT incurrence by the person or a predecessor
triggers the exclusion, subject to the separate protection in (4). -/
def vatExclusion (person predecessor : Finding) : Finding := person.or predecessor

theorem predecessorCanExclude (p : Finding) : vatExclusion p .established = .established := by
  cases p <;> rfl

/-- S.I. 2011/662 art.2 supplies the date used in c.33 Sch.2 paras.6–7.
It does not appoint Schedule 2 as a whole. -/
def commencementDay : PlainDate := ⟨2011, 4, 6, by decide +kernel⟩

def sinceAppointment : Option PlainDate → Finding
  | none => .unverified
  | some day => if compare day commencementDay == .lt then .ruledOut else .established

/-- Para.6 only, assuming shares or securities held by the investing company
and an amendment listed in (1). The third premise addresses (2)(b) and (3),
including reinvestment of protected money. -/
def investmentFilter (periodEnd issued : Option PlainDate) (protectedMoney : Finding) : Finding :=
  let allowed := match protectedMoney with
    | .established => Finding.ruledOut
    | .ruledOut => Finding.established
    | .unverified => Finding.unverified
  ((sinceAppointment periodEnd).and (sinceAppointment issued)).and allowed

theorem protectedFundsExcluded (periodEnd issued : Option PlainDate) :
    investmentFilter periodEnd issued .established = .ruledOut := by
  unfold investmentFilter
  cases sinceAppointment periodEnd <;> cases sinceAppointment issued <;> rfl

theorem noTobaccoHostFromAmendment : wholeStart .april (.sec 10) = none := rfl
theorem noWholeVATParagraphOne : wholeStart .december (.para 8 1) = none := rfl
theorem appointedScheduleNeedsEvidence : wholeStart .april (.sch 10) = none := rfl
theorem appointmentPowerIsDistinct :
    wholeStart .december (.sec 25) = some (.beginningOfDay (assent .december)) ∧
    wholeStart .december (.sch 9) = none := by decide +kernel

end UKLaw.Legislation.FinanceTiming2010
