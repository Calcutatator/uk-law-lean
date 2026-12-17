import UKLaw.Interpretation.Periods

/-! Alcohol (Minimum Pricing) (Scotland) Act 2012 and the mandatory conditions
in the Licensing (Scotland) Act 2005, schedules 3 and 4. Local civil dates.
The date and price rules do not decide enforcement or liability. -/
namespace UKLaw.Legislation.ScottishMinimumPrice2012

open Std.Time

def assent : PlainDate := ⟨2012, 6, 29, by decide⟩
def orderPowers : PlainDate := ⟨2017, 12, 6, by decide⟩
def full : PlainDate := ⟨2018, 5, 1, by decide⟩
def tradeChange : PlainDate := ⟨2020, 4, 3, by decide⟩
def continuationMade : PlainDate := ⟨2024, 4, 23, by decide⟩
def continuationEffective : PlainDate := ⟨2024, 4, 30, by decide⟩
def increased : PlainDate := ⟨2024, 9, 30, by decide⟩
def through : PlainDate := ⟨2026, 12, 11, by decide⟩

inductive Start where
  | outside | awaiting | orderMakingOnly | fullyStarted
deriving DecidableEq, Repr

/-- S.5 and SSI 2017/402 and 2018/88, both art.2. A start is historical.
This function does not test whether a provision later expired. -/
def commencement (sectionNo : Nat) (day : PlainDate) : Start :=
  if sectionNo == 0 || sectionNo > 6 then .outside
  else if compare day assent == .lt then .awaiting
  else if sectionNo >= 5 || compare day full != .lt then .fullyStarted
  else if sectionNo == 1 && compare day orderPowers != .lt then .orderMakingOnly
  else .awaiting

def lastFive := Interpretation.Periods.lastDayBeginningWith full 60
def lastSix := Interpretation.Periods.lastDayBeginningWith full 72

/-- S.2(1)–(5). The order must be made after the five-year period and
before the end of the six-year period. Both start on full commencement. -/
def timely (made : PlainDate) : Bool :=
  compare made lastFive == .gt && compare made lastSix != .gt

/-- The order recites approval and expressly continues both paragraphs.
Test its commencement by the last day separately from the making window. -/
def continued : Bool :=
  timely continuationMade && compare continuationEffective continuationMade != .lt &&
    compare continuationEffective lastSix != .gt

inductive Rate where
  | outsidePeriod | excludedTrade | unresolved | pence (perUnit : Nat)
deriving DecidableEq, Repr

/-- SSI 2018/135 arts.2 and 2A as amended. The Boolean permits a separate
counterfactual with no continuation. A trade sale is for the buyer's trade. -/
def rateWith (continuation : Bool) (day : PlainDate) (toTrade : Finding) : Rate :=
  if compare day through == .gt then .unresolved
  else if compare day full == .lt || (!continuation && compare day lastSix == .gt) then
    .outsidePeriod
  else if compare day tradeChange == .lt then .pence 50
  else match toTrade with
    | .established => .excludedTrade
    | .unverified => .unresolved
    | .ruledOut => .pence (if compare day increased == .lt then 50 else 65)

def rate := rateWith continued

/-- Strength in basis points of ABV, e.g. 1250 for 12.50%.
An independently established strength is an input when the deeming rule
does not apply. Unknown compliance does not authorise a fallback. -/
structure Strength where
  container : Finding
  compliantMark : Finding
  marked : Option Nat
  independent : Option Nat
deriving DecidableEq, Repr

def Strength.basisPoints (s : Strength) : Option Nat :=
  match s.container.and s.compliantMark with
  | .established => s.marked
  | .ruledOut => s.independent
  | .unverified => none

/-- MPU × S × V × 100 pence, where S = b / 10000 and V = ml / 1000.
The exact rational price is numerator / 100000 pence. -/
def numerator (r b ml : Nat) : Nat := r * b * ml

def leastPence (r b ml : Nat) : Nat := (numerator r b ml + 99999) / 100000

/-- For every whole-penny sale price this ceiling comparison is equivalent
to comparing with the original formula after clearing denominators. -/
theorem wholePenceIffFormula (r b ml price : Nat) :
    leastPence r b ml ≤ price ↔ r * b * ml * 100 ≤ price * 10000000 := by
  unfold leastPence numerator
  omega

theorem increasedRateNeverLowersMinimum (b ml : Nat) :
    leastPence 50 b ml ≤ leastPence 65 b ml := by
  have h := Nat.mul_le_mul_right ml (Nat.mul_le_mul_right b (show 50 ≤ 65 by decide))
  unfold leastPence numerator
  omega

/-- A covered sale on the premises under s.27(1) or s.60(1), after any
exceptions to the applicable schedule have been checked. -/
inductive Scope where
  | premises | occasional | outside | unverified
deriving DecidableEq, Repr

/-- One measured alcoholic product, alone or with other goods or services
for a single price. There is no deduction for those other items. -/
inductive Offer where
  | alone (pence : Nat)
  | singlePrice (totalPence : Nat)
deriving DecidableEq, Repr

def Offer.price : Offer → Nat
  | .alone p | .singlePrice p => p

inductive Result where
  | outside | unresolved | below (least : Nat) | meets (least : Nat)
deriving DecidableEq, Repr

def comparePrice (floor actual : Nat) : Result :=
  if actual < floor then .below floor else .meets floor

def assess (day : PlainDate) (licence : Scope) (toTrade : Finding) (strength : Strength)
    (ml : Nat) (offer : Offer) : Result :=
  if licence == .outside then .outside
  else match rate day toTrade with
    | .outsidePeriod | .excludedTrade => .outside
    | .unresolved => .unresolved
    | .pence r =>
      if licence == .unverified || ml == 0 then .unresolved
      else match strength.basisPoints with
        | none => .unresolved
        | some b =>
          if b == 0 || b > 10000 then .unresolved
          else comparePrice (leastPence r b ml) offer.price

theorem singlePriceUsesFullAmount (day : PlainDate) (licence : Scope) (trade : Finding)
    (s : Strength) (ml p : Nat) :
    assess day licence trade s ml (.singlePrice p) = assess day licence trade s ml (.alone p) := by
  rfl

theorem bothLicencesUseSameFormula (day : PlainDate) (trade : Finding) (s : Strength)
    (ml : Nat) (offer : Offer) :
    assess day .premises trade s ml offer = assess day .occasional trade s ml offer := by
  rfl

/-- Distinct package rule, Sch.3 para.6B and Sch.4 para.5B. Assume a
covered licence. Entries represent the separately offered prices of the
alcoholic products only. Include an entry for each product, even repeats.
Other products in the same package do not remove this test. -/
def packageTest (allSoldSeparately : Finding) (prices : List Nat) (paid : Nat) : Result :=
  if prices.length < 2 then .outside
  else match allSoldSeparately with
    | .ruledOut => .outside
    | .unverified => .unresolved
    | .established => comparePrice prices.sum paid

/-- [2017] UKSC 76, paras.1, 63–64. A historical holding on the proposal
and evidence before the Court. No general proportionality algorithm. -/
inductive Issue where
  | proposedRegime2017 | continuation2024 | increasedRate2024 | individualSale
deriving DecidableEq, Repr

inductive Holding where
  | appealDismissedProportionalityConclusionUpheld | notDecidedHere
deriving DecidableEq, Repr

def whiskyAppeal : Issue → Holding
  | .proposedRegime2017 => .appealDismissedProportionalityConclusionUpheld
  | _ => .notDecidedHere

end UKLaw.Legislation.ScottishMinimumPrice2012
