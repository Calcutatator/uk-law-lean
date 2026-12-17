import UKLaw.Legislation.AppointmentTransitions

namespace UKLaw.AppointmentTransitionTests

open Std.Time AppointmentTransitions AppointmentTransitionSources
open Interpretation.AppointedCommencement RecoveredAppointments

theorem petitionAndIndictmentCutoffsAreDifferent :
    let b : PlainDate := ⟨2027, 4, 1, by decide +kernel⟩
    let m : PlainDate := ⟨2026, 3, 30, by decide +kernel⟩
    let d : PlainDate := ⟨2026, 12, 30, by decide +kernel⟩
    witnessAppointment .established (.petition [m.addDays (-1)]) (some b) = [] ∧
    witnessAppointment .established (.petition [m]) (some b) = [.date m .ordinary] ∧
    witnessAppointment .established (.indictmentWithoutPetition [d.addDays (-1)]) (some b) = [] ∧
    witnessAppointment .established (.indictmentWithoutPetition [d]) (some b) = [.date m .ordinary] ∧
    witnessAppointment .established (.indictmentWithoutPetition [d]) (some d) = [] ∧
    witnessAppointment .established .unverified (some b) = [.needsCondition] := by
  decide +kernel

theorem witnessAgeUsesTheEarliestAppearance :
    let first : PlainDate := ⟨2026, 3, 29, by decide +kernel⟩
    let later : PlainDate := ⟨2026, 3, 30, by decide +kernel⟩
    witnessAppointment .established (.petition [later, first]) (some later) = [.date later .ordinary] := by
  decide +kernel

theorem welshEducationDutiesDoNotStartThroughTheInterpretationClause :
    let april : PlainDate := ⟨2026, 4, 1, by decide +kernel⟩
    let institute : PlainDate := ⟨2027, 8, 1, by decide +kernel⟩
    let ordinary : Context := ⟨none, [("interpretation under section 37(e) only", .ruledOut)]⟩
    let forInterpretation : Context := ⟨none, [("interpretation under section 37(e) only", .established)]⟩
    forProvision "wsi/2026/78" "section/8" ordinary = [] ∧
    forProvision "wsi/2026/78" "section/8" forInterpretation = [.date april .ordinary] ∧
    forProvision "wsi/2026/78" "section/28/1/a" ordinary = [.date april .ordinary] ∧
    forProvision "wsi/2026/78" "section/28/1/b" ordinary = [.date institute .ordinary] := by
  decide +kernel

theorem qualifyingDraftStrategyAppliesOnlyDuringTheTransition :
    let day : PlainDate := ⟨2026, 4, 1, by decide +kernel⟩
    draftWelshStrategy (day.addDays (-1)) .ruledOut .established .established = .beforeStart ∧
    draftWelshStrategy day .ruledOut .established .established = .selectedUse ∧
    draftWelshStrategy day .unverified .established .established = .needsEvidence ∧
    draftWelshStrategy day .established .established .established = .ended := by
  decide +kernel

theorem landCommissionerFunctionsAndTemporaryEligibilityHaveSeparateScopes :
    let day : PlainDate := ⟨2027, 2, 1, by decide +kernel⟩
    let noFacts : Context := ⟨none, []⟩
    forProvision "ssi/2026/368" "section/7/11/inserted-section/38A/a" noFacts = [] ∧
    forProvision "ssi/2026/368" "section/7/11/inserted-section/38A/b" noFacts = [] ∧
    forProvision "ssi/2026/368" "section/7/11/inserted-section/38A/c" noFacts = [.date day .ordinary] ∧
    landForCommissionerEligibility day .ruledOut .established .established = .selectedUse ∧
    landForCommissionerEligibility day .ruledOut .established .ruledOut = .outsideSelectedUse ∧
    landForCommissionerEligibility day .established .established .established = .ended := by
  decide +kernel

theorem armedForcesApplicationsAndScheduleExceptionsFollowDifferentRules :
    let april : PlainDate := ⟨2026, 4, 1, by decide +kernel⟩
    let nov : PlainDate := ⟨2026, 11, 3, by decide +kernel⟩
    let area : Context := ⟨some .england, []⟩
    forProvision "uksi/2026/14" "schedule/2/paragraph/22" area = [] ∧
    forProvision "uksi/2026/1067" "schedule/2/paragraph/22" area = [.date nov .remainder] ∧
    forcesApplicationTreatedAsMadeToCommissioner april (april.addDays (-1)) .established = .established ∧
    forcesApplicationTreatedAsMadeToCommissioner april april .established = .ruledOut ∧
    forcesReinvestigationBar .established .established .unverified = .unverified ∧
    forcesReinvestigationBar .established .established .ruledOut = .established := by
  decide +kernel

theorem schoolSupportStaffRegulationPowersStartBeforeOtherPurposes :
    let early : PlainDate := ⟨2026, 12, 9, by decide +kernel⟩
    let late : PlainDate := ⟨2027, 1, 4, by decide +kernel⟩
    let making := "making Education Act 2002 regulations under Part 8A including Schedule 12A"
    forProvision "uksi/2026/1293" "section/38" ⟨none, [(making, .established)]⟩ = [.date early .ordinary] ∧
    forProvision "uksi/2026/1293" "section/38" ⟨none, [(making, .ruledOut)]⟩ = [.date late .ordinary] ∧
    forProvision "uksi/2026/1293" "section/38" ⟨none, []⟩ = [.needsCondition, .needsCondition] := by
  decide +kernel

theorem theRemainderOrdersPreserveEarlierStarts :
    let june : PlainDate := ⟨2026, 6, 29, by decide +kernel⟩
    let jan : PlainDate := ⟨2027, 1, 7, by decide +kernel⟩
    let prevJan : PlainDate := ⟨2026, 1, 6, by decide +kernel⟩
    let newJan : PlainDate := ⟨2027, 1, 1, by decide +kernel⟩
    youthDiversionEarlier "section/219" .england = .partlyAppointed ∧
    youthDiversionEarlier "section/219/3" .england = .appointed june ∧
    youthDiversionEarlier "section/219/2" .england = .outsideEarlierOrder ∧
    youthDiversionEarlier "section/229" .wales = .appointed june ∧
    forProvision "uksi/2026/1297" "section/229" ⟨some .wales, []⟩ = [.date jan .remainder] ∧
    forProvision "uksi/2026/1297" "section/229" ⟨some .scotland, []⟩ = [] ∧
    tradeUnionRightsEarlier "section/58/2" .makingSection136ARegulations = .appointed prevJan ∧
    tradeUnionRightsEarlier "section/58/2" .other = .outsideEarlierOrder ∧
    forProvision "uksi/2026/1293" "section/58" ⟨none, []⟩ = [.date newJan .remainder] := by
  decide +kernel

theorem railwayCorrectionAndTransitionCutoff :
    let cutoff : PlainDate := ⟨2026, 10, 1, by decide +kernel⟩
    railwayTimingAfterSpecifiedDeletion = railwayAfterOmission ∧
    tribunalScheduleTwelveTiming (cutoff.addDays (-1)) = false ∧
    tribunalScheduleTwelveTiming cutoff = true := by
  decide +kernel

end UKLaw.AppointmentTransitionTests
