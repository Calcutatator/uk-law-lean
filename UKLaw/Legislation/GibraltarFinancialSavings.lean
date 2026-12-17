import UKLaw.Legislation.FinancialServicesRevocations
import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.GibraltarFinancialSavings

open Std.Time FinancialServicesRevocations Interpretation.ProvisionChanges Interpretation.ProvisionLifecycle

def expiryProvisionBegins : PlainDate := ⟨2019, 3, 16, by decide +kernel⟩
def originalExpiry : PlainDate := ⟨2020, 12, 31, by decide +kernel⟩

structure ExpiryExtension where
  amendsOn : PlainDate
  substituteEnd : PlainDate
deriving DecidableEq, Repr

/-- The annual changes to S.I. 2019/589 reg. 12(1), from the signed
    amendment regulations made in 2020–2026. -/
def annualExtensions : List ExpiryExtension := [
  ⟨⟨2020, 12, 14, by decide +kernel⟩, ⟨2021, 12, 31, by decide +kernel⟩⟩,
  ⟨⟨2021, 12, 15, by decide +kernel⟩, ⟨2022, 12, 31, by decide +kernel⟩⟩,
  ⟨⟨2022, 12, 15, by decide +kernel⟩, ⟨2023, 12, 31, by decide +kernel⟩⟩,
  ⟨⟨2023, 12, 15, by decide +kernel⟩, ⟨2024, 12, 31, by decide +kernel⟩⟩,
  ⟨⟨2024, 12, 16, by decide +kernel⟩, ⟨2025, 12, 31, by decide +kernel⟩⟩,
  ⟨⟨2025, 12, 16, by decide +kernel⟩, ⟨2026, 12, 31, by decide +kernel⟩⟩,
  ⟨⟨2026, 12, 16, by decide +kernel⟩, ⟨2027, 12, 31, by decide +kernel⟩⟩
]

def validExtensionChain (endDay : PlainDate) (extensions : List ExpiryExtension) : Bool :=
  match extensions with
  | [] => true
  | next :: rest =>
    onOrAfter endDay next.amendsOn && next.substituteEnd == endDay.addYearsClip 1 &&
      validExtensionChain next.substituteEnd rest

theorem eachExtensionTakesEffectWithinThePreviousPeriod : validExtensionChain originalExpiry annualExtensions :=
  by decide +kernel

def passportPartsExpiryAsAt (day : PlainDate) : Option DayBoundary :=
  if !(onOrAfter day expiryProvisionBegins) then none else
    some (.endsDay (annualExtensions.foldl
      (fun endDay extension => if onOrAfter day extension.amendsOn then extension.substituteEnd else endDay)
      originalExpiry))

example : (passportPartsExpiryAsAt currentReview).map (·.hasEndedBy currentReview) = some .ruledOut :=
  by decide +kernel
example : (passportPartsExpiryAsAt january2027).map (·.hasEndedBy january2027) = some .ruledOut :=
  by decide +kernel
example : (passportPartsExpiryAsAt january2028).map (·.hasEndedBy january2028) = some .established :=
  by decide +kernel

inductive SavingRoute where
  | listedExitInstrument (listedCoverage : Finding) (madeUnderWithdrawalActBeforeCompletion : Finding)
      (changesEarlierApplicationOnOrAfterCompletion : Finding)
  | listedTechnicalStandard (listedCoverage changedUnder2018Regulations noDisapplication : Finding)
  | specifiedEnactment (specifiedCoverage changedUnderWithdrawalActRegulations : Finding)
deriving Repr

/-- S.I. 2019/680 reg. 11(1)–(4). The matter must be one of the activities
    and functions defined by para. (1)(b). A saved case uses the
    pre-completion rule with the modifications required by para. (4). -/
def readsEarlierLaw (relevantMatter : Finding) (route : SavingRoute) : Finding :=
  relevantMatter.and (match route with
    | .listedExitInstrument listed made changes => (listed.and made).and changes
    | .listedTechnicalStandard listed changed noDisapplication => (listed.and changed).and noDisapplication
    | .specifiedEnactment listed changed => listed.and changed)

inductive NamedSaving where
  | capitalRequirements2018
  | euroCreditTransfers2018
deriving DecidableEq, Repr

/-- The No. 15 commencement order ends the entry for the capital
    requirements instrument. The saving for euro payments excludes reg. 6(2). -/
def namedCoverage (day : PlainDate) (entry : NamedSaving) (excludedRegulation6Part2 : Bool) : Finding :=
  if !(onOrAfter day AssimilatedLaw.ipCompletionDay) then .ruledOut else
  match entry with
  | .capitalRequirements2018 => if onOrAfter day january2027 then .ruledOut else .established
  | .euroCreditTransfers2018 => if excludedRegulation6Part2 then .ruledOut else .established

example : namedCoverage january2027 .capitalRequirements2018 false = .ruledOut := by decide +kernel
example : namedCoverage january2027 .euroCreditTransfers2018 false = .established := by decide +kernel
example : namedCoverage currentReview .euroCreditTransfers2018 true = .ruledOut := by decide +kernel
example : readsEarlierLaw .established (.listedTechnicalStandard .established .established .unverified) =
    .unverified := by decide +kernel

end UKLaw.GibraltarFinancialSavings
