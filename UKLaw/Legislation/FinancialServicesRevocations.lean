import UKLaw.Legislation.AssimilatedLaw

namespace UKLaw.FinancialServicesRevocations

open Std.Time AssimilatedLaw Interpretation.ProvisionChanges

/-- A clause may revoke an instrument, selected units, specified words, or
    the instrument subject to express exceptions. Provision paths are relative
    to the instrument. A fragment path addresses the unit containing the words. -/
inductive RevocationScope where
  | whole
  | only (units fragments : List Location)
  | except (units : List Location)
  | unverified
deriving Repr

private def selectedText (fragments : List Location) (query : UnitQuery) : Selection :=
  if fragments.isEmpty then .excludes else
    match (Scope.only fragments).select query with
    | .includes => if fragments.contains query.location then .partOfUnit else .unresolved
    | .partOfUnit => .partOfUnit
    | .excludes => .excludes
    | .unresolved => .unresolved

def RevocationScope.select (scope : RevocationScope) (query : UnitQuery) : Selection :=
  match scope with
  | .whole => .includes
  | .unverified => .unresolved
  | .except units =>
    match (Scope.only units).select query with
    | .includes => .excludes
    | .excludes => .includes
    | other => other
  | .only units fragments =>
    let text := selectedText fragments query
    if units.isEmpty then text else
      match (Scope.only units).select query with
      | .includes => .includes
      | .partOfUnit => .partOfUnit
      | .excludes => text
      | .unresolved => if text == .partOfUnit then text else .unresolved

structure Appointment where
  startDay : PlainDate
  scope : RevocationScope
  remainingOnly : Bool := false
  omittedOn : Option PlainDate := none
deriving Repr

inductive AppointmentEffect where
  | outsideAppointment
  | beforeAppointment
  | withdrawnBeforeAppointment
  | revokesUnit
  | revokesPartOfUnit
  | alreadyRevoked
  | needsLocationEvidence
  | needsEarlierScope
  | needsAmendmentSequence
deriving DecidableEq, Repr

private def revocation (selection : Selection) : AppointmentEffect :=
  if selection == .includes then .revokesUnit else .revokesPartOfUnit

/-- Evaluate the effect of this appointment on a unit within the relevant
    legislative extent. For a remainder, the caller supplies the selected
    coverage of any earlier or expressly preferred appointment. -/
def Appointment.effectAt (entry : Appointment) (day : PlainDate) (query : UnitQuery)
    (priorRevocation : Selection := .unresolved) : AppointmentEffect :=
  let selected := entry.scope.select query
  if selected == .excludes then .outsideAppointment
  else if selected == .unresolved then .needsLocationEvidence
  else
    match entry.omittedOn.filter (onOrAfter day) with
    | some omission =>
      if onOrAfter omission entry.startDay then .needsAmendmentSequence else .withdrawnBeforeAppointment
    | none =>
      if !(onOrAfter day entry.startDay) then .beforeAppointment
      else if entry.remainingOnly then
        match priorRevocation with
        | .includes => .alreadyRevoked
        | .unresolved => .needsEarlierScope
        | .partOfUnit => .revokesPartOfUnit
        | .excludes => revocation selected
      else revocation selected

def august2023Appointment : PlainDate := ⟨2023, 8, 29, by decide +kernel⟩
def collectiveInvestmentOmission : PlainDate := ⟨2023, 8, 26, by decide +kernel⟩
def currentReview : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
def january2026 : PlainDate := ⟨2026, 1, 1, by decide +kernel⟩
def january2027 : PlainDate := ⟨2027, 1, 1, by decide +kernel⟩
def january2028 : PlainDate := ⟨2028, 1, 1, by decide +kernel⟩

def wholeInstrument : UnitQuery := ⟨[], [], true⟩

def combinePriorCoverage (selections : List Selection) : Selection :=
  if selections.contains .includes then .includes
  else if selections.contains .unresolved then .unresolved
  else if selections.contains .partOfUnit then .partOfUnit
  else .excludes

/-- No. 3 omitted the 2013 instrument from No. 1's Schedule before 29 August. -/
def collectiveInvestmentAppointment : Appointment :=
  ⟨august2023Appointment, .whole, false, some collectiveInvestmentOmission⟩

example : collectiveInvestmentAppointment.effectAt ⟨2023, 8, 25, by decide +kernel⟩ wholeInstrument =
    .beforeAppointment := by decide +kernel

example : collectiveInvestmentAppointment.effectAt august2023Appointment wholeInstrument =
    .withdrawnBeforeAppointment := by decide +kernel

/-- S.I. 2025/1078 reg. 9(d) and reg. 10(b). The definitions cut from
    paragraph (3) are represented at their containing provision. -/
def ancillaryActivityFirstRevocation : Appointment :=
  ⟨january2027, .only [["article", "72j", "1", "a"], ["article", "72j", "1", "b"]]
    [["article", "72j", "3"]], false, none⟩

def ancillaryActivityRemainder : Appointment :=
  ⟨january2028, .only [["article", "72j"]] [], true, none⟩

example : ancillaryActivityFirstRevocation.effectAt january2027 ⟨["article", "72j", "3"], [], true⟩ =
    .revokesPartOfUnit := by decide +kernel

example : ancillaryActivityFirstRevocation.effectAt january2027 ⟨["article", "72j", "1", "c"], [], true⟩ =
    .outsideAppointment := by decide +kernel

example : ancillaryActivityRemainder.effectAt january2028 ⟨["article", "72j", "1", "c"], [], true⟩
    (ancillaryActivityFirstRevocation.scope.select ⟨["article", "72j", "1", "c"], [], true⟩) =
    .revokesUnit := by decide +kernel

example : ancillaryActivityRemainder.effectAt january2028 ⟨["article", "72j", "1", "a"], [], true⟩
    (ancillaryActivityFirstRevocation.scope.select ⟨["article", "72j", "1", "a"], [], true⟩) =
    .alreadyRevoked := by decide +kernel

/-- No. 13 brings in the part of Article 4 that No. 12 does not revoke.
    Both appointments take effect on the same calendar day. -/
def capitalDefinitionsUnderNo12 : Appointment :=
  ⟨january2027, .only [["article", "4", "1", "54"], ["article", "4", "1", "55"],
    ["article", "4", "1", "56"]] [], false, none⟩

def capitalDefinitionsUnderNo13 : Appointment :=
  ⟨january2027, .only [["article", "4"]] [], true, none⟩

example : capitalDefinitionsUnderNo13.effectAt january2027 ⟨["article", "4"], [], true⟩
    (capitalDefinitionsUnderNo12.scope.select ⟨["article", "4"], [], true⟩) =
    .revokesPartOfUnit := by decide +kernel

example : capitalDefinitionsUnderNo13.effectAt january2027 ⟨["article", "4", "1", "54"], [], true⟩
    (capitalDefinitionsUnderNo12.scope.select ⟨["article", "4", "1", "54"], [], true⟩) =
    .alreadyRevoked := by decide +kernel

end UKLaw.FinancialServicesRevocations
