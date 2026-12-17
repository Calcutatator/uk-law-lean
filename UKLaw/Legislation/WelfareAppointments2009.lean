import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Legislation.WelfareAppointments2009

open Std.Time UKLaw.Interpretation ProvisionLifecycle

/-- External subjects are limited to the original addresses previously open.
A zero subdivision denotes an enclosing subject. -/
inductive Subject where
  | body (n sub letter : Nat)
  | schedule (n paragraph sub : Nat)
deriving DecidableEq, Repr

inductive Direction where
  | exactDay (day : PlainDate)
  | byDay (day : PlainDate)
  | unresolved
deriving DecidableEq, Repr

private def january : PlainDate := ⟨2010,1,12,by decide⟩
private def sanctions : PlainDate := ⟨2010,4,1,by decide⟩
private def february : PlainDate := ⟨2010,2,10,by decide⟩
private def october : PlainDate := ⟨2010,10,1,by decide⟩
private def november : PlainDate := ⟨2010,11,1,by decide⟩
private def interview : PlainDate := ⟨2011,10,31,by decide⟩
private def contribution : PlainDate := ⟨2011,11,29,by decide⟩
private def maintenance : PlainDate := ⟨2012,10,8,by decide⟩

private def bodyRule (n sub letter : Nat) : Direction :=
  match n with
  | 3 =>
    if sub == 2 || sub == 5 then .byDay interview
    else if sub == 3 then .exactDay interview else .unresolved
  | 10 | 35 => .exactDay february
  | 12 =>
    if sub == 1 || sub == 3 then .exactDay october
    else if [2,4,6].contains sub then .exactDay november else .unresolved
  | 13 =>
    if sub == 1 then .exactDay october
    else if sub == 2 || sub == 3 then .exactDay november
    else if sub == 4 then .byDay november
    else if sub == 5 && (letter == 1 || letter == 2) then .exactDay contribution
    else .unresolved
  | 14 => .byDay ⟨2011,4,11,by decide⟩
  | 24 => .byDay sanctions
  | 29 => .exactDay ⟨2012,1,19,by decide⟩
  | 33 => .byDay ⟨2010,4,6,by decide⟩
  | 54 => .byDay maintenance
  | 55 =>
    if sub == 3 then .exactDay ⟨2010,1,14,by decide⟩ else .byDay maintenance
  | _ => .unresolved

/-- The order itself expressly names 28 May. The feed points to the
21 May date from the other paragraph. Keep the weaker common upper bound. -/
def registrationOrderDay : PlainDate := ⟨2012,5,28,by decide⟩
def registrationIndexDay : PlainDate := ⟨2012,5,21,by decide⟩

theorem registrationDatesDifferByWeek :
    registrationIndexDay.addDays 7 = registrationOrderDay := by decide +kernel

theorem indexDoesNotBoundOrder :
    compare registrationOrderDay registrationIndexDay = .gt := by decide +kernel

def select : Subject → Direction
  | .body n sub letter => bodyRule n sub letter
  | .schedule 4 _ _ => .byDay sanctions
  | .schedule 6 p sub =>
    if (5 ≤ p && p ≤ 9) || (p == 12 && sub == 4) || p == 14 || p == 20 then
      .byDay registrationOrderDay
    else if p == 1 || p == 17 then .exactDay ⟨2016,9,19,by decide⟩
    else .unresolved
  | _ => .unresolved

def evaluate (cutoff : PlainDate) : Direction → StartReading
  | .exactDay d => readStart cutoff .insidePublishedExtent [d] []
  | .byDay d => readStart cutoff .insidePublishedExtent [] [d]
  | .unresolved => .noWholeAuthorityLocated

theorem insertedWordsOnly (day : PlainDate) :
    evaluate day (select (.body 12 5 0)) = .noWholeAuthorityLocated := by rfl

theorem unlistedLetter (day : PlainDate) :
    evaluate day (select (.body 13 5 3)) = .noWholeAuthorityLocated := by rfl

theorem oneSubparagraphDoesNotStartParent (day : PlainDate) :
    evaluate day (select (.schedule 6 12 0)) = .noWholeAuthorityLocated := by rfl

theorem noGeneralBirthRegistrationDay (n : Nat) :
    select (.body 56 n 0) = .unresolved := by rfl

/-- SI 2010/45 art.2(1)–(2) splits s.24 and Schedule 4 by purpose.
This supplies no date for an individual claimant's loss of benefit. -/
def lossOfBenefit (regulationPower : Finding) : Option PlainDate :=
  match regulationPower with
  | .established => some january
  | .ruledOut => some sanctions
  | .unverified => none

theorem benefitPurposesBounded (purpose : Finding) (d : PlainDate)
    (h : lossOfBenefit purpose = some d) : compare d sanctions ≠ .gt := by
  cases purpose <;> simp only [lossOfBenefit, Option.some.injEq] at h
  · subst d; decide +kernel
  · subst d; decide +kernel
  · contradiction

/-- SI 2010/293 art.2(2), separate power, assessment and general phases. -/
inductive MobilityPurpose where
  | regulations | assessmentOrEligibility | other | unresolved
deriving DecidableEq, Repr

def mobility : MobilityPurpose → Option PlainDate
  | .regulations => some ⟨2010,4,11,by decide⟩
  | .assessmentOrEligibility => some ⟨2010,10,15,by decide⟩
  | .other => some ⟨2011,4,11,by decide⟩
  | .unresolved => none

/-- SI 2010/293 art.2(3)–(4). The caller must establish whether the named
restriction applied immediately before the cutoff and, if so, the first day
of the first qualifying benefit week. This is not a calendar-week estimate. -/
def repealDay (restricted : Finding) (firstBenefitWeek : Option PlainDate) : Option PlainDate :=
  let earliest : PlainDate := ⟨2010,3,22,by decide⟩
  match restricted, firstBenefitWeek with
  | .ruledOut, _ => some earliest
  | .established, some d => if compare d earliest == .lt then none else some d
  | _, _ => none

theorem firstWeekRequired : repealDay .established none = none := rfl

theorem unknownRestrictionNoDay (d : Option PlainDate) :
    repealDay .unverified d = none := by cases d <;> rfl

end UKLaw.Legislation.WelfareAppointments2009
