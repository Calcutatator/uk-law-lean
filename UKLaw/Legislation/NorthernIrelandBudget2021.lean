import UKLaw.Interpretation.PrimaryCommencement

namespace UKLaw.NorthernIrelandBudget2021

open Std.Time

inductive Enactment where
  | budget2021
  | secondBudget2021
  | budget2022
deriving DecidableEq, Repr

def assent : Enactment → PlainDate
  | .budget2021 => ⟨2021, 3, 23, by decide +kernel⟩
  | .secondBudget2021 => ⟨2021, 8, 4, by decide +kernel⟩
  | .budget2022 => ⟨2022, 3, 24, by decide +kernel⟩

def yearEnd : PlainDate := ⟨2022, 3, 31, by decide +kernel⟩

inductive AuthorityKind where
  | issueAndAppropriation
  | resourcesExcludingAccruingResources
  | accruingResourceLimits
  | temporaryBorrowing
deriving DecidableEq, Repr

structure Authority where
  act : Enactment
  sectionNumber : Nat
  aggregatePounds : Option Nat
deriving DecidableEq, Repr

-- An absent amount for accruing resources leaves the amounts in the
-- applicable schedule. It does not represent a zero or an unlimited cap.
def authority (act : Enactment) (kind : AuthorityKind) : Option Authority :=
  match act, kind with
  | .budget2021, .issueAndAppropriation => some ⟨act, 4, some 10081611000⟩
  | .budget2021, .resourcesExcludingAccruingResources => some ⟨act, 6, some 11194733000⟩
  | .budget2021, .temporaryBorrowing => some ⟨act, 5, some 5040806000⟩
  | .secondBudget2021, .issueAndAppropriation => some ⟨act, 1, some 10342800000⟩
  | .secondBudget2021, .resourcesExcludingAccruingResources => some ⟨act, 3, some 11843690000⟩
  | .secondBudget2021, .accruingResourceLimits => some ⟨act, 4, none⟩
  | .secondBudget2021, .temporaryBorrowing => some ⟨act, 2, some 5171400000⟩
  | .budget2022, .issueAndAppropriation => some ⟨act, 1, some 21827567000⟩
  | .budget2022, .resourcesExcludingAccruingResources => some ⟨act, 2, some 24645707000⟩
  | .budget2022, .accruingResourceLimits => some ⟨act, 3, none⟩
  | _, _ => none

/-- Budget Act (Northern Ireland) 2022 ss. 1(3), 2(4) and 3(3).
    Its 2021–22 authorisations replace the corresponding earlier ones.
    The 2022 borrowing provision is for the following service year. -/
def authoritiesForServiceYear (serviceYearEnd lawAsOf : PlainDate) (kind : AuthorityKind) : List Authority :=
  if serviceYearEnd != yearEnd then []
  else
    let started := fun act => (compare lawAsOf (assent act)).isGE
    let acts := if started .budget2022 && kind != .temporaryBorrowing then
      [Enactment.budget2022]
    else [.budget2021, .secondBudget2021].filter started
    acts.filterMap (authority · kind)

/-- Each 2021 borrowing authority specifies the same last repayment day
    for principal and interest. The supersession clauses concern supply
    and resources. -/
def borrowingRepaymentLastDay : Enactment → Option PlainDate
  | .budget2021 | .secondBudget2021 => some yearEnd
  | .budget2022 => none

def repealedWholeActs : List (Nat × Nat) :=
  [(2018, 8), (2018, 20), (2019, 11), (2019, 30)]

/-- Section 5 and Schedule 3 of the second 2021 Act. This checks the
    repeal itself. The application of savings to earlier matters is a
    separate question. -/
def wholeRepealBySecondAct (lawAsOf : PlainDate) (act : Nat × Nat) : Bool :=
  (compare lawAsOf (assent .secondBudget2021)).isGE && repealedWholeActs.contains act

end UKLaw.NorthernIrelandBudget2021
