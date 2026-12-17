import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.TraffickingDefences

open Std.Time

def englandWalesStart : PlainDate := ⟨2015, 7, 31, by decide +kernel⟩
def northernIrelandAssent : PlainDate := ⟨2015, 1, 13, by decide +kernel⟩
def northernIrelandStart : PlainDate := northernIrelandAssent.addDays 1
def scotlandInstructionsStart : PlainDate := ⟨2016, 5, 31, by decide +kernel⟩
def reviewedScottishInstructionsEdition : PlainDate := ⟨2024, 1, 15, by decide +kernel⟩
def northernIrelandAmendmentAssent : PlainDate := ⟨2022, 4, 27, by decide +kernel⟩
def northernIrelandAmendmentStart : PlainDate := northernIrelandAmendmentAssent.addDays 1

inductive AgeAtAct where
  | beforeAttainingEighteen | atAttainment | afterAttainment | unverified
deriving DecidableEq, Repr

/-- The civil instant at which eighteen is attained, given a reviewed
    anniversary date. Age of Majority Act (Northern Ireland) 1969 s. 5
    and Family Law Reform Act 1969 s. 9 use the beginning of that day. -/
def ageAtAct (eighteenthAnniversary : PlainDate) (act : CivilInstant) : AgeAtAct :=
  match compare act (CivilInstant.beginningOfDay eighteenthAnniversary) with
  | .lt => .beforeAttainingEighteen
  | .eq => .atAttainment
  | .gt => .afterAttainment

inductive NorthernIrelandAgeReading where
  | strictComparison | inclusiveAdultThreshold | interpretationUnresolved
deriving DecidableEq, Repr

private def underEighteen : AgeAtAct → Finding
  | .beforeAttainingEighteen => .established
  | .atAttainment | .afterAttainment => .ruledOut
  | .unverified => .unverified

/-- Northern Ireland s. 22(1)(a) uses the wording "over the age of 18".
    PPS policy para. 4.2.2 describes the threshold as inclusive.
    The unresolved reading preserves the issue at the attainment instant. -/
def northernIrelandAdultAge (reading : NorthernIrelandAgeReading) : AgeAtAct → Finding
  | .beforeAttainingEighteen => .ruledOut
  | .afterAttainment => .established
  | .unverified => .unverified
  | .atAttainment =>
    match reading with
    | .strictComparison => .ruledOut
    | .inclusiveAdultThreshold => .established
    | .interpretationUnresolved => .unverified

structure DefenceFacts where
  compelledToDoAct : Finding
  compulsionPartOfQualifyingConduct : Finding
  compulsionDirectConsequenceOfVictimisation : Finding
  reasonablePersonHadNoRealisticAlternative : Finding
  actDirectConsequenceOfVictimisation : Finding
  reasonablePersonWouldDoAct : Finding
deriving DecidableEq, Repr

/-- In both statutes the exploitation must meet the specified definition
    and be attributable to being or having been a victim of trafficking.
    For the Northern Ireland child route the definition is limited to
    the express limbs of section 3(2)–(5). -/
def relevantExploitation (exploitationWithinRequiredDefinition
    attributableToTraffickingVictimisation : Finding) : Finding :=
  exploitationWithinRequiredDefinition.and attributableToTraffickingVictimisation

private def adultMerits (facts : DefenceFacts) : Finding :=
  let attributable := facts.compulsionPartOfQualifyingConduct.or
    facts.compulsionDirectConsequenceOfVictimisation
  facts.compelledToDoAct.and (attributable.and facts.reasonablePersonHadNoRealisticAlternative)

inductive ScheduleFourCharge (Offence : Type) where
  | principal (offence : Offence)
  | attempt (target : Offence)
  | conspiracy (target : Offence)
  | aidingAbettingCounsellingOrProcuring (target : Offence)
  | seriousCrimeActEncouragingOrAssisting (intendedOrBelievedTargets : List Offence)
  | unresolved
deriving DecidableEq, Repr

inductive OffenceAddress where
  | commonLaw (name : String)
  | statutory (instrument address : String)
deriving DecidableEq, Repr

inductive ScheduleFourQualification where
  | any | arson | otherThanArson | goodsProhibitedByCustomsSection42
deriving DecidableEq, Repr

structure ScheduleFourEntry where
  paragraph : String
  offence : OffenceAddress
  qualification : ScheduleFourQualification
deriving DecidableEq, Repr

structure ChargedOffence where
  address : OffenceAddress
  isArson : Finding
  goodsProhibitedByCustomsSection42 : Finding
deriving DecidableEq, Repr

private def withinAddress (charge listed : OffenceAddress) : Bool :=
  match charge, listed with
  | .commonLaw name, .commonLaw listedName => name == listedName
  | .statutory act address, .statutory listedAct listedAddress =>
    act == listedAct && (address == listedAddress || address.startsWith (listedAddress ++ "/"))
  | _, _ => false

/-- The charge has an identified offence address. A part-wide entry
    uses the part prefix of that address. The special qualifications
    use the facts of the particular charge. -/
def listedPrincipalOffence (entries : List ScheduleFourEntry) (charge : ChargedOffence) : Finding :=
  let matchingEntries := entries.filter (fun entry => withinAddress charge.address entry.offence)
  if matchingEntries.any (·.qualification == .arson) &&
      matchingEntries.any (·.qualification == .otherThanArson) then
    .established
  else
    let qualified := fun (entry : ScheduleFourEntry) =>
      match entry.qualification with
      | .any => Finding.established
      | .arson => charge.isArson
      | .otherThanArson => charge.isArson.not
      | .goodsProhibitedByCustomsSection42 => charge.goodsProhibitedByCustomsSection42
    (matchingEntries.map qualified).foldr Finding.or .ruledOut

/-- Modern Slavery Act 2015 Schedule 4 paragraphs 1–36C and 37.
    Principal-offence status is an input for the edition and charge.
    The final paragraph extends the exclusion to the specified ancillary offences. -/
def scheduleFourExclusion (isListed : Offence → Finding) : ScheduleFourCharge Offence → Finding
  | .principal offence | .attempt offence | .conspiracy offence
  | .aidingAbettingCounsellingOrProcuring offence => isListed offence
  | .seriousCrimeActEncouragingOrAssisting targets => (targets.map isListed).foldr Finding.or .ruledOut
  | .unresolved => .unverified

/-- Modern Slavery Act 2015 s. 45. The child route includes an objective
    comparator. For the adult route the compulsion can arise from another
    person or from circumstances. A qualifying act includes an omission. -/
def englandWalesDefence (day : PlainDate) (age : AgeAtAct)
    (scheduleFourExcluded : Finding) (facts : DefenceFacts) : Finding :=
  if compare day englandWalesStart == .lt then .ruledOut
  else
    let childMerits := facts.actDirectConsequenceOfVictimisation.and facts.reasonablePersonWouldDoAct
    let condition := match age with
      | .beforeAttainingEighteen => childMerits
      | .atAttainment | .afterAttainment => adultMerits facts
      | .unverified => .unverified
    scheduleFourExcluded.not.and condition

inductive DrugClass where
  | classA | classB | classC | unverified
deriving DecidableEq, Repr

inductive NorthernIrelandCharge where
  | misuseOfDrugsProduction (drugClass : DrugClass)
  | misuseOfDrugsPossession (drugClass : DrugClass)
  | misuseOfDrugsCannabisCultivation
  | immigrationRegistrationCard (paragraph : String)
  | forgeryOrCounterfeiting (sectionNumber : Nat)
  | asylumFalseRepresentation
  | falseIdentityDocumentWithImproperIntention
  | other
  | unresolved
deriving DecidableEq, Repr

inductive MaximumOnIndictment where
  | none | termMonths (months : Nat) | life | unverified
deriving DecidableEq, Repr

private def dateAllowsClassA (day : PlainDate) : Finding :=
  if compare day northernIrelandAmendmentStart == .lt then .ruledOut else .established

/-- The exceptions to s. 22(9). The amendments which add Class A to
    the two specified Misuse of Drugs Act 1971 entries start on 28 April 2022. -/
def northernIrelandException (day : PlainDate) : NorthernIrelandCharge → Finding
  | .misuseOfDrugsProduction .classA | .misuseOfDrugsPossession .classA => dateAllowsClassA day
  | .misuseOfDrugsProduction .classB | .misuseOfDrugsProduction .classC
  | .misuseOfDrugsPossession .classB | .misuseOfDrugsCannabisCultivation
  | .asylumFalseRepresentation | .falseIdentityDocumentWithImproperIntention => .established
  | .misuseOfDrugsPossession .classC | .other => .ruledOut
  | .misuseOfDrugsProduction .unverified =>
    if dateAllowsClassA day == .established then .established else .unverified
  | .misuseOfDrugsPossession .unverified | .unresolved => .unverified
  | .immigrationRegistrationCard paragraph =>
    if ["a", "b", "d", "e", "f", "g"].contains paragraph then .established else .ruledOut
  | .forgeryOrCounterfeiting sectionNumber =>
    if 1 ≤ sectionNumber && sectionNumber ≤ 4 then .established else .ruledOut

/-- Section 22(9) refers to the maximum sentence on indictment in the
    case of a person over 21. That maximum is an attribute of the charge
    and the applicable penalty provisions. -/
def northernIrelandExclusion (day : PlainDate) (charge : NorthernIrelandCharge)
    (maximumForPersonOver21 : MaximumOnIndictment) : Finding :=
  let sufficientlySerious := match maximumForPersonOver21 with
    | .none => Finding.ruledOut
    | .termMonths months => if 60 ≤ months then .established else .ruledOut
    | .life => .established
    | .unverified => .unverified
  sufficientlySerious.and (northernIrelandException day charge).not

/-- Human Trafficking and Exploitation (Criminal Justice and Support for
    Victims) Act (Northern Ireland) 2015 s. 22. For a child, subsection
    (6) requires the direct causal link to victimisation. -/
def northernIrelandDefence (day : PlainDate) (age : AgeAtAct)
    (reading : NorthernIrelandAgeReading) (charge : NorthernIrelandCharge)
    (maximumForPersonOver21 : MaximumOnIndictment) (facts : DefenceFacts) : Finding :=
  if compare day northernIrelandStart == .lt then .ruledOut
  else
    let child := (underEighteen age).and facts.actDirectConsequenceOfVictimisation
    let adult := (northernIrelandAdultAge reading age).and (adultMerits facts)
    (northernIrelandExclusion day charge maximumForPersonOver21).not.and (child.or adult)

/-- *R v MK* [2018] EWCA Crim 667, paras. 42–45. Once the elements
    have been raised by sufficient evidence, the prosecution must disprove
    at least one of them to the criminal standard. -/
def englandWalesDefenceFinding (routeAvailable everyElementRaisedByEvidence
    prosecutionDisprovedAnElementBeyondReasonableDoubt : Finding) : Finding :=
  routeAvailable.and (everyElementRaisedByEvidence.and
    prosecutionDisprovedAnElementBeyondReasonableDoubt.not)

/-- *R v MK*, para. 44. If the evidence puts age in issue, the
    defendant has the benefit of a reasonable doubt about adult age. -/
def benefitOfDoubtAboutAdultAge (agePutInIssue
    prosecutionProvedAdultAgeBeyondReasonableDoubt : Finding) : Finding :=
  agePutInIssue.and prosecutionProvedAdultAgeBeyondReasonableDoubt.not

inductive CriminalProceeding where
  | trial | leaveOrAppeal
deriving DecidableEq, Repr

/-- *Brecani* [2021] EWCA Crim 731 and *AAD* [2022] EWCA Crim 106.
    A conclusive-grounds decision tendered as proof of victim status is
    excluded at trial. On appeal, the Criminal Appeal Act 1968 s. 23
    decision about receiving fresh evidence is case specific. -/
def conclusiveGroundsDecisionEvidence (proceeding : CriminalProceeding)
    (receivedUnderSection23 : Finding) : Finding :=
  match proceeding with
  | .trial => .ruledOut
  | .leaveOrAppeal => receivedUnderSection23

structure ScotlandProsecutionFacts where
  sufficientEvidenceOfOffence : Finding
  victimStatusOnBalanceOfProbabilities : Finding
  adultCompelledToOffend : Finding
  compulsionDirectlyAttributableToVictimisation : Finding
  childOffendedInCourseOrAsConsequenceOfVictimisation : Finding
deriving DecidableEq, Repr

/-- Human Trafficking and Exploitation (Scotland) Act 2015 s. 8 and
    Lord Advocate's instructions paras. 17–19. The assessed day is the
    day of prosecutorial consideration under the in-force instructions.
    The finding concerns the presumption governing that decision. -/
def scotlandPresumption (assessmentDay : PlainDate) (age : AgeAtAct)
    (facts : ScotlandProsecutionFacts) : Finding :=
  if compare assessmentDay scotlandInstructionsStart == .lt then .ruledOut
  else if compare assessmentDay reviewedScottishInstructionsEdition == .lt then .unverified
  else
    let circumstances := match age with
      | .beforeAttainingEighteen => facts.childOffendedInCourseOrAsConsequenceOfVictimisation
      | .atAttainment | .afterAttainment => facts.adultCompelledToOffend.and
        facts.compulsionDirectlyAttributableToVictimisation
      | .unverified => .unverified
    facts.sufficientEvidenceOfOffence.and (facts.victimStatusOnBalanceOfProbabilities.and circumstances)

end UKLaw.Legislation.TraffickingDefences
