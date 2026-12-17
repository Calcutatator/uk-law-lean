import UKLaw.Interpretation.Commencement
import UKLaw.Interpretation.ProvisionForce
import UKLaw.Legislation.ProvisionForceSources

namespace UKLaw.Legislation.Dissolution

open Std.Time
open Interpretation Interpretation.ProvisionForce Interpretation.AppointedCommencement
open ProvisionForceSources

def scheduleOmission : CivilInstant :=
  .beginningOfDay (retainedEULawActAssent.addMonthsClip 2)

/-- The 2022 Act Schedule initially contained 35 paragraphs. The Retained
    EU Law (Revocation and Reform) Act 2023 ss. 18(5)(d) and 22(2) omit
    paragraphs 27–31 and the heading before paragraph 27. The extent of an
    amendment follows the affected provision under the 2022 Act s. 6(2). -/
def originalScheduleStatus (paragraph : Fin 35) (amendmentExtent : List Territory)
    (territory : Territory) (instant : CivilInstant) : Assessment ProvisionForce.Status :=
  let number := paragraph.val + 1
  let endings : List TerritorialEnding :=
    if 27 ≤ number && number ≤ 31 then [⟨scheduleOmission, amendmentExtent⟩] else []
  (Period.mk (.beginningOfDay dissolutionAssent) amendmentExtent endings
    (.beginningOfDay reviewDay)).statusAt territory instant

/-- The 2011 Act s. 7(2) and the 2022 Act ss. 1 and 6(3). A source review
    of the scheduled amendments and savings is separate from this whole-Act
    period. -/
def fixedTermStatus (territory : Territory) (instant : CivilInstant) : Assessment ProvisionForce.Status :=
  let extent := ProvisionVersions.territories
  let repeal := TerritorialEnding.mk (.beginningOfDay dissolutionAssent) extent
  (commencement1978 .parliamentAct (some fixedTermAssent) (.specifiedDay fixedTermAssent)).andThen
    fun commencement => (Period.mk commencement extent [repeal] (.beginningOfDay reviewDay)).statusAt territory instant

/-- Section 5(2) concerns an amendment or repeal actually made by the
    Schedule. Its protection is against the effect of this repeal. -/
def scheduleEffectPreserved (instant : CivilInstant) (madeBySchedule : Finding) : Assessment Unit :=
  if compare instant (.beginningOfDay dissolutionAssent) == .lt then .outsideRule
  else match madeBySchedule with
  | .established => .established ()
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter

/-- Section 2(1) restores the relevant pre-2011 prerogative powers. Section
    2(2) includes writs for Lords summons and parliamentary elections within
    the powers relating to the calling of a new Parliament. -/
def prerogativeRevived (instant : CivilInstant) (relevantFormerPower : Finding) : Assessment Unit :=
  if compare instant (.beginningOfDay dissolutionAssent) == .lt then .outsideRule
  else match relevantFormerPower with
  | .established => .established ()
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .predecessorAuthority

inductive ReviewQuestion where
  | exercise
  | purportedExercise
  | decision
  | purportedDecision
  | limitsOrExtent
  | other

/-- Section 3 describes the questions that a court or tribunal may not ask
    about the powers referred to in section 2. -/
def judicialQuestionExcluded (instant : CivilInstant) (relatesToRevivedPower : Finding)
    (question : ReviewQuestion) : Assessment Unit :=
  match question with
  | .other => .outsideRule
  | _ => prerogativeRevived instant relatesToRevivedPower

inductive EarlierDissolution where
  | at (instant : CivilInstant)
  | ruledOut
  | unverified

/-- Section 4 fixes the beginning of the fifth-anniversary day. The
    calendar convention for a meeting on 29 February needs separate proof. -/
def fifthAnniversary (firstMeeting : PlainDate) : Assessment CivilInstant :=
  let anniversary := firstMeeting.addYearsClip 5
  if anniversary.day == firstMeeting.day then .established (.beginningOfDay anniversary)
  else .needsEvidence .anniversaryDate

def automaticDissolution (firstMeeting : PlainDate) (earlier : EarlierDissolution) : Assessment CivilInstant :=
  (fifthAnniversary firstMeeting).andThen fun limit =>
    if compare limit (.beginningOfDay dissolutionAssent) == .lt then .outsideRule
    else match earlier with
    | .at instant => if compare instant limit == .lt then .displaced else .established limit
    | .ruledOut => .established limit
    | .unverified => .needsEvidence .earlierDissolution

theorem fixedTermRuleChangesOnTheRepealDay :
    fixedTermStatus .england (.beginningOfDay (dissolutionAssent.addDays (-1))) = .established .operative ∧
    fixedTermStatus .england (.beginningOfDay dissolutionAssent) = .established .ended ∧
    scheduleEffectPreserved (.beginningOfDay dissolutionAssent) .established = .established () := by
  decide +kernel

theorem the2023OmissionChangesExactlyFiveParagraphs :
    scheduleOmission = .beginningOfDay ⟨2023, 8, 29, by decide +kernel⟩ ∧
    ((List.finRange 35).filterMap fun paragraph =>
      if originalScheduleStatus paragraph [.england] .england scheduleOmission == .established .ended
      then some (paragraph.val + 1) else none) = [27, 28, 29, 30, 31] := by
  decide +kernel

theorem fifthAnniversaryOfThe2024FirstMeeting :
    fifthAnniversary firstMeeting2024 = .established (.beginningOfDay ⟨2029, 7, 9, by decide +kernel⟩) ∧
    automaticDissolution firstMeeting2024 .unverified = .needsEvidence .earlierDissolution := by
  decide +kernel

theorem anEarlierDissolutionDisplacesTheAutomaticRule :
    automaticDissolution firstMeeting2024 (.at (.beginningOfDay ⟨2029, 7, 8, by decide +kernel⟩)) = .displaced ∧
    automaticDissolution firstMeeting2024 (.at (.beginningOfDay ⟨2029, 7, 9, by decide +kernel⟩)) =
      .established (.beginningOfDay ⟨2029, 7, 9, by decide +kernel⟩) := by
  decide +kernel

end UKLaw.Legislation.Dissolution
