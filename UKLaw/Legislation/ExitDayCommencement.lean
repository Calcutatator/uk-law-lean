import UKLaw.Legislation.AssimilatedLaw

namespace UKLaw.ExitDayCommencement

open Std.Time AssimilatedLaw

def exitDay : PlainDate := ⟨2020, 1, 31, by decide +kernel⟩
def exitInstant : CivilInstant := ⟨exitDay, 23 * 60 * 60⟩

inductive Anchor where
  | exitDay
  | ipCompletionDay
deriving DecidableEq, Repr

inductive Relation where
  | immediatelyBefore
  | on
  | afterAsSpecified
deriving DecidableEq, Repr

structure ExitReference where
  anchor : Anchor
  relation : Relation
deriving DecidableEq, Repr

def madeBeforeExit (madeDay : PlainDate) : Finding :=
  match compare madeDay exitDay with
  | .lt => .established
  | .eq => .unverified
  | .gt => .ruledOut

/-- Withdrawal Agreement Act 2020 Sch. 5 para. 1(1)–(2).
    The relevant provision is one in subordinate legislation made under an
    enactment. An express disapplication operates to its stated extent. -/
def readReference (reference : ExitReference) (qualifies expressDisapplication : Finding) :
    Assessment ExitReference :=
  if reference.anchor == .ipCompletionDay then .established reference
  else match qualifies, expressDisapplication with
    | .ruledOut, _ | _, .established => .established reference
    | .established, .ruledOut => .established { reference with anchor := .ipCompletionDay }
    | _, _ => .needsEvidence .commencementText

inductive Boundary where
  | immediatelyBefore (instant : CivilInstant)
  | at (instant : CivilInstant)
  | afterAsSpecified (anchor : CivilInstant)
deriving DecidableEq, Repr

def ExitReference.boundary (reference : ExitReference) : Boundary :=
  let instant := if reference.anchor == .ipCompletionDay then ipCompletion else exitInstant
  match reference.relation with
  | .immediatelyBefore => .immediatelyBefore instant
  | .on => .at instant
  | .afterAsSpecified => .afterAsSpecified instant

/-- A commencement and an omission can refer to the same event while
    ordering their legal effects differently at that event. -/
def strictlyBefore (a b : Boundary) : Finding :=
  match a, b with
  | .immediatelyBefore t, .at u => if compare t u == .gt then .ruledOut else .established
  | .at t, .at u | .immediatelyBefore t, .immediatelyBefore u | .at t, .immediatelyBefore u =>
    if compare t u == .lt then .established else .ruledOut
  | _, _ => .unverified

/-- S.I. 2019/710 regs. 1 and 33(b) and S.I. 2020/1385 regs. 1(4), 64(4). -/
def proposedCrossBorderPaymentRevocation : Assessment ExitReference :=
  readReference ⟨.exitDay, .on⟩ (madeBeforeExit ⟨2019, 3, 27, by decide +kernel⟩) .ruledOut

def omissionOfCrossBorderPaymentRevocation : Boundary := .immediatelyBefore ipCompletion

example : proposedCrossBorderPaymentRevocation.map ExitReference.boundary = .established (.at ipCompletion) :=
  by decide +kernel

example : strictlyBefore omissionOfCrossBorderPaymentRevocation (.at ipCompletion) = .established :=
  by decide +kernel

/-- S.I. 2020/1385 regs. 1(3), 72(4) and (7). The separate text changes
    remove Article 3 and Articles 4 to 17 from the payment regulation. -/
def crossBorderPaymentArticleRemoved (article : Nat) : Bool :=
  3 ≤ article && article ≤ 17

example : crossBorderPaymentArticleRemoved 3 = true := by decide +kernel
example : crossBorderPaymentArticleRemoved 2 = false := by decide +kernel

example : readReference ⟨.exitDay, .immediatelyBefore⟩ .established .established =
    .established ⟨.exitDay, .immediatelyBefore⟩ := by decide +kernel

example : readReference ⟨.exitDay, .on⟩ (madeBeforeExit exitDay) .ruledOut =
    .needsEvidence .commencementText := by decide +kernel

/-- The two operative conditions can differ for an instrument with a later
    application date. An addressed decision instead uses the date of notice.
    European Union (Withdrawal) Act 2018 s. 3(3). -/
inductive OperativeBeforeCompletion where
  | forceAndLaterApplication (inForce applies : Finding)
  | addressedDecision (notifiedBefore : Finding)
  | ordinary (inForce : Finding)
deriving Repr

def OperativeBeforeCompletion.finding : OperativeBeforeCompletion → Finding
  | .forceAndLaterApplication force applies => force.and applies
  | .addressedDecision notified => notified
  | .ordinary inForce => inForce

/-- Section 3(1), (2)(a), (4) and (5), for a regulation, decision or item of
    tertiary legislation. The supplied findings concern the provision and
    purpose being reviewed at the end of the implementation period. -/
structure DirectEUInstrumentFacts where
  appliesInUKUnderPart4 : Finding
  outsideSections7AAnd7B : Finding
  outsideExemptInstrumentList : Finding
  effectNotReproducedUnderSection2 : Finding
  operativeBefore : OperativeBeforeCompletion
  hasEnglishVersion : Finding
  outsideIncorporationExceptions : Finding
deriving Repr

def directIncorporation (facts : DirectEUInstrumentFacts) : Finding :=
  List.foldl Finding.and .established [
    facts.appliesInUKUnderPart4, facts.outsideSections7AAnd7B, facts.outsideExemptInstrumentList,
    facts.effectNotReproducedUnderSection2, facts.operativeBefore.finding, facts.hasEnglishVersion,
    facts.outsideIncorporationExceptions
  ]

example : directIncorporation ⟨.established, .established, .established, .established,
    .forceAndLaterApplication .established .ruledOut, .established, .established⟩ = .ruledOut :=
  by decide +kernel

/-- The general application date in Regulation (EU) 2019/2088 art. 20(2).
    Specific derogations have their own date and other incorporation tests. -/
def disclosureRegulationGeneralApplication : PlainDate := ⟨2021, 3, 10, by decide +kernel⟩

example : (OperativeBeforeCompletion.forceAndLaterApplication .established
    (if compare disclosureRegulationGeneralApplication ipCompletionDay == .gt
      then .ruledOut else .established)).finding = .ruledOut := by decide +kernel

end UKLaw.ExitDayCommencement
