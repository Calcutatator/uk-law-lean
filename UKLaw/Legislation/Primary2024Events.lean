import UKLaw.Legislation.HolidayPayClaims

namespace UKLaw.Primary2024Events

open Std.Time

private def onOrBefore (first last : PlainDate) : Bool := compare first last != .gt
private def laterOf (first last : PlainDate) : PlainDate := if onOrBefore first last then last else first

namespace HospitalParking

def originalAssent : PlainDate := ⟨2022, 5, 12, by decide +kernel⟩
def firstAssent : PlainDate := ⟨2024, 5, 16, by decide +kernel⟩
def secondAssent : PlainDate := ⟨2026, 5, 6, by decide +kernel⟩
def originalBanDay : PlainDate := originalAssent.addMonthsClip 24
def firstPostponementDay : PlainDate := firstAssent.addDays 1
def firstResumptionDay : PlainDate := ⟨2026, 5, 12, by decide +kernel⟩
def secondPostponementDay : PlainDate := secondAssent.addDays 1
def specificationLimit : PlainDate := ⟨2029, 5, 12, by decide +kernel⟩

inductive Appointment where
  | validRegulations (specifiedDay : PlainDate)
  | noRegulationsInForce
  | unresolved
deriving DecidableEq, Repr

inductive BanStatus where
  | pendingOriginalStart
  | inEffect
  | suspendedBy2024Act
  | deferredBy2026Act (specifiedDay : Option PlainDate)
deriving DecidableEq, Repr

/-- Section 1(3) of the 2024 Act suspends the operating ban when that Act
    comes into force after the original day. -/
def banBefore2026Act (day : PlainDate) : BanStatus :=
  if compare day originalBanDay == .lt then .pendingOriginalStart
  else if compare day firstPostponementDay == .lt || onOrBefore firstResumptionDay day then .inEffect
  else .suspendedBy2024Act

/-- The 2026 Act supplies a statutory limit on the choice of date and a
    requirement for a draft approval. The input date must come from a valid instrument. -/
def banOn (day : PlainDate) (appointment : Appointment) : Assessment BanStatus :=
  if compare day secondPostponementDay == .lt then .established (banBefore2026Act day)
  else match appointment with
  | .validRegulations specifiedDay =>
    if !onOrBefore secondPostponementDay specifiedDay || !onOrBefore specifiedDay specificationLimit then
      .needsEvidence .conflictingRules
    else if onOrBefore specifiedDay day then .established .inEffect
    else .established (.deferredBy2026Act (some specifiedDay))
  | .noRegulationsInForce => .established (.deferredBy2026Act none)
  | .unresolved => .needsEvidence .appointment

inductive Attendance where
  | workOrEmployment
  | providingServices
  | patient
  | visitor
  | transportingRelevantAttendee
  | parkingAlone
  | other
  | unresolved
deriving DecidableEq, Repr

def relevantAttendance : Attendance → Finding
  | .workOrEmployment | .providingServices | .patient | .visitor | .transportingRelevantAttendee => .established
  | .parkingAlone | .other => .ruledOut
  | .unresolved => .unverified

def qualifyingHospitalCarPark (statutoryHospital trustResponsibility hospitalPremises availableToRelevantAttendees : Finding) : Finding :=
  (statutoryHospital.and trustResponsibility).and (hospitalPremises.and availableToRelevantAttendees)

/-- The site finding concerns a qualifying hospital car park. Reasonable
    conditions concern the parking at the time under assessment. -/
def sectionOneProhibition (day : PlainDate) (appointment : Appointment)
    (attendance : Attendance) (qualifyingSite compliesWithReasonableConditions : Finding) : Assessment Finding :=
  (banOn day appointment).map fun status =>
    if status == .inEffect then (relevantAttendance attendance).and (qualifyingSite.and compliesWithReasonableConditions)
    else .ruledOut

def firstCostReportPreparationLastDay : PlainDate := HolidayPayClaims.lastDayBeginningWith secondPostponementDay 6

theorem theBanWasInEffectForFiveDaysBeforeTheFirstPostponement :
    banOn ⟨2024, 5, 11, by decide +kernel⟩ .unresolved = .established .pendingOriginalStart ∧
    banOn ⟨2024, 5, 12, by decide +kernel⟩ .unresolved = .established .inEffect ∧
    banOn ⟨2024, 5, 16, by decide +kernel⟩ .unresolved = .established .inEffect ∧
    banOn ⟨2024, 5, 17, by decide +kernel⟩ .unresolved = .established .suspendedBy2024Act := by decide +kernel

theorem theSecondPostponementPrecededResumptionAndTheLimitDoesNotSupplyAnAppointment :
    compare secondPostponementDay firstResumptionDay = .lt ∧
    banOn firstResumptionDay .noRegulationsInForce = .established (.deferredBy2026Act none) ∧
    banOn specificationLimit .unresolved = .needsEvidence .appointment ∧
    banOn specificationLimit .noRegulationsInForce = .established (.deferredBy2026Act none) ∧
    banOn specificationLimit (.validRegulations specificationLimit) = .established .inEffect ∧
    firstCostReportPreparationLastDay = ⟨2026, 11, 6, by decide +kernel⟩ := by decide +kernel

theorem transportingARelevantAttendeeQualifiesForTheParkingRule :
    sectionOneProhibition originalBanDay .unresolved .transportingRelevantAttendee .established .established =
      .established .established ∧
    sectionOneProhibition originalBanDay .unresolved .parkingAlone .established .established =
      .established .ruledOut := by decide +kernel

end HospitalParking

namespace SafetyOfRwanda

def treatyEntry : PlainDate := ⟨2024, 4, 25, by decide +kernel⟩
def repealDay : PlainDate := ⟨2025, 12, 2, by decide +kernel⟩

inductive OrdinaryStatus where
  | beforeTreatyEntry
  | inForce
  | repealed
deriving DecidableEq, Repr

def ordinaryStatus (day : PlainDate) : OrdinaryStatus :=
  if compare day treatyEntry == .lt then .beforeTreatyEntry
  else if onOrBefore repealDay day then .repealed else .inForce

/-- Section 10(2) uses the day of the decision on removal to Rwanda. -/
def decisionWithinOrdinaryOperation (decision : PlainDate) (concernsRemovalToRwanda : Finding) : Finding :=
  if ordinaryStatus decision == .inForce then concernsRemovalToRwanda else .ruledOut

inductive ReviewGround where
  | countryGenerallyUnsafe
  | unlawfulOnwardRemoval
  | unfairProtectionDetermination
  | treatyNoncompliance
  | particularSafety (compellingIndividualEvidence : Finding)
  | other
deriving DecidableEq, Repr

/-- Sections 2(3)–(4) and 4(1)–(2) govern whether a ground in a review of a
    relevant removal decision can be considered under the 2024 Act. -/
def considerReviewGround (decision : PlainDate) (relevantRemovalDecision : Finding)
    (ground : ReviewGround) : Assessment Finding :=
  match decisionWithinOrdinaryOperation decision relevantRemovalDecision with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established =>
    match ground with
    | .countryGenerallyUnsafe | .unlawfulOnwardRemoval | .unfairProtectionDetermination | .treatyNoncompliance =>
      .established .ruledOut
    | .particularSafety evidence => .established evidence
    | .other => .outsideRule

/-- Section 4(4) sets a necessary threshold for a remedy that would prevent
    or delay removal. A separate power to grant interim relief is required. -/
def interimRemedyThreshold (priorToDetermination realRisk imminentRisk foreseeableRisk seriousHarm irreversibleHarm : Finding) : Finding :=
  ((priorToDetermination.and realRisk).and (imminentRisk.and foreseeableRisk)).and (seriousHarm.and irreversibleHarm)

inductive InterimMeasureActor where
  | ministerOfTheCrownInPerson
  | otherExecutiveActor
  | courtOrTribunal
deriving DecidableEq, Repr

/-- Section 5 excludes proceedings under the Illegal Migration Act 2023.
    The exclusive decision concerns compliance with a Strasbourg interim measure. -/
def decidesCompliance (dateOfRemovalDecision : PlainDate) (qualifyingStrasbourgMeasure underIllegalMigrationAct : Bool)
    (actor : InterimMeasureActor) : Assessment Bool :=
  if ordinaryStatus dateOfRemovalDecision != .inForce || !qualifyingStrasbourgMeasure || underIllegalMigrationAct then
    .outsideRule
  else .established (actor == .ministerOfTheCrownInPerson)

theorem theDecisionWindowEndsAtRepeal :
    decisionWithinOrdinaryOperation treatyEntry .established = .established ∧
    decisionWithinOrdinaryOperation ⟨2025, 12, 1, by decide +kernel⟩ .established = .established ∧
    decisionWithinOrdinaryOperation repealDay .established = .ruledOut := by decide +kernel

theorem individualGroundsRemainSubjectToTheOnwardRemovalBar :
    considerReviewGround treatyEntry .established (.particularSafety .established) = .established .established ∧
    considerReviewGround treatyEntry .established .unlawfulOnwardRemoval = .established .ruledOut ∧
    considerReviewGround repealDay .established .countryGenerallyUnsafe = .outsideRule ∧
    interimRemedyThreshold .established .established .established .established .established .ruledOut = .ruledOut :=
  by decide +kernel

theorem sectionFiveDistinguishesExecutiveAndJudicialActors :
    decidesCompliance treatyEntry true false .ministerOfTheCrownInPerson = .established true ∧
    decidesCompliance treatyEntry true false .courtOrTribunal = .established false ∧
    decidesCompliance treatyEntry true true .ministerOfTheCrownInPerson = .outsideRule := by decide +kernel

end SafetyOfRwanda

namespace TradeAccession

def signingDay : PlainDate := ⟨2023, 7, 16, by decide +kernel⟩
def tradeActAssent : PlainDate := ⟨2024, 3, 20, by decide +kernel⟩
def ukEntryDay : PlainDate := ⟨2024, 12, 15, by decide +kernel⟩
def procurementSchedule9Day : PlainDate := ⟨2024, 3, 12, by decide +kernel⟩
def procurementSchedule2PartialDay : PlainDate := ⟨2024, 3, 12, by decide +kernel⟩
def procurementSchedule2RemainderDay : PlainDate := ⟨2025, 2, 24, by decide +kernel⟩

/-- Protocol art. 21(2). This rule applies once the paragraph 1 route has
    failed to produce entry into force by the end of fifteen months. -/
def entryAfterSixNotifications (signed ukDeposited sixthNotification : PlainDate) : PlainDate :=
  (laterOf (signed.addMonthsClip 15) (laterOf ukDeposited sixthNotification)).addDays 60

/-- Protocol art. 21(3), for a Party joining the UK accession later. -/
def laterPartyEntry (notification : PlainDate) : PlainDate := notification.addDays 60

inductive Party where
  | australia | brunei | canada | chile | japan | malaysia | mexico | newZealand | peru | singapore | vietnam
deriving DecidableEq, Repr

/-- Dates stated by the UK Department for Business and Trade. Some rows on
    New Zealand's general treaties page use different dates. -/
def ukPublishedPartyEntry : Party → PlainDate
  | .australia => ⟨2024, 12, 24, by decide +kernel⟩
  | .mexico => ⟨2026, 6, 22, by decide +kernel⟩
  | .canada => ⟨2026, 9, 1, by decide +kernel⟩
  | _ => ukEntryDay

def commencementProtectionOfDesignation (protectionApplication : PlainDate) (nameChangeApplication : Option PlainDate) : Bool :=
  onOrBefore ukEntryDay protectionApplication || (nameChangeApplication.any (onOrBefore ukEntryDay))

inductive CancellationGround where
  | genericName
  | tradeMarkConflict
deriving DecidableEq, Repr

/-- Section 4(10)–(11) limits the changes by application dates. The ground
    itself and continued operation of the amended regime are separate facts. -/
def designationCancellationTiming (ground : CancellationGround) (protectionApplication : PlainDate)
    (nameChangeApplication : Option PlainDate) : Bool :=
  ground == .genericName || commencementProtectionOfDesignation protectionApplication nameChangeApplication

/-- Sections 5(4)–(8). The performance may predate commencement. An act
    under a prior arrangement can be protected, subject to the ineffective
    agreement restriction exception in subsection (6). -/
def protectedFromNewPerformersRight (actDay : PlainDate) (priorArrangement ineffectiveAgreementRestriction : Finding) : Finding :=
  if compare actDay ukEntryDay == .lt then .established
  else
    match ineffectiveAgreementRestriction with
    | .established => .ruledOut
    | .ruledOut => priorArrangement
    | .unverified => priorArrangement.and .unverified

inductive LinkReading where
  | dated (day : PlainDate)
  | differentPartialAndRemainderDates (firstDay remainderDay : PlainDate)
  | linkedDayBeforeAssent (day : PlainDate)
  | eventUnobserved
deriving DecidableEq, Repr

/-- A commencement tied to another enactment can require interpretation
    where that enactment started in stages or its start preceded assent. -/
def readLinkedSchedule (assent : PlainDate) (first full : Option PlainDate) : LinkReading :=
  match first, full with
  | some start, some remainder =>
    if start != remainder then .differentPartialAndRemainderDates start remainder
    else if compare start assent == .lt then .linkedDayBeforeAssent start else .dated start
  | _, _ => .eventUnobserved

theorem mainEntryAndLaterPartyEntryHaveSeparateDates :
    entryAfterSixNotifications signingDay ⟨2024, 5, 16, by decide +kernel⟩ ⟨2024, 8, 28, by decide +kernel⟩ = ukEntryDay ∧
    ukPublishedPartyEntry .newZealand = ukEntryDay ∧
    compare (ukPublishedPartyEntry .australia) ukEntryDay = .gt := by decide +kernel

theorem earlierApplicationsAndPerformancesHaveDifferentProtections :
    designationCancellationTiming .genericName (ukEntryDay.addDays (-1)) none = true ∧
    designationCancellationTiming .tradeMarkConflict (ukEntryDay.addDays (-1)) none = false ∧
    designationCancellationTiming .tradeMarkConflict (ukEntryDay.addDays (-1)) (some ukEntryDay) = true ∧
    protectedFromNewPerformersRight (ukEntryDay.addDays (-1)) .ruledOut .established = .established ∧
    protectedFromNewPerformersRight ukEntryDay .established .ruledOut = .established ∧
    protectedFromNewPerformersRight ukEntryDay .established .established = .ruledOut := by decide +kernel

theorem theProcurementScheduleLinksRaiseDifferentTimingQuestions :
    readLinkedSchedule tradeActAssent (some procurementSchedule2PartialDay) (some procurementSchedule2RemainderDay) =
      .differentPartialAndRemainderDates procurementSchedule2PartialDay procurementSchedule2RemainderDay ∧
    readLinkedSchedule tradeActAssent (some procurementSchedule9Day) (some procurementSchedule9Day) =
      .linkedDayBeforeAssent procurementSchedule9Day := by decide +kernel

end TradeAccession

end UKLaw.Primary2024Events
