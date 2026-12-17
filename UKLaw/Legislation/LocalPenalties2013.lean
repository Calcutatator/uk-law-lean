import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.LocalPenalties2013

open Std.Time Interpretation.Periods

/-- The four local Acts as enacted. Commencement and local implementation
    are separate inputs. No finding here establishes present force. -/
inductive Council where
  | canterbury | leeds | nottingham | reading
deriving DecidableEq, Repr

structure Sections where
  offer : Nat
  notices : Nat
  levels : Nat
  reserve : Nat
  training : Nat
  support : Option Nat
deriving DecidableEq, Repr

def sections : Council → Sections
  | .canterbury => ⟨5, 6, 7, 8, 12, some 13⟩
  | .leeds => ⟨5, 6, 7, 8, 12, none⟩
  | .nottingham => ⟨6, 7, 8, 9, 13, none⟩
  | .reading => ⟨7, 8, 9, 10, 14, some 15⟩

private def check (b : Bool) : Finding := if b then .established else .ruledOut

/-- The s 2 allegations refer to paragraph 10 of Schedule 4 to the 1982 Act,
    including aiding, abetting, counselling or procuring such an offence.
    Reading s 6 is an additional route to an offer, outside that definition. -/
inductive Allegation where
  | paragraph10 | accessory | readingTouting | other
deriving DecidableEq, Repr

def relevantOffence (starts occasion : PlainDate) (allegation : Allegation) : Finding :=
  match allegation with
  | .paragraph10 | .accessory => check (compare occasion starts != .lt)
  | _ => .ruledOut

inductive Issuer where
  | councilOfficer (writtenAuthorisation trainingSatisfactory : Finding)
  | constable
  | communitySupport (localDesignation paragraphOneApplies : Finding)
deriving DecidableEq, Repr

def issuerPower (c : Council) : Issuer → Finding
  | .councilOfficer written training => written.and training
  | .constable => check (sections c).support.isSome
  | .communitySupport designated applies =>
      (check (sections c).support.isSome).and (designated.and applies)

/-- A shorter period is supplied as its first day after expiration. It
    must have been allowed by the Secretary of State. -/
inductive ReviewPeriod where
  | statutory
  | shorter (firstFreeDay : PlainDate) (allowed : Finding)
  | unknown
deriving DecidableEq, Repr

def afterMonths (day : PlainDate) (months : Nat) : PlainDate :=
  (lastDayBeginningWith day months).addDays 1

def expiry (notified : PlainDate) (period : ReviewPeriod) : Option PlainDate :=
  let ordinary := afterMonths notified 1
  match period with
  | .statutory | .shorter _ .ruledOut => some ordinary
  | .shorter day .established =>
      if compare notified day == .lt && compare day ordinary == .lt then some day else none
  | _ => none

/-- Consider the particular level in question. The notice of objection
    must be given to the council on the statutory excessiveness ground. -/
inductive Objection where
  | noneToThisLevel
  | notified (day : PlainDate) (withdrawnByAssessment : Finding)
  | unknown
deriving DecidableEq, Repr

def objectionCleared (firstFreeDay : PlainDate) : Objection → Finding
  | .noneToThisLevel => .established
  | .notified day withdrawn =>
      if compare day firstFreeDay == .lt then withdrawn else .established
  | .unknown => .unverified

/-- Reserve powers subsection (1)–(3). Passing this test only removes
    these barriers. It does not establish that levels came into force. -/
def reserveClearance (notified assessment : PlainDate) (period : ReviewPeriod)
    (objection : Objection) : Finding :=
  if compare assessment notified == .lt then .ruledOut else
  match expiry notified period with
  | none => .unverified
  | some day =>
    if compare assessment day == .lt then .ruledOut
    else match objection with
      | .notified received _ =>
        if compare received notified == .lt then .unverified else objectionCleared day objection
      | _ => objectionCleared day objection

/-- First activation of council-set levels must be proved on its own
    date, including the notification and reserve conditions. Publication
    is separately required. No express invalidity sanction is inferred. -/
structure InitialLevels where
  notificationGiven : Finding
  notified : PlainDate
  period : ReviewPeriod
  objection : Objection
  activation : PlainDate
  otherwiseLawfullyBroughtIntoForce : Finding
  publishedInCirculatingLocalNewspaper : Finding
deriving DecidableEq, Repr

def InitialLevels.effectiveBy (l : InitialLevels) (occasion : PlainDate) : Finding :=
  l.notificationGiven.and ((reserveClearance l.notified l.activation l.period l.objection).and
    (l.otherwiseLawfullyBroughtIntoForce.and (check (compare l.activation occasion != .gt))))

def InitialLevels.publicationDutyMet (l : InitialLevels) : Finding :=
  l.publishedInCirculatingLocalNewspaper

/-- Reserve regulations require the Secretary's view of excessiveness and a
    proposal still pending. The statutory cap is inclusive. -/
def reserveRegulation (pending considersExcessive statutoryInstrument : Finding)
    (notifiedAmount proposedAmount : Nat) : Finding :=
  ((pending.and considersExcessive).and statutoryInstrument).and (check (proposedAmount <= notifiedAmount))

def furtherSettingBarred (regulationsMade candidate : PlainDate) : Finding :=
  check (compare candidate regulationsMade != .lt && compare candidate (afterMonths regulationsMade 12) == .lt)

/-- Reading s 6(1),(3)–(5). Each notice requires both local publication and
    posting in the places concerned. Dates assume the respective notices
    were given on the indicated days. -/
structure Designation where
  proposal : PlainDate
  objectionDeadline : PlainDate
  resolved : PlainDate
  commencementNotice : PlainDate
  specifiedStart : PlainDate
  eligiblePlaceWithinProposal : Finding
  proposalAdvertisedPostedAndInvitedObjections : Finding
  resolutionAfterConsideringObjections : Finding
  startAdvertisedAndPosted : Finding
deriving DecidableEq, Repr

def designationConditions (d : Designation) (occasion : PlainDate) : Finding :=
  let dates := compare d.objectionDeadline (d.proposal.addDays 28) != .lt &&
    compare d.resolved d.objectionDeadline != .lt &&
    compare d.commencementNotice d.resolved != .lt &&
    compare d.specifiedStart (d.commencementNotice.addDays 28) != .lt &&
    compare occasion d.specifiedStart != .lt
  ((((check dates).and d.eligiblePlaceWithinProposal).and d.proposalAdvertisedPostedAndInvitedObjections).and
    d.resolutionAfterConsideringObjections).and d.startAdvertisedAndPosted

def readingGround (designation importuningForListedPurpose : Finding)
    (ownerOccupierConsentOrHighwayException : Finding) : Finding :=
  (designation.and importuningForListedPurpose).and
    (match ownerOccupierConsentOrHighwayException with
      | .established => .ruledOut | .ruledOut => .established | .unverified => .unverified)

structure Occasion where
  starts : PlainDate
  day : PlainDate
  allegation : Allegation
  issuer : Issuer
  section3ResolutionInForce : Finding
  firstLevelsLawfullyInForce : Finding
  foundWithReasonToBelieveLocalOffenceOnOccasion : Finding
  readingGroundBelieved : Finding
deriving DecidableEq, Repr

/-- Permission to offer a fixed penalty, not a finding of guilt. The
    council resolution under s 3 of the 1982 Act is independently necessary.
    First lawful operation of the levels is a historical fact. A later
    proposed change does not restart this gate. -/
def mayOffer (c : Council) (o : Occasion) : Finding :=
  let conduct := if c == .reading && o.allegation == .readingTouting then
      (check (compare o.day o.starts != .lt)).and o.readingGroundBelieved
    else relevantOffence o.starts o.day o.allegation
  o.section3ResolutionInForce.and (o.firstLevelsLawfullyInForce.and
    ((issuerPower c o.issuer).and (o.foundWithReasonToBelieveLocalOffenceOnOccasion.and conduct)))

def offerUnderInitialLevels (c : Council) (o : Occasion) (l : InitialLevels) : Finding :=
  mayOffer c {o with firstLevelsLawfullyInForce := l.effectiveBy o.day}

structure Notice where
  particulars : Finding
  moratoriumStated : Finding
  amountStated : Finding
  payeeAndAddress : Finding
  councilForm : Finding
  substantiallyMatchesPrescribedForm : Finding
deriving DecidableEq, Repr

def Notice.compliant (n : Notice) : Finding :=
  (((n.particulars.and n.moratoriumStated).and (n.amountStated.and n.payeeAndAddress)).and
    n.councilForm).and n.substantiallyMatchesPrescribedForm

/-- A defective notice may raise further legal questions. Reading s 7(1)
    includes s 6, but s 8(1),(2) specify only a relevant offence. Do not
    infer either the loss or availability of the protections in these cases. -/
def protections (c : Council) (o : Occasion) (n : Notice) (given : Finding) : Finding :=
  if given == .ruledOut then .ruledOut
  else if (mayOffer c o) == .established && given == .established &&
      n.compliant == .established && relevantOffence o.starts o.day o.allegation == .established
    then .established else .unverified

/-- Day one of the fourteen days following the notice date is the next day.
    Assessment concerns institution after the notice was given. -/
def proceedingsBarred (scope : Finding) (noticeDay candidate : PlainDate) : Finding :=
  if compare candidate noticeDay == .lt then .ruledOut
  else scope.and (check (compare candidate (noticeDay.addDays 14) != .gt))

inductive Payment where
  | direct (paidToCouncil : PlainDate)
  | letter (ordinaryDelivery : PlainDate) (prepaidAddressedAndEnclosed : Finding)
  | none | unknown
deriving DecidableEq, Repr

/-- Posting alone does not determine the deemed payment date. A defect
    in the postal route leaves payment by other methods open. -/
def timelyPayment (noticeDay : PlainDate) (payment : Payment) : Finding :=
  let timely := fun day => if compare day noticeDay == .lt then Finding.unverified
    else check (compare day (noticeDay.addDays 14) != .gt)
  match payment with
  | .direct day | .letter day .established => timely day
  | .none => .ruledOut
  | _ => .unverified

def convictionBarred (scope : Finding) (noticeDay : PlainDate) (payment : Payment) : Finding :=
  scope.and (timelyPayment noticeDay payment)

/-- The two statutory protections have different triggers. These outputs
    concern only the specified bars, never an affirmative power to prosecute. -/
structure Effects where
  institutionBar : Finding
  convictionBar : Finding
deriving DecidableEq, Repr

/-- Evaluate a notice dated and given on the occasion. The payment input
    describes what is known at the assessment, including any deemed payment. -/
def effects (c : Council) (o : Occasion) (levels : InitialLevels) (n : Notice)
    (given : Finding) (assessment : PlainDate) (payment : Payment) : Effects :=
  let facts := {o with firstLevelsLawfullyInForce := levels.effectiveBy o.day}
  let scope := protections c facts n given
  ⟨proceedingsBarred scope o.day assessment, convictionBarred scope o.day payment⟩

theorem noResolutionNoOffer (c : Council) (o : Occasion) :
    mayOffer c {o with section3ResolutionInForce := .ruledOut} = .ruledOut := by
  rfl

theorem noInitialLevelsNoOffer (c : Council) (o : Occasion) :
    mayOffer c {o with firstLevelsLawfullyInForce := .ruledOut} = .ruledOut := by
  cases o.section3ResolutionInForce <;> simp [mayOffer, Finding.and]

theorem timelyOutstandingObjection (expiryDay day : PlainDate) (h : compare day expiryDay = .lt) :
    objectionCleared expiryDay (.notified day .ruledOut) = .ruledOut := by
  simp [objectionCleared, h]

theorem missingNotificationBarsInitialLevels (l : InitialLevels) (occasion : PlainDate) :
    InitialLevels.effectiveBy {l with notificationGiven := .ruledOut} occasion = .ruledOut := by
  rfl

theorem unprovedFirstOperationCannotCreatePermission (o : Occasion) (c : Council) :
    mayOffer c {o with firstLevelsLawfullyInForce := .unverified} ≠ .established := by
  have unknown (a b : Finding) : a.and (.and .unverified b) ≠ .established := by
    cases a <;> cases b <;> decide
  exact unknown _ _

theorem postingUsesOrdinaryDelivery (notice delivery : PlainDate) :
    timelyPayment notice (.letter delivery .established) = timelyPayment notice (.direct delivery) := by
  rfl

end UKLaw.Legislation.LocalPenalties2013
