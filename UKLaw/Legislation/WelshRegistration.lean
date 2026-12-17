import UKLaw.Legislation.WelshRegistrationSources
import UKLaw.Interpretation.AppointmentAmendment

namespace UKLaw.WelshRegistration

open Std.Time WelshRegistrationSources
open Interpretation.AppointedCommencement Interpretation.AppointmentAmendment

def originalRule : Rule :=
  ⟨⟨"wsi/2026/80", "article/2"⟩, ⟨⟨targets, []⟩, .namedDay originalDay, none, [], .ordinary⟩, originalDay⟩

def triggerExpression : Interpretation.InstrumentDates.Expression := .daysAfterMaking 1

def amendment : Amendment :=
  ⟨originalRule.address, amendmentDay, .replaceTiming (.namedDay originalDay) triggerExpression⟩

def dutyReading (provision : String) (asOf : PlainDate) (triggerMakingEvidence : Option PlainDate) : Assessment Status :=
  match atDay originalRule amendment asOf with
  | .uses appointment =>
    .established ((appointment.read provision ⟨none, []⟩ triggerMakingEvidence).statusBy asOf)
  | .omittedBeforeStart => .displaced
  | _ => .needsEvidence .conflictingRules

theorem theAmendmentReplacesOctoberWithTheDriverInBothProvisions :
    targets = ["section/3", "section/4"] ∧
    compare amendmentDay originalDay = .lt ∧
    triggerMade.addDays 1 = revisedDay ∧
    targets.all (fun provision =>
      dutyReading provision originalDay (some triggerMade) == .established (.scheduled revisedDay .ordinary)) = true ∧
    targets.all (fun provision =>
      dutyReading provision auditDay (some triggerMade) == .established (.appointedByDay revisedDay .ordinary)) = true := by
  decide +kernel

theorem missingTriggerEvidenceLeavesTheDateOpen :
    dutyReading "section/3" auditDay none = .established (.undetermined .needsMakingDay) := by
  decide +kernel

end UKLaw.WelshRegistration
