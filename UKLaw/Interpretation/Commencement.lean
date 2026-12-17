import UKLaw.Core

namespace UKLaw.Interpretation

open Std.Time

inductive CommencementProvision where
  | specifiedDay (day : PlainDate)
  | specifiedInstant (time : CivilInstant)
  | requiresAppointment
  | noProvision
  | unverified
deriving DecidableEq, Repr

/- The earliest Acts to which section 4 applies under Schedule 2 paragraph 3 were passed on
   1 January 1890. Section 23(1) has a narrower rule for subordinate legislation. -/
private def earliestActUnderSection4 : PlainDate := ⟨1890, 1, 1, by decide +kernel⟩

/-- Interpretation Act 1978 s. 4, s. 22 and Sch. 2 para. 3 for Acts of Parliament. An express
    instant is used as stated. Unread text and a provision requiring appointment are distinct
    from an established absence of a commencement provision. -/
def commencement1978 (kind : LegislativeKind) (passed : Option PlainDate)
    (provision : CommencementProvision) : Assessment CivilInstant :=
  match kind, passed with
  | .parliamentAct, none => .needsEvidence .enactmentDate
  | .parliamentAct, some assent =>
    if compare assent earliestActUnderSection4 == .lt then .outsideRule
    else match provision with
      | .specifiedDay day => .established (.beginningOfDay day)
      | .specifiedInstant instant => .established instant
      | .requiresAppointment => .needsEvidence .appointment
      | .noProvision => .established (.beginningOfDay assent)
      | .unverified => .needsEvidence .commencementText
  | _, _ => .outsideRule

private inductive DefaultDay where
  | dateOfEnactment
  | followingDay
  | noDefault

private def applyCommencementRule (defaultDay : DefaultDay) (enacted : Option PlainDate) :
    CommencementProvision → Assessment CivilInstant
  | .specifiedDay day => .established (.beginningOfDay day)
  | .specifiedInstant instant => .established instant
  | .requiresAppointment => .needsEvidence .appointment
  | .unverified => .needsEvidence .commencementText
  | .noProvision => match defaultDay, enacted with
    | .noDefault, _ => .outsideRule
    | _, none => .needsEvidence .enactmentDate
    | .dateOfEnactment, some day => .established (.beginningOfDay day)
    | .followingDay, some day => .established (.beginningOfDay (day.addDays 1))

/-- Decide a commencement rule for legislation within the demonstrated scope of the relevant
    Interpretation Act. In particular, establishing the governing regime requires knowing
    how an instrument was made and whether a superseding provision displaces the rule.
    No general default for an unaddressed instrument is inferred here. -/
def commencementFor (kind : LegislativeKind) (regimeApplies : Finding)
    (enacted : Option PlainDate) (provision : CommencementProvision) : Assessment CivilInstant :=
  match regimeApplies with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .applicableRegime
  | .established =>
    match kind with
    | .parliamentAct => commencement1978 .parliamentAct enacted provision
    -- Interpretation Act 1978 ss. 22, 23 and 23B. The established scope includes the date
    -- filters, any contrary intention and the exclusion of s. 4(b) for instruments.
    | .welshPrimaryUnder1978 => applyCommencementRule .dateOfEnactment enacted provision
    | .ukSubordinateLegislation => applyCommencementRule .noDefault enacted provision
    -- Interpretation and Legislative Reform (Scotland) Act 2010 ss. 1–3.
    | .scottishParliamentAct => applyCommencementRule .followingDay enacted provision
    | .scottishInstrument => applyCommencementRule .noDefault enacted provision
    -- Legislation (Wales) Act 2019 ss. 3–4 and 29–30.
    | .welshAct => applyCommencementRule .followingDay enacted provision
    | .welshInstrument => applyCommencementRule .noDefault enacted provision
    -- Interpretation Act (Northern Ireland) 1954 ss. 1–2 and 13–14.
    | .northernIrelandAct | .northernIrelandInstrument =>
      applyCommencementRule .dateOfEnactment enacted provision

end UKLaw.Interpretation
