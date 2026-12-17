import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.Periods

namespace UKLaw.CoronavirusMentalHealth

open Std.Time
open UKLaw.Interpretation.AppointedCommencement (Territory)
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

inductive Appointment where
  | welshRegulations
  | northernIrelandOrder
deriving DecidableEq, Repr

/-- Coronavirus Act 2020 s. 87(4) limits the Welsh regulation to its
    application in relation to Wales. Section 87(8) limits the Northern
    Ireland order to its Northern Ireland extent. -/
def appointmentTerritory : Appointment → Territory
  | .welshRegulations => .wales
  | .northernIrelandOrder => .northernIreland

def appointmentTime : Appointment → CivilInstant
  | .welshRegulations => ⟨⟨2020, 3, 27, by decide +kernel⟩, 9 * 60 * 60⟩
  | .northernIrelandOrder => .beginningOfDay ⟨2020, 4, 2, by decide +kernel⟩

/-- Section 10(3) introduces temporary modifications of Northern Ireland
    law. The March appointment for Wales supplies no start for that limb. -/
def northernIrelandMentalHealthStart (territory : Territory) : Option CivilInstant :=
  if territory == appointmentTerritory .northernIrelandOrder then some (appointmentTime .northernIrelandOrder)
  else none

def assentDay : PlainDate := ⟨2020, 3, 25, by decide +kernel⟩
def firstSuspension : PlainDate := ⟨2020, 8, 10, by decide +kernel⟩
def revival : PlainDate := ⟨2021, 1, 18, by decide +kernel⟩
def secondSuspension : PlainDate := ⟨2021, 5, 10, by decide +kernel⟩
def expiry : PlainDate := (lastDayBeginningWith assentDay 24).addDays 1

inductive OrdinaryOperation where
  | beforeCommencement
  | inOperation
  | suspended
  | expired
deriving DecidableEq, Repr

/-- Ordinary application of Schedule 10 Part 2, following the two
    suspension orders, the revival and the expiry in section 89. -/
def temporaryModifications (day : PlainDate) : OrdinaryOperation :=
  if compare day (appointmentTime .northernIrelandOrder).day == .lt then .beforeCommencement
  else if compare day expiry != .lt then .expired
  else if compare day secondSuspension != .lt ||
    (compare day firstSuspension != .lt && compare day revival == .lt) then .suspended
  else .inOperation

inductive Suspension where
  | first
  | second
deriving DecidableEq, Repr

/-- The two suspension orders preserve the validity of an assessment
    application under Schedule 10 para. 3 or 4 made in the respective period. -/
def applicationProtectedAtSuspension (suspension : Suspension) (made : PlainDate)
    (reliedOnTemporaryAssessmentRule : Finding) : Finding :=
  let (startDay, endDay) := match suspension with
    | .first => ((appointmentTime .northernIrelandOrder).day, firstSuspension)
    | .second => (revival, secondSuspension)
  if compare made startDay != .lt && compare made endDay == .lt then
    reliedOnTemporaryAssessmentRule
  else .ruledOut

end UKLaw.CoronavirusMentalHealth
