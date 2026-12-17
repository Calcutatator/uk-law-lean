import UKLaw.Evidence
import UKLaw.Legislation.AssimilatedLaw

namespace UKLaw.SentencingCommencement

open Std.Time

def appointedDay : PlainDate := ⟨2020, 12, 1, by decide +kernel⟩

inductive CommencementScope where
  | ordinary
  | withdrawalAmendments
  | otherSchedule22Amendments
  | schedule26Amendments
  | postponedSchedule28Repeal
deriving DecidableEq, Repr

/-- Sentencing Act 2020 ss. 416–418 as amended by S.I. 2020/1236. The
    scopes without a general date retain their separate commencement rules. -/
def commencement : CommencementScope → Option CivilInstant
  | .ordinary => some (.beginningOfDay appointedDay)
  | .withdrawalAmendments => some AssimilatedLaw.ipCompletion
  | .otherSchedule22Amendments | .schedule26Amendments | .postponedSchedule28Repeal => none

inductive Regime where
  | correspondingPriorLaw
  | sentencingCode
deriving DecidableEq, Repr

/-- Section 2 uses the conviction for the offence being dealt with. In
    particular, a later requirement to treat the person as newly convicted
    leaves the regime for an earlier conviction in place. -/
def regimeForConviction (day : PlainDate) : Regime :=
  if compare day appointedDay == .lt then .correspondingPriorLaw else .sentencingCode

structure PreConsolidationCase where
  conviction : PlainDate
  trigger : CivilInstant
  transition : CivilInstant
  dependsOnTriggerTime : Finding
  qualifyingRepealedProvision : Finding
  wouldIncreaseMaximumDetention : Finding
  wouldIncreaseMaximumFine : Finding
  exceptionApplies : Finding
deriving Repr

/-- Pre-consolidation Amendments Act 2020 s. 1. This reads the temporal
    adjustment for a qualifying provision, subject to the offence-specific
    exceptions in Schedule 1 and regulations and the maximum penalty limits. -/
def readsTransitionBeforeTrigger (facts : PreConsolidationCase) : Finding :=
  if regimeForConviction facts.conviction == .correspondingPriorLaw ||
      compare facts.trigger facts.transition != .lt then .ruledOut
  else facts.dependsOnTriggerTime.and (facts.qualifyingRepealedProvision.and
    (facts.wouldIncreaseMaximumDetention.or (facts.wouldIncreaseMaximumFine.or facts.exceptionApplies)).not)

inductive SuspendedOrderCommittal where
  | criminalJusticeActSchedule12Paragraph11
  | sentencingCodeSchedule16Paragraph11
deriving DecidableEq, Repr

inductive OtherOffenceCommittal where
  | powersOfCriminalCourtsSection6
  | sentencingCodeSection20
deriving DecidableEq, Repr

structure PairedCommittal where
  breachAuthority : SuspendedOrderCommittal
  otherOffenceAuthority : OtherOffenceCommittal
deriving DecidableEq, Repr

/-- R v Jex [2021] EWCA Crim 1708 [26]–[39] reads the equivalent old and
    new powers together. Each conviction supplies the regime for its own
    offence. The caller establishes the jurisdictional facts for committal. -/
def pairedCommittal (orderConviction otherConviction : PlainDate) : PairedCommittal :=
  let breach := match regimeForConviction orderConviction with
    | .correspondingPriorLaw => .criminalJusticeActSchedule12Paragraph11
    | .sentencingCode => .sentencingCodeSchedule16Paragraph11
  let other := match regimeForConviction otherConviction with
    | .correspondingPriorLaw => .powersOfCriminalCourtsSection6
    | .sentencingCode => .sentencingCodeSection20
  ⟨breach, other⟩

/-- S.I. 2022/500 reg. 4 commenced Schedule 22 para. 24 for either-way
    offences. That paragraph was omitted on the commencement of the relevant
    provision of the Judicial Review and Courts Act 2022. -/
def schedule22Paragraph24InForce (day : PlainDate) (triableEitherWay : Finding) : Finding :=
  let start : PlainDate := ⟨2022, 5, 2, by decide +kernel⟩
  let endDay : PlainDate := ⟨2022, 7, 14, by decide +kernel⟩
  if compare day start == .lt || compare day endDay != .lt then .ruledOut else triableEitherWay

end UKLaw.SentencingCommencement
