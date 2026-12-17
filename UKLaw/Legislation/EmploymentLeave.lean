import UKLaw.Legislation.EmploymentLeaveSources
import UKLaw.Interpretation.PurposeCommencement

namespace UKLaw.EmploymentLeave

open Std.Time EmploymentLeaveSources
open Interpretation.PurposeCommencement

inductive Amendment where
  | parentalQualifyingPeriod
  | paternityQualifyingPeriod
  | paternityAfterSharedLeave
deriving DecidableEq, Repr

structure EarlyPurpose where
  making80AOr80BRegulations : Finding
  noticeOrEvidenceNecessary : Finding
  entitlementResultsFromFullCommencement : Finding
  entitlementDay : Option PlainDate
  motherOrPlacementAdopterHasDied : Finding
deriving DecidableEq, Repr

private def truth (yes : Bool) : Finding :=
  if yes then .established else .ruledOut

private def invert : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

private def knownDate (day : Option PlainDate) (test : PlainDate → Bool) : Finding :=
  match day with
  | none => .unverified
  | some value => truth (test value)

private def onOrAfter (day cutoff : PlainDate) : Bool := (compare cutoff day).isLE
private def before (day cutoff : PlainDate) : Bool := compare day cutoff == .lt

private def noticePurpose (facts : EarlyPurpose) : Finding :=
  (facts.noticeOrEvidenceNecessary.and facts.entitlementResultsFromFullCommencement).and
    (knownDate facts.entitlementDay (onOrAfter · fullLeaveDay))

private def stages (amendment : Amendment) (facts : EarlyPurpose) : List (PlainDate × Finding) :=
  let remainder := (fullLeaveDay, Finding.established)
  let notice := noticePurpose facts
  match amendment with
  | .parentalQualifyingPeriod => [(earlyLeavePurposesDay, notice), remainder]
  | .paternityQualifyingPeriod =>
    [(parentalRegulationMakingDay, facts.making80AOr80BRegulations),
     (earlyLeavePurposesDay, notice.or facts.motherOrPlacementAdopterHasDied), remainder]
  | .paternityAfterSharedLeave => [(earlyLeavePurposesDay, facts.motherOrPlacementAdopterHasDied), remainder]

/-- The first date for the selected use under S.I. 2026/3 regs. 2–4.
    The commencement of an amendment and its transitional application
    to an individual child are recorded separately. -/
def firstAppointment (amendment : Amendment) (facts : EarlyPurpose) : Assessment PlainDate :=
  firstApplicableDay (stages amendment facts)

def appointmentBy (day : PlainDate) (amendment : Amendment) (facts : EarlyPurpose) : Finding :=
  ((stages amendment facts).filter (fun stage => onOrAfter day stage.1)).foldl
    (fun earlier stage => earlier.or stage.2) .ruledOut

inductive ChildCase where
  | birth (born expectedBirth : Option PlainDate)
  | domesticAdoption (placed : Option PlainDate)
  | overseasAdoption (enteredGreatBritain : Option PlainDate)
  | parentalOrder (born expectedBirth : Option PlainDate)
deriving DecidableEq, Repr

inductive PrimaryCarerDeath where
  | noneOccurred
  | onDay (day : PlainDate)
  | unresolved
deriving DecidableEq, Repr

inductive RuleLayer where
  | actCommencement
  | consequentialRegulations
deriving DecidableEq, Repr

/-- A week starts at midnight between Saturday and Sunday. -/
def expectedWeekBeginning (expectedBirth : PlainDate) : PlainDate :=
  expectedBirth.addDays (Day.Offset.ofInt (-(Int.ofNat (expectedBirth.weekday.toNat % 7))))

private def expectedWeekException (expectedBirth : Option PlainDate) : Finding :=
  knownDate (expectedBirth.map expectedWeekBeginning) (onOrAfter · expectedWeekCutoff)

private def deathException (asOf : PlainDate) : PrimaryCarerDeath → Finding
  | .noneOccurred => .ruledOut
  | .onDay death => truth (onOrAfter death fullLeaveDay && onOrAfter asOf death)
  | .unresolved => .unverified

/-- Schedule 1 para. 2 of S.I. 2026/3 refers to its birth limb alone.
    Regulation 3(4) of S.I. 2026/15 refers to para. (1), which includes
    the listed changes for parental-order cases as well as birth cases. -/
def savingApplies (layer : RuleLayer) (day : PlainDate) (child : ChildCase)
    (carerDeath : PrimaryCarerDeath) : Finding :=
  let earlier := match child with
    | .birth born expected => (knownDate born (before · fullLeaveDay)).and (invert (expectedWeekException expected))
    | .domesticAdoption placed => knownDate placed (before · fullLeaveDay)
    | .overseasAdoption entered => knownDate entered (before · fullLeaveDay)
    | .parentalOrder born expected =>
      let beforeApril := knownDate born (before · fullLeaveDay)
      if layer == RuleLayer.consequentialRegulations then beforeApril.and (invert (expectedWeekException expected)) else beforeApril
  earlier.and (invert (deathException day carerDeath))

def primaryAmendmentApplies (day : PlainDate) (amendment : Amendment) (facts : EarlyPurpose)
    (child : ChildCase) (carerDeath : PrimaryCarerDeath) : Finding :=
  let appointed := appointmentBy day amendment facts
  match amendment with
  | .parentalQualifyingPeriod => appointed
  | _ => appointed.and (invert (savingApplies .actCommencement day child carerDeath))

/-- S.I. 2026/15 reg. 1. The regulations concerning shared leave and pay
    have a different early purpose from the longer list for bereavement. -/
def consequentialAppointmentBy (day : PlainDate) (regulation : Nat)
    (parental paternity : EarlyPurpose) : Finding :=
  if !(1 ≤ regulation && regulation ≤ 14) then .ruledOut
  else if onOrAfter day fullLeaveDay then .established
  else if before day earlyLeavePurposesDay then .ruledOut
  else match regulation with
    | 1 | 2 | 3 | 9 => .established
    | 4 | 5 => noticePurpose parental
    | 6 | 7 | 8 => (noticePurpose paternity).or paternity.motherOrPlacementAdopterHasDied
    | _ => paternity.motherOrPlacementAdopterHasDied

/-- The provisions listed in reg. 3(1)–(3) of S.I. 2026/15. Only the
    specified subdivision of regs. 6 and 10 is subject to each saving. -/
def savedConsequentialProvisions (child : ChildCase) : List (Nat × Option Nat) :=
  match child with
  | .birth .. => [(6, some 2), (10, some 3), (12, none)]
  | .domesticAdoption .. => [(6, some 3), (10, some 4)]
  | .overseasAdoption .. => [(7, none), (11, none), (13, none)]
  | .parentalOrder .. => [(8, none), (14, none)]

def consequentialAmendmentApplies (day : PlainDate) (regulation : Nat) (paragraph : Option Nat)
    (parental paternity : EarlyPurpose) (child : ChildCase) (carerDeath : PrimaryCarerDeath) : Finding :=
  let appointed := consequentialAppointmentBy day regulation parental paternity
  match (savedConsequentialProvisions child).find? (·.1 == regulation) with
  | none => appointed
  | some (_, selected) =>
    let saving := savingApplies .consequentialRegulations day child carerDeath
    match selected, paragraph with
    | none, _ => appointed.and (invert saving)
    | some expected, some actual => if expected == actual then appointed.and (invert saving) else appointed
    | some _, none => if saving == .ruledOut then appointed else appointed.and .unverified

/-- The transitional notice reading under S.I. 2026/15 reg. 9 covers
    children in the specified expected weeks and the two listed leave
    routes when full commencement creates the entitlement. -/
def shortNoticeReadingApplies (day : PlainDate) (child : ChildCase) (facts : EarlyPurpose)
    (qualifiesUnderFormerRegulation4OrModifiedRegulation8 : Finding) : Finding :=
  let expected := match child with
    | .birth _ expected | .parentalOrder _ expected => expected
    | _ => none
  let inWindow := knownDate (expected.map expectedWeekBeginning) (fun week =>
    onOrAfter week expectedWeekCutoff && onOrAfter shortNoticeLastDay week)
  match child with
  | .birth .. | .parentalOrder .. =>
    let fromApril := facts.entitlementResultsFromFullCommencement.and
      (knownDate facts.entitlementDay (onOrAfter · fullLeaveDay))
    (truth (onOrAfter day earlyLeavePurposesDay)).and
      (inWindow.and (fromApril.and qualifiesUnderFormerRegulation4OrModifiedRegulation8))
  | _ => .ruledOut

namespace BereavedPartner

/-- The substitutions of relationship evidence in S.I. 2026/237 reg. 4.
    Each partner fact includes the marriage, civil partnership or statutory
    partner conditions at the event specified by the corresponding route. -/
inductive Relationship where
  | birth (father partnerBeforeDeath : Finding)
  | domesticAdoption (partnerWhenPlaced partnerBeforeDeath : Finding)
  | overseasAdoption (partnerAtOfficialNotification partnerBeforeDeath : Finding)
  | parentalOrder (partnerAtBirth partnerBeforeDeath orderGranted timelyApplicantExpectingOrder : Finding)
deriving DecidableEq, Repr

def Relationship.satisfies : Relationship → Finding
  | .birth father partner => father.or partner
  | .domesticAdoption atPlacementOrNotification beforeDeath | .overseasAdoption atPlacementOrNotification beforeDeath =>
    atPlacementOrNotification.or beforeDeath
  | .parentalOrder atBirth beforeDeath orderGranted applicant =>
    (atBirth.or beforeDeath).and (orderGranted.or applicant)

def startBy (day : PlainDate) (death : PrimaryCarerDeath) : Finding :=
  if before day bereavedPartnerSchemeDay then .ruledOut else
  match death with
  | .noneOccurred => .ruledOut
  | .onDay occurred => truth (onOrAfter occurred bereavedPartnerSchemeDay && onOrAfter day occurred)
  | .unresolved => .unverified

/-- Regulations 2 and 4, for a qualifying child and an employee caring
    for the child. Eligibility periods and notice are evaluated separately. -/
def entitlementConditionsBy (day : PlainDate) (death : PrimaryCarerDeath) (relationship : Relationship)
    (employeeCaringForQualifyingChild mainResponsibility : Finding) : Finding :=
  (startBy day death).and (relationship.satisfies.and (employeeCaringForQualifyingChild.and mainResponsibility))

/-- Regulation 5(5) and (6). The reference event is birth, placement or
    entry into Great Britain, as specified for the child's route. -/
def eligibilityEnd (referenceEvent bereavement : PlainDate) : PlainDate :=
  let ordinary := referenceEvent.addDays (Day.Offset.ofNat (eligibilityWeeks * 7))
  let firstExtensionDate := ordinary.addDays (Day.Offset.ofInt (-Int.ofNat nearEndDays))
  if onOrAfter bereavement firstExtensionDate && before bereavement ordinary then
    bereavement.addDays (Day.Offset.ofNat extensionDays)
  else ordinary

def withinEligibilityPeriod (day referenceEvent bereavement : PlainDate) : Bool :=
  before referenceEvent day && before bereavement day && onOrAfter (eligibilityEnd referenceEvent bereavement) day

/-- Regulation 6(3). For a same-day notice, the first route requires
    the civil time at which the employee is due to start work. -/
def initialNoticeMeetsTiming (bereavement : PlainDate) (notice firstStart : CivilInstant)
    (inWriting : Finding) : Finding :=
  if onOrAfter (bereavement.addDays 56) firstStart.day then
    truth (compare notice firstStart == .lt)
  else (truth (onOrAfter firstStart.day (notice.day.addDays 7))).and inWriting

def returnNoticeMeetsTiming (bereavement : PlainDate) (notice returnDay : PlainDate) (inWriting : Finding) : Finding :=
  (truth (onOrAfter (bereavement.addDays 56) notice && onOrAfter returnDay (notice.addDays 7))).and inWriting

/-- Regulation 9. The eight weeks are counted after the Saturday ending
    the week of the relevant event. The regular eligibility end still caps
    the period. -/
def exceptionalLeaveLastDay (event normalEnd : PlainDate) : PlainDate :=
  let fromEvent := (expectedWeekBeginning event).addDays 62
  if before fromEvent normalEnd then fromEvent else normalEnd

def detrimentRegulationApplies (actOrDeemedDecisionDay : Option PlainDate) : Finding :=
  knownDate actOrDeemedDecisionDay (onOrAfter · bereavedPartnerSchemeDay)

def dismissalRegulationApplies (effectiveDateOfTermination : Option PlainDate) : Finding :=
  knownDate effectiveDateOfTermination (onOrAfter · bereavedPartnerSchemeDay)

end BereavedPartner

private def futureNotice : EarlyPurpose :=
  ⟨.ruledOut, .established, .established, some fullLeaveDay, .ruledOut⟩

private def noEarlyPurpose : EarlyPurpose :=
  ⟨.ruledOut, .ruledOut, .ruledOut, none, .ruledOut⟩

theorem theLeaveAppointmentsDistinguishTheThreePurposes :
    firstAppointment .paternityQualifyingPeriod
      { noEarlyPurpose with making80AOr80BRegulations := .established } = .established parentalRegulationMakingDay ∧
    firstAppointment .parentalQualifyingPeriod futureNotice = .established earlyLeavePurposesDay ∧
    firstAppointment .paternityQualifyingPeriod noEarlyPurpose = .established fullLeaveDay ∧
    firstAppointment .paternityAfterSharedLeave futureNotice = .established fullLeaveDay ∧
    firstAppointment .paternityAfterSharedLeave
      { noEarlyPurpose with motherOrPlacementAdopterHasDied := .established } = .established earlyLeavePurposesDay := by
  decide +kernel

private def parentalOrderWeekend : ChildCase :=
  .parentalOrder (some (fullLeaveDay.addDays (-2))) (some fullLeaveDay)

theorem theParentalOrderSavingDiffersAcrossTheTwoInstruments :
    expectedWeekBeginning fullLeaveDay = expectedWeekCutoff ∧
    savingApplies .actCommencement fullLeaveDay parentalOrderWeekend .noneOccurred = .established ∧
    savingApplies .consequentialRegulations fullLeaveDay parentalOrderWeekend .noneOccurred = .ruledOut ∧
    primaryAmendmentApplies fullLeaveDay .paternityQualifyingPeriod noEarlyPurpose parentalOrderWeekend .noneOccurred = .ruledOut ∧
    consequentialAmendmentApplies fullLeaveDay 8 none noEarlyPurpose noEarlyPurpose parentalOrderWeekend .noneOccurred = .established ∧
    consequentialAmendmentApplies fullLeaveDay 14 none noEarlyPurpose noEarlyPurpose parentalOrderWeekend .noneOccurred = .established ∧
    primaryAmendmentApplies fullLeaveDay .paternityQualifyingPeriod noEarlyPurpose parentalOrderWeekend (.onDay fullLeaveDay) = .established := by
  decide +kernel

theorem theExpectedWeekCutoffAndCarerDeathCanDisapplyTheSaving :
    savingApplies .actCommencement fullLeaveDay
      (.birth (some (fullLeaveDay.addDays (-2))) (some fullLeaveDay)) .noneOccurred = .ruledOut ∧
    savingApplies .actCommencement fullLeaveDay
      (.domesticAdoption (some (fullLeaveDay.addDays (-1)))) .noneOccurred = .established ∧
    savingApplies .actCommencement fullLeaveDay
      (.domesticAdoption (some (fullLeaveDay.addDays (-1)))) (.onDay fullLeaveDay) = .ruledOut ∧
    shortNoticeReadingApplies earlyLeavePurposesDay
      (.birth (some fullLeaveDay) (some fullLeaveDay)) futureNotice .established = .established := by
  decide +kernel

theorem theBereavedPartnerRegimeUsesTheDeathDate :
    before bereavementPowerDay parentalRegulationMakingDay = true ∧
    BereavedPartner.startBy fullLeaveDay (.onDay (fullLeaveDay.addDays (-1))) = .ruledOut ∧
    BereavedPartner.startBy fullLeaveDay (.onDay fullLeaveDay) = .established ∧
    BereavedPartner.entitlementConditionsBy fullLeaveDay (.onDay fullLeaveDay)
      (.birth .established .ruledOut) .established .unverified = .unverified ∧
    BereavedPartner.dismissalRegulationApplies (some fullLeaveDay) = .established := by
  decide +kernel

private def ordinaryLastDay := fullLeaveDay.addDays 364

theorem theBereavedPartnerExtensionUsesItsOwnBoundary :
    BereavedPartner.eligibilityEnd fullLeaveDay (ordinaryLastDay.addDays (-14)) = ordinaryLastDay ∧
    BereavedPartner.eligibilityEnd fullLeaveDay (ordinaryLastDay.addDays (-13)) = ordinaryLastDay.addDays 1 ∧
    BereavedPartner.withinEligibilityPeriod fullLeaveDay fullLeaveDay fullLeaveDay = false ∧
    BereavedPartner.withinEligibilityPeriod (fullLeaveDay.addDays 1) fullLeaveDay fullLeaveDay = true := by
  decide +kernel

theorem theNoticeRouteChangesAfterEightWeeks :
    BereavedPartner.initialNoticeMeetsTiming fullLeaveDay
      (.beginningOfDay (fullLeaveDay.addDays 55)) (.beginningOfDay (fullLeaveDay.addDays 56)) .ruledOut = .established ∧
    BereavedPartner.initialNoticeMeetsTiming fullLeaveDay
      (.beginningOfDay (fullLeaveDay.addDays 51)) (.beginningOfDay (fullLeaveDay.addDays 57)) .established = .ruledOut ∧
    BereavedPartner.initialNoticeMeetsTiming fullLeaveDay
      (.beginningOfDay (fullLeaveDay.addDays 50)) (.beginningOfDay (fullLeaveDay.addDays 57)) .established = .established ∧
    BereavedPartner.returnNoticeMeetsTiming fullLeaveDay
      (fullLeaveDay.addDays 57) (fullLeaveDay.addDays 70) .established = .ruledOut := by
  decide +kernel

theorem theExceptionalPeriodIsCappedByTheRegularEligibilityEnd :
    BereavedPartner.exceptionalLeaveLastDay fullLeaveDay (fullLeaveDay.addDays 30) = fullLeaveDay.addDays 30 ∧
    BereavedPartner.exceptionalLeaveLastDay fullLeaveDay ordinaryLastDay = expectedWeekCutoff.addDays 62 := by
  decide +kernel

end UKLaw.EmploymentLeave
