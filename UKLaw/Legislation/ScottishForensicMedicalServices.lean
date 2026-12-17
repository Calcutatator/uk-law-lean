import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.ScottishForensicMedicalServices

open Std.Time
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def royalAssent : PlainDate := ⟨2021, 1, 20, by decide +kernel⟩
def serviceStart : PlainDate := ⟨2022, 4, 1, by decide +kernel⟩
def servicePoliceComplaintsStart : PlainDate := ⟨2023, 6, 19, by decide +kernel⟩

/-- Section 20 and S.S.I. 2022/24 reg. 2. The consequential amendments in
    S.I. 2022/261 start separately, on the same day as the service. -/
def sectionStart (sectionNumber : Nat) : Option PlainDate :=
  if 1 ≤ sectionNumber && sectionNumber ≤ 16 then some serviceStart
  else if 17 ≤ sectionNumber && sectionNumber ≤ 21 then some (royalAssent.addDays 1)
  else none

def scheduleParagraphStart (paragraphNumber : Nat) : Option PlainDate :=
  if 1 ≤ paragraphNumber && paragraphNumber ≤ 5 then some serviceStart else none

def serviceInForce (day : PlainDate) : Bool := (compare day serviceStart).isGE

def selfReferralAge : Nat := 16

/-- Section 2(4)–(7) permits a substitution within these bounds, subject to
    affirmative procedure. The reviewed Act still specifies 16. -/
def ageMayBeSubstituted (age : Nat) (affirmativelyApproved : Finding) : Finding :=
  if 13 ≤ age && age ≤ 18 then affirmativelyApproved else .ruledOut

inductive PoliceRole where
  | constableUnder2012Act
  | servicePolice
  | designatedForRelevantComplaintsInvestigation
  | britishTransportPolice
  | ministryOfDefencePolice
  | other
deriving DecidableEq, Repr

/-- S.I. 2023/624 Sch. 1 para. 8 treats a person designated under reg. 36(2)
    as a member of a service police force for the Commissioner's functions in
    qualifying investigations. The role includes those case-specific findings. -/
def policeRoleRecognised (onDay : PlainDate) : PoliceRole → Bool
  | .other => false
  | .designatedForRelevantComplaintsInvestigation => (compare onDay servicePoliceComplaintsStart).isGE
  | _ => true

inductive Referral where
  | constable (role : PoliceRole)
  | self (age : Nat)
deriving DecidableEq, Repr

structure Incident where
  sexualOffenceAlleged : Finding
  harmfulSexualBehaviourByChildBelowCriminalResponsibilityAlleged : Finding
deriving DecidableEq, Repr

/-- Sections 1–2. A self-referral represents a request by the person after
    reporting the relevant kind of incident to the board. The incident findings
    use the definitions in ss. 2(11) and 18, including the service-offence limb.
    The availability duty does not depend on place of residence. -/
def examinationServiceAvailable (onDay : PlainDate) (referral : Referral) (incident : Incident) : Finding :=
  if !serviceInForce onDay then .ruledOut else
  let incidentQualifies := incident.sexualOffenceAlleged.or
    incident.harmfulSexualBehaviourByChildBelowCriminalResponsibilityAlleged
  match referral with
  | .constable role => if policeRoleRecognised onDay role then incidentQualifies else .ruledOut
  | .self age => if age ≥ selfReferralAge then incidentQualifies else .ruledOut

/-- Section 3 applies independently to the examination and to individual
    actions. The finding records the professional judgment on the action. -/
def examinationRequired (available judgmentAgainst : Finding) : Finding :=
  available.and judgmentAgainst.not

def actionRequired (examination judgmentAgainstAction : Finding) : Finding :=
  examination.and judgmentAgainstAction.not

inductive InformationTopic where
  | conditionsOfTransfer
  | usesAfterTransfer
  | returnOfItems
  | destructionOnRequest
  | scheduledDestruction
deriving DecidableEq, Repr

/-- Section 4(2)–(3). The reasonably practicable qualification applies
    independently to giving and explaining these topics before collection. -/
def informationBeforeCollection (referral : Referral) : List InformationTopic :=
  let common := [InformationTopic.conditionsOfTransfer, .usesAfterTransfer]
  match referral with
  | .constable _ => common
  | .self _ => common ++ [.returnOfItems, .destructionOnRequest, .scheduledDestruction]

/-- Section 5 still applies if the person does not proceed to examination. -/
def identifyHealthCareNeeds (available reasonablyPracticable : Finding) : Finding :=
  available.and reasonablyPracticable

def addressHealthCareNeeds (identified withinBoardFunction reasonablyPracticable : Finding) : Finding :=
  identified.and (withinBoardFunction.and reasonablyPracticable)

structure EvidenceCollection where
  duringInConnectionWithOrInAnticipationOfExamination : Finding
  forUseInInvestigationOrProceedings : Finding
  qualifyingReferral : Finding
  alreadyTransferred : Finding
deriving DecidableEq, Repr

/-- Sections 6, 17 and 18(3)–(4) include qualifying material collected in
    anticipation of an examination that then did not take place. Health-care
    material gathered for a different use is excluded under s. 17(2). -/
def retentionRequired (collection : EvidenceCollection) : Finding :=
  collection.qualifyingReferral.and
    (collection.duringInConnectionWithOrInAnticipationOfExamination.and
      (collection.forUseInInvestigationOrProceedings.and collection.alreadyTransferred.not))

inductive TransferCase where
  | constableReferral
  | selfReferral (personLaterReportedIncident : Finding)
      (trueAgeBelowThresholdEstablishedAndReported : Finding)
deriving DecidableEq, Repr

/-- Section 9(1)–(5) and S.I. 2022/261. A self-referral requires either a
    later report by the person or a report of the examination and established
    under-age status. Evidence must be held by the board and required for the
    related investigation or proceedings. This also applies under s. 18(4). -/
def transferRequired (onDay : PlainDate) (referral : TransferCase) (requester : PoliceRole)
    (heldByBoard requiredForCase : Finding) : Finding :=
  if !serviceInForce onDay || !policeRoleRecognised onDay requester then .ruledOut else
  let transferCase := match referral with
    | .constableReferral => Finding.established
    | .selfReferral reported discovered => reported.or discovered
  transferCase.and (heldByBoard.and requiredForCase)

structure ItemReturn where
  storedQualifyingSelfReferralItem : Finding
  requestedByPerson : CivilInstant
  belongsToPerson : Finding
  safeToReturn : Finding
  transferRequestForItem : Option CivilInstant
  trueAgeEstablishedBelowThreshold : Option CivilInstant
deriving DecidableEq, Repr

inductive ReturnDuty where
  | outsideSection7
  | factsUnresolved
  | returnAsSoonAsReasonablyPracticable
  | refuseAndExplain
  | refuseBecauseOfPoliceRequest
  | refuseAfterAgeDiscovery
deriving DecidableEq, Repr

/-- Sections 7 and 11(4)(a). A police request here has passed the s. 9 test
    for this item. Evaluate before a proposed return while the item is held. -/
def returnDuty (atTime : CivilInstant) (facts : ItemReturn) : ReturnDuty :=
  if !serviceInForce atTime.day || (compare atTime facts.requestedByPerson).isLT then .outsideSection7
  else match facts.storedQualifyingSelfReferralItem with
  | .ruledOut => .outsideSection7
  | .unverified => .factsUnresolved
  | .established =>
    if let some discovered := facts.trueAgeEstablishedBelowThreshold.filter
        (fun found => (compare atTime found).isGE) then
      if (compare facts.requestedByPerson discovered).isLT then .refuseAfterAgeDiscovery else .outsideSection7
    else if facts.transferRequestForItem == some facts.requestedByPerson ||
        facts.transferRequestForItem == some atTime then .factsUnresolved
    else if facts.transferRequestForItem.any (fun request => (compare request atTime).isLT) then
      .refuseBecauseOfPoliceRequest
    else match facts.belongsToPerson.and facts.safeToReturn with
      | .established => .returnAsSoonAsReasonablyPracticable
      | .ruledOut => .refuseAndExplain
      | .unverified => .factsUnresolved

def retentionMonths : Nat := 26
def requestDays : Day.Offset := 30

/-- S.S.I. 2022/89 reg. 2 starts the period on the day the examination
    started, including where it continued on a later day. -/
def retentionExpiry (examStarted : PlainDate) : CivilInstant :=
  .beginningOfDay ((lastDayBeginningWith examStarted retentionMonths).addDays 1)

structure DestructionRequest where
  made : CivilInstant
  withdrawnByRequester : Option CivilInstant := none
deriving DecidableEq, Repr

def DestructionRequest.expiry (request : DestructionRequest) : CivilInstant :=
  .beginningOfDay (request.made.day.addDays requestDays)

def DestructionRequest.inEffect (observed : CivilInstant) (request : DestructionRequest) : Bool :=
  (compare observed request.made).isGE && !request.withdrawnByRequester.any
    (fun withdrawal => (compare withdrawal request.expiry).isLT && (compare observed withdrawal).isGE)

def earlierInstant (first second : CivilInstant) : CivilInstant :=
  if (compare first second).isLE then first else second

/-- Section 8(1) and (2)(a). Requests are ones made by the examined person.
    A request withdrawn before its period expires drops out of the comparison. -/
def destructionExpiry (examStarted : PlainDate) (observed : CivilInstant)
    (requests : List DestructionRequest) : CivilInstant :=
  (requests.filter (DestructionRequest.inEffect observed)).foldl
    (fun first request => earlierInstant first request.expiry) (retentionExpiry examStarted)

structure PendingTransfer where
  requested : CivilInstant
  reasonablyPracticableToStopDestruction : Finding
deriving DecidableEq, Repr

structure DestructionCase where
  storedSelfReferralEvidence : Finding
  examStartDay : Option PlainDate
  personRequests : List DestructionRequest := []
  pendingTransfers : List PendingTransfer := []
  trueAgeEstablishedBelowThreshold : Option CivilInstant := none
  reasonablyPracticableToStopRequestedDestruction : Finding := .unverified
deriving DecidableEq, Repr

inductive DestructionDuty where
  | outsideSection8
  | factsUnresolved
  | examStartUnresolved
  | retainUntil (expiry : CivilInstant)
  | preserveForTransfer
  | destroyAsSoonAsReasonablyPracticable
  | preserveAfterAgeDiscovery
  | stoppingRequestedDestructionImpracticable
deriving DecidableEq, Repr

/-- Sections 8(2)–(5). Each pending request is a still-uncomplied-with
    s. 9(2) request for this evidence. A later request matters while the
    evidence still exists and destruction can practicably be stopped. -/
def transferPreventsDestruction (expiry observed : CivilInstant) (transfer : PendingTransfer) : Finding :=
  if (compare observed transfer.requested).isLT then .ruledOut else
  match compare transfer.requested expiry with
  | .lt => .established
  | .eq => .unverified
  | .gt => transfer.reasonablyPracticableToStopDestruction

/-- Sections 8 and 11(3)–(4)(b). A discovered under-age self-referral has its
    own rule for a pending destruction request. Locating the start day for
    a deemed examination under s. 18(4) requires evidence about the case. -/
def destructionDuty (observed : CivilInstant) (facts : DestructionCase) : DestructionDuty :=
  if !serviceInForce observed.day then .outsideSection8 else
  match facts.storedSelfReferralEvidence with
  | .ruledOut => .outsideSection8
  | .unverified => .factsUnresolved
  | .established =>
    if let some discovered := facts.trueAgeEstablishedBelowThreshold.filter
        (fun found => (compare observed found).isGE) then
      if facts.personRequests.any (fun r => (compare r.made discovered).isLT && r.inEffect discovered) then
        match facts.reasonablyPracticableToStopRequestedDestruction with
        | .established => .preserveAfterAgeDiscovery
        | .ruledOut => .stoppingRequestedDestructionImpracticable
        | .unverified => .factsUnresolved
      else .outsideSection8
    else if let some started := facts.examStartDay then
      let expiry := destructionExpiry started observed facts.personRequests
      if (compare observed expiry).isLT then .retainUntil expiry else
      let transfers := facts.pendingTransfers.map (transferPreventsDestruction expiry observed)
      match transfers.foldr Finding.or .ruledOut with
      | .established => .preserveForTransfer
      | .unverified => .factsUnresolved
      | .ruledOut => .destroyAsSoonAsReasonablyPracticable
    else .examStartUnresolved

/-- Section 11(2). A later discovery about age does not by itself invalidate
    the examination, handling before that discovery, or continuing s. 6 storage. -/
def earlierActsUnaffectedByAge (wasSelfReferral discoveredUnderAge : Finding) : Finding :=
  wasSelfReferral.and discoveredUnderAge

/-- Section 12(1)–(2) concerns the rights notice on a self-referral reporting
    an alleged sexual offence. The distinct police route is in the 2014 Act. -/
def rightsNoticeRequired (isSelfReferral sexualOffenceAlleged : Finding) : Finding :=
  isSelfReferral.and sexualOffenceAlleged

structure VictimSupportCase where
  withinSection12_1Or2014Act8A : Finding
  requestedCode : Finding
  requestedRightsInformation : Finding
  requestedProviderReferral : Finding
  understandsAndSpeaksEnglish : Finding
  requestedTranslationInUnderstoodLanguage : Finding
  boardTransmittedTranslationRequest : Finding
deriving DecidableEq, Repr

structure VictimSupportDuties where
  giveCodeOrAdviseWhereToGetIt : Finding
  giveAvailableRelevantInformationAndContacts : Finding
  discloseDetailsOrGiveProviderContactsSubjectToPersonsViews : Finding
  ministersTranslateAndSupplyToBoard : Finding
deriving DecidableEq, Repr

/-- Section 12(3)–(8). The health board can transmit a qualifying translation
    request. The Ministers' duty follows that transmission. -/
def victimSupportDuties (facts : VictimSupportCase) : VictimSupportDuties :=
  let eligible := facts.withinSection12_1Or2014Act8A
  let code := eligible.and facts.requestedCode
  let translation := code.and (facts.understandsAndSpeaksEnglish.not.and
    (facts.requestedTranslationInUnderstoodLanguage.and facts.boardTransmittedTranslationRequest))
  ⟨code, eligible.and facts.requestedRightsInformation, eligible.and facts.requestedProviderReferral, translation⟩

structure ReportingPeriod where
  firstDay : PlainDate
  lastDay : PlainDate
deriving DecidableEq, Repr

/-- Section 2(8)–(10) counts annual statement periods from Royal Assent.
    Section 20 separately governs when the statement duty came into force. -/
def ageReviewPeriod (period : Nat) : ReportingPeriod :=
  let first := royalAssent.addYearsClip (Year.Offset.ofNat period)
  ⟨first, lastDayBeginningWith first 12⟩

/-- Section 15(2) has a distinct clock and ten reporting periods. -/
def operationReportPeriod (period : Nat) : Option ReportingPeriod :=
  if period < 10 then
    let first := serviceStart.addYearsClip (Year.Offset.ofNat period)
    some ⟨first, lastDayBeginningWith first 12⟩
  else none

/-- Section 15(1)(b) gives two months after the period ends to lay and publish. -/
def reportLastDayToLayAndPublish (period : ReportingPeriod) : PlainDate :=
  lastDayBeginningWith (period.lastDay.addDays 1) 2

end UKLaw.ScottishForensicMedicalServices
