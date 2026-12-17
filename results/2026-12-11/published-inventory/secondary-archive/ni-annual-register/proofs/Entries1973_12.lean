import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"531", "Medicine…", true, ["- spent"]⟩,
  ⟨"532", "Local", true, []⟩,
  ⟨"533", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"534", "Magistra…", false, []⟩,
  ⟨"535", "Recreati…", true, ["- spent"]⟩,
  ⟨"536", "Medicine…", false, []⟩,
  ⟨"537", "Medicine…", false, []⟩,
  ⟨"54", "Skimmed …", true, ["- rev. 197…"]⟩,
  ⟨"55", "Criminal…", true, ["- spent"]⟩,
  ⟨"56", "Transfer…", false, []⟩,
  ⟨"57", "County C…", false, []⟩,
  ⟨"58", "81/2 % U…", false, ["- rev. wit…"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"60", "Local Go…", false, []⟩,
  ⟨"61", "Increase…", true, ["- rev. 197…"]⟩,
  ⟨"62", "Pensions…", false, ["Am. - 19…"]⟩,
  ⟨"63", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"64", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"66", "81/2% Ul…", false, []⟩,
  ⟨"67", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Housing …", false, []⟩,
  ⟨"7", "Diseases…", true, ["- spent"]⟩,
  ⟨"70", "Housing …", false, []⟩,
  ⟨"71", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"72", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"78", "Lough Er…", true, ["- rev. 197…"]⟩,
  ⟨"79", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"80", "European…", false, []⟩,
  ⟨"81", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Royal Ul…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .local, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "530" "531" = .lt := by decide +kernel

