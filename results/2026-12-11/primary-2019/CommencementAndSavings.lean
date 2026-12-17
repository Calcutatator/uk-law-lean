import UKLaw.Legislation.WelshOmbudsman
import UKLaw.Legislation.WelshInterpretationCommencement
import UKLaw.Legislation.ScottishEqualProtection
import UKLaw.Legislation.NorthernIrelandExecutiveFormation2019

open Std.Time UKLaw

section Ombudsman
open WelshOmbudsman
private def transition : PlainDate := ⟨2019, 7, 23, by decide +kernel⟩

example : sectionStart 76 = some transition ∧
    sectionStart 77 = some ⟨2019, 5, 22, by decide +kernel⟩ ∧ sectionStart 82 = some assentDay := by decide +kernel

example : previousActSurvivesForInvestigation (transition.addDays (-1)) .established .ruledOut = .established ∧
    previousActSurvivesForInvestigation (transition.addDays (-1)) .established .established = .ruledOut ∧
    previousActSurvivesForInvestigation transition .ruledOut .ruledOut = .ruledOut ∧
    exceptedFromRepeal .subordinateLegislationMadeUnderPreviousAct = true := by decide +kernel

example : directComplaintOnTime transition (transition.addMonthsClip 12 |>.addDays (-1)) = true ∧
    directComplaintOnTime transition (transition.addMonthsClip 12) = false ∧
    referredComplaintOnTime transition (transition.addMonthsClip 11) (transition.addMonthsClip 22) = true ∧
    referredComplaintOnTime transition (transition.addMonthsClip 12) (transition.addMonthsClip 13) = false := by decide +kernel

example : proceduralRequirementsAllow .ruledOut .established = .established ∧
    section13Allows .established .ruledOut .established .established .ruledOut = .ruledOut ∧
    section13Allows .established .established .ruledOut .ruledOut .established = .established ∧
    mustPublishDraftCriteria 39 .ruledOut = .ruledOut ∧
    mustPublishDraftCriteria 40 .established = .ruledOut ∧
    mustPublishDraftCriteria 40 .ruledOut = .established := by decide +kernel

private def professionalCase : OwnInitiativeFacts :=
  ⟨.established, .established, .ruledOut, .established, .established, .established, .established⟩

example : ownInitiativeConditions professionalCase = .established ∧
    ownInitiativeConditions { professionalCase with professionalMeritsWithinSection15 := .ruledOut } = .ruledOut ∧
    ownInitiativeConditions { professionalCase with appropriateConsultationCompleted := .unverified } = .unverified := by decide +kernel
end Ombudsman

section WelshInterpretation
open WelshInterpretationCommencement
private def early : PlainDate := ⟨2019, 9, 11, by decide +kernel⟩
private def full : PlainDate := ⟨2020, 1, 1, by decide +kernel⟩

example : commencement .part1Or3Or4 = early ∧ commencement .definitionAmendmentPowers = early ∧
    commencement .part2ApplicationToThisAct = early ∧ commencement .otherPart2Application = full ∧
    appliesToOtherWelshLegislation (full.addDays (-1)) = false ∧ appliesToOtherWelshLegislation full = true := by decide +kernel
end WelshInterpretation

section Scotland
open ScottishEqualProtection
private def change : PlainDate := ⟨2020, 11, 7, by decide +kernel⟩

example : preparatoryStart = ⟨2019, 11, 8, by decide +kernel⟩ ∧ remainingStart = change ∧
    abolitionApplies change = true ∧ priorLawSaved (change.addDays (-1)) .established = .established ∧
    priorLawSaved change .established = .ruledOut := by decide +kernel
end Scotland

section NorthernIreland
open NorthernIrelandExecutiveFormation2019

example : cutoff = ⟨2019, 10, 21, by decide +kernel⟩ ∧
    specialSectionsStart .ruledOut = .established ⟨2019, 10, 22, by decide +kernel⟩ ∧
    specialSectionsStart .established = .outsideRule ∧
    specialSectionsStart .unverified = .needsEvidence .applicableRegime := by decide +kernel
end NorthernIreland
