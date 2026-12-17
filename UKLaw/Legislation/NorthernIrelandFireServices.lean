import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Legislation.NorthernIrelandFireServices

open Std.Time
open UKLaw.Interpretation.AppointedCommencement (Territory Provisions Coverage)

def appointment1948 : PlainDate := ⟨1948, 1, 1, by decide +kernel⟩
def revocation1951 : PlainDate := ⟨1951, 4, 19, by decide +kernel⟩
def revocation1957 : PlainDate := ⟨1957, 6, 1, by decide +kernel⟩
def boardStart : PlainDate := ⟨2006, 7, 1, by decide +kernel⟩
def fireSafetyStart : PlainDate := ⟨2010, 11, 15, by decide +kernel⟩

/-- S.R. & O. 1947 No. 206, regulation 2. -/
def appointment1948Coverage : Provisions := ⟨["section/29/3", "section/30"], []⟩

structure HistoricalRule where
  year : Nat
  number : Nat
deriving DecidableEq, Repr

/-- The numbers printed in footnotes (a) to (g) of S.R. & O. 1951 No. 63,
    regulation 4, in the order of the titles named in the provision. -/
def revokedBy1951 : List HistoricalRule :=
  [⟨1947, 207⟩, ⟨1947, 208⟩, ⟨1947, 209⟩, ⟨1949, 25⟩, ⟨1950, 4⟩, ⟨1950, 5⟩, ⟨1950, 6⟩]

/-- The 1957 Rules revoke the 1951 Rules from their own start under
    regulations 3 and 4. A missing value leaves the chain unverified. -/
def checkedRevocationDay (rule : HistoricalRule) : Option PlainDate :=
  if revokedBy1951.contains rule then some revocation1951
  else if rule == ⟨1951, 63⟩ then some revocation1957
  else none

private def reached (day boundary : PlainDate) : Finding :=
  if compare day boundary == .lt then .ruledOut else .established

def checkedRevocationOccurredBy (rule : HistoricalRule) (day : PlainDate) : Finding :=
  match checkedRevocationDay rule with
  | some boundary => reached day boundary
  | none => .unverified

/-- The two appointment orders read against the numbered articles of the
    2006 Order as made. Articles 1 and 2 have their own start in article 1(2). -/
def appointedArticleStart (article : Nat) : Option PlainDate :=
  if (3 ≤ article && article ≤ 24) || (53 ≤ article && article ≤ 63) then some boardStart
  else if 25 ≤ article && article ≤ 52 then some fireSafetyStart
  else none

/-- Schedule 2 paragraph 2. Test the specific function at the point of
    transfer and the continuing effect of its enabling provision. -/
def functionTransfersToBoard (day : PlainDate) (exercisableImmediatelyBefore provisionContinues : Finding) : Finding :=
  (reached day boardStart).and (exercisableImmediatelyBefore.and provisionContinues)

/-- Schedule 2 paragraph 5(3) and (4), for acts already in effect and for
    acts or proceedings that were in progress at the transfer. -/
def priorActContinuesWithBoard (day : PlainDate) (inEffectImmediatelyBefore : Finding) : Finding :=
  (reached day boardStart).and inEffectImmediatelyBefore

def proceedingsMayContinueWithBoard (day : PlainDate) (inProgressImmediatelyBefore : Finding) : Finding :=
  (reached day boardStart).and inProgressImmediatelyBefore

inductive FormerPensionProvision where
  | article10 | orderUnderArticle10 | otherProvision
deriving DecidableEq, Repr

/-- Article 60(1) determines what survives the repeal effected by the
    2006 Order. Later changes and the scheme's own conditions still apply. -/
def savedFrom1984Repeal (day : PlainDate) (source : FormerPensionProvision) : Finding :=
  let withinSaving := match source with
    | .article10 | .orderUnderArticle10 => Finding.established
    | .otherProvision => .ruledOut
  (reached day boardStart).and withinSaving

/-- Article 60(2) and (3). An order by the Department with the required
    approval can amend or end the preserved provision, with earlier effect
    when that is how the order is framed. -/
def permittedArticle60Change (day : PlainDate) (source : FormerPensionProvision)
    (departmentOrder financeApproval : Finding) : Finding :=
  (savedFrom1984Repeal day source).and (departmentOrder.and financeApproval)

/-- Article 60(4), after a repeal under the 2006 Order of legislation relating
    to pensions, gratuities or allowances. The grant or accrual must precede
    the relevant repeal date. -/
def accruedBenefitSurvives (repealDay : PlainDate) (qualifyingRepeal : Finding)
    (grantOrAccrual : Option PlainDate) : Finding :=
  let preceding := match grantOrAccrual with
    | some day => if compare day repealDay == .lt then Finding.established else .ruledOut
    | none => .unverified
  qualifyingRepeal.and preceding

def existingFirefighterSchemeClosingDay : PlainDate := ⟨2015, 3, 31, by decide +kernel⟩

structure LegacySchemeExceptions where
  definedContributionsScheme : Finding
  exceptedInjuryOrCompensationBenefit : Finding
  remediablePensionableService : Finding
  savedOrTransitionalException : Finding
deriving DecidableEq, Repr

/-- Section 18 and Schedule 5 paragraph 6 of the 2014 Act, for an existing
    firefighter scheme. The assessed day is a day of service, including
    for benefits relating to death in service. The savings input includes
    any applicable provision under section 89 of the 2022 Act. -/
def section18BarsBenefit (serviceDay : PlainDate) (existingFirefighterScheme : Finding)
    (exceptions : LegacySchemeExceptions) : Finding :=
  let afterClosing := if compare serviceDay existingFirefighterSchemeClosingDay == .gt
    then Finding.established else .ruledOut
  let exception := exceptions.definedContributionsScheme.or
    (exceptions.exceptedInjuryOrCompensationBenefit.or
      (exceptions.remediablePensionableService.or exceptions.savedOrTransitionalException))
  existingFirefighterScheme.and (afterClosing.and exception.not)

inductive LegacyBenefit where
  | pension | injury | compensation | other
deriving DecidableEq, Repr

/-- Section 19 and Schedule 6 paragraph 5 limit the subject matter of
    closure regulations for the connected firefighter legacy scheme. -/
def withinSection19ClosurePower (connectedLegacyFirefighterScheme : Finding) (benefit : LegacyBenefit) : Finding :=
  match benefit with
  | .injury | .compensation => connectedLegacyFirefighterScheme
  | .pension | .other => .ruledOut

structure PremisesFacts where
  placeWithinArticle50 : Finding
  privateDwellingOrSharedAppurtenance : Finding
  houseInMultipleOccupation : Finding
  exclusivelyCrewActivityUnderMaster : Finding
  mineExcludingSurfaceBuildingsOrOffshore : Finding
  boreholeRegulationsApply : Finding
  occupiedSolelyForCrownArmedForces : Finding
  occupiedSolelyByVisitingForceOrDesignatedOrganisation : Finding
  withinCrownArmedForcesPremises : Finding
  remoteAgriculturalOrForestryLandOtherThanBuildings : Finding
deriving DecidableEq, Repr

/-- Article 50. The ship activity, locations, and other listed exclusions
    are findings about the premises or the part under consideration. -/
def relevantPremises (facts : PremisesFacts) : Finding :=
  let domestic := facts.privateDwellingOrSharedAppurtenance.and facts.houseInMultipleOccupation.not
  let exclusions := [domestic, facts.exclusivelyCrewActivityUnderMaster,
    facts.mineExcludingSurfaceBuildingsOrOffshore, facts.boreholeRegulationsApply,
    facts.occupiedSolelyForCrownArmedForces, facts.occupiedSolelyByVisitingForceOrDesignatedOrganisation,
    facts.withinCrownArmedForcesPremises, facts.remoteAgriculturalOrForestryLandOtherThanBuildings]
  facts.placeWithinArticle50.and (exclusions.foldr Finding.or .ruledOut).not

def fireSafetyRegimeOn (day : PlainDate) (territory : Territory) : Finding :=
  if territory == .northernIreland then reached day fireSafetyStart else .ruledOut

/-- Article 25. Workplace and employee status incorporate the definitions
    in article 52 and their statutory cross-references. -/
def employerDuty (regime relevantWorkplace employerOfWorkers : Finding) : Finding :=
  regime.and (relevantWorkplace.and employerOfWorkers)

structure PremisesResponsibility where
  controlsPart : Finding
  isOwner : Finding
  controllerWithoutUndertakingOrOwnership : Finding
  contractOrTenancyDutyToMaintainOrRepair : Finding
  contractOrTenancyDutyForFireSafety : Finding
deriving DecidableEq, Repr

/-- Article 26(1), (3) and (4). Each control or contractual finding refers
    to the extent of the premises or obligation in the question. -/
def relevantPremisesDuty (regime eligible : Finding) (facts : PremisesResponsibility) : Finding :=
  let control := facts.controlsPart
  let owner := facts.isOwner.and facts.controllerWithoutUndertakingOrOwnership
  let obligation := facts.contractOrTenancyDutyToMaintainOrRepair.or facts.contractOrTenancyDutyForFireSafety
  regime.and (eligible.and (control.or (owner.or obligation)))

structure RelevantPersonFacts where
  lawfullyInPremises : Finding
  inImmediateVicinity : Finding
  safetyAtRiskFromFireThere : Finding
  firefighterPerformingOperationalTask : Finding
  employeeOfAssessorAlsoCoveredByArticle25 : Finding
deriving DecidableEq, Repr

/-- Article 52(1) and (2). The overlapping employer assessment exception
    applies when the definition is used for article 26. -/
def relevantPerson (forArticle26 : Bool) (facts : RelevantPersonFacts) : Finding :=
  let location := facts.lawfullyInPremises.or (facts.inImmediateVicinity.and facts.safetyAtRiskFromFireThere)
  let excluded := facts.firefighterPerformingOperationalTask.or
    (if forArticle26 then facts.employeeOfAssessorAlsoCoveredByArticle25 else .ruledOut)
  location.and excluded.not

structure AssessmentReview where
  regularReview : Finding
  reviewOnChangedCircumstances : Finding
deriving DecidableEq, Repr

/-- Regulation 3 requires regular review and review when reason to suspect
    invalidity or a significant change is established. -/
def assessmentReview (hasDuty assessmentCarriedOut reasonToSuspectInvalid significantChange : Finding) :
    AssessmentReview :=
  let duty := hasDuty.and assessmentCarriedOut
  ⟨duty, duty.and (reasonToSuspectInvalid.or significantChange)⟩

inductive EquipmentProvision where
  | theseRegulations | otherStatutoryProvision | provisionEndedBy2006Order
  | noQualifyingProvision | unverified
deriving DecidableEq, Repr

/-- Regulation 16(1) and (5), for facilities, equipment and devices.
    Equipment supplied under other legislation needs the specified fire
    safety connection. A provision ended by the 2006 Order can qualify. -/
def relevantPersonEquipmentMaintenance (hasDuty necessaryForSafety providedForPremises fireSafetyConnection : Finding)
    (provision : EquipmentProvision) : Finding :=
  let origin := match provision with
    | .theseRegulations => Finding.established
    | .otherStatutoryProvision | .provisionEndedBy2006Order => fireSafetyConnection
    | .noQualifyingProvision => .ruledOut
    | .unverified => .unverified
  hasDuty.and (necessaryForSafety.and (providedForPremises.and origin))

/-- Regulation 24 extends the firefighter safeguarding duty to qualifying
    common areas of private dwellings. The control input is for the part
    under consideration, including control in the course of an undertaking. -/
def sharedDwellingDutyHolder (regime commonArea controller owner : Finding) : Finding :=
  regime.and (commonArea.and (controller.or owner))

/-- Regulation 23 and its application by regulation 24. The statutory
    provenance and the use or protection of firefighters are separate inputs. -/
def firefighterEquipmentMaintenance (hasDuty necessaryForFirefighterSafety providedForPremises
    forFirefighters : Finding) (provision : EquipmentProvision) : Finding :=
  let origin := match provision with
    | .theseRegulations | .otherStatutoryProvision | .provisionEndedBy2006Order => Finding.established
    | .noQualifyingProvision => .ruledOut
    | .unverified => .unverified
  hasDuty.and (necessaryForFirefighterSafety.and (providedForPremises.and (forFirefighters.and origin)))

end UKLaw.Legislation.NorthernIrelandFireServices
