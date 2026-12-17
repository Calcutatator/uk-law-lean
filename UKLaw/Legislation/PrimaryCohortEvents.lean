import UKLaw.Legislation.HolidayPayClaims

namespace UKLaw.PrimaryCohortEvents

open Std.Time

namespace WelshPlanning

/-- Legislation (Procedure, Publication and Repeals) (Wales) Act 2025 s. 9(2)
    and (3). The linked amendment starts at the general date or the later
    commencement of the equivalent Levelling-up and Regeneration Act amendment. -/
def amendmentDay (assent : PlainDate) (linkedStart : Option PlainDate) : Assessment PlainDate :=
  let ordinaryDay := (HolidayPayClaims.lastDayBeginningWith assent 2).addDays 1
  match linkedStart with
  | none => .needsEvidence .appointment
  | some day => .established (if compare ordinaryDay day == .lt then day else ordinaryDay)

theorem theLinkedAmendmentCanStartAfterTheRestOfTheParagraph :
    amendmentDay ⟨2025, 7, 10, by decide +kernel⟩ (some ⟨2026, 3, 25, by decide +kernel⟩) =
      .established ⟨2026, 3, 25, by decide +kernel⟩ ∧
    amendmentDay ⟨2025, 7, 10, by decide +kernel⟩ (some ⟨2025, 8, 1, by decide +kernel⟩) =
      .established ⟨2025, 9, 10, by decide +kernel⟩ ∧
    amendmentDay ⟨2025, 7, 10, by decide +kernel⟩ none = .needsEvidence .appointment := by decide +kernel

end WelshPlanning

namespace GeneralCemetery

inductive Provision where
  | ordinary
  | registrationSection
  | scheduleOnePartOne
  | scheduleTwoPartOneRemainder
  | oldByelawPowerRepeal
  | oldNuisanceOffencesRepeal
deriving DecidableEq, Repr

structure EventEvidence where
  part33Registration : Option PlainDate := none
  firstSection14Byelaws : Option PlainDate := none
deriving Repr

def commencementDay (assent : PlainDate) (context : EventEvidence) : Provision → Assessment PlainDate
  | .ordinary => .established (assent.addDays 28)
  | .registrationSection | .scheduleOnePartOne | .scheduleTwoPartOneRemainder =>
    match context.part33Registration with
    | some day => .established day
    | none => .needsEvidence .legislativeIdentity
  | .oldByelawPowerRepeal | .oldNuisanceOffencesRepeal =>
    match context.firstSection14Byelaws with
    | some day => .established day
    | none => .needsEvidence .instrumentAuthority

inductive Confirmation where
  | confirmed (day : PlainDate) (fixedDay : Option PlainDate)
  | refused
  | unresolved
deriving Repr

/-- Section 15(2) and (6). Evidence of confirmation and any fixed date
    concerns a byelaw made under section 14 and submitted under section 15.
    In the default period from confirmation, the corresponding date is
    the last day of the period under the ordinary calendar-month rule. -/
def confirmedByelawDay : Confirmation → Assessment PlainDate
  | .refused => .outsideRule
  | .unresolved => .needsEvidence .instrumentAuthority
  | .confirmed confirmation (some fixed) =>
    if compare fixed confirmation == .lt then .needsEvidence .conflictingRules else .established fixed
  | .confirmed confirmation none =>
    .established ((confirmation.addMonthsClip 1).addDays 1)

theorem theCompanyAndByelawTriggersAreIndependent :
    commencementDay ⟨2025, 10, 27, by decide +kernel⟩ {} .ordinary =
      .established ⟨2025, 11, 24, by decide +kernel⟩ ∧
    commencementDay ⟨2025, 10, 27, by decide +kernel⟩ { part33Registration := some ⟨2026, 11, 1, by decide +kernel⟩ }
      .oldByelawPowerRepeal = .needsEvidence .instrumentAuthority ∧
    commencementDay ⟨2025, 10, 27, by decide +kernel⟩ { firstSection14Byelaws := some ⟨2026, 11, 1, by decide +kernel⟩ }
      .scheduleTwoPartOneRemainder = .needsEvidence .legislativeIdentity := by decide +kernel

theorem confirmationMakesTheFixedAndDefaultDatesDistinct :
    confirmedByelawDay (.confirmed ⟨2026, 11, 5, by decide +kernel⟩ none) =
      .established ⟨2026, 12, 6, by decide +kernel⟩ ∧
    confirmedByelawDay (.confirmed ⟨2026, 11, 5, by decide +kernel⟩ (some ⟨2026, 11, 9, by decide +kernel⟩)) =
      .established ⟨2026, 11, 9, by decide +kernel⟩ ∧
    confirmedByelawDay .refused = .outsideRule := by decide +kernel

end GeneralCemetery

end UKLaw.PrimaryCohortEvents
