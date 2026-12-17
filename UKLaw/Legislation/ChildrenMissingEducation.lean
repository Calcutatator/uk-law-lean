import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Legislation.ChildrenMissingEducation

open Std.Time Interpretation.ProvisionLifecycle
open Interpretation.AppointedCommencement (Territory)

def pilotStart : PlainDate := ⟨2025, 4, 8, by decide +kernel⟩
def schoolsCessation : PlainDate := ⟨2025, 5, 20, by decide +kernel⟩
def databaseCessation : PlainDate := ⟨2026, 4, 8, by decide +kernel⟩

inductive Pilot where
  | database
  | independentSchools
deriving DecidableEq, Repr

def Pilot.cessation : Pilot → PlainDate
  | .database => databaseCessation
  | .independentSchools => schoolsCessation

/-- The instruments specify a cessation date. A time on that day needs
    separate evidence, including where a duty names the same deadline. -/
def pilotApplies (pilot : Pilot) (day : PlainDate) : Finding :=
  if compare day pilotStart == .lt then .ruledOut
  else match (DayBoundary.onDay pilot.cessation).hasEndedBy day with
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

inductive AuthorityArea where
  | cardiff
  | carmarthenshire
  | gwynedd
  | anglesey
  | monmouthshire
  | powys
  | rhonddaCynonTaf
  | otherWales
  | england
  | elsewhere
deriving DecidableEq, Repr

def AuthorityArea.isPilot : AuthorityArea → Bool
  | .otherWales | .england | .elsewhere => false
  | _ => true

def AuthorityArea.isReceivingArea (area : AuthorityArea) : Bool := area != .elsewhere

private def asFinding (value : Bool) : Finding := if value then .established else .ruledOut

private def absent : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

def databaseDuty (day : PlainDate) (area : AuthorityArea) : Finding :=
  (pilotApplies .database day).and (asFinding area.isPilot)

/-- Education Act 1996 s. 436A concerns arrangements to identify children
    who are neither registered pupils nor receiving suitable education otherwise. -/
def identifyUnder436A (territory : Territory) (schoolAge withinArea registeredPupil
    receivesSuitableEducationOtherwise : Finding) : Finding :=
  (asFinding (territory == .england || territory == .wales)).and <|
    schoolAge.and (withinArea.and ((absent registeredPupil).and (absent receivesSuitableEducationOtherwise)))

inductive DataField where
  | nameAndFormerName
  | addressAndPostcode
  | dateOfBirth
  | parentContacts
  | educationProviders
  | additionalNeedsAndProvision
deriving DecidableEq, Repr

def identityFields (held : List DataField) : List DataField :=
  held.eraseDups.filter (fun field => [.nameAndFormerName, .addressAndPostcode, .dateOfBirth].contains field)

private def requiredFields (duty : Finding) (fields : List DataField) : Assessment (List DataField) :=
  match duty with
  | .established => .established fields
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter

/-- 2025 No. 440, regs. 2 and 3 and Sch. 2. -/
def includeInDatabase (day : PlainDate) (area : AuthorityArea)
    (compulsoryAge ordinarilyResident registered appearsUnsuitablyEducated : Finding)
    (available : List DataField) : Assessment (List DataField) :=
  let duty := (databaseDuty day area).and
    (compulsoryAge.and (ordinarilyResident.and ((absent registered).and appearsUnsuitablyEducated)))
  requiredFields duty available.eraseDups

structure Disclosure where
  fields : List DataField
  byDay : PlainDate
deriving DecidableEq, Repr

def healthDisclosureDay : PlainDate := ⟨2025, 4, 30, by decide +kernel⟩

/-- Reg. 4 uses usual residence for the health disclosure, and restricts
    Local Health Boards to information held in the exercise of Part 4 functions. -/
def healthDisclosure (day : PlainDate) (area : AuthorityArea)
    (compulsoryAge usuallyResident isBoardInPart4Functions isGmsContractor : Finding)
    (held : List DataField) : Assessment Disclosure :=
  let data := identityFields held
  let duty := (databaseDuty day area).and
    (compulsoryAge.and (usuallyResident.and
      ((isBoardInPart4Functions.or isGmsContractor).and (asFinding (!data.isEmpty)))))
  (requiredFields duty data).map (fun fields => ⟨fields, healthDisclosureDay⟩)

/-- 2025 No. 308, regs. 2 and 3. This disclosure has its own end date
    and uses ordinary residence in the area of a listed authority. -/
def schoolDisclosure (day : PlainDate) (area : AuthorityArea)
    (compulsoryAge ordinarilyResident registeredPupil proprietorOfRegisteredWelshSchool : Finding)
    (held : List DataField) : Assessment Disclosure :=
  let data := identityFields held
  let participation := (pilotApplies .independentSchools day).and (asFinding area.isPilot)
  let eligiblePupil := compulsoryAge.and (ordinarilyResident.and registeredPupil)
  let duty := participation.and (eligiblePupil.and
    (proprietorOfRegisteredWelshSchool.and (asFinding (!data.isEmpty))))
  (requiredFields duty data).map (fun fields => ⟨fields, schoolsCessation⟩)

/-- Reg. 5. The triggering finding includes what appears to the authority. -/
def dutyToCorrect (day : PlainDate) (area : AuthorityArea)
    (responsibleForRecord appearsInaccurateOrIncomplete : Finding) : Finding :=
  (databaseDuty day area).and (responsibleForRecord.and appearsInaccurateOrIncomplete)

structure RemovalFacts where
  alreadyRecorded : Finding
  knownOrLikelyMoveToOtherArea : Finding
  receivingArea : Option AuthorityArea
  leftFormerArea : Finding
  awareLeftWithUnknownResidence : Finding
  awareRegistered : Finding
  satisfiedSuitableEducation : Finding
  awareDied : Finding
  awareNoLongerCompulsoryAge : Finding
deriving Repr

/-- Reg. 6(a) gives a 28-day duty from awareness of the qualifying move,
    which can arise before the child leaves. The decision records the
    statutory number of days without resolving calculation conventions. -/
def moveNotificationDays (day : PlainDate) (area : AuthorityArea)
    (facts : RemovalFacts) : Assessment Nat :=
  let receiving := match facts.receivingArea with
    | none => .unverified
    | some other => asFinding (other != area && other.isReceivingArea)
  let duty := (databaseDuty day area).and
    (facts.alreadyRecorded.and (facts.knownOrLikelyMoveToOtherArea.and receiving))
  match duty with
  | .established => .established 28
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter

/-- Regs. 6(b) and 7–11. The underlying finding determines when
    removal as soon as reasonably practicable is required. -/
def removeRecord (day : PlainDate) (area : AuthorityArea) (facts : RemovalFacts) : Finding :=
  let qualifyingMove := match moveNotificationDays day area facts with
    | .established _ => Finding.established
    | .outsideRule => .ruledOut
    | _ => .unverified
  let reason := (qualifyingMove.and facts.leftFormerArea).or <|
    facts.awareLeftWithUnknownResidence.or <| facts.awareRegistered.or <|
    facts.satisfiedSuitableEducation.or <| facts.awareDied.or facts.awareNoLongerCompulsoryAge
  (databaseDuty day area).and (facts.alreadyRecorded.and reason)

inductive AccessFunction where
  | schoolAdmissionsAttendanceAndCharges
  | educationAct2002Section175
  | additionalLearningNeedsPart2
  | other
deriving DecidableEq, Repr

/-- Regs. 2(2) and 12. The relationship includes the statutory kinds of
    employee and the separate alternative of acting on behalf of the authority. -/
def accessAllowedUnderReg12 (day : PlainDate) (area : AuthorityArea)
    (employeeOrActingOnBehalf addingOrReading : Finding) (function : AccessFunction) : Finding :=
  (databaseDuty day area).and
    (employeeOrActingOnBehalf.and (addingOrReading.and (asFinding (function != .other))))

def attendanceFormChange : PlainDate := ⟨2026, 12, 14, by decide +kernel⟩
def schoolActAssent : PlainDate := ⟨2026, 4, 29, by decide +kernel⟩

inductive AttendanceForm where
  | orderForm1995
  | welshOrderForm2026
deriving DecidableEq, Repr

/-- S.I. 1995/2090 and W.S.I. 2026/136, regs. 1–3. Applies to a form
    served under s. 437(3), subject to the continued operation of that route. -/
def section437Form (territory : Territory) (day : PlainDate)
    (routeAvailable : Finding) : Assessment AttendanceForm :=
  match routeAvailable, territory with
  | .ruledOut, _ => .outsideRule
  | _, .scotland | _, .northernIreland => .outsideRule
  | .unverified, _ => .needsEvidence .applicableRegime
  | .established, .england => .established .orderForm1995
  | .established, .wales =>
    if compare day attendanceFormChange == .lt then .established .orderForm1995
    else .established .welshOrderForm2026

def section437NoticeDuty (compulsoryAge inArea appearsUnsuitable : Finding) : Finding :=
  compulsoryAge.and (inArea.and appearsUnsuitable)

def noticeLastDay (served : PlainDate) (days : Nat) : Option PlainDate :=
  if days < 15 then none else some (served.addDays (Day.Offset.ofNat (days - 1)))

def section437OrderDuty (onDay served : PlainDate) (noticeDays : Nat)
    (noticeLawfullyServed failedToSatisfy expedientToAttend : Finding) : Finding :=
  match noticeLastDay served noticeDays with
  | none => .ruledOut
  | some lastDay =>
    (asFinding (compare onDay lastDay == .gt)).and
      (noticeLawfullyServed.and (failedToSatisfy.and expedientToAttend))

def existingAttendanceOrderContinues (compulsoryAge revoked directedToCease : Finding) : Finding :=
  compulsoryAge.and (absent (revoked.or directedToCease))

/-- Education Act 1996 Sch. 39 para. 1(2), (6) and (7). No separate
    continuation is needed to the extent the 1996 Act reproduces the rule. -/
def continuesUnderConsolidation (underReenactedPower inForceImmediatelyBefore
    reproducedInAct : Finding) : Finding :=
  underReenactedPower.and (inForceImmediatelyBefore.and (absent reproducedInAct))

/-- Children’s Wellbeing and Schools Act 2026 s. 78(1)(a), (3)(b) and (5).
    Use for a provision in ss. 37–42. Applicability of the regulator's
    particular power and of an appointment is established elsewhere. -/
def registersProvisionAvailable (territory : Territory) (day : PlainDate)
    (relatesToRegulationMaking : Finding) (appointment : Option PlainDate) : Finding :=
  if territory != .england && territory != .wales then .ruledOut
  else if compare day schoolActAssent == .lt then .ruledOut
  else
    let appointed := appointment.map (fun date => asFinding (compare day date != .lt))
    relatesToRegulationMaking.or (appointed.getD .unverified)

end UKLaw.Legislation.ChildrenMissingEducation
