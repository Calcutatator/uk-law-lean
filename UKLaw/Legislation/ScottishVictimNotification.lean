import UKLaw.Legislation.ScottishVictimNotificationSources

namespace UKLaw.ScottishVictimNotification

open Std.Time ScottishVictimNotificationSources

inductive UseOfSection35 where
  | removeSection17Restriction
  | removeSection17ZARestriction
  | amendSection16Eligibility
deriving DecidableEq, Repr

/-- The March appointment includes section 35(1) only for the two repeals in
    subsections (3) and (4). The captured evidence supplies no appointment for
    the separate change to the eligibility wording in section 16. -/
def checkedAppointment : UseOfSection35 → Assessment PlainDate
  | .removeSection17Restriction | .removeSection17ZARestriction => .established repealDay
  | .amendSection16Eligibility => .needsEvidence .appointment

inductive NotificationProvision where
  | victimSection17
  | supporterSection17ZA
deriving DecidableEq, Repr

structure ReleaseFacts where
  releaseOnCompassionateGrounds : Finding
  victimEntitlementArisesUnderSection16FourA : Finding

def removedExclusion : NotificationProvision → String
  | .victimSection17 => "section/17/12/b"
  | .supporterSection17ZA => "section/17ZA/5/b"

/-- In the captured law before the two repeals, both paragraphs (b) exclude this route under section
    16(4)(a). Each paragraph (a) concerning compassionate release remains in the
    checked revised edition. Other conditions for receiving information remain
    part of the wider statutory scheme. -/
def excludedByTheseParagraphs (day : PlainDate) (facts : ReleaseFacts) : Finding :=
  if (compare day repealDay).isLT then
    facts.releaseOnCompassionateGrounds.or facts.victimEntitlementArisesUnderSection16FourA
  else facts.releaseOnCompassionateGrounds

theorem marchAppointmentsAreLimitedToTheTwoRepeals :
    checkedAppointment .removeSection17Restriction = .established repealDay ∧
    checkedAppointment .removeSection17ZARestriction = .established repealDay ∧
    checkedAppointment .amendSection16Eligibility = .needsEvidence .appointment ∧
    (compare repealDay checkedDay).isLE = true := by
  decide +kernel

theorem theTwoRepealsPreserveTheCompassionateReleaseExclusions :
    removedExclusion .victimSection17 = "section/17/12/b" ∧
    removedExclusion .supporterSection17ZA = "section/17ZA/5/b" ∧
    excludedByTheseParagraphs (repealDay.addDays (-1)) ⟨.ruledOut, .established⟩ = .established ∧
    excludedByTheseParagraphs repealDay ⟨.ruledOut, .established⟩ = .ruledOut ∧
    excludedByTheseParagraphs checkedDay ⟨.established, .ruledOut⟩ = .established ∧
    excludedByTheseParagraphs checkedDay ⟨.unverified, .established⟩ = .unverified := by
  decide +kernel

end UKLaw.ScottishVictimNotification
