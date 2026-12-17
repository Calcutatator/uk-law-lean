import UKLaw.Interpretation.Scope
import UKLaw.Interpretation.PreparatoryExercise

namespace UKLaw.ScottishHospitalAppeals

open UKLaw.Interpretation

inductive ChapterPurpose where
  | makingSection268Regulations
  | makingSection273Regulations
  | remainingPurposes
deriving DecidableEq, Repr

private def chapterAssent : CivilInstant := .beginningOfDay SourceDates.scottishMentalHealthAssent
private def regulationCommencement : CivilInstant :=
  .beginningOfDay SourceDates.scottishHospitalRegulationCommencement
private def generalCommencement : CivilInstant :=
  .beginningOfDay SourceDates.scottishHospitalGeneralCommencement
private def reform : CivilInstant := .beginningOfDay SourceDates.scottishHospitalReformCommencement

/-- Section 333(2) of the 2003 Act appointed a longstop date for Part 17 Chapter 3.
    S.S.I. 2005/161 art. 4 and Sch. 2 advanced only the listed regulation-making purposes.
    RM v Scottish Ministers [2012] UKSC 58 paras. 11–12, 24 and 40–43. -/
def chapterCommencement (purpose : ChapterPurpose) : Assessment CivilInstant :=
  let day := match purpose with
    | .makingSection268Regulations | .makingSection273Regulations => regulationCommencement.day
    | .remainingPurposes => generalCommencement.day
  Scope.primaryCommencement .scottishParliament (.day chapterAssent.day) .ruledOut (.specifiedDay day)

/-- The former patient and hospital definition powers under s. 268(11) and (12).
    The early authority depends on the specified preparatory purpose and necessity or
    expediency under S.I. 1999/1379, Sch. 1 para. 10. The actual draft and approval
    requirements in s. 326 remain separate. RM paras. 10, 12 and 30–31. -/
def formerDefinitionRegulationPowerAt (when : CivilInstant) (purpose : PreparatoryPurpose)
    (necessaryOrExpedient : Finding) : Assessment Bool :=
  if compare when reform != .lt then .outsideRule
  else if compare when regulationCommencement != .lt then .established true
  else preparatoryExercise chapterAssent regulationCommencement when purpose .ruledOut necessaryOrExpedient

inductive FormerApplicationState where
  | beforeCommencement
  | inForceWithoutRequiredDefinitions
  | definitionRegulationsInForce
deriving DecidableEq, Repr

/-- The former route to make an application under s. 268(2) depended on both sets of
    definitions. Even if both exist, this assessment does not establish that the patient
    or hospital satisfies them or that the Tribunal can determine a particular application.
    The 2015 amendment replaces this test for new applications. RM paras. 6, 12, 32, 40 and 43. -/
def formerApplicationAt (when : CivilInstant)
    (patientDefinitions hospitalDefinitions : Finding) : Assessment FormerApplicationState :=
  if compare when reform != .lt then .outsideRule
  else if compare when generalCommencement == .lt then .established .beforeCommencement
  else match patientDefinitions.and hospitalDefinitions with
  | .established => .established .definitionRegulationsInForce
  | .ruledOut => .established .inForceWithoutRequiredDefinitions
  | .unverified => .needsEvidence .implementingRegulations

inductive DraftLaying where
  | bothLaidAt (completion : CivilInstant)
  | notYetLaid
  | unverified
deriving DecidableEq, Repr

inductive LayingCompliance where
  | timeRemains
  | laidBeforeDeadline
  | laidLate
  | missedDeadlineAndStillNotLaid
deriving DecidableEq, Repr

/-- RM paras. 42–49 and the declarator required the former s. 268(11) and (12) drafts
    to be laid before 1 May 2006. This assesses that duty only during the life of the
    old statutory requirement. It does not adjudicate how the Ministers exercised
    discretion over the content or whether Parliament approved the regulations. -/
def draftLayingComplianceAt (when : CivilInstant) (fact : DraftLaying) : Assessment LayingCompliance :=
  if compare when chapterAssent == .lt || compare when reform != .lt then .outsideRule
  else match fact with
  | .unverified => .needsEvidence .draftLaying
  | .bothLaidAt completion =>
    if compare completion chapterAssent != .gt then .needsEvidence .draftLaying
    else if compare completion when == .gt then waiting
    else if compare completion generalCommencement == .lt then .established .laidBeforeDeadline
    else .established .laidLate
  | .notYetLaid => waiting
where
  waiting := if compare when generalCommencement == .lt then .established .timeRemains
    else .established .missedDeadlineAndStillNotLaid

inductive AdvanceRegulationStatus where
  | tooEarlyToCommence
  | mayBeMadeWithAffirmativeProcedure
deriving DecidableEq, Repr

/-- Mental Health (Scotland) Act 2015 ss. 17 and 61. The special advance power
    applies after s. 17 starts and before s. 271A starts. Section 16(7) is treated
    as in force for the regulations, so the affirmative draft procedure applies. -/
def section17Regulations (made proposedStart : CivilInstant) : Assessment AdvanceRegulationStatus :=
  let powerStart := CivilInstant.beginningOfDay (SourceDates.scottishMentalHealthReformAssent.addDays 1)
  if compare made powerStart == .lt || compare made reform != .lt then .outsideRule
  else if compare proposedStart reform == .lt then .established .tooEarlyToCommence
  else .established .mayBeMadeWithAffirmativeProcedure

inductive Hospital where
  | orchardClinic
  | rowanbankClinic
  | rohallionMediumSecure
  | rohallionLowSecure
  | foxgrove
  | stateHospital
  | otherNonStateHospital
  | unverified
deriving DecidableEq, Repr

/-- Section 271A(1) and S.S.I. 2015/364 reg. 4 as amended by S.S.I. 2023/356.
    Hospital names refer to the specific listed units. The assessment is confined
    to the revised regulation checked on 11 December 2026 and its reviewed history. -/
def qualifyingHospitalAt (when : CivilInstant) (hospital : Hospital) : Assessment Bool :=
  let regulationsStart := CivilInstant.beginningOfDay SourceDates.scottishHospitalNewRegulationsCommencement
  if compare when regulationsStart == .lt then .outsideRule
  else if compare when.day ⟨2026, 12, 11, by decide⟩ == .gt then .needsEvidence .implementingRegulations
  else match hospital with
  | .orchardClinic | .rowanbankClinic | .rohallionMediumSecure => .established true
  | .rohallionLowSecure | .stateHospital | .otherNonStateHospital => .established false
  | .foxgrove => .established
      (compare when (.beginningOfDay SourceDates.foxgroveQualificationCommencement) != .lt)
  | .unverified => .needsEvidence .hospitalIdentity

end UKLaw.ScottishHospitalAppeals
