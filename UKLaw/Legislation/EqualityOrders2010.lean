import UKLaw.Interpretation.AuthorityEvidence

/-! Equality Act 2010. Appointments, enactment identity and selected savings.
The legal findings and address-group membership are evidence inputs. -/
namespace UKLaw.Legislation.EqualityOrders2010

open Std.Time UKLaw.Interpretation ProvisionLifecycle ProvisionAssessment AuthorityEvidence

def generalStart : PlainDate := ⟨2010, 10, 1, by decide⟩
def scotlandPower : PlainDate := ⟨2016, 5, 23, by decide⟩
def walesPower : PlainDate := ⟨2018, 4, 1, by decide⟩

/-- Instrument numbers are distinct within the sixteen instruments.
The anchor is the article, even where an order also refers to a schedule. -/
def appointment (number article : Nat) (made : PlainDate) : Option PlainDate :=
  match number, article with
  | 1736, 2 | 1736, 3 | 1966, 2 | 1966, 3 | 2191, 2 | 96, 2 | 1569, 2 | 1322, 3 =>
    some (made.addDays 1)
  | 2317, 2 => some generalStart
  | 2317, 3 => some ⟨2011,3,18,by decide⟩
  | 96, 3 => some ⟨2011,4,6,by decide⟩
  | 1066, 2 => some ⟨2011,4,5,by decide⟩
  | 1636, 2 => some ⟨2011,7,11,by decide⟩
  | 2646, 2 => some ⟨2011,12,5,by decide⟩
  | 1569, 3 => some ⟨2012,10,1,by decide⟩
  | 2184, 2 => some ⟨2012,9,1,by decide⟩
  | 839, 2 => some ⟨2016,8,22,by decide⟩
  | 107, 2 => some ⟨2017,4,6,by decide⟩
  | 403, 2 => some ⟨2018,4,1,by decide⟩
  | 1469, 2 => some ⟨2019,11,22,by decide⟩
  | 298, 2 => some ⟨2021,3,31,by decide⟩
  | _, _ => none

def powerDay (number : Nat) : PlainDate :=
  if number == 403 then scotlandPower
  else if number == 1469 || number == 298 then walesPower
  else ⟨2010,4,8,by decide⟩

/-- S.I. 2010/2279 Schedule 1 para 1. This identifies the renamed
paragraph, without implying continuity of its precise wording. -/
def newNumber (original : Nat) : Option Nat :=
  if 1 ≤ original ∧ original ≤ 4 then some (original + 8)
  else if original = 5 then some 15
  else if 6 ≤ original ∧ original ≤ 30 then some (original + 55)
  else none

def originalNumber (later : Nat) : Option Nat :=
  if 9 ≤ later ∧ later ≤ 12 then some (later - 8)
  else if later = 15 then some 5
  else if 61 ≤ later ∧ later ≤ 85 then some (later - 55)
  else none

theorem renumberedExactlyOnce (p : Nat) (lo : 1 ≤ p) (hi : p ≤ 30) :
    (newNumber p).bind originalNumber = some p := by
  by_cases early : p ≤ 4
  · have fromNine : 9 ≤ p + 8 := by omega
    have last : p + 8 ≤ 12 := by omega
    simp [newNumber, originalNumber, lo, early, fromNine, last]
  by_cases fifth : p = 5
  · subst p
    decide
  have late : 6 ≤ p := by omega
  have from61 : 61 ≤ p + 55 := by omega
  have last : p + 55 ≤ 85 := by omega
  have large : ¬ p + 55 ≤ 12 := by omega
  have different : p + 55 ≠ 15 := by omega
  simp [newNumber, originalNumber, early, fifth, late, hi, from61, last, large, different]

theorem noSameNumber (p : Nat) : newNumber p ≠ some p := by
  unfold newNumber
  split
  · simp
  split
  · simp
    omega
  split <;> simp

/-- The order concerned Scotland and Wales only. The one specified
amendment to s.34(2)(a) remains narrower than all of paragraph 76. -/
def article1322 (inWalesOrScotland amendment34a partOneOf2006 : Finding) : Finding :=
  (inWalesOrScotland.and amendment34a).and partOneOf2006

/-- Only the specified actor and scope under new s.216(4) or (6)
can activate a Scottish or Welsh Part 1 provision. An unsatisfied
test here concerns only these particular orders. -/
inductive Purpose where
  | duty | ministerialPower | enforcement
  deriving DecidableEq

def devolved (scottish : Bool) (purpose : Purpose) (day : PlainDate)
    (relevantAuthority powerConferred : Finding) : Finding :=
  let begins : PlainDate :=
    if scottish then ⟨2018,4,1,by decide⟩
    else if purpose == .ministerialPower then ⟨2019,11,22,by decide⟩
    else ⟨2021,3,31,by decide⟩
  if (compare day begins).isLT then .ruledOut
  else if purpose == .ministerialPower then powerConferred else relevantAuthority

/-- Article 7, read with article 15 of S.I. 2010/2317.
A continuing act requires unlawfulness on both sides of the boundary. -/
def enforcementBridge (first last : PlainDate) (oldUnlawful newUnlawful : Finding) : Finding :=
  if (compare first generalStart).isLT && (compare last generalStart).isGE
  then oldUnlawful.and newUnlawful else .ruledOut

def preservedBefore (last : PlainDate) : Bool := (compare last generalStart).isLT

theorem whollyBeforeNoBridge (first last : PlainDate) (a b : Finding)
    (h : preservedBefore last = true) : enforcementBridge first last a b = .ruledOut := by
  unfold preservedBefore at h
  unfold enforcementBridge
  cases hcmp : compare last generalStart <;> simp [hcmp] at h ⊢

/-- Article 16(2). A later repeal does not resolve whether a pre-existing
saving was independently in effect. -/
def preservedSaving (prior : Finding) := prior

/-- Only the portions of Schedule 26 specified in arts.10(4)–(5) and
11(2). The applicable regulation and case facts are supplied separately.
A true result means an express maritime delay remains relevant. -/
def maritimeDelay (paragraph : Nat) (shippingMatter seafarerMatter section30Regulations
    section81Regulations exclusionApplies : Finding) : Finding :=
  let negate := fun x => match x with
    | Finding.established => Finding.ruledOut
    | Finding.ruledOut => Finding.established
    | Finding.unverified => Finding.unverified
  let shipping :=
    if [61,67,69,70].contains paragraph then
      (shippingMatter.and (negate section30Regulations)).and (negate exclusionApplies)
    else Finding.ruledOut
  let seafarers :=
    if [13,15,61,67,69,70].contains paragraph then seafarerMatter.and (negate section81Regulations)
    else Finding.ruledOut
  shipping.or seafarers

/-- The two instruments divide application by age under Schedules 22
and 23 in Parts 3 and 7. A single limited claim supplies no whole date. -/
def scheduleAgeDay (age inPartThreeOrSeven : Bool) : PlainDate :=
  if age && inPartThreeOrSeven then ⟨2012,10,1,by decide⟩ else generalStart

structure Group where
  inside : Bool
  claims : List Claim
  result : StartReading
  count : Nat
  deriving DecidableEq

def valid (cutoff : PlainDate) (groups : List Group) (expected : Nat) : Bool :=
  (groups.map Group.count).sum == expected &&
  groups.all fun g =>
    let extent := if g.inside then TerritorialEvidence.insidePublishedExtent else .outsidePublishedExtent
    g.count > 0 && (g.inside || g.claims.isEmpty) &&
      start cutoff true extent g.claims == g.result

def counts (gs : List Group) : List Nat :=
  let total := fun test : StartReading → Bool => ((gs.filter fun g => test g.result).map Group.count).sum
  [total (fun | .wholeStarted _ => true | _ => false),
   total (fun | .fullyStartedBy _ => true | _ => false),
   total (· == .outsidePublishedExtent), total (· == .noWholeAuthorityLocated)]

end UKLaw.Legislation.EqualityOrders2010
