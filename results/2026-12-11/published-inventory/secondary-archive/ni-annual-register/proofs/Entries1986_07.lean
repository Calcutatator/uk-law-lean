import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Fire Ser…", false, []⟩,
  ⟨"352", "Fire Ser…", true, ["- rev. 199…"]⟩,
  ⟨"353", "Fire Ser…", false, []⟩,
  ⟨"354", "Fire Ser…", true, ["- rev. 199…"]⟩,
  ⟨"355", "Fire Ser…", true, ["- rev. 199…"]⟩,
  ⟨"356", "Occupati…", false, []⟩,
  ⟨"357", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"358", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"359", "Magistra…", false, ["Rule 2 a…", "Rule 2 r…", "Rule 3 a…", "Rule 3 r…", "Rule 3A …", "Rule 4 a…", "Rule 5 a…", "Rule 6 a…", "Rule 7 a…", "Rule 7 r…", "Rule 8 a…", "Rule 9 a…", "Rule 9 r…", "Rule 10 …", "Rule 11 …", "Rule 12 …", "Rule 13 …", "Rule 14 …", "Rule 16 …", "Rule 17 …", "Rule 18 …", "Rule 19 …", "Rules 16…", "Rule 20 …"]⟩,
  ⟨"36", "Control …", true, ["- rev. 199…"]⟩,
  ⟨"360", "Judgment…", false, []⟩,
  ⟨"361", "Judgment…", false, []⟩,
  ⟨"362", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"363", "Social S…", false, []⟩,
  ⟨"364", "Animals …", false, []⟩,
  ⟨"365", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"366", "Medicine…", false, []⟩,
  ⟨"367", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"368", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"369", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"37", "Perambul…", false, []⟩,
  ⟨"370", "Little K…", false, []⟩,
  ⟨"38", "Further …", true, ["- rev. 198…"]⟩,
  ⟨"39", "Sealing …", true, ["- rev. 199…"]⟩,
  ⟨"4", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"40", "Caseins …", true, ["- rev. 201…"]⟩,
  ⟨"41", "Torrens …", false, []⟩,
  ⟨"42", "Old Benv…", false, []⟩,
  ⟨"43", "Benson S…", false, []⟩,
  ⟨"44", "Bryson S…", false, []⟩,
  ⟨"45", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"46", "Legal Ai…", false, []⟩,
  ⟨"47", "Legal Ad…", false, []⟩,
  ⟨"48", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"49", "Loughvie…", false, []⟩,
  ⟨"5", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"50", "Back Str…", false, []⟩,
  ⟨"51", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"52", "Misuse o…", false, ["Rev. wit…", "Reg. 6 a…"]⟩,
  ⟨"53", "Misuse o…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

