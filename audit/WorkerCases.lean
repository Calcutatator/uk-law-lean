import UKLaw.Legislation.DisclosureReports

namespace WorkerCases
open UKLaw UKLaw.Legislation UKLaw.Judgments Std.Time
open WorkerStatus ProtectedDisclosures DisclosureReports
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

private def ew : Context :=
  { decidingCourt := .ewAppeal .civil, onDay := snapshot, relevance := .established,
    displacedOnPoint := .ruledOut }
private def ni : Context :=
  { ew with decidingCourt := .niAppeal, crossBorder := .matchingNonTaxLegislation }

/- The statutory question is evaluated on reviewed findings. A limited
swap right on its own cannot answer either limb of the client test. -/
private def operative : Relationship :=
  ⟨.ruledOut, .established, personalEvidence .limitedToColleagues .established, .ruledOut⟩
private def office : Relationship := ⟨.ruledOut, .ruledOut, .unverified, .unverified⟩
private def other : Extended :=
  ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩
private def noHome : HomeWork := ⟨.ruledOut, .unverified⟩

example : ordinary operative = .established ∧
    ordinary {operative with counterpartyClientOrCustomerOfOwnBusiness := .established} = .ruledOut ∧
    ordinary {operative with personalPerformance := .unverified} = .unverified ∧
    personalEvidence .paperOnly .established = .established ∧
    iwgbEmployment .unrestrictedInPractice .established = .ruledOut ∧
    iwgbEmployment .limitedToColleagues .established = .unverified := by decide +kernel

example : unionWorker ⟨.established, .ruledOut, .established, .established,
    .ruledOut, .ruledOut⟩ = .established := by decide +kernel

private def home : HomeWork := ⟨.established, .ruledOut⟩
private def noPersonal : Relationship := {operative with personalPerformance := .ruledOut}
example : ordinary noPersonal = .ruledOut ∧
    wageWorker noPersonal home .ruledOut = .established ∧
    disclosureWorker noPersonal home other .ruledOut = .established ∧
    timeWorker noPersonal .ruledOut = .ruledOut := by decide +kernel

private def supply : Agency :=
  ⟨.established, .established, .ruledOut, .established, .ruledOut, .ruledOut, .established⟩
example : deemed supply .agent = .established ∧ deemed supply .principal = .ruledOut ∧
    deemed {supply with agentResponsible := .ruledOut} .principal = .established ∧
    deemed {supply with agentResponsible := .unverified} .principal = .unverified ∧
    minimumWageConditions (deemed supply .agent) .established .ruledOut = .ruledOut ∧
    workingTime (deemed supply .agent)
      ⟨.ruledOut, .ruledOut, .ruledOut, .established, .ruledOut⟩ = .established := by decide +kernel

private def driver : Driver := ⟨.established, .established, .established, .established, .established⟩
example : driverContract {driver with readyAndWilling := .ruledOut} = .established ∧
    waitingTime {driver with readyAndWilling := .ruledOut} = .ruledOut ∧
    waitingTime driver = .established ∧
    waitingTime {driver with availableInPracticeToOperator := .unverified} = .unverified := by decide +kernel

private def judge (ctx : Context) (j : EmploymentDismissal.Jurisdiction) (review : Finding) :=
  standing office noHome other (officeRoute .established j ctx review) .ruledOut
example : ordinary office = .ruledOut ∧
    (judge ew .greatBritain .unverified).worker = .established ∧
    (judge ew .greatBritain .unverified).employee = .ruledOut ∧
    (judge ni .northernIreland .unverified).worker = .unverified ∧
    (judge ni .northernIreland .established).worker = .established ∧
    (judge {ew with displacedOnPoint := .unverified} .greatBritain .established).worker = .unverified ∧
    deemedForDisclosure .greatBritain .policeCadet .established .established = .established ∧
    deemedForDisclosure .northernIreland .policeCadet .established .established = .ruledOut := by decide +kernel

private def specific : Grounds :=
  ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .established⟩
private def report : Information :=
  ⟨.established, .established, specific, .ruledOut, .ruledOut, .ruledOut⟩
private def routes : Channels :=
  ⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut,
   .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut,
   .ruledOut, .ruledOut, .ruledOut⟩
private def disc : Disclosure :=
  ⟨.greatBritain, harassmentStart, .established, .established, report, routes⟩
private def dayBefore := harassmentStart.addDays (-1)
example : protection disc = .established ∧
    protection {disc with madeOn := dayBefore} = .ruledOut ∧
    protection {disc with jurisdiction := .northernIreland} = .ruledOut ∧
    protection {disc with
      madeOn := dayBefore,
      information := { report with grounds := {specific with breachOfLegalObligation := .established}}} =
      .established ∧
    protection {disc with madeOn := snapshot.addDays 1} = .unverified ∧
    voidToThatExtent disc .established .established = .established := by decide +kernel

example : sexualHarassment ⟨.established, .ruledOut, .unverified⟩ = .unverified ∧
    protection {disc with worker := .unverified} = .unverified ∧
    protection {disc with information := {report with disclosureItselfOffence := .established}} = .ruledOut ∧
    protection {disc with information := {report with
      privilegeMaintainable := .established,
      discloserReceivedInformationInCourseOfObtainingLegalAdvice := .established}} = .ruledOut ∧
    protection {disc with information := {report with privilegeMaintainable := .established}} = .established :=
    by decide +kernel

private def external : Channels :=
  {routes with employer := .ruledOut, reasonablyBelievesSubstantiallyTrueIncludingAllegations := .established}
example : channel external = .ruledOut ∧
    channel {external with authorisedProcedureUsed := .established} = .established ∧
    channel {external with inCourseOfObtainingLegalAdvice := .established} = .established ∧
    channel {external with
      relevantStatutoryAppointment := .established,
      qualifyingMinisterOrDepartment := .established} = .established ∧
    channel {external with
      prescribedRecipient := .established,
      reasonablyBelievesInPrescribedScope := .established} = .established ∧
    channel {external with
      exceptionallySeriousFailure := .established,
      reasonableInAllCircumstancesIncludingRecipientUnderH := .established} = .established := by decide +kernel

private def lossRisk : Channels :=
  {external with
    reasonablyBelievesInternalReportLikelyToLoseEvidence := .established,
    reasonableInAllCircumstancesUnderG := .established}
example : channel lossRisk = .ruledOut ∧
    channel {lossRisk with nobodyPrescribedForFailure := .established} = .established ∧
    channel {lossRisk with
      previouslyReportedSubstantiallySameToEmployerOrAsPrescribed := .established,
      purposeOfPersonalGainApartFromStatutoryReward := .established} = .ruledOut := by decide +kernel

private def endOfWork : EmploymentDismissal.Termination :=
  ⟨.employer, .withoutNotice (.established ⟨2026, 11, 12, by decide⟩)⟩
private def concealed : Reason := ⟨.ruledOut, .established, .established, .established, .established⟩
private def finding := automatic disc .established endOfWork concealed (reliance .jhuti .ratio ew .unverified)
private def treatment : EnterpriseReform2013.Detriment :=
  { disclosureGround := .established, detriment := .established, act := .established,
    byEmployer := .ruledOut, coworkerInCourse := .established, authorisedAgent := .ruledOut,
    allReasonableSteps := .ruledOut, reliedOnEmployerAssurance := .ruledOut }
private def dismissal := gbClaim disc .established endOfWork .established treatment
private def earlier := gbClaim disc .established endOfWork .ruledOut treatment

example : Case.rice.weight .ratio {ew with onDay := Case.rice.day.addDays (-1)} = .notYetGiven ∧
    Case.rice.weight .ratio {ew with onDay := Case.rice.day} = .needsEvidence .earlierOnSameDay ∧
    Case.rice.weight .ratio ew = .binding ∧ finding = .established ∧
    requiredMonthsForThisGround .greatBritain finding = some 0 ∧
    EmploymentDismissal.ordinaryAwardLimit snapshot ⟨2026, 11, 12, by decide⟩ 25000 finding =
      .established .excludedBySection124OneA ∧
    EnterpriseReform2013.personal dismissal = .ruledOut ∧
    EnterpriseReform2013.employer dismissal = .ruledOut ∧
    EnterpriseReform2013.employer earlier = .established ∧
    EnterpriseReform2013.personal earlier = .established := by decide +kernel

example : niExclusion .established .established = .established ∧
    automatic disc .ruledOut endOfWork concealed .established = .ruledOut ∧
    EnterpriseReform2013.personal (gbClaim disc .ruledOut endOfWork .established treatment) = .established ∧
    terminationAwardLimit .established .established .ruledOut 165050 = .established 165050 ∧
    reductionWithinPower .established .established 101 25 = .established ∧
    reductionWithinPower .established .established 101 26 = .ruledOut ∧
    reductionWithinPower .unverified .established 101 25 = .unverified := by decide +kernel

private def one : Entry :=
  ⟨⟨2026, 3, 31, by decide⟩, .ruledOut, .ruledOut, .established, .established, .established⟩
private def series := [one, {one with received := opens 2026}, {one with reasonablyBelievesWithinRemit := .unverified}]
private def filed : Report :=
  ⟨.established, ⟨2026, 9, 30, by decide⟩, .established, .ruledOut, .ruledOut,
    .established, .established, 1, 1⟩

example : mustReport .established .scottishMP = .ruledOut ∧
    lastPublicationDay 2025 = filed.publishedOn ∧
    lower (counted 2025) series = 1 ∧ upper (counted 2025) series = 2 ∧
    reportAssessment 2025 series filed = .unverified ∧
    reportAssessment 2025 [one] filed = .established ∧
    reportAssessment 2025 [one] {filed with identifiesWorkerOrSubject := .established} = .ruledOut ∧
    reportAssessment 2025 [one] {filed with publishedOn := filed.publishedOn.addDays 1} = .ruledOut :=
    by decide +kernel

end WorkerCases
