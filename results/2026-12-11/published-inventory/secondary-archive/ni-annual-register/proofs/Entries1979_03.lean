import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Road Hau…", true, ["- rev. 198…"]⟩,
  ⟨"208", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"209", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Oil Fuel…", true, ["- rev. 199…"]⟩,
  ⟨"210", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"211", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Selectiv…", false, []⟩,
  ⟨"214", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"215", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"216", "General …", true, ["- rev. 198…"]⟩,
  ⟨"217", "Eggs (Fe…", true, ["- rev. 198…"]⟩,
  ⟨"218", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"219", "Grammar …", true, ["- rev. 198…"]⟩,
  ⟨"22", "Employme…", false, []⟩,
  ⟨"220", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"221", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"222", "Local", true, []⟩,
  ⟨"223", "Local", true, []⟩,
  ⟨"224", "Local", true, []⟩,
  ⟨"225", "Local", true, []⟩,
  ⟨"226", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"227", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"228", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"229", "Listed C…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"230", "Local", true, []⟩,
  ⟨"231", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"232", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"233", "One-Way …", false, []⟩,
  ⟨"234", "Local", true, []⟩,
  ⟨"235", "Sea Fish…", true, ["- rev. 198…"]⟩,
  ⟨"236", "Local", true, []⟩,
  ⟨"237", "Local", true, []⟩,
  ⟨"238", "Factorie…", false, []⟩,
  ⟨"239", "Trunks A…", false, []⟩,
  ⟨"24", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"240", "Sugar Co…", true, ["- rev. w.e…"]⟩,
  ⟨"241", "Option M…", false, []⟩,
  ⟨"242", "Social S…", false, ["Am. - 19…", "Appl. wi…", "Reg. 2 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Sch. 1 a…", "Sch. 1 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

