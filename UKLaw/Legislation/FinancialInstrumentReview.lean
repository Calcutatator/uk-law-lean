import UKLaw.Legislation.ExitDayCommencement
import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.FinancialInstrumentReview

open Std.Time ExitDayCommencement Interpretation.ProvisionLifecycle

inductive LaterEffect where
  | possibleWholeEnding
  | possiblePartialEnding
  | futureOrProspectiveEnding
  | confersPower
  | omittedBeforeStart
  | other
deriving DecidableEq, Repr

inductive FSMA2000Trigger where
  | section19GeneralProhibition
  | section74OfficialList
deriving DecidableEq, Repr

def mainFSMA2000Commencement : FSMA2000Trigger → PlainDate
  | .section19GeneralProhibition | .section74OfficialList => ⟨2001, 12, 1, by decide +kernel⟩

inductive WholeStart where
  | namedDay (day : PlainDate)
  | daysAfterMaking (made : PlainDate) (days : Nat)
  | anchored (reference : ExitReference) (qualifies expressDisapplication : Finding)
  | triggeredByFSMA2000 (trigger : FSMA2000Trigger)
  | byRemainderDay (earlier later : PlainDate)
  | byRemainderIPCompletion (earlier made : PlainDate)
deriving Repr

def WholeStart.day (start : WholeStart) : Option PlainDate :=
  match start with
  | .namedDay date => some date
  | .daysAfterMaking made days => some (made.addDays (Day.Offset.ofNat days))
  | .anchored reference qualifies disapplies =>
    match (readReference reference qualifies disapplies).map ExitReference.boundary with
    | .established (.immediatelyBefore instant) | .established (.at instant) => some instant.day
    | _ => none
  | .triggeredByFSMA2000 trigger => some (mainFSMA2000Commencement trigger)
  | .byRemainderDay earlier later => if compare earlier later == .gt then none else some later
  | .byRemainderIPCompletion earlier made =>
    match (readReference ⟨.exitDay, .on⟩ (madeBeforeExit made) .ruledOut).map ExitReference.boundary with
    | .established (.at instant) => if compare earlier instant.day == .gt then none else some instant.day
    | _ => none

inductive GeneralReading where
  | endedUnderReviewedAuthority
  | futureEndingUnderReviewedAuthority
  | endingBoundaryNeedsReview
  | removalEvidenceNeedsReview
  | startedWithNoWholeEndingLocated
  | wholeStartScheduled
  | needsStartAuthority
deriving DecidableEq, Repr

/-- This check concerns ordinary operation under the terms reviewed. The
    effect of a saving and the application of individual provisions depend on
    their own rules and on the circumstances at issue. -/
def reviewGeneral (asOf : PlainDate) (wholeStart : Option WholeStart) (verifiedEnd : Option DayBoundary)
    (feedComplete : Bool) (laterEffects : List LaterEffect) : GeneralReading :=
  match verifiedEnd with
  | some ending =>
    match ending.hasEndedBy asOf with
    | .established => .endedUnderReviewedAuthority
    | .ruledOut => .futureEndingUnderReviewedAuthority
    | .unverified => .endingBoundaryNeedsReview
  | none =>
    if !feedComplete || laterEffects.contains .possibleWholeEnding then .removalEvidenceNeedsReview
    else match wholeStart.bind WholeStart.day with
    | none => .needsStartAuthority
    | some day => if compare day asOf == .gt then .wholeStartScheduled else .startedWithNoWholeEndingLocated

example : reviewGeneral ⟨2026, 12, 11, by decide +kernel⟩
    (some (.namedDay ⟨2012, 1, 1, by decide +kernel⟩)) none true
    [.confersPower, .futureOrProspectiveEnding] = .startedWithNoWholeEndingLocated := by decide +kernel

example : reviewGeneral ⟨2026, 12, 11, by decide +kernel⟩
    (some (.namedDay ⟨2012, 1, 1, by decide +kernel⟩)) none true
    [.possibleWholeEnding] = .removalEvidenceNeedsReview := by decide +kernel

theorem aCompleteFeedAloneSuppliesNoStart (day : PlainDate) :
    reviewGeneral day none none true [] = .needsStartAuthority := rfl

/-- S.I. 2019/1390 regs. 1(2) and 6.
    The replacement of the 2019/1361 commencement was operative by 23:59
    on the making day, before the original next-day commencement. -/
def electronicCommerceStartEdit : CivilInstant :=
  ⟨⟨2019, 10, 24, by decide +kernel⟩, 23 * 60 * 60 + 59 * 60⟩

example : strictlyBefore (.at electronicCommerceStartEdit)
    (.at ⟨⟨2019, 10, 25, by decide +kernel⟩, 0⟩) = .established := by decide +kernel

/-- S.I. 2020/1301 reg. 3 and Sch. para. 43(d) changed the words of
    S.I. 2019/710 reg. 18 before that provision began to operate. -/
def reorganisationStartEdit : Boundary := .immediatelyBefore AssimilatedLaw.ipCompletion

example : strictlyBefore (.at ⟨⟨2020, 12, 30, by decide +kernel⟩, 0⟩)
    reorganisationStartEdit = .established := by decide +kernel

example : strictlyBefore reorganisationStartEdit (.at AssimilatedLaw.ipCompletion) =
    .established := by decide +kernel

/-- S.I. 2014/1313 art. 1 and S.I. 2014/1292 art. 1(2) and (3) as made. -/
example : compare (⟨2014, 5, 31, by decide +kernel⟩ : PlainDate)
    ⟨2014, 6, 1, by decide +kernel⟩ = .lt := by decide +kernel

example : compare (⟨2014, 5, 31, by decide +kernel⟩ : PlainDate)
    ⟨2014, 7, 1, by decide +kernel⟩ = .lt := by decide +kernel

/-- S.I. 2021/1300 regs. 1 and 7(1) with Sch. 1 para. 102.
    The revocation is limited to the effect retained under section 3(1). -/
def moneyMarketStatisticsRevocationDay : PlainDate :=
  (⟨2021, 11, 23, by decide +kernel⟩ : PlainDate).addDays 22

example : moneyMarketStatisticsRevocationDay = ⟨2021, 12, 15, by decide +kernel⟩ := by decide +kernel

end UKLaw.FinancialInstrumentReview
