import UKLaw.Evidence

namespace UKLaw.HorizonRedress

open Std.Time

inductive Jurisdiction where
  | englandAndWales
  | northernIreland
  | scotland
  | elsewhere
deriving DecidableEq, Repr

inductive Act where
  | parliament
  | scottishParliament
deriving DecidableEq, Repr

def Act.covers (act : Act) (place : Jurisdiction) : Bool :=
  match act, place with
  | .parliament, .englandAndWales | .parliament, .northernIreland | .scottishParliament, .scotland => true
  | _, _ => false

def Act.commencement : Act → PlainDate
  | .parliament => ⟨2024, 5, 24, by decide +kernel⟩
  | .scottishParliament => ⟨2024, 6, 14, by decide +kernel⟩

def firstAllegationDay : PlainDate := ⟨1996, 9, 23, by decide +kernel⟩
def lastAllegationDay : PlainDate := ⟨2018, 12, 31, by decide +kernel⟩

inductive AllegationTime where
  | dateOrDates (first : PlainDate) (remaining : List PlainDate := [])
  | somewhereInPeriod (first last : PlainDate)
  | unresolved
deriving DecidableEq, Repr

private def found (result : Bool) : Finding := if result then .established else .ruledOut
private def onOrBefore (first last : PlainDate) : Bool := compare first last != .gt

/-- Both Acts, s. 2(2). Named dates fall within the statutory window.
    An allegation framed as a period can overlap either boundary. -/
def conditionA : AllegationTime → Finding
  | .dateOrDates first remaining =>
    found ((first :: remaining).all (fun day => onOrBefore firstAllegationDay day && onOrBefore day lastAllegationDay))
  | .somewhereInPeriod first last =>
    if onOrBefore first last then found (onOrBefore firstAllegationDay last && onOrBefore first lastAllegationDay)
    else .unverified
  | .unresolved => .unverified

inductive DirectOffence where
  | theftAct1968 (division : String)
  | theftNorthernIreland1969 (division : String)
  | fraudAct2006 (division : String)
  | proceedsOfCrime2002 (division : String)
  | conspiracyToDefraud
  | scottishEmbezzlement
  | scottishFraud
  | scottishTheft
  | scottishUttering
  | other
deriving DecidableEq, Repr

inductive AncillaryOffence where
  | attempt
  | conspiracy
  | seriousCrimeActPartTwo
  | incitement
  | aidingAbettingCounsellingOrProcuring
deriving DecidableEq, Repr

inductive AllegedOffence where
  | direct (offence : DirectOffence)
  | ancillary (kind : AncillaryOffence) (target : Option DirectOffence)
  | unresolved
deriving DecidableEq, Repr

/-- The provisions enumerated by the Parliament Act s. 2(7) and the
    Scottish Parliament Act s. 2(3)(a)–(d). -/
def listedDirectOffence : Act → DirectOffence → Bool
  | .parliament, .theftAct1968 provision => ["1(1)", "15", "15A", "17", "20(1)", "20(2)", "22"].contains provision
  | .parliament, .theftNorthernIreland1969 provision => ["1(1)", "15", "15A", "17", "19(1)", "19(2)", "21"].contains provision
  | .parliament, .fraudAct2006 provision => provision == "1(1)"
  | .parliament, .proceedsOfCrime2002 provision => ["327(1)", "328(1)", "329(1)"].contains provision
  | .parliament, .conspiracyToDefraud => true
  | .scottishParliament, .scottishEmbezzlement | .scottishParliament, .scottishFraud
  | .scottishParliament, .scottishTheft | .scottishParliament, .scottishUttering => true
  | _, _ => false

def conditionB (act : Act) : AllegedOffence → Finding
  | .direct offence => found (listedDirectOffence act offence)
  | .ancillary kind target =>
    if kind == .seriousCrimeActPartTwo && act == .scottishParliament then .ruledOut
    else target.elim .unverified (found ∘ listedDirectOffence act)
  | .unresolved => .unverified

inductive HorizonVersion where
  | legacy
  | online
  | hngX
  | otherHorizon
  | hngA
  | otherSystem
  | unresolved
deriving DecidableEq, Repr

def HorizonVersion.covered : HorizonVersion → Finding
  | .legacy | .online | .hngX | .otherHorizon => .established
  | .hngA | .otherSystem => .ruledOut
  | .unresolved => .unverified

structure HorizonUse where
  version : HorizonVersion
  usedByPostOffice : Finding
  usedForRelevantBusiness : Finding
  atAllegedOffence : Finding
  withinAllegedPeriod : Finding
deriving Repr

/-- Both Acts, s. 2(6). The timing findings concern use for the same
    business and version. Period overlap is reserved for period allegations. -/
def conditionE (time : AllegationTime) (use : HorizonUse) : Finding :=
  let atRelevantTime := match time with
    | .somewhereInPeriod _ _ => use.atAllegedOffence.or use.withinAllegedPeriod
    | .dateOrDates _ _ => use.atAllegedOffence
    | .unresolved => use.atAllegedOffence.or .unverified
  use.version.covered.and (use.usedByPostOffice.and (use.usedForRelevantBusiness.and atRelevantTime))

structure Allegation where
  when : AllegationTime
  offence : AllegedOffence
  officeLocation : Option Jurisdiction
  premisesOrVehicleProvidingPostalServicesToPublic : Finding
  carriedOnBusiness : Finding
  workedInOfficeForBusiness : Finding
  allegedConnectionToWorkOrBusiness : Finding
  systemUse : HorizonUse
deriving Repr

def conditionC (act : Act) (facts : Allegation) : Finding :=
  let location := facts.officeLocation.elim .unverified (found ∘ act.covers)
  location.and (facts.premisesOrVehicleProvidingPostalServicesToPublic.and
    (facts.carriedOnBusiness.or facts.workedInOfficeForBusiness))

def relevantOffence (act : Act) (facts : Allegation) : Finding :=
  (conditionA facts.when).and ((conditionB act facts.offence).and
    ((conditionC act facts).and (facts.allegedConnectionToWorkOrBusiness.and (conditionE facts.when facts.systemUse))))

inductive Prosecutor where
  | postOffice
  | crownProsecutionService
  | policeServiceNorthernIreland
  | directorOfPublicProsecutionsNorthernIreland
  | publicProsecutionServiceNorthernIreland
  | other
deriving DecidableEq, Repr

def qualifiesProsecutor : Jurisdiction → Prosecutor → Bool
  | .englandAndWales, .postOffice | .englandAndWales, .crownProsecutionService => true
  | .northernIreland, .policeServiceNorthernIreland | .northernIreland, .directorOfPublicProsecutionsNorthernIreland
  | .northernIreland, .publicProsecutionServiceNorthernIreland => true
  | _, _ => false

structure CourtOfAppealHistory where
  dismissedAppeal : Finding
  refusedLeave : Finding
  singleJudgeRefusedLeave : Finding
  courtSubsequentlyGrantedLeave : Finding
deriving Repr

/-- Parliament Act s. 3. These findings concern the same conviction and
    the relevant territorial Court of Appeal at the time of commencement. -/
def consideredByCourtOfAppeal (history : CourtOfAppealHistory) : Finding :=
  history.dismissedAppeal.or (history.refusedLeave.or
    (history.singleJudgeRefusedLeave.and history.courtSubsequentlyGrantedLeave.not))

inductive ConvictionRecord where
  | convictedByCourt
  | convictedAndDischarged
  | findingOfCommissionInCriminalProceedings
  | other
  | unresolved
deriving DecidableEq, Repr

def ConvictionRecord.qualifies : ConvictionRecord → Finding
  | .convictedByCourt | .convictedAndDischarged | .findingOfCommissionInCriminalProceedings => .established
  | .other => .ruledOut
  | .unresolved => .unverified

structure ConvictionCase where
  jurisdiction : Option Jurisdiction
  convictionDay : Option PlainDate
  record : ConvictionRecord
  wasAlreadyJudiciallyQuashed : Finding
  prosecutor : Option Prosecutor
  appeal : CourtOfAppealHistory
  allegation : Allegation
deriving Repr

private def requireFinding (fact : Finding) (needed : EvidenceNeeded) : Assessment Unit :=
  match fact with
  | .established => .established ()
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence needed

private def beforeCommencement (act : Act) (day : Option PlainDate) : Finding :=
  day.elim .unverified (fun d => found (compare d act.commencement == .lt))

inductive Quashing where
  | byStatute (day : PlainDate)
  | alreadyJudiciallyQuashed
  | consideredByCourtOfAppeal
deriving DecidableEq, Repr

private def appealDisposition (act : Act) (place : Jurisdiction) (item : ConvictionCase) : Assessment Quashing :=
  match act with
  | .scottishParliament => .established (.byStatute act.commencement)
  | .parliament =>
    match (item.prosecutor.elim .unverified (found ∘ qualifiesProsecutor place)), consideredByCourtOfAppeal item.appeal with
    | .ruledOut, _ => .outsideRule
    | .unverified, _ => .needsEvidence .instrumentAuthority
    | .established, .established => .established .consideredByCourtOfAppeal
    | .established, .ruledOut => .established (.byStatute act.commencement)
    | .established, .unverified => .needsEvidence .appealProvision

/-- Section 1 of each Act. The start-day result concerns the conviction;
    identification, notification and record replacement have their own duties. -/
def quashing (act : Act) (asOf : PlainDate) (item : ConvictionCase) : Assessment Quashing :=
  if !onOrBefore act.commencement asOf then .outsideRule
  else match item.jurisdiction with
  | none => .needsEvidence .territorialApplication
  | some place =>
    if !act.covers place then .outsideRule
    else (requireFinding item.record.qualifies .subjectMatter).andThen fun _ =>
      (requireFinding (beforeCommencement act item.convictionDay) .documentDate).andThen fun _ =>
        match item.wasAlreadyJudiciallyQuashed with
        | .established => .established .alreadyJudiciallyQuashed
        | .unverified => .needsEvidence .appealProvision
        | .ruledOut => (requireFinding (relevantOffence act item.allegation) .subjectMatter).andThen fun _ =>
          appealDisposition act place item

inductive Authority where
  | secretaryOfState
  | northernIrelandDepartmentOfJustice
  | scottishMinisters
deriving DecidableEq, Repr

def authorityFor : Jurisdiction → Option Authority
  | .englandAndWales => some .secretaryOfState
  | .northernIreland => some .northernIrelandDepartmentOfJustice
  | .scotland => some .scottishMinisters
  | .elsewhere => none

inductive Representation where
  | claimedRelevantConviction
  | claimedRelevantCaution
  | claimedRelevantAlternative
deriving DecidableEq, Repr

/-- Each duty applies to a representation about the relevant kind of case,
    including one received from another person. -/
def mustConsiderRepresentation (place : Jurisdiction) (kind : Representation) : Option Authority :=
  match place, kind with
  | .englandAndWales, .claimedRelevantConviction | .englandAndWales, .claimedRelevantCaution => some .secretaryOfState
  | .northernIreland, .claimedRelevantConviction | .northernIreland, .claimedRelevantCaution => some .northernIrelandDepartmentOfJustice
  | .scotland, .claimedRelevantConviction | .scotland, .claimedRelevantAlternative => some .scottishMinisters
  | _, _ => none

inductive NotificationRecipient where
  | person
  | personalRepresentatives
  | otherAppropriatePerson
deriving DecidableEq, Repr

/-- The steps in the notice provisions of both Acts. Reasonable
    practicability concerns giving notice to the ordinary recipient. -/
def notificationRecipient (living ordinaryNoticePracticable : Finding) : Assessment NotificationRecipient :=
  match ordinaryNoticePracticable, living with
  | .ruledOut, _ => .established .otherAppropriatePerson
  | .established, .established => .established .person
  | .established, .ruledOut => .established .personalRepresentatives
  | _, _ => .needsEvidence .subjectMatter

structure RecordDuties where
  authorityMustNotifyConvictingCourt : Bool
  courtMustReplaceRecordAsSoonAsReasonablyPracticable : Bool
  authorityMustTakeReasonableStepsToNotify : Bool
deriving DecidableEq, Repr

/-- Parliament Act s. 4(3)–(5) and Scottish Parliament Act s. 3(2)–(4).
    The court's obligation follows receipt of the notification. -/
def convictionRecordDuties (identified courtNotified : Bool) : RecordDuties :=
  ⟨identified, courtNotified, identified⟩

inductive Caution where
  | conditionalCriminalJusticeAct2003
  | youthConditionalCrimeAndDisorderAct1998
  | otherCaution (offenceAdmittedAtIssue : Finding)
  | unresolved
deriving Repr

def cautionQualifies (place : Jurisdiction) : Caution → Finding
  | .conditionalCriminalJusticeAct2003 | .youthConditionalCrimeAndDisorderAct1998 => found (place == .englandAndWales)
  | .otherCaution admitted => (found (place == .englandAndWales || place == .northernIreland)).and admitted
  | .unresolved => .unverified

inductive AlternativeToProsecution where
  | warningByScottishConstableOrProcuratorFiscal
  | conditionalOfferUnderSection302 (acceptedOrDeemed : Finding)
  | compensationOfferUnderSection302A (acceptedOrDeemed : Finding)
  | workOrderUnderSection303ZA
  | procuratorFiscalAlternativeOffer (accepted : Finding)
  | other
  | unresolved
deriving Repr

def alternativeQualifies : AlternativeToProsecution → Finding
  | .warningByScottishConstableOrProcuratorFiscal | .workOrderUnderSection303ZA => .established
  | .conditionalOfferUnderSection302 accepted | .compensationOfferUnderSection302A accepted
  | .procuratorFiscalAlternativeOffer accepted => accepted
  | .other => .ruledOut
  | .unresolved => .unverified

def priorCaution (place : Jurisdiction) (day : Option PlainDate) (caution : Caution) (facts : Allegation) : Finding :=
  (beforeCommencement .parliament day).and ((cautionQualifies place caution).and (relevantOffence .parliament facts))

def priorScottishAlternative (day : Option PlainDate) (alternative : AlternativeToProsecution) (facts : Allegation) : Finding :=
  (beforeCommencement .scottishParliament day).and
    ((alternativeQualifies alternative).and (relevantOffence .scottishParliament facts))

inductive RecordsToDelete where
  | ukCautionRecords
  | ukAndNorthernIrelandCautionRecords
  | scottishAlternativeRecords
deriving DecidableEq, Repr

inductive RecipientOfDeletionDirection where
  | relevantPoliceChiefOfficerAsController
  | chiefConstableNorthernIreland
  | chiefConstableScotland
deriving DecidableEq, Repr

structure DeletionDirection where
  issuer : Authority
  recipient : RecipientOfDeletionDirection
  records : RecordsToDelete
deriving DecidableEq, Repr

/-- The issuing authority's finding that it appears the qualifying record
    exists triggers the direction. Receipt triggers prompt deletion. -/
def deletionDirection (place : Jurisdiction) (appearsQualifying : Finding) : Assessment DeletionDirection :=
  (requireFinding appearsQualifying .subjectMatter).andThen fun _ =>
    match place with
    | .englandAndWales => .established ⟨.secretaryOfState, .relevantPoliceChiefOfficerAsController, .ukCautionRecords⟩
    | .northernIreland => .established ⟨.northernIrelandDepartmentOfJustice, .chiefConstableNorthernIreland, .ukAndNorthernIrelandCautionRecords⟩
    | .scotland => .established ⟨.scottishMinisters, .chiefConstableScotland, .scottishAlternativeRecords⟩
    | .elsewhere => .outsideRule

inductive DeemedAppealPurpose where
  | ordinaryConsequences
  | notificationAndCourtRecords
  | crimeAndDisorderActSchedule3Paragraph6
  | criminalJusticeAct1988Section133
deriving DecidableEq, Repr

inductive Deeming where
  | ordinaryCourtAppeal
  | highCourtAppealByConvictedPerson
  | includedInSection133OutOfTimeAppealReference
deriving DecidableEq, Repr

/-- Parliament Act s. 7 and Scottish Parliament Act s. 7. The compensation
    reference is a rule of construction for the eligibility provisions. -/
def deemedAppeal (act : Act) : DeemedAppealPurpose → Assessment Deeming
  | .notificationAndCourtRecords => .outsideRule
  | .crimeAndDisorderActSchedule3Paragraph6 => .outsideRule
  | .criminalJusticeAct1988Section133 => .established .includedInSection133OutOfTimeAppealReference
  | .ordinaryConsequences => .established (if act == .parliament then .ordinaryCourtAppeal else .highCourtAppealByConvictedPerson)

inductive LegislativeProcedure where
  | draftApprovedByBothHouses
  | annulmentByEitherHouse
  | draftApprovedByNorthernIrelandAssembly
  | northernIrelandNegativeResolution
  | scottishAffirmative
  | scottishNegative
deriving DecidableEq, Repr

/-- Parliament Act ss. 8–9. The transfer finding is determined by Assembly
    competence and by whether section 8 of the Northern Ireland Act requires consent. -/
def consequentialProcedure (authority : Authority) (consequential transferred : Finding)
    (amendsPrimary : Bool) : Assessment LegislativeProcedure :=
  (requireFinding consequential .subjectMatter).andThen fun _ =>
    match authority with
    | .secretaryOfState => (requireFinding transferred.not .territorialApplication).map fun _ =>
        if amendsPrimary then .draftApprovedByBothHouses else .annulmentByEitherHouse
    | .northernIrelandDepartmentOfJustice => (requireFinding transferred .territorialApplication).map fun _ =>
        if amendsPrimary then .draftApprovedByNorthernIrelandAssembly else .northernIrelandNegativeResolution
    | .scottishMinisters => .outsideRule

/-- Scottish Parliament Act s. 8. The findings concern appropriateness
    for the Act and addition, replacement or omission of an Act's text. -/
def scottishRegulationProcedure (appropriate : Finding) (altersActText : Bool) : Assessment LegislativeProcedure :=
  (requireFinding appropriate .subjectMatter).map fun _ => if altersActText then .scottishAffirmative else .scottishNegative

/-- The first day after the reporting period in s. 6(1) of the Scottish Act. -/
def scottishReportingDutyDay : PlainDate := (Act.commencement .scottishParliament).addMonthsClip 12

structure ScottishReportContent where
  numbersOfConvictionsNotifiedToCourt : Finding
  numbersOfConvictionsNotifiedToPerson : Finding
  stepsToIdentify : Finding
  stepsToNotify : Finding
deriving Repr

def ScottishReportContent.complete (content : ScottishReportContent) : Finding :=
  content.numbersOfConvictionsNotifiedToCourt.and (content.numbersOfConvictionsNotifiedToPerson.and
    (content.stepsToIdentify.and content.stepsToNotify))

inductive ScottishReportDuty where
  | periodRunning
  | preparePublishAndLayAsSoonAsReasonablyPracticable
deriving DecidableEq, Repr

def scottishReportDuty (day : PlainDate) : ScottishReportDuty :=
  if onOrBefore scottishReportingDutyDay day then .preparePublishAndLayAsSoonAsReasonablyPracticable
  else .periodRunning

/-- Scottish Act s. 5. The information requirement is imposed through a
    written notice and concerns information held by its recipient. -/
def scottishInformationNotice (inWriting held consideredNecessary : Finding) : Assessment Authority :=
  (requireFinding inWriting .instrumentForm).andThen fun _ =>
    (requireFinding (held.and consideredNecessary) .subjectMatter).map fun _ => .scottishMinisters

/-- Compensation Act 2024 s. 1. This is authority to meet expenditure on
    a scheme or arrangement with either of the two statutory purposes. -/
def fundingAuthority (secretaryExpenditure compensatesAffectedByPreviousHorizon
    compensatesHighCourtMatter : Finding) : Finding :=
  secretaryExpenditure.and (compensatesAffectedByPreviousHorizon.or compensatesHighCourtMatter)

private def yesUse : HorizonUse := ⟨.legacy, .established, .established, .established, .established⟩
private def noAppeal : CourtOfAppealHistory := ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩
private def coveredAllegation : Allegation := {
  when := .dateOrDates ⟨1996, 9, 23, by decide +kernel⟩
  offence := .direct (.theftAct1968 "17")
  officeLocation := some .englandAndWales
  premisesOrVehicleProvidingPostalServicesToPublic := .established
  carriedOnBusiness := .ruledOut
  workedInOfficeForBusiness := .established
  allegedConnectionToWorkOrBusiness := .established
  systemUse := yesUse
}
private def coveredConviction : ConvictionCase := {
  jurisdiction := some .englandAndWales
  convictionDay := some ⟨2024, 5, 23, by decide +kernel⟩
  record := .convictedAndDischarged
  wasAlreadyJudiciallyQuashed := .ruledOut
  prosecutor := some .postOffice
  appeal := noAppeal
  allegation := coveredAllegation
}

theorem bothEndpointsAndOverlappingAllegationPeriodsQualify :
    conditionA (.dateOrDates firstAllegationDay [lastAllegationDay]) = .established ∧
    conditionA (.somewhereInPeriod ⟨1995, 1, 1, by decide +kernel⟩ firstAllegationDay) = .established ∧
    conditionA (.dateOrDates ⟨2019, 1, 1, by decide +kernel⟩) = .ruledOut := by decide +kernel

theorem thePeriodRoutePreservesItsOwnHorizonUseCondition :
    conditionE (.somewhereInPeriod ⟨1995, 1, 1, by decide +kernel⟩ firstAllegationDay)
      { yesUse with atAllegedOffence := .ruledOut } = .established ∧
    conditionE (.dateOrDates firstAllegationDay) { yesUse with atAllegedOffence := .ruledOut } = .ruledOut ∧
    conditionE (.dateOrDates firstAllegationDay) { yesUse with version := .hngA } = .ruledOut := by decide +kernel

theorem theListsAndAncillaryRoutesDifferBetweenTheActs :
    conditionB .parliament (.direct (.proceedsOfCrime2002 "329(1)")) = .established ∧
    conditionB .scottishParliament (.direct (.proceedsOfCrime2002 "329(1)")) = .ruledOut ∧
    conditionB .scottishParliament (.ancillary .incitement (some .scottishUttering)) = .established ∧
    conditionB .scottishParliament (.ancillary .seriousCrimeActPartTwo (some .scottishUttering)) = .ruledOut := by decide +kernel

theorem theConvictionDateAndProsecutorAreDistinctConditions :
    quashing .parliament (Act.commencement .parliament) coveredConviction =
      .established (.byStatute (Act.commencement .parliament)) ∧
    quashing .parliament (Act.commencement .parliament)
      { coveredConviction with convictionDay := some (Act.commencement .parliament) } = .outsideRule ∧
    quashing .parliament (Act.commencement .parliament)
      { coveredConviction with prosecutor := some .policeServiceNorthernIreland } = .outsideRule := by decide +kernel

theorem aSingleJudgeRefusalHasTheStatutorySubsequentLeaveException :
    consideredByCourtOfAppeal { noAppeal with singleJudgeRefusedLeave := .established } = .established ∧
    consideredByCourtOfAppeal { noAppeal with
      singleJudgeRefusedLeave := .established
      courtSubsequentlyGrantedLeave := .established } = .ruledOut ∧
    consideredByCourtOfAppeal { noAppeal with
      singleJudgeRefusedLeave := .established
      courtSubsequentlyGrantedLeave := .unverified } = .unverified := by decide +kernel

theorem scotlandAppliesItsOwnCommencementWithoutTheParliamentAppealCondition :
    quashing .scottishParliament (Act.commencement .scottishParliament)
      { coveredConviction with
        jurisdiction := some .scotland
        prosecutor := none
        appeal := { noAppeal with dismissedAppeal := .established }
        allegation := { coveredAllegation with officeLocation := some .scotland, offence := .direct .scottishFraud } } =
      .established (.byStatute (Act.commencement .scottishParliament)) := by decide +kernel

theorem anEarlierJudicialDisposalRemainsDistinct :
    quashing .parliament (Act.commencement .parliament) { coveredConviction with wasAlreadyJudiciallyQuashed := .established } =
      .established .alreadyJudiciallyQuashed ∧
    quashing .parliament (Act.commencement .parliament)
      { coveredConviction with appeal := { noAppeal with dismissedAppeal := .established } } =
      .established .consideredByCourtOfAppeal := by decide +kernel

theorem theDeletionAndNotificationDutiesHaveSeparateTriggers :
    deletionDirection .northernIreland .established =
      .established ⟨.northernIrelandDepartmentOfJustice, .chiefConstableNorthernIreland, .ukAndNorthernIrelandCautionRecords⟩ ∧
    deletionDirection .scotland .unverified = .needsEvidence .subjectMatter ∧
    notificationRecipient .ruledOut .established = .established .personalRepresentatives ∧
    notificationRecipient .established .ruledOut = .established .otherAppropriatePerson ∧
    convictionRecordDuties true false = ⟨true, false, true⟩ := by decide +kernel

theorem transferredProvisionAndTheTypeOfAmendmentDetermineProcedure :
    consequentialProcedure .secretaryOfState .established .established true = .outsideRule ∧
    consequentialProcedure .northernIrelandDepartmentOfJustice .established .established true =
      .established .draftApprovedByNorthernIrelandAssembly ∧
    scottishRegulationProcedure .established false = .established .scottishNegative := by decide +kernel

theorem theCompensationReferenceAndRelatedSummaryOffenceRuleAreDistinct :
    deemedAppeal .parliament .criminalJusticeAct1988Section133 =
      .established .includedInSection133OutOfTimeAppealReference ∧
    deemedAppeal .parliament .crimeAndDisorderActSchedule3Paragraph6 = .outsideRule ∧
    fundingAuthority .established .ruledOut .established = .established := by decide +kernel

theorem theScottishReportingAndInformationRequirementsHaveDistinctConditions :
    scottishReportDuty ⟨2025, 6, 13, by decide +kernel⟩ = .periodRunning ∧
    scottishReportDuty ⟨2025, 6, 14, by decide +kernel⟩ = .preparePublishAndLayAsSoonAsReasonablyPracticable ∧
    scottishInformationNotice .ruledOut .established .established = .outsideRule ∧
    mustConsiderRepresentation .scotland .claimedRelevantAlternative = some .scottishMinisters := by decide +kernel

end UKLaw.HorizonRedress
