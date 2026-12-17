import UKLaw.Legislation.AssimilatedLaw

namespace UKLaw.AssimilatedLawCatalogue

open Std.Time AssimilatedLaw Interpretation.ProvisionChanges

/-- Labels in the Department for Business and Trade's June 2026 catalogue. -/
inductive Status where
  | unchanged
  | amended
  | repealed
  | replaced
  | expired
deriving DecidableEq, Repr

structure CatalogueRow where
  status : Status
  recordsLaterFinancialCommencement : Bool
deriving Repr

def labelCount (status : Status) (rows : List CatalogueRow) : Nat :=
  rows.countP (fun row => row.status == status)

def financialNoteCount (status : Status) (rows : List CatalogueRow) : Nat :=
  rows.countP (fun row => row.status == status && row.recordsLaterFinancialCommencement)

/-- The effect attributable to the specific appointment in S.I. 2026/1266
    reg. 2, using the official Part 5 hierarchy of S.I. 2019/335. -/
inductive AppointmentEffect where
  | beforeAppointment
  | outsideAppointment
  | revokesUnit
  | revokesPartOfUnit
  | needsLocationEvidence
deriving DecidableEq, Repr

def derivativesRevocationDay : PlainDate := ⟨2027, 1, 1, by decide +kernel⟩

def derivativesAppointmentEffect (day : PlainDate) (unit : UnitQuery) : AppointmentEffect :=
  if !(onOrAfter day derivativesRevocationDay) then .beforeAppointment else
    match (Scope.only [["part", "5"]]).select unit with
    | .excludes => .outsideAppointment
    | .includes => .revokesUnit
    | .partOfUnit => .revokesPartOfUnit
    | .unresolved => .needsLocationEvidence

theorem beforeAppointment (day : PlainDate) (unit : UnitQuery)
    (earlier : onOrAfter day derivativesRevocationDay = false) :
    derivativesAppointmentEffect day unit = .beforeAppointment := by
  simp [derivativesAppointmentEffect, earlier]

example : derivativesAppointmentEffect ⟨2026, 12, 11, by decide +kernel⟩
    ⟨["part", "5"], [], true⟩ = .beforeAppointment := by decide +kernel

example : derivativesAppointmentEffect derivativesRevocationDay
    ⟨["part", "5"], [], true⟩ = .revokesUnit := by decide +kernel

example : derivativesAppointmentEffect derivativesRevocationDay
    ⟨[], [], true⟩ = .revokesPartOfUnit := by decide +kernel

example : derivativesAppointmentEffect derivativesRevocationDay
    ⟨["part", "4"], [], true⟩ = .outsideAppointment := by decide +kernel

example : ["79", "80", "81", "82", "83", "84"].all (fun n =>
    derivativesAppointmentEffect derivativesRevocationDay
      ⟨["regulation", n], [["part", "5"]], true⟩ == .revokesUnit) = true := by decide +kernel

example : derivativesAppointmentEffect derivativesRevocationDay
    ⟨["regulation", "79"], [], false⟩ = .needsLocationEvidence := by decide +kernel

end UKLaw.AssimilatedLawCatalogue
