import UKLaw.Legislation.WorkerStatus
import UKLaw.Legislation.EnterpriseReform2013

/-! Employment Rights Act 1996 Part IVA and Employment Rights (Northern Ireland)
Order 1996 Part VA. Use the reviewed 2026 versions through 11 December.
Each input concerns one disclosure, relationship, respondent and alleged
detriment. Territorial application and the absence of a special exclusion
must be checked for that person. -/

namespace UKLaw.Legislation.ProtectedDisclosures
open Std.Time WorkerStatus
open EmploymentDismissal (Jurisdiction Termination isDismissal)

def harassmentStart : PlainDate := ⟨2026, 4, 6, by decide⟩
def firstDay : PlainDate := ⟨2026, 1, 1, by decide⟩
def snapshot : PlainDate := ⟨2026, 12, 11, by decide⟩

/-- Equality Act 2010 s 26(1)(b), (2) and (4). The effect findings
require the perception, circumstances and reasonableness assessment.
Actual harassment and a worker's reasonable belief are distinct. -/
structure Conduct where
  unwantedSexualConduct : Finding
  purposeOfViolatingDignityOrCreatingSpecifiedEnvironment : Finding
  effectAfterStatutoryFactors : Finding

def sexualHarassment (c : Conduct) : Finding :=
  c.unwantedSexualConduct.and
    (c.purposeOfViolatingDignityOrCreatingSpecifiedEnvironment.or c.effectAfterStatutoryFactors)

/-- Section 43B(1) / art 67B(1). Each ground is the worker's reasonable
belief about what the information tends to show, including the statutory
past, ongoing and likely future alternatives. Overlapping grounds remain
available independently of the 2026 insertion. -/
structure Grounds where
  offence : Finding
  breachOfLegalObligation : Finding
  miscarriageOfJustice : Finding
  healthOrSafety : Finding
  environmentalDamage : Finding
  deliberateConcealmentOfOneOfThose : Finding
  sexualHarassmentOrDeliberateConcealmentOfIt : Finding

def commonGrounds (g : Grounds) : Finding :=
  ((((g.offence.or g.breachOfLegalObligation).or g.miscarriageOfJustice).or
    g.healthOrSafety).or g.environmentalDamage).or g.deliberateConcealmentOfOneOfThose

def listed (j : Jurisdiction) (day : PlainDate) (g : Grounds) : Finding :=
  match j with
  | .northernIreland => commonGrounds g
  | .greatBritain =>
    if compare day harassmentStart == .lt then commonGrounds g
    else (commonGrounds g).or g.sexualHarassmentOrDeliberateConcealmentOfIt

/-- Section 43L(3) / art 67L(3) includes bringing known information to
the recipient's attention. The privilege input includes the Scottish
equivalent where applicable. Geography of the failure supplies no veto. -/
structure Information where
  disclosedInformationOrBroughtToAttention : Finding
  reasonablePublicInterestBelief : Finding
  grounds : Grounds
  disclosureItselfOffence : Finding
  privilegeMaintainable : Finding
  discloserReceivedInformationInCourseOfObtainingLegalAdvice : Finding

def qualifying (j : Jurisdiction) (day : PlainDate) (i : Information) : Finding :=
  let privilege := i.privilegeMaintainable.and
    i.discloserReceivedInformationInCourseOfObtainingLegalAdvice
  (i.disclosureItselfOffence.not.and privilege.not).and
    ((i.disclosedInformationOrBroughtToAttention.and i.reasonablePublicInterestBelief).and
      (listed j day i.grounds))

theorem offenceExcludes (j : Jurisdiction) (d : PlainDate) (i : Information)
    (offence : i.disclosureItselfOffence = .established) :
    qualifying j d i = .ruledOut := by simp [qualifying, offence, Finding.not, Finding.and]

theorem otherGroundSurvives (j : Jurisdiction) (d : PlainDate) (g : Grounds)
    (h : commonGrounds g = .established) : listed j d g = .established := by
  cases j <;> simp [listed, h, Finding.or]

/-- Sections 43C–H / arts 67C–H. For the minister route, supply the
appointment of the employer or a member of its body and a qualifying
recipient under the corresponding enactment. In Great Britain these
include members of the Scottish Executive. In NI they include NI
departments. Both include Ministers of the Crown. -/
structure Channels where
  employer : Finding
  authorisedProcedureUsed : Finding
  otherRecipientBelievedMainlyResponsible : Finding
  inCourseOfObtainingLegalAdvice : Finding
  relevantStatutoryAppointment : Finding
  qualifyingMinisterOrDepartment : Finding
  prescribedRecipient : Finding
  reasonablyBelievesInPrescribedScope : Finding
  reasonablyBelievesSubstantiallyTrueIncludingAllegations : Finding
  /-- Disregard a statutory reward under s 43L(2) / art 67L(2). -/
  purposeOfPersonalGainApartFromStatutoryReward : Finding
  reasonablyFearsEmployerDetrimentIfReportedInternallyOrAsPrescribed : Finding
  nobodyPrescribedForFailure : Finding
  reasonablyBelievesInternalReportLikelyToLoseEvidence : Finding
  /-- Include an authorised reporting procedure under subsection (2) of
  the internal route. A later update on action or inaction does not by
  itself disqualify an earlier report of substantially the same facts. -/
  previouslyReportedSubstantiallySameToEmployerOrAsPrescribed : Finding
  /-- Includes recipient, seriousness, continuation, confidentiality and,
  where applicable, the earlier response and use of authorised procedures. -/
  reasonableInAllCircumstancesUnderG : Finding
  exceptionallySeriousFailure : Finding
  reasonableInAllCircumstancesIncludingRecipientUnderH : Finding

def internal (c : Channels) : Finding :=
  (c.employer.or c.authorisedProcedureUsed).or c.otherRecipientBelievedMainlyResponsible

def prescribed (c : Channels) : Finding :=
  (c.prescribedRecipient.and c.reasonablyBelievesInPrescribedScope).and
    c.reasonablyBelievesSubstantiallyTrueIncludingAllegations

def gatewayG (c : Channels) : Finding :=
  (c.reasonablyFearsEmployerDetrimentIfReportedInternallyOrAsPrescribed.or
    (c.nobodyPrescribedForFailure.and c.reasonablyBelievesInternalReportLikelyToLoseEvidence)).or
      c.previouslyReportedSubstantiallySameToEmployerOrAsPrescribed

def wider (c : Channels) : Finding :=
  let shared := c.reasonablyBelievesSubstantiallyTrueIncludingAllegations.and
    c.purposeOfPersonalGainApartFromStatutoryReward.not
  let general := (gatewayG c).and c.reasonableInAllCircumstancesUnderG
  let exceptional := c.exceptionallySeriousFailure.and
    c.reasonableInAllCircumstancesIncludingRecipientUnderH
  shared.and (general.or exceptional)

def channel (c : Channels) : Finding :=
  let minister := c.relevantStatutoryAppointment.and c.qualifyingMinisterOrDepartment
  ((((internal c).or c.inCourseOfObtainingLegalAdvice).or minister).or (prescribed c)).or (wider c)

theorem internalDoesNotRequireExternalTests (c : Channels) (ok : internal c = .established) :
    channel c = .established := by simp [channel, ok, Finding.or]

theorem gainExcludesWider (c : Channels)
    (gain : c.purposeOfPersonalGainApartFromStatutoryReward = .established) :
    wider c = .ruledOut := by
  simp only [wider, gain]
  cases c.reasonablyBelievesSubstantiallyTrueIncludingAllegations <;> rfl

theorem exceptionalCanBypassPriorDisclosure (c : Channels)
    (truth : c.reasonablyBelievesSubstantiallyTrueIncludingAllegations = .established)
    (gain : c.purposeOfPersonalGainApartFromStatutoryReward = .ruledOut)
    (serious : c.exceptionallySeriousFailure = .established)
    (reasonable : c.reasonableInAllCircumstancesIncludingRecipientUnderH = .established) :
    wider c = .established := by
  simp only [wider, truth, gain, serious, reasonable]
  cases gatewayG c <;> cases c.reasonableInAllCircumstancesUnderG <;> rfl

structure Disclosure where
  jurisdiction : Jurisdiction
  madeOn : PlainDate
  enactmentApplies : Finding
  worker : Finding
  information : Information
  recipient : Channels

def protection (d : Disclosure) : Finding :=
  if compare d.madeOn firstDay == .lt || compare d.madeOn snapshot == .gt then .unverified
  else ((d.enactmentApplies.and d.worker).and
    (qualifying d.jurisdiction d.madeOn d.information)).and (channel d.recipient)

/-- Section 43J / art 67J. Only the part purporting to prevent this
protected disclosure, including in an agreement settling proceedings. -/
def voidToThatExtent (d : Disclosure) (workerEmployerAgreement purportsToPrevent : Finding) : Finding :=
  (workerEmployerAgreement.and purportsToPrevent).and (protection d)

/-- Section 103A and article 134A require the sole or principal reason.
For a s 95(2) counter-notice use the reason for the employer's notice.
Jhuti [60]–[62] supplies a specific attribution rule in GB. Where that
rule's authority is unresolved, do not assume the nominal reason. -/
structure Reason where
  decisionMakerReasonIsProtectedDisclosure : Finding
  superiorDeterminedDismissal : Finding
  hidReasonBehindInventedReason : Finding
  decisionMakerAdoptedInvention : Finding
  hiddenPrincipalReasonIsProtectedDisclosure : Finding

def manipulation (r : Reason) : Finding :=
  (r.superiorDeterminedDismissal.and r.hidReasonBehindInventedReason).and
    r.decisionMakerAdoptedInvention

def principal (r : Reason) (jhutiApplies : Finding) : Finding :=
  match manipulation r with
  | .ruledOut => r.decisionMakerReasonIsProtectedDisclosure
  | .established =>
    if jhutiApplies == .established then r.hiddenPrincipalReasonIsProtectedDisclosure else .unverified
  | .unverified => .unverified

theorem concealedReasonControls (r : Reason) (h : manipulation r = .established) :
    principal r .established = r.hiddenPrincipalReasonIsProtectedDisclosure := by
  rw [principal, h]; rfl

def automatic (d : Disclosure) (employee : Finding) (term : Termination)
    (r : Reason) (jhutiApplies : Finding) : Finding :=
  (employee.and (isDismissal term)).and ((protection d).and (principal r jhutiApplies))

theorem nonEmployeeCannotUseDismissal (d : Disclosure) (term : Termination)
    (r : Reason) (authority : Finding) : automatic d .ruledOut term r authority = .ruledOut := by
  simp [automatic, Finding.and]

/-- In a case already established under s 103A or article 134A, s 108(3)(ff)
or art 140(3)(ee) removes the ordinary service threshold. Section 124(1A)
or art 158(1A) removes the ordinary award ceiling for that reason. -/
def requiredMonthsForThisGround (j : Jurisdiction) (automaticEstablished : Finding) : Option Nat :=
  if automaticEstablished == .established then
    some (EmploymentDismissal.qualifyingMonthsRequired j .priorRules .anotherEstablishedException)
  else none

theorem noOrdinaryServiceRequirement (j : Jurisdiction) :
    requiredMonthsForThisGround j .established = some 0 := by cases j <;> rfl

/-- This bridge is limited to GB, and to an application of the reviewed
Rice construction. The substantive identification of dismissal is a
finding about the detriment in question. A separate earlier detriment is
not converted to dismissal merely because dismissal also occurred. -/
def gbClaim (d : Disclosure) (employee : Finding) (term : Termination)
    (substantivelyThisTermination : Finding) (facts : EnterpriseReform2013.Detriment) : EnterpriseReform2013.Detriment :=
  {facts with
    gbApplies := if d.jurisdiction == .greatBritain then d.enactmentApplies else .ruledOut
    worker := d.worker
    employee
    protectedDisclosure := protection d
    disclosureOnOrAfter25June2013 := EnterpriseReform2013.disclosureDate (some d.madeOn)
    amountsToPartXDismissal := (isDismissal term).and substantivelyThisTermination}

theorem riceExclusion (d : Disclosure) (term : Termination) (facts : EnterpriseReform2013.Detriment)
    (dismissal : isDismissal term = .established) :
    let x := gbClaim d .established term .established facts
    EnterpriseReform2013.personal x = .ruledOut ∧ EnterpriseReform2013.employer x = .ruledOut := by
  let x := gbClaim d .established term .established facts
  have h := EnterpriseReform2013.dismissalExcludesSection x rfl (by simp [x, gbClaim, dismissal, Finding.and])
  exact ⟨h.2.2.2.1, h.2.2.2.2.2⟩

/-- Article 70B(2). The classification under Part XI must be assessed
under the NI Order. This is the statutory scope exclusion alone. -/
def niExclusion (employee amountsToPartXIDismissal : Finding) : Finding :=
  employee.and amountsToPartXIDismissal

/-- Section 49(6) / art 72(6). For a non-employment worker contract the
counterfactual award, rather than a fixed tariff, bounds compensation. -/
def terminationAwardLimit (detrimentComplaint terminationOfWorkerContract
    employmentContract : Finding) (hypotheticalDismissalPence : Nat) : Assessment Nat :=
  match (detrimentComplaint.and terminationOfWorkerContract).and employmentContract.not with
  | .established => .established hypotheticalDismissalPence
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter

/-- Section 49(6A) / art 72(6A). Test a proposed reduction of a detriment
award. Lack of good faith affects discretion, not the definition of a
qualifying disclosure. Multiplication avoids a rounding assumption. -/
def reductionWithinPower (notInGoodFaith justAndEquitable : Finding)
    (awardPence reductionPence : Nat) : Finding :=
  if reductionPence == 0 then .established
  else if awardPence < 4 * reductionPence then .ruledOut
  else notInGoodFaith.and justAndEquitable

theorem neverOverQuarter (a r : Nat) (bad equitable : Finding) (ok : reductionWithinPower bad equitable a r = .established) :
    4 * r ≤ a := by
  unfold reductionWithinPower at ok
  split at ok
  · rename_i h; have hz : r = 0 := by simpa using h
    omega
  · split at ok
    · contradiction
    · omega

end UKLaw.Legislation.ProtectedDisclosures
