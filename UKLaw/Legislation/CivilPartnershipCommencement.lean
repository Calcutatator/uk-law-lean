import UKLaw.Evidence

namespace UKLaw.CivilPartnershipCommencement

open Std.Time

inductive Jurisdiction where
  | englandAndWales
  | scotland
  | northernIreland
deriving DecidableEq, Repr

def differentSexRegistrationStart : Jurisdiction → PlainDate
  | .englandAndWales => ⟨2019, 12, 2, by decide +kernel⟩
  | .scotland => ⟨2021, 6, 1, by decide +kernel⟩
  | .northernIreland => ⟨2020, 1, 13, by decide +kernel⟩

/-- Human Rights Act 1998 s. 4(6). The declaration in Steinfeld and Keidan
    left the Civil Partnership Act's eligibility provision operative. -/
def sexCondition (jurisdiction : Jurisdiction) (day : PlainDate) (sameSex : Finding) : Finding :=
  if compare day (differentSexRegistrationStart jurisdiction) == .lt then sameSex else .established

def ageChange : PlainDate := ⟨2023, 2, 27, by decide +kernel⟩

def minimumAge (jurisdiction : Jurisdiction) (day : PlainDate) : Nat :=
  if jurisdiction == .englandAndWales && compare day ageChange != .lt then 18 else 16

inductive PriorScheduleEffect where
  | outsideAgeTransition
  | noticesAndScheduleVoid
  | noticesValidSigningDeferred
deriving DecidableEq, Repr

/-- S.I. 2023/88 regs. 10–11 for an England and Wales schedule issued
    under s. 14. The last fact is about the schedule's statutory period. -/
def priorScheduleEffect (issued : PlainDate) (signedBeforeChange partyUnder18AtChange bothReach18InPeriod : Bool) :
    PriorScheduleEffect :=
  if compare issued ageChange != .lt || signedBeforeChange || !partyUnder18AtChange then .outsideAgeTransition
  else if bothReach18InPeriod then .noticesValidSigningDeferred else .noticesAndScheduleVoid

def scottishInterimStart : PlainDate := ⟨2021, 2, 1, by decide +kernel⟩

/-- Civil Partnership (Scotland) Act 2020 s. 3 and S.S.I. 2020/414.
    The relevant relationship and any regulatory exceptions are factual inputs. -/
def interimTreatmentAsMarriage (day : PlainDate) (qualifyingPartnership : Finding) : Finding :=
  if compare day scottishInterimStart != .lt && compare day (differentSexRegistrationStart .scotland) == .lt then
    qualifyingPartnership
  else .ruledOut

inductive ContinuingReference where
  | outsideTransition
  | civilPartnership
  | deemedMarriage
deriving DecidableEq, Repr

/-- S.S.I. 2021/23 reg. 3(4)–(6). A relevant pre-cutover proceeding still
    pending at the cutoff generally uses the civil-partnership reference.
    The specified ancillary-order determination preserves deemed spouse status. -/
def pendingScottishProceeding (decisionDay : PlainDate) (relevantPendingAtCutover savedAncillaryOrder : Bool) :
    ContinuingReference :=
  if compare decisionDay (differentSexRegistrationStart .scotland) == .lt || !relevantPendingAtCutover then .outsideTransition
  else if savedAncillaryOrder then .deemedMarriage else .civilPartnership

end UKLaw.CivilPartnershipCommencement
