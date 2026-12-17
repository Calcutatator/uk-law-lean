import UKLaw.Legislation.CrimePolicingCommencementSources

namespace UKLaw.CrimePolicingCommencement

open Std.Time CrimePolicingCommencementSources
open Interpretation.AppointedCommencement Interpretation.AppointmentAmendment

def octoberRule (clause target : String) : Rule :=
  ⟨⟨"uksi/2026/960", clause⟩, ⟨⟨[target], []⟩, .namedDay octoberAppointment, none, [], .ordinary⟩,
    octoberAppointment⟩

def octoberEdit (clause : String) : Amendment :=
  ⟨⟨"uksi/2026/960", clause⟩, octoberOmission, .omit⟩

def octoberRevision (clause target : String) (asOf : PlainDate) : Revision :=
  match withdrawnEntries.find? (fun row => row.1 == clause && row.2 == target) with
  | none => .uses (octoberRule clause target).appointment
  | some _ => atDay (octoberRule clause target) (octoberEdit clause) asOf

theorem bothOmissionsPreemptTheDatesInTheLaterTable :
    compare octoberOmission octoberAppointment = .lt ∧
    compare octoberAppointment explanatoryTableMade = .lt ∧
    withdrawnEntries.all (fun (clause, target) =>
      octoberRevision clause target explanatoryTableMade == .omittedBeforeStart) = true := by
  decide +kernel

theorem adjacentAppointmentStillAppearsInTheRevisedOrder :
    octoberRevision "regulation/4/g" "schedule/1" auditDay =
      .uses (octoberRule "regulation/4/g" "schedule/1").appointment := by
  decide +kernel

private def excludedUses (names : List String) : List Condition := names.map (fun name => ⟨name, false⟩)

def domesticAbuseRule : Rule :=
  ⟨⟨"uksi/2026/1158", "regulation/3/2"⟩,
    ⟨⟨["section/142/2"], []⟩, .namedDay novemberAppointment, none, excludedUses originalProceedings, .ordinary⟩,
    novemberAppointment⟩

def domesticAbuseEdit : Amendment :=
  ⟨domesticAbuseRule.address, novemberSubstitution,
    .replaceConditions (excludedUses originalProceedings) (excludedUses revisedProceedings)⟩

def domesticAbuseReading (asOf : PlainDate) (context : Context) : Assessment Status :=
  match atDay domesticAbuseRule domesticAbuseEdit asOf with
  | .uses appointment => .established ((appointment.read "section/142/2" context none).statusBy asOf)
  | .omittedBeforeStart => .displaced
  | _ => .needsEvidence .conflictingRules

theorem revisedExceptionsControlBeforeTheNovemberAppointment :
    compare novemberSubstitution novemberAppointment = .lt ∧
    atDay domesticAbuseRule domesticAbuseEdit auditDay =
      .uses { domesticAbuseRule.appointment with conditions := excludedUses revisedProceedings } := by
  decide +kernel

theorem theThreeExcludedProceedingsAndAnOrdinaryUseDiffer :
    revisedProceedings.length = 3 ∧
    revisedProceedings.all (fun applies =>
      domesticAbuseReading auditDay ⟨none, [(applies, .established)]⟩ ==
        .established (.undetermined .outsideScope)) = true ∧
    domesticAbuseReading auditDay ⟨none, []⟩ = .established (.undetermined .needsCondition) ∧
    domesticAbuseReading auditDay ⟨none, revisedProceedings.map (·, .ruledOut)⟩ =
      .established (.appointedByDay novemberAppointment .ordinary) := by
  decide +kernel

end UKLaw.CrimePolicingCommencement
