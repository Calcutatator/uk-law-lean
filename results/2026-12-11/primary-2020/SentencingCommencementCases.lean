import UKLaw.Legislation.SentencingCommencement

open Std.Time UKLaw UKLaw.SentencingCommencement

private def ordinaryDay : PlainDate := ⟨2020, 12, 1, by decide +kernel⟩
private def ipCompletion : CivilInstant := ⟨⟨2020, 12, 31, by decide +kernel⟩, 23 * 60 * 60⟩
private def limitStart : PlainDate := ⟨2022, 5, 2, by decide +kernel⟩
private def limitEnd : PlainDate := ⟨2022, 7, 14, by decide +kernel⟩

example : commencement .ordinary = some (.beginningOfDay ordinaryDay) ∧
    commencement .withdrawalAmendments = some ipCompletion ∧
    commencement .otherSchedule22Amendments = none ∧ commencement .schedule26Amendments = none ∧
    commencement .postponedSchedule28Repeal = none := by decide +kernel

example : regimeForConviction ordinaryDay = .sentencingCode ∧
    regimeForConviction (ordinaryDay.addDays (-1)) = .correspondingPriorLaw := by decide +kernel

private def preConsolidation : PreConsolidationCase :=
  ⟨ordinaryDay, .beginningOfDay (ordinaryDay.addDays (-2)), .beginningOfDay (ordinaryDay.addDays (-1)),
    .established, .established, .ruledOut, .ruledOut, .ruledOut⟩

example : readsTransitionBeforeTrigger preConsolidation = .established ∧
    readsTransitionBeforeTrigger { preConsolidation with wouldIncreaseMaximumFine := .established } = .ruledOut ∧
    readsTransitionBeforeTrigger { preConsolidation with wouldIncreaseMaximumDetention := .established } = .ruledOut ∧
    readsTransitionBeforeTrigger { preConsolidation with exceptionApplies := .unverified } = .unverified ∧
    readsTransitionBeforeTrigger { preConsolidation with conviction := ordinaryDay.addDays (-1) } = .ruledOut := by decide +kernel

-- Jex: the conviction underlying the suspended order preceded the cutover.
example : pairedCommittal (ordinaryDay.addDays (-1)) (ordinaryDay.addDays 1) =
    ⟨.criminalJusticeActSchedule12Paragraph11, .sentencingCodeSection20⟩ ∧
    pairedCommittal ordinaryDay (ordinaryDay.addDays (-1)) =
      ⟨.sentencingCodeSchedule16Paragraph11, .powersOfCriminalCourtsSection6⟩ := by decide +kernel

example : schedule22Paragraph24InForce (limitStart.addDays (-1)) .established = .ruledOut ∧
    schedule22Paragraph24InForce limitStart .established = .established ∧
    schedule22Paragraph24InForce limitStart .ruledOut = .ruledOut ∧
    schedule22Paragraph24InForce (limitEnd.addDays (-1)) .established = .established ∧
    schedule22Paragraph24InForce limitEnd .established = .ruledOut := by decide +kernel
