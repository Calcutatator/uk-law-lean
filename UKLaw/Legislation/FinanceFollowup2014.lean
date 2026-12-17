import UKLaw.Interpretation.ProvisionLifecycle

/-! Finance Act 2014. Historical source starts, separate from the conditions
on transactions, accounts and changes to other enactments. The tax model
below uses preclassified monetary inputs, not a gambling operator's return. -/
namespace UKLaw.Legislation.FinanceFollowup2014

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def assent : PlainDate := ⟨2014,7,17,by decide⟩
def december : PlainDate := ⟨2014,12,1,by decide⟩
def before (a b : PlainDate) := (compare a b).isLT

/-- An amendment may have retrospective force. For a mixed source address
use a conservative upper bound that also covers the source enactment. -/
def combined (last : PlainDate) : StartReading :=
  .fullyStartedBy (if before last assent then assent else last)

/-- Sections under s.198 apart from the two explicit exceptions and a split.
The rest use s.4(b) of the Interpretation Act unless an exception applies.
Zero denotes the section itself. Only the indexed original numbers enter. -/
def sectionStart (n sub : Nat) : StartReading :=
  if n == 0 || n > 303 then .noWholeAuthorityLocated
  else if n == 196 || n == 101 || n == 296 || n == 36 || n == 86 then .noWholeAuthorityLocated
  else if n == 164 && sub == 0 then .fullyStartedBy december
  else if n == 173 || (n == 164 && sub == 2) then .wholeStarted december
  else if n == 300 then .wholeStarted ⟨2017,12,1,by decide⟩
  else if n == 47 then .wholeStarted ⟨2014,4,6,by decide⟩
  else if n == 12 then combined ⟨2015,1,1,by decide⟩
  else if n == 18 then combined ⟨2015,4,6,by decide⟩
  else if n == 85 then combined ⟨2015,4,1,by decide⟩
  else if [89,91,290].contains n then combined ⟨2014,10,1,by decide⟩
  else if n == 298 then combined ⟨2014,8,1,by decide⟩
  else if n == 52 then combined ⟨2015,4,6,by decide⟩
  else if n == 46 then combined ⟨2014,9,1,by decide⟩
  else if n == 74 then combined ⟨2014,7,18,by decide⟩
  else if [16,20,21,32,43,44,49,51,73,76,77,82,84,92,94,99,115,119,289].contains n then
    .fullyStartedBy assent
  else .wholeStarted assent

/-- Original Schedule number, paragraph, subparagraph and whether subparagraph (10)
includes the limb (a). Zero denotes the parent. A power alone cannot start the remainder. -/
def scheduleStart (n p sub : Nat) (includesA : Bool) : StartReading :=
  let defaultDay := StartReading.wholeStarted assent
  let reserve := StartReading.noWholeAuthorityLocated
  let autumn := combined ⟨2014,10,1,by decide⟩
  if n == 0 || n > 39 then reserve else
  match n with
  | 4 => if p == 0 || p ≥ 15 then reserve else combined ⟨2014,8,22,by decide⟩
  | 5 | 6 | 20 => .fullyStartedBy assent
  | 7 =>
      if p == 0 || p == 7 || (p == 6 && (sub == 0 || sub == 3)) then combined ⟨2014,9,1,by decide⟩
      else if (2 ≤ p && p ≤ 4) || p == 6 then .fullyStartedBy assent else defaultDay
  | 8 => .wholeStarted ⟨2014,4,6,by decide⟩
  | 9 =>
      let day : PlainDate := ⟨2015,4,6,by decide⟩
      if p == 0 then .fullyStartedBy day
      else if p ≤ 33 || [40,41,42,43,45,46].contains p then .wholeStarted day else defaultDay
  | 16 => .wholeStarted ⟨2014,4,1,by decide⟩
  | 17 =>
      if p ≤ 1 then combined ⟨2014,7,18,by decide⟩
      else if p ≤ 5 || p == 7 || p == 10 then .fullyStartedBy assent else defaultDay
  | 18 =>
      if p == 0 || (4 ≤ p && p ≤ 10) then reserve
      else if p ≤ 3 then combined ⟨2017,1,1,by decide⟩ else defaultDay
  | 19 => autumn
  | 21 => if p == 0 || p == 3 || p ≥ 10 then reserve else .wholeStarted ⟨2015,4,1,by decide⟩
  | 24 =>
      if p == 8 then .wholeStarted ⟨2014,4,28,by decide⟩
      else if p == 0 || p == 3 then .fullyStartedBy assent else defaultDay
  | 28 => if p == 0 || (28 ≤ p && p ≤ 30) then reserve else .wholeStarted december
  | 37 =>
      if p == 0 || (19 ≤ p && p ≤ 22) then autumn
      else if 13 ≤ p && p ≤ 16 then .fullyStartedBy assent else defaultDay
  | 38 =>
      if p == 0 || (p == 16 && (sub == 0 || sub == 8 || sub == 11 ||
        (sub == 10 && includesA))) then reserve else defaultDay
  | 39 => combined ⟨2014,8,1,by decide⟩
  | _ => defaultDay

/-- Section 198(5) distinguishes the determinate event for each charge.
Amounts carried across the change by Schedule 29 are separate. -/
inductive Charge where
  | betMade | betDetermined | gameBegan
deriving DecidableEq, Repr

def application (charge : Charge) (periodStart made determined began : PlainDate) : Bool :=
  let event := match charge with
    | .betMade => made
    | .betDetermined => determined
    | .gameBegan => began
  !before periodStart december && !before event december

theorem earlierPeriod (c : Charge) (start made determined began : PlainDate)
    (h : before start december = true) :
    application c start made determined began = false := by simp [application, h]

/-- Sections 155(2), 186(1). The caller has applied any regulations and
notice-based tests for status. Foreign corporations require provider knowledge
or reasonable cause to believe a potential prize beneficiary is a UK person. -/
inductive Player where
  | individual (usuallyLivesUK : Bool)
  | company (constitutedUK knowsOrReasonablyBelieves : Bool)
deriving DecidableEq, Repr

def chargeable : Player → Bool
  | .individual residence => residence
  | .company uk knowledge => uk || knowledge

inductive OtherTax where
  | none | charged | expresslyExcepted | exceptedMachineGamesDuty
deriving DecidableEq, Repr

structure Game where
  player : Player
  arrangement : Bool
  remoteGameForPrize : Bool
  enteredInOrFromUK : Bool
  facilitiesUsableInOrFromUK : Bool
  overlap : OtherTax
  unlicensedBingo : Bool
  exemptByRegulations : Bool

/-- Sections 154, 155 and 161 as enacted. Apply to a single homogeneous
slice after resolving actual exemptions and any regulatory overrides.
Enforceability of the arrangement is immaterial. -/
def included (g : Game) : Bool :=
  chargeable g.player && g.arrangement && g.remoteGameForPrize &&
  (g.enteredInOrFromUK || g.facilitiesUsableInOrFromUK) && !g.exemptByRegulations &&
  match g.overlap with
  | .none | .exceptedMachineGamesDuty => true
  | .charged => false
  | .expresslyExcepted => g.unlicensedBingo

theorem otherChargeExcludes (g : Game) (h : g.overlap = .charged) : included g = false := by
  simp [included, h]

/-- Schedule 29 paragraphs 5 and 8. The two routes have different conditions
and valuation rules. The first is mandatory, the second is permissive. -/
inductive PrizeTransition where
  | outside | requiredOldValue | permittedNewValue
deriving DecidableEq, Repr

def earlierPrize (start last game : PlainDate)
    (oldFacilitiesCase oldExempt ordinaryCase notChargedOtherwiseThanSolelyExemption : Bool) :
    PrizeTransition :=
  if before last start || before start december || before ⟨2018,11,30,by decide⟩ last ||
     !before game december then .outside
  else if oldFacilitiesCase && !oldExempt then .requiredOldValue
  else if ordinaryCase && notChargedOtherwiseThanSolelyExemption then .permittedNewValue
  else .outside

/-- Sections 155–158. Inputs are sterling amounts in a common unit, with
exempt games excluded, s.156 proportions already applied and relevant
transition adjustments already made. Subtract in integers before clamping. -/
structure Account where
  pooledPayments : Nat
  assigned : Nat
  nonPrizeShare : Nat
  qualifyingTopUpShare : Nat
  ordinaryPayments : Nat
  prizeExpenditure : Nat
  retained : Nat

def result (a : Account) : Int :=
  let pool := (a.pooledPayments : Int) - a.assigned + a.nonPrizeShare - a.qualifyingTopUpShare
  let ordinary := (a.ordinaryPayments : Int) - a.prizeExpenditure
  pool + ordinary + a.retained

structure Computation where
  base : Nat
  availableLoss : Nat
deriving DecidableEq, Repr

/-- Statutory negative aggregate and available optional carry. A deduction
uses a separately established, available and elected amount, including valid
legacy losses under Schedule 29 para.6(7). Reject an excessive deduction. -/
def calculate (a : Account) (available elected : Nat) : Option Computation :=
  let net := result a
  if elected > available || elected > net.toNat then none
  else some ⟨net.toNat - elected, available - elected + (-net).toNat⟩

theorem lossPreserved (a : Account) (available : Nat) (loss : result a < 0) :
    calculate a available 0 = some ⟨0, available + (-result a).toNat⟩ := by
  have h : (result a).toNat = 0 := by omega
  simp [calculate, h]

/-- An exact ratio of monetary units before any administrative rounding. -/
structure Duty where
  numerator : Nat
  denominator : Nat
deriving DecidableEq, Repr

def rate19 : PlainDate := ⟨2019,4,1,by decide⟩
def rate26 : PlainDate := ⟨2026,4,1,by decide⟩
def review : PlainDate := ⟨2026,12,11,by decide⟩

/-- Section 155(3), FA 2019 s.62, FA 2026 s.86. For a 2019 split supply
two independently calculated hypothetical bases instead of a time split.
For a 2026 split supply one actual chargeable base. Days include both ends.
The caller supplies a valid s.165 period. Unsupported data returns none. -/
inductive Basis where
  | total (amount : Nat)
  | reconstructed (early late : Nat)
deriving DecidableEq, Repr

def duty (start last : PlainDate) (basis : Basis) : Option Duty :=
  if before start december || before last start || before review last then none
  else if before start rate19 then
    if before last rate19 then
      match basis with
      | .total n => some ⟨15 * n, 100⟩
      | _ => none
    else if before last rate26 then
      match basis with
      | .reconstructed a b => some ⟨15 * a + 21 * b, 100⟩
      | _ => none
    else none
  else match basis with
    | .reconstructed _ _ => none
    | .total n =>
      if before last rate26 then some ⟨21 * n, 100⟩
      else if before start rate26 then
        let a := (rate26.toEpochDay.val - start.toEpochDay.val).toNat
        let b := (last.toEpochDay.val - rate26.toEpochDay.val + 1).toNat
        some ⟨n * (21 * a + 40 * b), 100 * (a + b)⟩
      else some ⟨40 * n, 100⟩

theorem timeWeightedBounds (a b : Nat) :
    21 * (a + b) ≤ 21 * a + 40 * b ∧ 21 * a + 40 * b ≤ 40 * (a + b) := by omega

end UKLaw.Legislation.FinanceFollowup2014
