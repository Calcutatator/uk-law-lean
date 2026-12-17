import UKLaw.Interpretation.PrimaryCommencement

/-! Debt Relief (Developing Countries) Act 2010 as enacted, with SI 2011/1336.
A calculation for an identified qualifying debt or qualifying part. Country
classification, valuations, severance, and the legal classifications in
sections 1–2 and 5–7 are inputs. No currency rounding rule is assumed. -/
namespace UKLaw.Legislation.DebtRelief2010
open Std.Time UKLaw.Interpretation.PrimaryCommencement

/-- S.9(1),(3)–(5). Establish displacement of the *initial* sunset by a
timely permanent order. Lack of evidence also leaves extensions open. -/
def permanentBefore (made boundary : PlainDate) (authorised : Finding) : Finding :=
  if compare (made.addDays 1) boundary = .lt then authorised else .unverified

theorem initial_sunset_displaced :
    readTiming .parliamentAct ⟨2010, 4, 8, by decide⟩ .commencement
      (.monthsAndDaysBeginningFromAssent 0 2 0) = .dated .commencement ⟨2010, 6, 8, by decide⟩ ∧
    readTiming .parliamentAct ⟨2010, 6, 8, by decide⟩ .conditionalExpiry
      (.monthsAndDaysBeginningFromAssent 0 12 0) = .dated .conditionalExpiry ⟨2011, 6, 8, by decide⟩ ∧
    (⟨2011, 5, 25, by decide⟩ : PlainDate).addDays 1 = ⟨2011, 5, 26, by decide⟩ ∧
    permanentBefore ⟨2011, 5, 25, by decide⟩ ⟨2011, 6, 8, by decide⟩ .established = .established ∧
    permanentBefore ⟨2011, 6, 7, by decide⟩ ⟨2011, 6, 8, by decide⟩ .established = .unverified := by
  decide +kernel

/-- Section 2(10), only where qualification is in issue in proceedings.
An absence of proof of domestic status must itself be established. -/
def externalInDispute : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

/-- Section 4(2),(3). A/B uses the counterfactual reduced amount at
completion point and the unreduced debt, expressed in the same units. -/
inductive Country
  | initiative (reduced original : Nat)
  | potential
  | unresolved
deriving DecidableEq, Repr

def proportion : Country → Option Rat
  | .initiative a b => if b = 0 then none else some ((a : Rat) / b)
  | .potential => some (33 / 100)
  | .unresolved => none

/-- Sections 3(1),(3)–(7) and 5(3),(4),(6). The baseline for compromises
and refinancing is what would have been recoverable without the agreement.
Amounts under those agreements, judgments and awards can only be reduced. -/
inductive Claim
  | ordinary
  | compromise (contracted : Rat)
  | refinancing (contracted : Rat)
  | judgmentOrAward (face : Rat)
deriving Repr, DecidableEq

def applyCap (amount : Rat) : Claim → Rat
  | .ordinary => amount
  | .compromise x | .refinancing x | .judgmentOrAward x => min x amount

theorem cannot_increase_award (counterfactual face : Rat) :
    applyCap counterfactual (.judgmentOrAward face) ≤ face := by
  change (if face ≤ counterfactual then face else counterfactual) ≤ face
  split <;> grind

/-- Section 6(1)–(4). The proceeding must be of the specified UK kind
and the relevant time must not precede commencement. A timely offer is
strictly before the relevant time. Its value need only equal the target. -/
inductive Offer
  | noneBefore
  | timely (value : Rat)
  | unresolved
deriving DecidableEq, Repr

def offerCondition (applicable : Finding) (offer : Offer) (target : Rat) : Finding :=
  let sufficient := match offer with
    | .noneBefore => Finding.ruledOut
    | .timely amount => if target ≤ amount then .established else .ruledOut
    | .unresolved => .unverified
  match applicable, sufficient with
  | .ruledOut, _ | _, .established => .established
  | .established, .ruledOut => .ruledOut
  | _, _ => .unverified

structure Case where
  qualifies : Finding
  country : Country
  claim : Claim
  baseline : Rat
  section6Applies : Finding
  offer : Offer
  reducedNetPresentValue : Rat
  fullEnforcementRequired : Finding
  seekingRepayment : Bool

/-- Only calculate the section 3 or 5 amount when each precondition is
established. Sections 7 and 8 exclude mandatory full enforcement and
recovery of payments already made. `none` makes no award of zero. -/
def calculation (c : Case) : Option Rat := do
  guard (c.qualifies = .established ∧ c.fullEnforcementRequired = .ruledOut ∧
    c.seekingRepayment = false ∧ 0 ≤ c.baseline ∧ 0 ≤ c.reducedNetPresentValue)
  guard (offerCondition c.section6Applies c.offer c.reducedNetPresentValue = .established)
  let r ← proportion c.country
  let amount := applyCap (r * c.baseline) c.claim
  guard (0 ≤ amount)
  return amount

theorem no_recovery (c : Case) (h : c.seekingRepayment = true) : calculation c = none := by
  simp [calculation, h, guard]

theorem full_enforcement (c : Case) (h : c.fullEnforcementRequired = .established) :
    calculation c = none := by
  simp [calculation, h, guard]

private def sample : Case :=
  ⟨.established, .potential, .ordinary, 101, .established, .timely 33, 33, .ruledOut, false⟩

example : calculation sample = some (3333 / 100) ∧
    calculation {sample with offer := .timely 32} = none ∧
    calculation {sample with country := .initiative 1 0} = none ∧
    calculation {sample with country := .initiative 1 3} = some (101 / 3) ∧
    calculation {sample with claim := .compromise 12} = some 12 ∧
    calculation {sample with claim := .refinancing 35} = some (3333 / 100) ∧
    calculation {sample with claim := .judgmentOrAward 5} = some 5 ∧
    calculation {sample with qualifies := .unverified} = none ∧
    offerCondition .unverified .noneBefore 0 = .unverified := by decide +kernel

end UKLaw.Legislation.DebtRelief2010
