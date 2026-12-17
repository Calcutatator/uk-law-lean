import UKLaw.Legislation.MinisterialOrders

open Std.Time UKLaw UKLaw.Legislation.MinisterialOrders

private def school : OriginalOrder :=
  ⟨"The Godolphin School", ⟨2026, 3, 5, by decide +kernel⟩, [.england, .wales, .scotland],
    .insertInTrustClause 3 "boarding and day school for girls" " and boys"⟩

private def college : OriginalOrder :=
  ⟨"The Northern College of Art", ⟨2026, 8, 1, by decide +kernel⟩, [.england],
    .designateFurtherEducationInstitution 28⟩

theorem territorialAndInstitutionScope :
    statedOperation school (school.startDay.addDays (-1)) .england school.subject = .outsideRule ∧
    statedOperation school school.startDay .england school.subject = .established school.operation ∧
    statedOperation school school.startDay .northernIreland school.subject = .outsideRule ∧
    statedOperation school school.startDay .england college.subject = .outsideRule ∧
    statedOperation college college.startDay .england college.subject = .established (.designateFurtherEducationInstitution 28) ∧
    statedOperation college college.startDay .wales college.subject = .outsideRule := by decide +kernel

example : applyInsertion school.operation 3 "boarding and day school for girls" = .established "boarding and day school for girls and boys" ∧
    applyInsertion school.operation 2 "boarding and day school for girls" = .outsideRule ∧
    applyInsertion school.operation 3 "boarding and day school for girls and boys" = .needsEvidence .replacement := by decide +kernel
