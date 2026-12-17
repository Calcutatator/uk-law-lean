import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"37", "Ulster T…", true, ["- rev. 198…"]⟩,
  ⟨"38", "Hire-Pur…", false, []⟩,
  ⟨"39", "Governme…", true, ["- rev. 197…"]⟩,
  ⟨"4", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"40", "Industri…", true, ["- spent"]⟩,
  ⟨"41", "Pedestri…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Civil Au…", true, ["- rev. 197…"]⟩,
  ⟨"43", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"44", "Office a…", true, ["- rev. 201…"]⟩,
  ⟨"45", "Office a…", false, ["Art. 2 r…", "Sch. 1 r…"]⟩,
  ⟨"46", "Office a…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Office a…", true, ["- rev. 198…"]⟩,
  ⟨"48", "Factorie…", true, ["- rev. 198…"]⟩,
  ⟨"49", "Reductio…", true, ["- spent"]⟩,
  ⟨"5", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"50", "Lands Tr…", true, ["- spent"]⟩,
  ⟨"51", "Food (Co…", true, ["- rev. 199…"]⟩,
  ⟨"52", "Superann…", false, []⟩,
  ⟨"53", "Roads (S…", false, ["- rev. 197…"]⟩,
  ⟨"54", "Sand Was…", false, ["- rev. 196…"]⟩,
  ⟨"55", "Health S…", false, ["Am. - 19…", "Reg. 18 …", "Regs. 23…"]⟩,
  ⟨"56", "Training…", true, ["- expired"]⟩,
  ⟨"57", "New Town…", false, []⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…", "Sch 3 am…", "Sch. 3 r…"]⟩,
  ⟨"6", "Annual C…", true, ["- rev. 196…"]⟩,
  ⟨"60", "County F…", true, ["- spent"]⟩,
  ⟨"61", "Selectiv…", false, ["- spent"]⟩,
  ⟨"62", "Brucello…", false, ["- rev. 197…"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Pig Prod…", true, ["- rev. 196…"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Cattle H…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"69", "Superann…", true, ["- spent"]⟩,
  ⟨"7", "Salmon R…", true, ["- rev. 196…"]⟩,
  ⟨"70", "Local", true, []⟩,
  ⟨"71", "Intoxica…", true, ["- expired"]⟩,
  ⟨"72", "Eel Fish…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .local, .expired, .revocationRecorded] := by decide +kernel

example : compare "36" "37" = .lt := by decide +kernel

