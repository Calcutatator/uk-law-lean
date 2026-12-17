import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Police A…", true, ["- rev. 199…"]⟩,
  ⟨"352", "Calf Pre…", false, []⟩,
  ⟨"353", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"354", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"356", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"357", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"358", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Royal Ul…", false, []⟩,
  ⟨"36", "Ballinto…", false, []⟩,
  ⟨"360", "Motor Ve…", false, []⟩,
  ⟨"361", "Roads (T…", true, ["- rev. 198…"]⟩,
  ⟨"362", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"363", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"364", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"365", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"366", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"367", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"368", "Police C…", false, []⟩,
  ⟨"369", "Medicine…", false, []⟩,
  ⟨"37", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"38", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"39", "Rates (R…", true, ["- expired"]⟩,
  ⟨"4", "Calf Pre…", false, []⟩,
  ⟨"40", "Rates (A…", true, ["- Null and…"]⟩,
  ⟨"41", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"43", "Consumer…", true, ["- rev. 198…"]⟩,
  ⟨"44", "Police C…", false, []⟩,
  ⟨"45", "Industri…", false, []⟩,
  ⟨"46", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"47", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"48", "Postgrad…", true, ["- spent"]⟩,
  ⟨"49", "Governme…", true, ["- rev. 199…"]⟩,
  ⟨"5", "Statutor…", true, ["- rev. 198…"]⟩,
  ⟨"50", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"51", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"52", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"54", "Royal Ul…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

