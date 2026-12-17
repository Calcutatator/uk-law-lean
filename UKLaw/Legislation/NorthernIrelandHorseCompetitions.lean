import UKLaw.Legislation.ExitDayCommencement
import UKLaw.Interpretation.Commencement
import UKLaw.Evidence

namespace UKLaw.Legislation.NorthernIrelandHorseCompetitions

open Std.Time Interpretation ExitDayCommencement

def originalStart : PlainDate := ⟨1993, 1, 1, by decide +kernel⟩
def prizeMoneyAmendmentDay : PlainDate := ⟨2020, 12, 31, by decide +kernel⟩
def memberStateAmendmentMade : PlainDate := ⟨2019, 2, 21, by decide +kernel⟩

def prizeMoneyAmendmentStart : Assessment CivilInstant :=
  commencementFor .northernIrelandInstrument .established none (.specifiedDay prizeMoneyAmendmentDay)

def memberStateAmendmentStart : Assessment Boundary :=
  (readReference ⟨.exitDay, .on⟩ (madeBeforeExit memberStateAmendmentMade) .ruledOut).map
    ExitReference.boundary

/-- The Assembly's examiner traced two published identifiers to one
    registration event and identified the number laid before the Assembly. -/
def numberLaidForRegistration : Nat → Option Nat
  | 328 | 329 => some 328
  | _ => none

structure CompetitionEvidence where
  equineCompetitionInNorthernIreland : Finding
  reservedForBreedImprovement : Finding
  regionalCompetitionSelectingHorses : Finding
  historicOrTraditionalEvent : Finding
deriving DecidableEq, Repr

def CompetitionEvidence.exception (f : CompetitionEvidence) : Finding :=
  f.reservedForBreedImprovement.or (f.regionalCompetitionSelectingHorses.or f.historicOrTraditionalEvent)

/-- Regulation 3(2) excludes the three listed categories from the duties
    in regulations 4 and 5. The 2020 instrument preserves this exclusion. -/
def competitionDutiesApply (day : PlainDate) (competition : CompetitionEvidence) : Finding :=
  if compare day originalStart == .lt then .ruledOut
  else competition.equineCompetitionInNorthernIreland.and competition.exception.not

def memberStateMeansAny (instant : CivilInstant) : Assessment Bool :=
  memberStateAmendmentStart.andThen fun boundary =>
    match boundary with
    | .at start => .established (compare instant start != .lt)
    | _ => .needsEvidence .commencementText

/-- The source of registration or origin is a fact about the horse.
    The instant selects the former 'another' or the amended 'any' wording. -/
def protectedMemberStateHorse (instant : CivilInstant) (registeredOrOriginatingInFormerCategory
    registeredOrOriginatingInAnyMemberState : Finding) : Finding :=
  match memberStateMeansAny instant with
  | .established true => registeredOrOriginatingInAnyMemberState
  | .established false => registeredOrOriginatingInFormerCategory
  | _ => .unverified

/-- Regulation 4 protects the comparison between UK horses and horses
    registered or originating in the relevant Member State category. -/
def mustApplyNonDiscriminationRule (instant : CivilInstant) (competition : CompetitionEvidence)
    (comparedWithUKHorse formerCategory anyMemberState : Finding) : Finding :=
  (competitionDutiesApply instant.day competition).and
    (comparedWithUKHorse.and (protectedMemberStateHorse instant formerCategory anyMemberState))

/-- Regulation 5 requires the organiser to communicate the grounds in
    writing to the owner or the owner's authorised representative. -/
def mustGiveWrittenRefusalReasons (instant : CivilInstant) (competition : CompetitionEvidence)
    (horseRefusedEntry formerCategory anyMemberState : Finding) : Finding :=
  (competitionDutiesApply instant.day competition).and
    (horseRefusedEntry.and (protectedMemberStateHorse instant formerCategory anyMemberState))

structure PrizeMoneyEvidence where
  exercisedByDepartment : Finding
  throughBodyRecognisedForThisPurpose : Finding
  forSafeguardDevelopmentAndImprovementOfBreeding : Finding
deriving DecidableEq, Repr

/-- Regulation 6 as inserted by S.R. 2020/328. The cap is 20% of the
    relevant prize money or profits. The amount is expressed in basis points. -/
def checkedReservationConditions (day : PlainDate) (competition : CompetitionEvidence)
    (facts : PrizeMoneyEvidence) (basisPoints : Nat) : Finding :=
  if compare day prizeMoneyAmendmentDay == .lt || basisPoints > 2000 then .ruledOut
  else competition.equineCompetitionInNorthernIreland.and (competition.exception.and
    (facts.exercisedByDepartment.and (facts.throughBodyRecognisedForThisPurpose.and
      facts.forSafeguardDevelopmentAndImprovementOfBreeding)))

end UKLaw.Legislation.NorthernIrelandHorseCompetitions
