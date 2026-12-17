import UKLaw.Interpretation.NorthernIrelandPeriods

namespace UKLaw.Legislation.SpecialAdvisers2013

open Std.Time Interpretation.NorthernIrelandPeriods

def assent : PlainDate := ⟨2013, 7, 8, by decide +kernel⟩
def laterAssent : PlainDate := ⟨2021, 3, 22, by decide +kernel⟩

private def test (b : Bool) : Finding := if b then .established else .ruledOut

/-- 2013 s 12. The two dates are kept distinct. The publisher marks the
    corresponding date itself. On the excluded-day calculation the period
    ends at midnight on that date and the next day is the first full day. -/
inductive Reading where
  | publisher | followingDay
deriving DecidableEq, Repr

inductive Group where
  | immediate | ministerialDisclosure | remainder
deriving DecidableEq, Repr

def group (sectionNumber : Nat) (subsection : Option Nat := none) : Option Group :=
  if sectionNumber == 2 then
    match subsection with
    | some 5 => some .immediate
    | some 6 => some .ministerialDisclosure
    | some n => if 1 <= n && n <= 4 then some .remainder else none
    | none => none
  else if [6, 11].contains sectionNumber then some .remainder
  else if [1, 3, 4, 5, 7, 8, 9, 10, 12, 13].contains sectionNumber then some .immediate
  else none

def candidate (reading : Reading) (anchor : PlainDate) (months : Nat) : Option PlainDate :=
  (calendarMonths anchor months .ruledOut).map fun period =>
    match reading with
    | .publisher => period.last
    | .followingDay => period.following

def starts (reading : Reading) : Group → Option PlainDate
  | .immediate => some assent
  | .ministerialDisclosure => candidate reading assent 1
  | .remainder => candidate reading assent 2

def operative (reading : Reading) (part : Group) (day : PlainDate) : Finding :=
  match starts reading part with
  | some start => test (compare day start != .lt)
  | none => .unverified

/-- A finding that survives both readings. This does not select either
    contested date as the unique legal commencement. -/
def commonFinding (f : Reading → Finding) : Finding :=
  if f .publisher == f .followingDay then f .publisher else .unverified

theorem disagreementUnresolved (f : Reading → Finding)
    (h : f .publisher ≠ f .followingDay) : commonFinding f = .unverified := by
  simp [commonFinding, h]

/-- Section 1. The input on terms concerns cessation no later than the
    appointing Minister leaving office. -/
def specialAdviser (ministerAppointedInNICS solelyToAdvise cessationTerm : Finding) : Finding :=
  (ministerAppointedInNICS.and solelyToAdvise).and cessationTerm

/-- Section 5. Whole years refer to the sentence imposed. The last two
    categories require the specified NI order or an equivalent foreign
    sentence, with the detention threshold, life or pleasure condition. -/
inductive Sentence where
  | immediateImprisonment (wholeYears : Nat)
  | lifeImprisonment
  | indeterminate (article13OrEquivalent : Finding)
  | detention (article45OrSection73OrEquivalent thresholdLifeOrPleasure : Finding)
  | other | unknown
deriving DecidableEq, Repr

def serious : Sentence → Finding
  | .immediateImprisonment years => test (years >= 5)
  | .lifeImprisonment => .established
  | .indeterminate qualifying => qualifying
  | .detention qualifying level => qualifying.and level
  | .other => .ruledOut
  | .unknown => .unverified

/-- Section 2(6) requires a written report of whether a special adviser
    has a serious conviction. An affirmative conviction is not a predicate. -/
def disclosureDuty (day : PlainDate) (ministerWithinScope : Finding) : Finding :=
  ministerWithinScope.and (commonFinding fun r => operative r .ministerialDisclosure day)

/-- Distinguish pre-existing convictions under s 2(4) from those incurred
    while holding office under s 2(3). A review or court order still has to
    be accounted for before a termination result can be relied upon. -/
def preExisting (reading : Reading) (convicted : PlainDate) (sentence : Sentence)
    (holdsAtStart : Finding) : Finding :=
  match starts reading .remainder with
  | none => .unverified
  | some day => (test (compare convicted day == .lt)).and (holdsAtStart.and (serious sentence))

def incurredInOffice (reading : Reading) (convicted : PlainDate) (sentence : Sentence)
    (holdsWhenConvicted : Finding) : Finding :=
  (operative reading .remainder convicted).and (holdsWhenConvicted.and (serious sentence))

/-- Section 3(4) gives necessary conditions only. Victim views, contrition
    and assistance must have been considered. Proposed appointments also
    require consideration of the vetting outcome. -/
def panelConditions (exceptional consideredMatters : Finding) (proposed : Bool)
    (consideredVetting : Finding) : Finding :=
  (exceptional.and consideredMatters).and (if proposed then consideredVetting else .established)

/-- Section 2(5) and section 3(2) use "of". The classification of
    the trigger is supplied, unlike s 4(3)'s express "from". -/
def referralWindow (includeAssent : Finding) : Option Period :=
  calendarDays assent 21 includeAssent

def panelWindow (referral : PlainDate) (includeReferral : Finding) : Option Period :=
  calendarDays referral 14 includeReferral

/-- Section 4(3) expressly uses "from". Input covers applicability of
    ss 39(2),(4), subject to any contrary intention. -/
def appealLastDay (decision : PlainDate) (applicable : Finding)
    (holiday : PlainDate → Finding) (bound : Nat) : Option PlainDate := do
  let period ← calendarDays decision 21 (included .reckonedFrom applicable false)
  applyExtension .deadlineForAct applicable period.last holiday bound

/-- Section 11 and Schedule paragraphs 1–4. Require the actual legal
    termination under s 2(4), accounting for review and appeal. All
    figures are in the same monetary units with salary equivalents supplied. -/
def terminationAmount (bySectionTwoFour : Finding) (threeMonths sixMonths : Nat)
    (contractualSeverance : Option Nat) : Option Nat :=
  if bySectionTwoFour ≠ .established ∨ sixMonths < threeMonths then none
  else some (max threeMonths (min (contractualSeverance.getD 0) sixMonths))

theorem amountWithinBounds (three six : Nat) (contract : Option Nat) (amount : Nat)
    (h : terminationAmount .established three six contract = some amount) :
    three <= amount ∧ amount <= six := by
  unfold terminationAmount at h
  split at h
  · contradiction
  · have eq := Option.some.inj h
    omega

/-- A 2021 substitution concerns the code's permission for management
    of another adviser. Passing this check does not itself grant permission. -/
def managementException (date : PlainDate) (bothInExecutiveOffice codePermits : Finding) : Finding :=
  if compare date assent == .lt then .ruledOut
  else if compare date laterAssent == .lt then codePermits
  else bothInExecutiveOffice.and codePermits

/-- 2021 s 1(5) inserted s 8(6). The termination takes effect on giving
    notice and is without prejudice to any payment in lieu of notice. -/
def terminatedByNotice (day : PlainDate) (appointed seniorOfficerSatisfied noticeGiven
    stillInAppointmentBeforeNotice : Finding) : Finding :=
  (test (compare day laterAssent != .lt)).and
    ((appointed.and seniorOfficerSatisfied).and (noticeGiven.and stillInAppointmentBeforeNotice))

inductive AppointmentRoute where
  | order2007 | order2016 | other
deriving DecidableEq, Repr

/-- Separate 2021 s 4 transitions for the two repealed amending orders.
    The Executive Office and special adviser conditions appear in s 4(1)
    only. This classifies posts at the relevant time, not later vacancies. -/
def transitionalPost (route : AppointmentRoute) (inPost executiveOffice adviser : Finding) : Finding :=
  match route with
  | .order2007 => (inPost.and executiveOffice).and adviser
  | .order2016 => inPost
  | .other => .ruledOut

/-- 2021 s 4 says "beginning with the day". The contrary-intention
    assessment is left open. The output is the first date after expiry. -/
def transitionFollowing (includeAssent : Finding) : Option PlainDate :=
  (calendarMonths laterAssent 3 includeAssent).map Period.following

/-- 2021 ss 2–4 deal separately with the 2007 and 2016 amending orders.
    This is the s 4(3) route. The Schedule's para 1 is less specific.
    No six-month cap from the 2013 Schedule is imported here. -/
def laterEntitlement (ceasedUnderSectionFour notReappointed noOtherRecompense : Finding) : Finding :=
  (ceasedUnderSectionFour.and notReappointed).and noOtherRecompense

def laterAmount (eligible : Finding) (threeMonths : Nat) (contract : Option Nat) : Option Nat :=
  if eligible == .established then some (max threeMonths (contract.getD 0)) else none

/-- NI Interpretation Act s 28(2)(b),(c),(3). This limited rule protects
    accrued rights and previous operation. It supplies no general power to
    continue an instrument made under a repealed provision. -/
def preservedByRepealDefault (applicable repeal previousOperationOrAccruedRight : Finding) : Finding :=
  (applicable.and repeal).and previousOperationOrAccruedRight

end UKLaw.Legislation.SpecialAdvisers2013
