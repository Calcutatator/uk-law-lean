import UKLaw.Evidence
import UKLaw.Interpretation.Periods
import Init.Data.Rat

/-! Corporation Tax Act 2010 Part 8A. A finding concerns the same right, grant
or past event throughout a conjunction. IP profit and tax inputs have already
been allocated under the applicable computation and transitional rules. -/
namespace UKLaw.Legislation.PatentBox
open Std.Time

/-- Section 357BA. The infringement rights include rights conferred by law.
For an intra-group transfer, the last input applies the exclusions in (5). -/
structure Licence where
  fromProprietor : Finding
  exclusiveTerritory : Finding
  independentProceedings : Finding
  allOrGreaterDamages : Finding
  sameGroupHoldsRightOrExclusiveLicence : Finding
  transferredAllExceptEnforcementAssignmentOrLicensing : Finding
deriving Repr

def exclusive (l : Licence) : Finding :=
  let direct := (l.fromProprietor.and l.exclusiveTerritory).and
    (l.independentProceedings.or l.allOrGreaterDamages)
  direct.or (l.sameGroupHoldsRightOrExclusiveLicence.and
    l.transferredAllExceptEnforcementAssignmentOrLicensing)

/-- Section 357BC(2)–(5). Take a single development history at a time.
The 12-month and control tests are findings, including the statutory
qualifications. Group continuation covers the permitted combined activities. -/
structure Development where
  own : Finding
  controlChangedSince : Finding
  continuedTwelveMonths : Finding
  retainedGroupStatus : Finding
  groupMember : Finding
  otherMemberDeveloped : Finding
  memberAtDevelopment : Finding
  continuedInGroupTwelveMonths : Finding
deriving Repr

def ownDevelopment (d : Development) : Finding :=
  d.own.and (d.controlChangedSince.not.or (d.controlChangedSince.and
    (d.continuedTwelveMonths.and d.retainedGroupStatus)))

def development (d : Development) : Finding :=
  (ownDevelopment d).or ((d.groupMember.and d.otherMemberDeveloped).and
    (d.memberAtDevelopment.or d.continuedInGroupTwelveMonths))

def qualifyingRight (covered : Finding) (d : Development) : Finding :=
  covered.and (development d)

/-- Section 357BE. Apply to each right including those licensed exclusively.
The judgement whether all or almost all pass this test remains an input. -/
def activelyManaged (significantManagement : Finding) (d : Development) : Finding :=
  significantManagement.or (ownDevelopment d)

/-- Section 357B(3). All four findings relate to one qualifying right or
exclusive licence and one event (which can include part of an event). -/
def conditionB (held qualifiedAtEvent electionAtEvent receivedAndTaxedNow : Finding) : Finding :=
  ((held.and qualifiedAtEvent).and electionAtEvent).and receivedAndTaxedNow

def qualifyingCompany (holdsOrLicensed pastIncome inGroup activeOwnership : Finding) : Finding :=
  (holdsOrLicensed.or pastIncome).and (inGroup.not.or activeOwnership)

theorem inactive_group_cannot_qualify (a b : Finding) :
    qualifyingCompany a b .established .ruledOut = .ruledOut := by
  cases a <;> cases b <;> decide

theorem independent_company (a b c : Finding) :
    qualifyingCompany a b .ruledOut c = a.or b := by
  cases a <;> cases b <;> cases c <;> decide

/-- Sections 357G and 357GA. The deadline is the actual last day for amendment
under FA 1998 Sch 18 para 15 for the specified first accounting period. -/
def effectiveNotice (toOfficer specifiesPeriod : Finding) (given deadline : PlainDate) : Finding :=
  if compare given deadline == .gt then .ruledOut else toOfficer.and specifiesPeriod

/-- At the period being tested, use only valid notices whose first affected
accounting period has begun. Use the latest such notice. A revoked state
is for a period on or after the first revoked period. Conflicting notices need review. -/
inductive Election
  | none
  | begins (first : PlainDate)
  | revoked (lastDayOfFirstRevokedPeriod : PlainDate)
deriving Repr, DecidableEq

def eligibleAgain (lastDay : PlainDate) : PlainDate :=
  (Interpretation.Periods.lastDayBeginningWith (lastDay.addDays 1) 60).addDays 1

def elected (state : Election) (periodStart : PlainDate) : Bool :=
  match state with
  | .begins first => compare first periodStart != .gt
  | _ => false

def juneEnd : PlainDate := ⟨2016, 6, 30, by decide⟩

/-- Section 357GA(5), subject to FA 2016 s.64(10)–(11).
Use the last days of the specified and tested periods to identify the
transitional exception. The periods must be those of the same company. -/
def embargoLifted (noticeFirstEnd testedEnd : PlainDate) : Bool :=
  compare noticeFirstEnd juneEnd != .gt && compare testedEnd juneEnd != .lt

def reelect (revokedEnd newFirst newFirstEnd startDay endDay : PlainDate) : Bool :=
  elected (.begins newFirst) startDay &&
    (embargoLifted newFirstEnd endDay || compare startDay (eligibleAgain revokedEnd) != .lt)

theorem embargo (d e f p q : PlainDate) (early : compare p (eligibleAgain d) = .lt)
    (ordinary : embargoLifted f q = false) :
    reelect d e f p q = false := by simp [reelect, early, ordinary]

def initial : PlainDate := ⟨2013, 4, 1, by decide⟩
def rateChange : PlainDate := ⟨2023, 4, 1, by decide⟩

inductive Application | before | split | within | invalid
deriving Repr, DecidableEq

/-- Finance Act 2012 Sch 2 para 7. A split needs just and reasonable allocation. -/
def atBoundary (initial first last : PlainDate) : Application :=
  if compare first last == .gt then .invalid
  else if compare last initial == .lt then .before
  else if compare first initial == .lt then .split else .within

def application := atBoundary initial

/-- FA 2016 s.64(7)–(9). After splitting and allocating at each applicable
boundary, select the profit calculation for an individual period under
CTA s.357A(6)–(7),(11). The first election means the most recent election. -/
def reform : PlainDate := ⟨2016, 7, 1, by decide⟩
def finalSwitch : PlainDate := ⟨2021, 7, 1, by decide⟩

def newEntrant (firstElection : PlainDate) (opted : Finding) : Finding :=
  if compare firstElection reform == .lt then opted else .established

def chapter2A (first : PlainDate) (entrant : Finding) : Finding :=
  if compare first finalSwitch == .lt then entrant else .established

/-- Paragraph 8(1), for the share attributable to the given financial year. -/
def fraction (fy : Nat) : Rat :=
  if fy < 2013 then 0 else
    match fy with
    | 2013 => 6/10
    | 2014 => 7/10
    | 2015 => 8/10
    | 2016 => 9/10
    | _ => 1

inductive Symbol | MR | AR
deriving Repr, DecidableEq

structure Formula where
  numeratorRate : Symbol
  denominatorRate : Symbol
  definedRate : Symbol
deriving Repr, DecidableEq

/-- Finance (No. 2) Act 2023 s.11(1)(a),(b) and (2). -/
def required (periodStart : PlainDate) : Formula :=
  if compare periodStart rateChange == .lt then ⟨.MR, .MR, .MR⟩ else ⟨.AR, .AR, .AR⟩

def consistent (f : Formula) : Bool :=
  f.numeratorRate == f.definedRate && f.denominatorRate == f.definedRate

theorem amended_is_consistent (d : PlainDate) : consistent (required d) = true := by
  unfold required
  split <;> decide

/-- Main and small-profits rates are supplied fractions for this computation.
The small-profits test concerns the non-ring-fence taxable total profits. -/
def applicableRate (first : PlainDate) (smallApplies : Finding) (main small : Rat) : Option Rat :=
  match (required first).definedRate, smallApplies with
  | .MR, _ | .AR, .ruledOut => some main
  | .AR, .established => some small
  | .AR, .unverified => none

/-- Section 357A(1)–(4). The caller establishes the election and qualifying
company. Supply a single allocated share after phasing, with any loss, set-off
or rate apportionment dealt with upstream. No rounding. -/
def deduction (eligible : Finding) (profits : Rat) (rate : Option Rat) : Option Rat := do
  if eligible == .ruledOut then return 0
  guard (eligible == .established)
  let r ← rate
  guard (decide (0 ≤ profits ∧ 0 < r))
  return profits * ((r - 1/10) / r)

theorem missing_rate (x : Rat) : deduction .established x none = none := by rfl

theorem no_election (q : Finding) (x : Rat) (r : Option Rat) :
    deduction (Finding.ruledOut.and q) x r = some 0 := by cases q <;> rfl

end UKLaw.Legislation.PatentBox
