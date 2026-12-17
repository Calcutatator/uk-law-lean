import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Road Rac…", true, []⟩,
  ⟨"47", "Register…", false, []⟩,
  ⟨"48", "Local Tr…", false, []⟩,
  ⟨"49", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"5", "Shipbuil…", true, ["- rev. 201…"]⟩,
  ⟨"50", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"51", "Social S…", false, ["Reg. 1 r…", "Reg. 2 s…"]⟩,
  ⟨"52", "Guarante…", false, []⟩,
  ⟨"53", "Road Rac…", true, []⟩,
  ⟨"54", "Road Rac…", true, []⟩,
  ⟨"55", "Home Pur…", false, []⟩,
  ⟨"56", "Former R…", false, []⟩,
  ⟨"57", "Route A4…", false, []⟩,
  ⟨"58", "Greenway…", false, []⟩,
  ⟨"59", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"6", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"60", "Road Rac…", true, []⟩,
  ⟨"61", "Emergenc…", true, ["- rev. 199…"]⟩,
  ⟨"62", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"63", "Educatio…", false, []⟩,
  ⟨"64", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"65", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"66", "Public H…", true, ["- rev. 202…"]⟩,
  ⟨"67", "Rates (R…", false, []⟩,
  ⟨"68", "Marsden …", false, []⟩,
  ⟨"69", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"7", "Bann Str…", false, []⟩,
  ⟨"70", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"71", "Social S…", false, []⟩,
  ⟨"72", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"73", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"74", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"75", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"76", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Departme…", false, []⟩,
  ⟨"78", "Potassiu…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Criminal…", false, []⟩,
  ⟨"8", "Former R…", false, []⟩,
  ⟨"80", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"81", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

