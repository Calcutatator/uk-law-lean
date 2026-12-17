import UKLaw.Core

namespace UKLaw.FinancialCollateral

open Std.Time

structure AppropriationFacts where
  qualifyingSecurityArrangement : Finding
  securityInterestCreatedOrArising : Finding
  powerUnderItsTerms : Finding
  exercisedAccordingToTerms : Finding
deriving Repr

/-- S.I. 2003/3226 reg. 17 in its version reviewed on 11 December 2026.
    This models the exercise that triggers the statutory vesting rule. -/
def statutoryExercise (facts : AppropriationFacts) : Finding :=
  List.foldl Finding.and .established [
    facts.qualifyingSecurityArrangement, facts.securityInterestCreatedOrArising,
    facts.powerUnderItsTerms, facts.exercisedAccordingToTerms
  ]

structure AppropriationEffect where
  foreclosureOrderRequired : Bool
  equityOfRedemptionExtinguished : Bool
  legalAndBeneficialInterestVests : Bool
deriving DecidableEq, Repr

def exerciseEffect (facts : AppropriationFacts) : Assessment AppropriationEffect :=
  match statutoryExercise facts with
  | .established => .established ⟨false, true, true⟩
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter

inductive Account where
  | equalValues
  | takerAccountsToProvider (amount : Nat)
  | providerRemainsLiable (amount : Nat)
deriving DecidableEq, Repr

/-- The two amounts are in the same currency and unit at the applicable
    valuation. Reg. 18(1) requires the agreed method and commercial reasonableness. -/
def valuationComplies (accordingToTerms commerciallyReasonable : Finding) : Finding :=
  accordingToTerms.and commerciallyReasonable

/-- S.I. 2003/3226 reg. 18(2). The caller establishes the relevant financial
    obligations and provides the valuation. -/
def accountForDifference (collateral obligations : Nat) : Account :=
  match compare collateral obligations with
  | .lt => .providerRemainsLiable (obligations - collateral)
  | .eq => .equalValues
  | .gt => .takerAccountsToProvider (collateral - obligations)

def beginningOfRegulation17 : PlainDate := ⟨2003, 12, 26, by decide +kernel⟩
def replacementOfRegulation17 : PlainDate := ⟨2011, 4, 6, by decide +kernel⟩

inductive Regulation17Version where
  | mortgage
  | securityInterest
deriving DecidableEq, Repr

/-- The 2010 amendment replaced reg. 17 from 6 April 2011. The source date
    for an earlier case is the exercise at issue. -/
def versionOfRegulation17 (exercise : PlainDate) : Option Regulation17Version :=
  if compare exercise beginningOfRegulation17 == .lt then none
  else some (if compare exercise replacementOfRegulation17 == .lt then .mortgage else .securityInterest)

example : versionOfRegulation17 ⟨2003, 12, 11, by decide +kernel⟩ = none := by decide +kernel
example : versionOfRegulation17 ⟨2007, 4, 27, by decide +kernel⟩ = some .mortgage := by decide +kernel
example : versionOfRegulation17 ⟨2026, 12, 11, by decide +kernel⟩ = some .securityInterest := by decide +kernel

example : accountForDifference 120 100 = .takerAccountsToProvider 20 := by decide +kernel
example : accountForDifference 80 100 = .providerRemainsLiable 20 := by decide +kernel
example : accountForDifference 100 100 = .equalValues := by decide +kernel
example : valuationComplies .established .ruledOut = .ruledOut := by decide +kernel

example : exerciseEffect ⟨.established, .established, .established, .established⟩ =
    .established ⟨false, true, true⟩ := by decide +kernel

end UKLaw.FinancialCollateral
