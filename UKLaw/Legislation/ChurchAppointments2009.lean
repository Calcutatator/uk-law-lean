import UKLaw.Interpretation.Periods

/-! Original appointments under the Ecclesiastical Offices (Terms of Service)
Measure 2009. The incomplete change searches make this an as-made model.
The application screen concerns the enacted Common Tenure gateways only. -/
namespace UKLaw.Legislation.ChurchAppointments2009

open Std.Time

def firstDated : PlainDate := ⟨2009, 6, 11, by decide⟩
def firstDay : PlainDate := ⟨2009, 7, 1, by decide⟩
def guidance : PlainDate := ⟨2009, 11, 24, by decide⟩
def orderPower : PlainDate := ⟨2010, 9, 27, by decide⟩
def remaining : PlainDate := ⟨2011, 1, 31, by decide⟩
def repealDay : PlainDate := ⟨2012, 7, 1, by decide⟩

inductive Target where
  | sectionNo (n : Nat)
  | subsection11 (n : Nat)
  | firstSchedule (paragraph : Nat)
  | secondSchedule (paragraph : Nat)
  | thirdSchedule
deriving DecidableEq, Repr

inductive Appointment where
  | named (day : PlainDate)
  | remainderOnly (day : PlainDate)
  | excepted
  | split
  | invalid
deriving DecidableEq, Repr

/-- Nos. 2009/1, 2009/2, 2010/5 and 2010/8. The whole of s.11
does not receive either of its two limb dates. -/
def appointment : Target → Appointment
  | .sectionNo 2 | .sectionNo 10 | .sectionNo 13 => .named firstDay
  | .sectionNo 8 => .named guidance
  | .sectionNo 11 => .split
  | .sectionNo n =>
    if [1,3,4,5,6,7,9,12].contains n then .remainderOnly remaining else .invalid
  | .subsection11 n =>
    if 1 ≤ n ∧ n ≤ 3 then .named orderPower
    else if 4 ≤ n ∧ n ≤ 8 then .remainderOnly remaining else .invalid
  | .firstSchedule n => if n = 1 ∨ n = 2 then .remainderOnly remaining else .invalid
  | .secondSchedule n =>
    if [6,10,12,13].contains n then .excepted
    else if 1 ≤ n ∧ n ≤ 22 then .remainderOnly remaining else .invalid
  | .thirdSchedule => .remainderOnly remaining

/-- A remainder does not replace a prior start. Uncertainty about prior
operation therefore prevents the exact new-start reading. -/
def newDay (a : Appointment) (previous : Finding) : Option PlainDate :=
  match a with
  | .named day => some day
  | .remainderOnly day => if previous = .ruledOut then some day else none
  | _ => none

/-- Latest possible original start provided by these appointments where
the provision is included even if earlier operation is uncertain. -/
def byDay : Appointment → Option PlainDate
  | .named d | .remainderOnly d => some d
  | _ => none

def agreesWithRecord (a : Appointment) (day : PlainDate) : Bool :=
  byDay a == some day

/-- Section 111 and Schedule 9 of the Mission and Pastoral Measure 2011.
This event is independent of the four appointments. Savings are left open. -/
def repealRecorded (paragraph : Nat) (asOf : PlainDate) : Bool :=
  2 ≤ paragraph && paragraph ≤ 18 && compare asOf repealDay != .lt

theorem firstAppointmentUsesOperativeDate (prior : Finding) :
    newDay (appointment (.sectionNo 2)) prior = some firstDay ∧
    newDay (appointment (.sectionNo 10)) prior = some firstDay ∧
    newDay (appointment (.sectionNo 13)) prior = some firstDay ∧
    firstDated ≠ firstDay := by
  cases prior <;> decide +kernel

theorem remainderRequiresPriorExclusion (day : PlainDate) (prior : Finding) :
    newDay (.remainderOnly day) prior = some day ↔ prior = .ruledOut := by
  cases prior <;> simp [newDay]

theorem exceptedHasNoDate (n : Nat) (h : [6,10,12,13].contains n = true) (prior : Finding) :
    newDay (appointment (.secondSchedule n)) prior = none ∧
    byDay (appointment (.secondSchedule n)) = none := by
  simp at h
  simp [appointment, h, newDay, byDay]

theorem noDateForSplitParent (prior : Finding) :
    newDay (appointment (.sectionNo 11)) prior = none := rfl

/-- S.11(3) limits laying a draft before the General Synod. The reference
to the start of "this section" is tested on two explicit assumptions.
Neither fixes the interpretation of a split section from the feed. -/
inductive LayingAnchor where
  | powerAndLimit | remainingSubsections
deriving DecidableEq, Repr

def lastLayingDay (basis : LayingAnchor) : PlainDate :=
  let start := match basis with
    | .powerAndLimit => orderPower
    | .remainingSubsections => remaining
  Interpretation.Periods.lastDayBeginningWith start (5 * 12)

def outsideLayingPeriod (day : PlainDate) (basis : LayingAnchor) : Bool :=
  compare day (lastLayingDay basis) == .gt

theorem limitIncludesLastDay (basis : LayingAnchor) :
    outsideLayingPeriod (lastLayingDay basis) basis = false ∧
    outsideLayingPeriod ((lastLayingDay basis).addDays 1) basis = true := by
  cases basis <;> decide +kernel

inductive Place where
  | provincesExceptIslands | channelIslands | isleOfMan | outside
deriving DecidableEq, Repr

/-- S.13(3). A separate extension and possible local modifications must be checked. -/
def territorialGate : Place → Finding
  | .provincesExceptIslands => .established
  | .channelIslands | .isleOfMan => .unverified
  | .outside => .ruledOut

inductive Route where
  | specified -- s.1(1)(i), a person qualifying under (a), (g) or (h)
  | termCanon -- s.1(1)(ii), a residentiary canon appointed for a term of years
  | other -- s.1(1)(iii), another qualifying holder
  | unlisted
  | unknown
deriving DecidableEq, Repr

/-- Inputs concern the same office at the opening of s.1 and through the
time queried. Receipt is of the declaration in writing under s.1(4)–(5). -/
def initialGate (role : Route) (heldAtOpening appointedLater received : Finding) : Finding :=
  match role with
  | .specified => heldAtOpening.or appointedLater
  | .termCanon => heldAtOpening
  | .other => (heldAtOpening.and received).or appointedLater
  | .unlisted => .ruledOut
  | .unknown => .unverified

inductive Enquiry where
  | neither
  | incumbentAtReceipt -- s.11(6)(a) and (b)
  | teamVicarAtOpening -- s.11(7)
  | unknown
deriving DecidableEq, Repr

/-- For a holder still in office, s.11(6)–(7) can displace immediate
application. Notice means written notification by the bishop with its
specified date reached. The two triggering events occur at distinct times. -/
def enquiryGate (caseType : Enquiry) (concluded notice : Finding) : Finding :=
  match caseType with
  | .neither => .established
  | .incumbentAtReceipt | .teamVicarAtOpening => concluded.and notice
  | .unknown => .unverified

structure Circumstances where
  place : Place
  clearOfSection9Exclusions : Finding
  role : Route
  heldAtOpening : Finding
  appointedLater : Finding
  received : Finding
  enquiry : Enquiry
  concluded : Finding
  notice : Finding
deriving Repr

/-- Enacted statutory screen for a continuing holder in the original regime.
The date assumes no earlier operation of s.1 or ss.9 and 11(6)–(7).
Section 9(4) excludes Royal Peculiars and the specified Oxford offices.
No date of receipt or enquiry is inferred from the appointment instruments. -/
def tenureGate (asOf : PlainDate) (f : Circumstances) : Finding :=
  if compare asOf remaining == .lt then .ruledOut
  else (territorialGate f.place).and (f.clearOfSection9Exclusions.and
    ((initialGate f.role f.heldAtOpening f.appointedLater f.received).and
      (enquiryGate f.enquiry f.concluded f.notice)))

/-- S.9(2) as enacted, restricted to an office already known to be
freehold. The occupied route takes the actual application day as input.
Missing vacancy evidence cannot supply a date. -/
def lossOfFreehold (vacantAtOpening : Finding) (applicationDay : Option PlainDate) :
    Option PlainDate :=
  match vacantAtOpening with
  | .established => some remaining
  | .unverified => none
  | .ruledOut => applicationDay.filter (fun d => compare d remaining != .lt)

theorem ordinaryExistingNeedsReceipt (received : Finding) :
    initialGate .other .established .ruledOut received = received := by cases received <;> rfl

theorem appointedLaterOrdinary (held received : Finding) :
    initialGate .other held .established received = .established := by
  cases held <;> cases received <;> rfl

theorem existingTermCanon (later received : Finding) :
    initialGate .termCanon .established later received = .established := rfl

theorem noEarlyApplication (day : PlainDate) (f : Circumstances)
    (earlier : compare day remaining = .lt) :
    tenureGate day f = .ruledOut := by simp [tenureGate, earlier]

theorem exclusionControls (day : PlainDate) (f : Circumstances)
    (excluded : f.clearOfSection9Exclusions = .ruledOut) :
    tenureGate day f = .ruledOut := by
  simp [tenureGate, excluded]
  cases f.place <;> simp [territorialGate, Finding.and]

theorem unresolvedEnquiryBlocksIncumbent (notice : Finding) :
    enquiryGate .incumbentAtReceipt .ruledOut notice = .ruledOut := rfl

theorem teamVicarRequiresNotice (concluded : Finding) :
    enquiryGate .teamVicarAtOpening concluded .ruledOut = .ruledOut := by cases concluded <;> rfl

theorem noBackdatingOccupied (day : PlainDate) (early : compare day remaining = .lt) :
    lossOfFreehold .ruledOut (some day) = none := by simp [lossOfFreehold, early, Option.filter]

end UKLaw.Legislation.ChurchAppointments2009
