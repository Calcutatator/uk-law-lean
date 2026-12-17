import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"37", "Explosiv…", false, []⟩,
  ⟨"38", "Pension …", true, ["- rev. 202…"]⟩,
  ⟨"39", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"4", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"40", "Direct P…", false, []⟩,
  ⟨"41", "Private …", false, []⟩,
  ⟨"42", "Direct P…", false, []⟩,
  ⟨"43", "NI Reser…", false, []⟩,
  ⟨"44", "Zoonoses…", false, []⟩,
  ⟨"45", "Covid-19…", false, []⟩,
  ⟨"46", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"47", "Recovery…", false, []⟩,
  ⟨"48", "Guarante…", false, []⟩,
  ⟨"49", "Ballybol…", false, []⟩,
  ⟨"5", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"50", "Educatio…", false, []⟩,
  ⟨"51", "Magistra…", false, []⟩,
  ⟨"52", "Covid-19…", false, []⟩,
  ⟨"53", "Employme…", false, []⟩,
  ⟨"54", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"55", "Pneumoco…", false, []⟩,
  ⟨"56", "Public S…", false, []⟩,
  ⟨"57", "Planning…", false, []⟩,
  ⟨"58", "Social S…", false, []⟩,
  ⟨"59", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"6", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"60", "Occupati…", false, []⟩,
  ⟨"61", "Corporat…", false, []⟩,
  ⟨"62", "Bus Oper…", false, []⟩,
  ⟨"63", "Agricult…", false, []⟩,
  ⟨"64", "Social S…", false, []⟩,
  ⟨"65", "Sea Fish…", true, ["- rev. 202…"]⟩,
  ⟨"66", "Automati…", false, []⟩,
  ⟨"67", "Universa…", false, []⟩,
  ⟨"68", "Travel A…", false, []⟩,
  ⟨"69", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"7", "Coronavi…", false, []⟩,
  ⟨"70", "Housing …", false, []⟩,
  ⟨"71", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"72", "Energy P…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "36" "37" = .lt := by decide +kernel

