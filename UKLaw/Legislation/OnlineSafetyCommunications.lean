import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Legislation.HolidayPayClaims

namespace UKLaw.OnlineSafetyCommunications

open Std.Time

/-- S.I. 2024/31 regulation 2 brings Part 10 into force. -/
def part10Start : PlainDate := ⟨2024, 1, 31, by decide +kernel⟩

structure IndependentPublisher where
  principallyPublishesNews : Finding
  multipleCreators : Finding
  editorialResponsibility : Finding
  publishesInBusiness : Finding
  subjectToPublishedStandardsCode : Finding
  hasComplaintsProcedures : Finding
  hasUKBusinessAddress : Finding
  legallyResponsibleForUKMaterial : Finding
  publishesOwnAndControllersDetails : Finding
  isOrSupportsProscribedOrganisation : Finding
  designatedUnderSanctionsRegulations : Finding
deriving DecidableEq, Repr

inductive Publisher where
  | bbc
  | s4c
  | broadcaster (publishesNewsUnder1990Or1996Licence : Finding)
  | other (facts : IndependentPublisher)
  | unverified
deriving DecidableEq, Repr

/-- Section 56(1)–(4), as incorporated by section 182(10). The conditions
    concerning a standards code, editorial control and publication are the
    particular conditions defined by section 56(5) and (6). -/
def recognisedNewsPublisher : Publisher → Finding
  | .bbc | .s4c => .established
  | .broadcaster licensedPublishing => licensedPublishing
  | .other p => [p.principallyPublishesNews, p.multipleCreators, p.editorialResponsibility,
      p.publishesInBusiness, p.subjectToPublishedStandardsCode, p.hasComplaintsProcedures,
      p.hasUKBusinessAddress, p.legallyResponsibleForUKMaterial, p.publishesOwnAndControllersDetails,
      p.isOrSupportsProscribedOrganisation.not, p.designatedUnderSanctionsRegulations.not].foldr Finding.and .established
  | .unverified => .unverified

structure Exemption where
  publisher : Publisher
  activityUnderBroadcastingLicence : Finding
  activityUnderMultiplexLicence : Finding
  activityProvidingNotifiedOnDemandService : Finding
  showingCinemaFilmToPublic : Finding
deriving DecidableEq, Repr

def exemptUnder180 (facts : Exemption) : Finding :=
  [recognisedNewsPublisher facts.publisher, facts.activityUnderBroadcastingLicence, facts.activityUnderMultiplexLicence,
    facts.activityProvidingNotifiedOnDemandService, facts.showingCinemaFilmToPublic].foldr Finding.or .ruledOut

inductive Dispatch where
  | electronic (providerByWhoseServiceItWasSent : Finding)
  | physical
  | other
  | unverified
deriving DecidableEq, Repr

/-- Both performing and causing the relevant transmission or delivery qualify.
    The recipient of a physical item must be an individual when it is given
    rather than sent. The creator of the message can differ from its sender. -/
def sendsUnder182 : Dispatch → Finding
  | .electronic providesService => providesService.not
  | .physical => .established
  | .other => .ruledOut
  | .unverified => .unverified

inductive Content where
  | inMessage
  | directlyAccessedByHyperlink
  | accessedOnItemAsSpecificallyDirected
deriving DecidableEq, Repr

def isPartOfMessage (dispatch : Dispatch) : Content → Finding
  | .inMessage => .established
  | .directlyAccessedByHyperlink => match dispatch with
      | .electronic _ => .established
      | .unverified => .unverified
      | _ => .ruledOut
  | .accessedOnItemAsSpecificallyDirected => match dispatch with
      | .physical => .established
      | .unverified => .unverified
      | _ => .ruledOut

/-- Section 179(2). Foreseeability is assessed when the person sends the message. -/
def likelyAudience (online : Bool) (foreseeablyEncounters foreseeablyEncountersForwardedOrShared : Finding) : Finding :=
  foreseeablyEncounters.or (if online then foreseeablyEncountersForwardedOrShared else .ruledOut)

/-- Section 182(7)(b) presumes likelihood for directly linked content when
    the person is a likely audience for the hyperlink itself. -/
def likelyAudienceForLinkedContent (forLink independentlyForContent : Finding) : Finding :=
  forLink.or independentlyForContent

inductive ActLocation where
  | inEnglandWalesOrNorthernIreland
  | inScotland
  | outsideUK (habituallyResidentOrBodyConstitutedInEnglandWalesOrNorthernIreland : Finding)
  | unverified
deriving DecidableEq, Repr

/-- Sections 185(1)–(2) and 239(2)(a). A domestic locus is the legally
    established place of the act. The link required for an overseas act
    depends on whether the sender is an individual or a body. -/
def territorialApplication : ActLocation → Finding
  | .inEnglandWalesOrNorthernIreland => .established
  | .inScotland => .ruledOut
  | .outsideUK qualifyingConnection => qualifyingConnection
  | .unverified => .unverified

/-- Section 185(5) allows proceedings for an overseas offence at any
    place in England and Wales or Northern Ireland. -/
def overseasOffenceVenue : Interpretation.AppointedCommencement.Territory → Bool
  | .england | .wales | .northernIreland => true
  | .scotland => false

inductive SendingDate where
  | offline (sendingDay : PlainDate)
  | online (firstSentByThisPerson : Option PlainDate)
  | unverified
deriving DecidableEq, Repr

/-- Section 182(9) uses the date this person first sent this message online. -/
def commissionDay : SendingDate → Option PlainDate
  | .offline day => some day
  | .online day => day
  | .unverified => none

structure Message where
  sending : SendingDate
  location : ActLocation
  dispatch : Dispatch
  relevantContent : Content
deriving DecidableEq, Repr

def withinSections179And181 (message : Message) : Finding :=
  let started := match commissionDay message.sending with
    | none => Finding.unverified
    | some day => if (compare day part10Start).isLT then Finding.ruledOut else .established
  [started, territorialApplication message.location, sendsUnder182 message.dispatch,
    isPartOfMessage message.dispatch message.relevantContent].foldr Finding.and .established

structure FalseInformation where
  knewInformationWasFalse : Finding
  audienceWasLikely : Finding
  intendedNonTrivialPsychologicalOrPhysicalHarmWhenSending : Finding
  reasonableExcuse : Finding
  exemption : Exemption
deriving DecidableEq, Repr

/-- Section 179(1)–(4). The intention concerns a likely audience. With
    several likely individuals it need not identify a particular one. -/
def section179 (message : Message) (facts : FalseInformation) : Finding :=
  [withinSections179And181 message, facts.knewInformationWasFalse, facts.audienceWasLikely,
    facts.intendedNonTrivialPsychologicalOrPhysicalHarmWhenSending, facts.reasonableExcuse.not,
    (exemptUnder180 facts.exemption).not].foldr Finding.and .established

inductive Threat where
  | death
  | grievousBodilyHarm
  | rape
  | assaultByPenetration
  | seriousFinancialLoss
  | other
  | unverified
deriving DecidableEq, Repr

def deathOrSeriousHarm : Threat → Finding
  | .death | .grievousBodilyHarm | .rape | .assaultByPenetration | .seriousFinancialLoss => .established
  | .other => .ruledOut
  | .unverified => .unverified

structure ThreateningMessage where
  conveys : Threat
  intendedFearOfExecutionWhenSending : Finding
  recklessAsToFearOfExecutionWhenSending : Finding
deriving DecidableEq, Repr

/-- Section 181(1) and (2). The fear concerns execution of the threat by
    anyone. The intention or recklessness concerns an individual encountering it. -/
def section181Elements (message : Message) (facts : ThreateningMessage) : Finding :=
  (withinSections179And181 message).and ((deathOrSeriousHarm facts.conveys).and
    (facts.intendedFearOfExecutionWhenSending.or facts.recklessAsToFearOfExecutionWhenSending))

def reasonableDemandDefence (reasonableDemand reasonablyBelievedThreatWasProperMeans : Finding) : Finding :=
  reasonableDemand.and reasonablyBelievedThreatWasProperMeans

inductive DefenceEvidence where
  | insufficientToRaiseIssue
  | issueRaised (disprovedBeyondReasonableDoubt : Bool)
  | unresolved
deriving DecidableEq, Repr

/-- Section 181(3) and (4). A financial-loss charge has the special defence
    when the case raises the issue and the prosecution has not disproved it. -/
def financialLossDefence (threat : Threat) (evidence : DefenceEvidence) : Finding :=
  match threat with
  | .seriousFinancialLoss => match evidence with
      | .insufficientToRaiseIssue | .issueRaised true => .ruledOut
      | .issueRaised false => .established
      | .unresolved => .unverified
  | .unverified => .unverified
  | _ => .ruledOut

def section181 (message : Message) (facts : ThreateningMessage) (defence : DefenceEvidence) : Finding :=
  (section181Elements message facts).and (financialLossDefence facts.conveys defence).not

/-- Section 186(1)–(2) also covers a person purporting to act as a corporate officer. -/
def corporateOfficerOffence (corporateOffence officer consent connivance neglect : Finding) : Finding :=
  corporateOffence.and (officer.and (consent.or (connivance.or neglect)))

/-- Section 179(9). A certificate purporting to be signed is conclusive as
    to the date unless the purported signature is disproved. -/
def sufficientEvidenceDate (certifiedDate : Option PlainDate) (purportedSignatureDisproved : Bool)
    (otherwiseEstablished : Option PlainDate) : Option PlainDate :=
  match certifiedDate with
  | some day => if purportedSignatureDisproved then otherwiseEstablished else some day
  | none => otherwiseEstablished

/-- The special period in section 179(7)–(8). On the third anniversary the
    caller supplies the finding on the statutory outer boundary. -/
def section179SpecialPeriod (offenceDay proceedingsDay : PlainDate) (knowledgeDay : Option PlainDate)
    (withinThreeYearsOnAnniversary : Finding) : Finding :=
  if (compare proceedingsDay offenceDay).isLT then .ruledOut
  else
    let outer := match compare proceedingsDay (offenceDay.addYearsClip 3) with
      | .lt => Finding.established
      | .eq => withinThreeYearsOnAnniversary
      | .gt => .ruledOut
    let inner := match knowledgeDay with
      | none => Finding.unverified
      | some knowledge =>
        if (compare proceedingsDay knowledge).isLT ||
            (compare proceedingsDay (HolidayPayClaims.lastDayBeginningWith knowledge 6)).isGT then .ruledOut
        else .established
    outer.and inner

theorem aServiceProviderIsExcludedFromElectronicSending :
    sendsUnder182 (.electronic .established) = .ruledOut := by decide +kernel

theorem aDirectlyLinkedAudienceMayBeDeemedLikely :
    likelyAudienceForLinkedContent .established .unverified = .established := by decide +kernel

theorem raisedDefenceRequiresDisproofInFinancialLossCase :
    financialLossDefence .seriousFinancialLoss (.issueRaised false) = .established ∧
    financialLossDefence .seriousFinancialLoss (.issueRaised true) = .ruledOut ∧
    financialLossDefence .death (.issueRaised false) = .ruledOut := by decide +kernel

end UKLaw.OnlineSafetyCommunications
