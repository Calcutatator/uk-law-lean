import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"43", "Homes In…", false, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Births, …", true, ["- rev. 198…"]⟩,
  ⟨"46", "Diseases…", true, ["- rev. SI …"]⟩,
  ⟨"47", "Rates (R…", true, ["- expired"]⟩,
  ⟨"48", "Not prin…", true, []⟩,
  ⟨"49", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"5", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"50", "Sea Fish…", false, []⟩,
  ⟨"51", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"52", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"54", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"56", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"57", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"58", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Agricult…", true, ["- rev. 200…"]⟩,
  ⟨"60", "General …", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 3 r…"]⟩,
  ⟨"61", "General …", true, ["- rev. 199…"]⟩,
  ⟨"62", "Remissio…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"64", "Urban Cl…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Register…", false, []⟩,
  ⟨"66", "Footways…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"68", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"69", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"7", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"71", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"72", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"73", "Housing …", false, []⟩,
  ⟨"74", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"75", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"76", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Urban Cl…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .expired, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding] := by decide +kernel

example : compare "422" "43" = .lt := by decide +kernel

