import UKLaw.Interpretation.EventCommencement
import UKLaw.SourceDates

namespace UKLaw.NorthernIreland2026Commencements

open Std.Time SourceDates Interpretation.EventCommencement

private def sections (first count : Nat) : List String :=
  (List.range' first count).map fun n => s!"section/{n}"

private def appointment (targets : List String) (day : PlainDate) (authority : String) : Appointment :=
  ⟨.only targets, .instrumentDate (.namedDay day), none, authority⟩

def dilapidationAuthorisingDay : PlainDate := dilapidationAssent.addDays 1

/-- Section 32 of 2026 c. 11 and S.R. 2026/217 article 3. The last three
    sections start under the Act itself. The order appoints the rest. -/
def dilapidation : List Appointment := [
  appointment (sections 31 3) dilapidationAuthorisingDay "nia/2026/11/section/32/1",
  appointment (sections 1 29 ++ ["schedule/1", "schedule/2"]) dilapidationMainStart "nisr/2026/217/article/3/1",
  appointment ["section/30"] dilapidationRegisterStart "nisr/2026/217/article/3/2"
]

def redressAuthorisingDay : PlainDate := redressActAssent.addDays 1

/-- Section 47 of 2026 c. 9 and S.R. 2026/220 article 2. The section lists
    come from the three Parts in the original Act. -/
def redress : List Appointment := [
  appointment (sections 1 30 ++ sections 44 5) redressAuthorisingDay "nia/2026/9/section/47/1",
  appointment (sections 31 13) redressPart2Start "nisr/2026/220/article/2"
]

def dayUnder (rules : List Appointment) (provision : String) : Reading :=
  readStart rules ⟨none, none, []⟩ provision .ruledOut

def statusUnder (rules : List Appointment) (provision : String) (asOf : PlainDate) : Option Activation :=
  match dayUnder rules provision with
  | .day day => some (activation day none asOf)
  | _ => none

def auditDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

theorem appointmentsWereMadeAfterAuthorisingProvisionsStarted :
    compare dilapidationAuthorisingDay dilapidationOrderMade = .lt ∧
    compare redressAuthorisingDay redressOrderMade = .lt := by decide +kernel

theorem dilapidationSectionsAndSchedules :
    (sections 31 3).all (fun p => dayUnder dilapidation p == .day dilapidationAuthorisingDay) = true ∧
    (sections 1 29 ++ ["schedule/1", "schedule/2"]).all
      (fun p => dayUnder dilapidation p == .day dilapidationMainStart) = true ∧
    dayUnder dilapidation "section/30" = .day dilapidationRegisterStart := by decide +kernel

theorem dilapidationRegisterAndMainRulesFollowDifferentSchedules :
    statusUnder dilapidation "section/30/1" auditDay = some .scheduled ∧
    statusUnder dilapidation "section/29" auditDay = some .scheduled ∧
    statusUnder dilapidation "section/32/2" auditDay = some .commencedByDay ∧
    statusUnder dilapidation "section/29" dilapidationMainStart = some .commencedByDay ∧
    statusUnder dilapidation "section/30" dilapidationMainStart = some .scheduled := by decide +kernel

theorem redressPartsHaveDistinctStarts :
    (sections 31 13).all (fun p => dayUnder redress p == .day redressPart2Start) = true ∧
    (sections 1 30 ++ sections 44 5).all
      (fun p => dayUnder redress p == .day redressAuthorisingDay) = true := by decide +kernel

theorem redressPart2StartsOnTheAuditDay :
    (sections 31 13).all (fun p => statusUnder redress p auditDay == some .commencedByDay) = true ∧
    statusUnder redress "section/31" (auditDay.addDays (-1)) = some .scheduled := by decide +kernel

theorem unlistedSectionHasNoAppointment :
    dayUnder dilapidation "section/34" = .noClause ∧ dayUnder redress "section/49" = .noClause :=
  by decide +kernel

end UKLaw.NorthernIreland2026Commencements
