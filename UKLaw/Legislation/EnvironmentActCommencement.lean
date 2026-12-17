import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.Periods

namespace UKLaw.EnvironmentActCommencement

open Std.Time
open UKLaw.Interpretation.AppointedCommencement (Territory)
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def royalAssent : PlainDate := ⟨2021, 11, 9, by decide +kernel⟩
def generalTwoMonthStart : PlainDate := (lastDayBeginningWith royalAssent 2).addDays 1
def firstNorthernIrelandAppointments : PlainDate := ⟨2022, 2, 28, by decide +kernel⟩
def northernIrelandPlansStart : PlainDate := ⟨2022, 7, 25, by decide +kernel⟩
def partsOneAndThreeSmokeStart : PlainDate := ⟨2022, 5, 1, by decide +kernel⟩
def welshSmokeProvisionsStart : PlainDate := ⟨2025, 4, 16, by decide +kernel⟩
def welshSmokeReplacementStart : PlainDate := ⟨2025, 7, 31, by decide +kernel⟩

inductive Provision where
  | section (number : Nat)
  | schedule (number : Nat)
  | scheduleParagraph (schedule paragraph : Nat)
deriving DecidableEq, Repr

def Provision.root : Provision → Provision
  | .scheduleParagraph number _ => .schedule number
  | provision => provision

def englandAndWales : List Territory := [.england, .wales]
def greatBritain : List Territory := [.england, .wales, .scotland]

/-- Section 147(1). The qualified commencement for section 140 and Schedule
    21 has a separate use-specific rule below. -/
def startsWhollyOnAssent : Provision → Bool
  | .section n => n == 63 || (141 ≤ n && n ≤ 149)
  | _ => false

inductive StatutoryScope where
  | general
  | greatBritain
  | englandAndWales
  | specificLegislation
deriving DecidableEq, Repr

/-- Scope in section 147(2). This states where the direct start applies;
    the separate statutory extent of a provision still governs the query. -/
def twoMonthScope (provision : Provision) : Option StatutoryScope :=
  match provision.root with
  | .section 51 | .section 52 | .section 53 | .schedule 5 | .schedule 6 | .schedule 7 => some .greatBritain
  | .section 54 | .section 55 | .section 56 | .schedule 8 | .schedule 9 => some .englandAndWales
  | .section 58 | .section 66 | .schedule 10 | .section 70 | .section 80 | .section 84 |
    .section 88 | .section 90 | .section 92 | .section 93 | .section 97 => some .general
  | .section 89 => some .specificLegislation
  | _ => none

/-- Date for the unqualified or geographic limbs of sections 147(1)–(2).
    Calling this rule presupposes a case within the provision's extent. -/
def statutoryStart (provision : Provision) (territory : Territory) : Option PlainDate :=
  if startsWhollyOnAssent provision then some royalAssent else
  let applies := match twoMonthScope provision with
    | some .general => true
    | some .greatBritain => greatBritain.contains territory
    | some .englandAndWales => englandAndWales.contains territory
    | _ => false
  if applies then some generalTwoMonthStart else none

inductive WaterLegislation where
  | northernIrelandGroundwater2009
  | northernIrelandClassificationPrioritySubstancesAndShellfishWaters2015
  | northernIrelandWaterFrameworkDirective2017
  | modifiesListedLegislationUnderEuropeanUnionWithdrawalAct
  | otherLegislation
deriving DecidableEq, Repr

/-- Section 147(2)(l) and S.R. 2022/54 art. 2(1)(n) address different uses
    of section 89. The legislation affected, rather than the extent of
    section 89 as a whole, supplies the distinction. -/
def waterQualityPowerStart : WaterLegislation → PlainDate
  | .otherLegislation => generalTwoMonthStart
  | _ => firstNorthernIrelandAppointments

/-- Sections 147(1)(b), (6)(p) and S.R. 2022/54 art. 2(1)(p). The finding
    is about a Northern Ireland department's Schedule 21 paragraph 2 power. -/
def reachPowerStart (northernIrelandDepartmentParagraph2 : Finding) : Option PlainDate :=
  match northernIrelandDepartmentParagraph2 with
  | .established => some firstNorthernIrelandAppointments
  | .ruledOut => some royalAssent
  | .unverified => none

/-- Sections 147(7)–(10) distinguish the approval for all Department orders
    from the Secretary of State's consent for the listed Schedule 3 material. -/
def northernIrelandAppointmentProcedure (requiresSecretaryConsent draftApproved consent : Finding) : Finding :=
  match requiresSecretaryConsent with
  | .established => draftApproved.and consent
  | .ruledOut => draftApproved
  | .unverified => draftApproved.and (consent.or .unverified)

/-- The first Northern Ireland order supplies these dates for the expressly
    Northern Ireland application of the waste provisions. The water and
    REACH powers and the succeeding event-based start have separate rules. -/
def northernIrelandOrdinaryAppointment (provision : Provision) : Option PlainDate :=
  match provision.root with
  | .section 49 | .schedule 3 | .section 50 | .schedule 4 | .section 51 | .schedule 5 |
    .section 52 | .schedule 6 | .section 53 | .schedule 7 | .section 54 | .schedule 8 |
    .section 55 | .schedule 9 | .section 56 | .section 59 | .section 61 | .section 65 |
    .section 67 | .section 71 | .section 91 => some firstNorthernIrelandAppointments
  | .section 48 => some northernIrelandPlansStart
  | .schedule 2 => match provision with
    | .scheduleParagraph 2 n => if n != 8 then some northernIrelandPlansStart else none
    | _ => none
  | _ => none

inductive SmokeProvision where
  | tiedToSchedulePartsOneAndThree
  | welshSection73dAndSchedulePartTwo
deriving DecidableEq, Repr

/-- S.I. 2022/48 reg. 4 and S.I. 2025/491 reg. 2 appoint different
    portions of section 73 and Schedule 12. -/
def smokeProvisionStart : SmokeProvision → PlainDate
  | .tiedToSchedulePartsOneAndThree => partsOneAndThreeSmokeStart
  | .welshSection73dAndSchedulePartTwo => welshSmokeProvisionsStart

/-- Schedule 1 paragraph 23 of the 2024 Welsh Act both removes the enabling
    subparagraph and repeals Schedule 12 Part 2. Earlier operation is retained
    as a historical period in the model. -/
def welshOldSmokeAmendmentsOperating (day : PlainDate) : Bool :=
  (compare day welshSmokeProvisionsStart).isGE && (compare day welshSmokeReplacementStart).isLT

def welshSmokeAppointmentPowerAvailable (day : PlainDate) : Bool :=
  (compare day royalAssent).isGE && (compare day welshSmokeReplacementStart).isLT

end UKLaw.EnvironmentActCommencement
