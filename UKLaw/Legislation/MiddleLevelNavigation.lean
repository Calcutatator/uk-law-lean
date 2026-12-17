import UKLaw.Legislation.PrimaryCohortEvents

namespace UKLaw.MiddleLevelNavigation

open Std.Time
open UKLaw.PrimaryCohortEvents.GeneralCemetery (Confirmation confirmedByelawDay)

def assentDay : PlainDate := ⟨2018, 11, 1, by decide +kernel⟩

/-- Section 1 commences the 2018 Act at the end of 28 days beginning with assent. -/
def actStart : PlainDate := assentDay.addDays 28

/-- The general delay stated in byelaw 1(i). The safety provisions in
    byelaw 7(i)–(iv) require a direction under byelaw 1(ii). -/
def printedOrdinaryStart (confirmationDay : PlainDate) : PlainDate :=
  confirmationDay.addDays 28

/-- Section 11(9) of the Act applies section 236 of the 1972 Act.
    The confirmation can itself supply a date. Where the copy of the
    confirmation supplies no calendar date, the stated byelaw rule and
    the statutory fallback require their own applicable-rule evidence. -/
def ordinaryStart (confirmation : Confirmation) (printedRuleApplies : Finding) : Assessment PlainDate :=
  match confirmation with
  | .confirmed day none =>
    match printedRuleApplies with
    | .established => .established (printedOrdinaryStart day)
    | .ruledOut => confirmedByelawDay confirmation
    | .unverified => .needsEvidence .commencementText
  | _ => confirmedByelawDay confirmation

/-- Byelaw 1(ii) allows different directions for the first four
    paragraphs of byelaw 7, with a minimum year from confirmation. -/
def directedSafetyStart (confirmed : Option PlainDate) (direction : Option PlainDate) : Assessment PlainDate :=
  match confirmed, direction with
  | none, _ => .needsEvidence .instrumentAuthority
  | some _, none => .needsEvidence .appointment
  | some confirmation, some day =>
    if compare day (confirmation.addMonthsClip 12) == .lt then .needsEvidence .conflictingRules
    else .established day

structure RegistrationFacts where
  otherByelawAuthorisesUse : Finding
  section6ArrangementAuthorisesUse : Finding
  registeredWithCommissioners : Finding
  applicableChargesPaid : Finding
  certificateInForce : Finding
  registrationConditionsMet : Finding
deriving Repr

/-- The conditions in byelaw 5(i) for using or permitting the use of a
    vessel on a covered waterway once the provision is operative. -/
def registrationSatisfied (facts : RegistrationFacts) : Finding :=
  let direct := facts.registeredWithCommissioners.and (facts.applicableChargesPaid.and
    (facts.certificateInForce.and facts.registrationConditionsMet))
  facts.otherByelawAuthorisesUse.or (facts.section6ArrangementAuthorisesUse.or direct)

end UKLaw.MiddleLevelNavigation
