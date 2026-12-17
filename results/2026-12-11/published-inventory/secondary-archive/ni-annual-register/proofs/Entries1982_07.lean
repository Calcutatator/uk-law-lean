import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Police C…", false, []⟩,
  ⟨"352", "Bee Dise…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"354", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"355", "Local", true, []⟩,
  ⟨"356", "Road Tra…", false, []⟩,
  ⟨"357", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Fees (In…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Register…", false, []⟩,
  ⟨"360", "Local", true, []⟩,
  ⟨"361", "Foyle Ar…", false, []⟩,
  ⟨"362", "Midwifer…", false, []⟩,
  ⟨"363", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"364", "Freshwat…", false, []⟩,
  ⟨"365", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"366", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"367", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"368", "County C…", false, []⟩,
  ⟨"369", "Housing …", true, ["- rev. SI …"]⟩,
  ⟨"37", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"370", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"371", "Industri…", false, []⟩,
  ⟨"372", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"373", "Royal Ul…", false, ["Pt. III …"]⟩,
  ⟨"374", "Ulster S…", false, []⟩,
  ⟨"375", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"376", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"377", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"378", "Social S…", false, ["Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"379", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"38", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"380", "Building…", false, []⟩,
  ⟨"381", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"382", "Road Tra…", false, []⟩,
  ⟨"383", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"384", "Ulster S…", false, []⟩,
  ⟨"385", "Local", true, []⟩,
  ⟨"386", "Poultry …", true, ["- rev. 201…"]⟩,
  ⟨"387", "Employme…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

