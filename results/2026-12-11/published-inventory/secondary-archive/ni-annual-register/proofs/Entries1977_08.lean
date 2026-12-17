import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"389", "Medicine…", false, []⟩,
  ⟨"39", "Land Reg…", true, ["- rev. 197…"]⟩,
  ⟨"390", "Medicine…", false, ["Art. 2 a…"]⟩,
  ⟨"391", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"392", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"393", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"394", "Medicine…", false, []⟩,
  ⟨"4", "Social S…", false, []⟩,
  ⟨"40", "Roads (S…", false, ["Am. - 19…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"41", "Northern…", true, ["- spent"]⟩,
  ⟨"42", "Medicine…", true, ["- supersed…"]⟩,
  ⟨"43", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"47", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"48", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"49", "Industri…", false, []⟩,
  ⟨"5", "Patients…", true, ["- rev. 198…"]⟩,
  ⟨"50", "Industri…", false, []⟩,
  ⟨"51", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"52", "Fertilis…", true, ["- spent"]⟩,
  ⟨"53", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"54", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"55", "Maternit…", false, []⟩,
  ⟨"56", "Educatio…", true, ["- spent"]⟩,
  ⟨"57", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"58", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"59", "Lough Er…", true, ["- rev. 197…"]⟩,
  ⟨"6", "Social S…", true, ["- spent"]⟩,
  ⟨"60", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"61", "Compensa…", true, ["- spent"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"66", "Sheep He…", false, []⟩,
  ⟨"67", "Solid Pa…", false, ["Am. - 19…"]⟩,
  ⟨"68", "Housing …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .local, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

