import UKLaw.Legislation.WelshEducationRepealSources

namespace UKLaw.WelshEducationRepeal

open Std.Time WelshEducationRepealSources

inductive Section57Reading where
  | beforeOmission
  | previousTextForSavedOrder
  | omitted
  | needsOrderEvidence
deriving DecidableEq, Repr

/-- W.S.I. 2026/62 art. 26(1)–(3). An order made by the Welsh Ministers
    under s. 57(4) before the appointed day keeps its operation and the
    application of the former section. These are the effects of art. 26. -/
def section57UnderArticle26 (asOf : PlainDate) (orderMade : Option PlainDate)
    (welshMinistersSection57FourOrder : Finding) : Section57Reading :=
  if compare asOf appointedDay == .lt then .beforeOmission else
  let earlier : Finding := match orderMade with
    | none => .unverified
    | some day => if compare day appointedDay == .lt then .established else .ruledOut
  match earlier.and welshMinistersSection57FourOrder with
  | .established => .previousTextForSavedOrder
  | .ruledOut => .omitted
  | .unverified => .needsOrderEvidence

theorem theIndexedDatePredatesTheOperativeAppointment :
    compare auditDay indexedDay = .lt ∧
    compare indexedDay appointedDay = .lt ∧
    section57UnderArticle26 indexedDay none .ruledOut = .beforeOmission ∧
    section57UnderArticle26 appointedDay none .ruledOut = .omitted := by
  decide +kernel

theorem theSavingUsesTheOrderDateAndTheSpecifiedPower :
    section57UnderArticle26 appointedDay (some (appointedDay.addDays (-1))) .established = .previousTextForSavedOrder ∧
    section57UnderArticle26 appointedDay (some appointedDay) .established = .omitted ∧
    section57UnderArticle26 appointedDay (some (appointedDay.addDays (-1))) .ruledOut = .omitted ∧
    section57UnderArticle26 appointedDay none .established = .needsOrderEvidence := by
  decide +kernel

end UKLaw.WelshEducationRepeal
