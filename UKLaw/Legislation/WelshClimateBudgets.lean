import Init.Data.Rat
import UKLaw.Core

/-! Part 2 of the Environment (Wales) Act 2016 and the implementing instruments
captured for the 11 December 2026 audit. The regulation tables give the rates established
by those source editions. -/

namespace UKLaw.Legislation.WelshClimateBudgets

open Std.Time

/-- Environment (Wales) Act 2016, sections 37 and 38. -/
inductive Gas where
  | carbonDioxide | methane | nitrousOxide | hydrofluorocarbons
  | perfluorocarbons | sulphurHexafluoride | nitrogenTrifluoride
deriving DecidableEq, Repr

def gases : List Gas :=
  [.carbonDioxide, .methane, .nitrousOxide, .hydrofluorocarbons, .perfluorocarbons,
    .sulphurHexafluoride, .nitrogenTrifluoride]

def baselineYear : Gas → Nat
  | .carbonDioxide | .methane | .nitrousOxide => 1990
  | .hydrofluorocarbons | .perfluorocarbons | .sulphurHexafluoride | .nitrogenTrifluoride => 1995

/-- S.I. 2018/1302 regs. 3 and 4 and Schedules 1 and 2. Use international-flight fuel
    for aviation and all-ports traffic for shipping. Each ratio uses the same measure
    for Wales and for the United Kingdom. An unavailable denominator leaves the result open. -/
def transportAttributionYear (gas : Gas) (year : Nat) : Bool :=
  year == baselineYear gas || (2016 ≤ year && year ≤ 2050)

def attributableTransportEmissions (ukEmissions welshShare ukTotal : Rat) : Option Rat :=
  if ukTotal > 0 then some (ukEmissions * welshShare / ukTotal) else none

/-- The quantities use a common unit of carbon dioxide equivalent under section 51.
    Removals are the amounts attributed to Welsh land use, land-use change or forestry. -/
structure GasAmounts where
  welshSources : Rat
  internationalAviation : Rat
  internationalShipping : Rat
  removals : Rat
deriving DecidableEq, Repr

def netWelshEmissions (amounts : GasAmounts) : Rat :=
  amounts.welshSources + amounts.internationalAviation + amounts.internationalShipping - amounts.removals

def baseline (amounts : Gas → Nat → GasAmounts) : Rat :=
  (gases.map fun gas => netWelshEmissions (amounts gas (baselineYear gas))).sum

/-- Sections 33 and 36 use credits and debits recognized under the accounting regulations. -/
structure CarbonUnits where
  credited : Rat
  debited : Rat
deriving DecidableEq, Repr

def netWelshEmissionsAccount (emissions : Rat) (units : CarbonUnits) : Rat :=
  emissions - units.credited + units.debited

def netReductionFromUnits (chargeable : CarbonUnits) : Rat :=
  chargeable.credited - chargeable.debited

inductive BudgetPeriod where
  | first | second | third | fourth | fifth | sixth | seventh
deriving DecidableEq, Repr

def BudgetPeriod.firstYear : BudgetPeriod → Nat
  | .first => 2016
  | .second => 2021
  | .third => 2026
  | .fourth => 2031
  | .fifth => 2036
  | .sixth => 2041
  | .seventh => 2046

def BudgetPeriod.lastYear (period : BudgetPeriod) : Nat := period.firstYear + 4

def BudgetPeriod.includes (period : BudgetPeriod) (year : Nat) : Bool :=
  period.firstYear ≤ year && year ≤ period.lastYear

def part2Commencement (assent : PlainDate) : PlainDate := assent.addMonthsClip 2

private def part2Day : PlainDate := part2Commencement ⟨2016, 3, 21, by decide +kernel⟩
private def firstRegulationsDay : PlainDate := ⟨2018, 12, 6, by decide +kernel⟩
private def revisedTargetsDay : PlainDate := ⟨2021, 3, 19, by decide +kernel⟩
private def fourthBudgetDay : PlainDate := ⟨2025, 12, 5, by decide +kernel⟩

private def activeOn (asOf start : PlainDate) : Bool := compare asOf start != .lt

/-- Reduction from the baseline under sections 29 and 30 and the target regulations. -/
def targetReduction (asOf : PlainDate) (year : Nat) : Option Nat :=
  match year with
  | 2050 => if activeOn asOf revisedTargetsDay then some 100 else if activeOn asOf part2Day then some 80 else none
  | 2020 => if activeOn asOf firstRegulationsDay then some 27 else none
  | 2030 => if activeOn asOf revisedTargetsDay then some 63 else if activeOn asOf firstRegulationsDay then some 45 else none
  | 2040 => if activeOn asOf revisedTargetsDay then some 89 else if activeOn asOf firstRegulationsDay then some 67 else none
  | _ => none

/-- The made carbon-budget regulations express the cap as an average reduction. -/
def budgetReduction (asOf : PlainDate) : BudgetPeriod → Option Nat
  | .first => if activeOn asOf firstRegulationsDay then some 23 else none
  | .second => if activeOn asOf revisedTargetsDay then some 37 else if activeOn asOf firstRegulationsDay then some 33 else none
  | .third => if activeOn asOf revisedTargetsDay then some 58 else none
  | .fourth => if activeOn asOf fourthBudgetDay then some 73 else none
  | .fifth | .sixth | .seventh => none

def creditLimitPercent (asOf : PlainDate) : BudgetPeriod → Option Nat
  | .first => if activeOn asOf firstRegulationsDay then some 10 else none
  | .second => if activeOn asOf revisedTargetsDay then some 0 else none
  | .third => if activeOn asOf fourthBudgetDay then some 0 else none
  | .fourth | .fifth | .sixth | .seventh => none

inductive UnitKind where
  | kyotoCertifiedEmissionReduction
  | parisArticle64EmissionsReduction
deriving DecidableEq, Repr

/-- Carbon Accounting (Wales) Regulations 2018 reg. 3, as substituted by S.I. 2025/1270. -/
def unitKindOn (asOf : PlainDate) : Option UnitKind :=
  if activeOn asOf fourthBudgetDay then some .parisArticle64EmissionsReduction
  else if activeOn asOf firstRegulationsDay then some .kyotoCertifiedEmissionReduction
  else none

structure CreditDeclaration where
  kind : UnitKind
  heldInWelshAccount : Bool
  declaredForYear : Option Nat
  cancelledAfterDeclaration : Bool
  reasonablyBelievedUsedForNonWelshEmissions : Bool

/-- Regulation 5, read with regulation 3. The cap for the relevant period is tested separately. -/
def carbonUnitCredited (asOf : PlainDate) (year : Nat) (facts : CreditDeclaration) : Bool :=
  unitKindOn asOf == some facts.kind && facts.heldInWelshAccount &&
  facts.declaredForYear == some year && facts.cancelledAfterDeclaration &&
  !facts.reasonablyBelievedUsedForNonWelshEmissions

/-- Regulation 4(3)–(5). A mistaken, undeclared transfer can be returned to its original account. -/
def mayReturnCreditUnit (administratorSatisfiedOfError declarationMade : Bool) : Bool :=
  administratorSatisfiedOfError && !declarationMade

def targetLimit (baselineEmissions : Rat) (percentReduction : Nat) : Rat :=
  baselineEmissions * (100 - (percentReduction : Rat)) / 100

def carbonBudgetLimit (baselineEmissions : Rat) (percentReduction : Nat) : Rat :=
  5 * targetLimit baselineEmissions percentReduction

def withinCreditLimit (budget : Rat) (percent : Nat) (credited : Rat) : Bool :=
  credited ≤ budget * (percent : Rat) / 100

/-- Sections 41(7) and 43(5) make the statutory statement the source for checking results. -/
def statementShowsLimitMet (account limit : Rat) : Bool := account ≤ limit

private def firstDayOfYear (year : Nat) : PlainDate :=
  PlainDate.ofYearMonthDayClip (Year.Offset.ofNat year) 1 1

def interimTargetsSetInTime (setOn : PlainDate) : Bool := compare setOn (firstDayOfYear 2019) == .lt

/-- Section 31(4). A dated event at the five-year boundary needs its time of day.
    The initial setting event is distinct from a later amendment. -/
def budgetSettingTimeliness (period : BudgetPeriod) (setOn : PlainDate) : Finding :=
  match period with
  | .first | .second => if compare setOn (firstDayOfYear 2019) == .lt then .established else .ruledOut
  | _ => match compare setOn (firstDayOfYear (period.firstYear - 5)) with
    | .lt => .established
    | .eq => .unverified
    | .gt => .ruledOut

inductive PlanDeadline where
  | asSoonAsReasonablyPracticableAfter (setting : PlainDate)
  | before (day : PlainDate)
deriving DecidableEq, Repr

def planDeadline (period : BudgetPeriod) (setOn : PlainDate) : PlanDeadline :=
  if period == .first then .asSoonAsReasonablyPracticableAfter setOn
  else .before (firstDayOfYear (period.firstYear + 1))

/-- First day outside the period for laying a statement under section 41 or 43. -/
def statementCutoff (lastYear : Nat) : PlainDate := firstDayOfYear (lastYear + 3)

def mayCombineStatements (period : BudgetPeriod) (year : Nat) : Bool :=
  (year == 2020 || year == 2030 || year == 2040 || year == 2050) && period.includes year

def compensationReportDueBy (statementLaid : PlainDate) (account budget : Rat) : Option PlainDate :=
  if account > budget then some (statementLaid.addMonthsClip 3) else none

def advisoryReviewDueBy (statementLaid : PlainDate) : PlainDate := statementLaid.addMonthsClip 6

def ministerialResponseDueBy (adviceReceived : PlainDate) : PlainDate := adviceReceived.addMonthsClip 6

structure AdjacentBudgets where
  earlierPeriod : BudgetPeriod
  earlierAmount : Rat
  laterPeriod : BudgetPeriod
  laterAmount : Rat
deriving DecidableEq, Repr

private def validTransfer (budgets : AdjacentBudgets) (consulted : Bool) (amount : Rat) : Bool :=
  consulted && amount > 0 && budgets.earlierPeriod.lastYear + 1 == budgets.laterPeriod.firstYear

/-- Section 40(1)–(3) and (7). The one per cent cap is measured on the later budget. -/
def carryBack (budgets : AdjacentBudgets) (consulted : Bool) (amount : Rat) : Option AdjacentBudgets :=
  if validTransfer budgets consulted amount && amount * 100 ≤ budgets.laterAmount then
    some { budgets with earlierAmount := budgets.earlierAmount + amount,
                        laterAmount := budgets.laterAmount - amount }
  else none

/-- Section 40(4)–(7). Only the unused part of the earlier budget can be carried forward. -/
def carryForward (budgets : AdjacentBudgets) (consulted : Bool) (account amount : Rat) : Option AdjacentBudgets :=
  if validTransfer budgets consulted amount && amount ≤ budgets.earlierAmount - account then
    some { budgets with earlierAmount := budgets.earlierAmount - amount,
                        laterAmount := budgets.laterAmount + amount }
  else none

/-- Section 32(2) permits a change on any of the listed bases. -/
structure ChangeGrounds where
  satisfiedOfScientificDevelopment : Bool
  satisfiedOfLawOrPolicyDevelopment : Bool
  advisoryRecommendation : Bool
  connectedToTransportOrGasRegulations : Bool

def changeGroundEstablished (facts : ChangeGrounds) : Bool :=
  facts.satisfiedOfScientificDevelopment || facts.satisfiedOfLawOrPolicyDevelopment ||
  facts.advisoryRecommendation || facts.connectedToTransportOrGasRegulations

/-- Sections 29(3) and 32(2). Separate advice and instrument procedure requirements apply. -/
def longTermTargetChangeWithinPower (newReduction : Nat) (facts : ChangeGrounds) : Bool :=
  newReduction > 80 && changeGroundEstablished facts

/-- Sections 44 and 48. A negative instrument may contain only these specified provisions. -/
inductive RegulationProvision where
  | designateAdvisoryBodyWithoutPrimaryAmendment
  | internationalReportingPractice
  | other
deriving DecidableEq, Repr

def needsApprovedDraft (provisions : List RegulationProvision) : Bool := provisions.contains .other

end UKLaw.Legislation.WelshClimateBudgets
