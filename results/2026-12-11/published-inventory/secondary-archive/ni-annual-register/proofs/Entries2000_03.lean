import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Riverdal…", false, []⟩,
  ⟨"208", "Route A4…", false, []⟩,
  ⟨"209", "Welfare …", false, []⟩,
  ⟨"21", "Glenkyle…", false, []⟩,
  ⟨"210", "Divorce …", false, ["Reg. 3 a…", "Regs. 7,…"]⟩,
  ⟨"211", "Criminal…", false, []⟩,
  ⟨"212", "Legal Ai…", false, []⟩,
  ⟨"213", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"214", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"215", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"216", "Game Bir…", false, []⟩,
  ⟨"217", "General …", true, ["- rev. 200…"]⟩,
  ⟨"218", "Criminal…", false, []⟩,
  ⟨"219", "Part-tim…", false, ["Reg. 2 a…", "Reg. 8 r…", "Reg. 8 a…", "Reg. 8A …", "Regt. 13…", "Reg. 14 …"]⟩,
  ⟨"22", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"220", "Medicine…", false, []⟩,
  ⟨"221", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"222", "Income S…", false, []⟩,
  ⟨"223", "Road Rac…", true, []⟩,
  ⟨"224", "Anthrax …", false, []⟩,
  ⟨"225", "Anthrax …", false, []⟩,
  ⟨"226", "Criminal…", false, []⟩,
  ⟨"227", "Crown Co…", false, ["Reg. 1 r…", "Reg. 3 r…"]⟩,
  ⟨"228", "Fair Emp…", false, []⟩,
  ⟨"229", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"23", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"230", "Road Rac…", true, []⟩,
  ⟨"231", "Road Rac…", true, []⟩,
  ⟨"232", "Environm…", false, ["Regs. mo…", "Reg. 2 a…", "Reg. 11 …", "Sch. 1 a…"]⟩,
  ⟨"233", "Animal F…", false, []⟩,
  ⟨"234", "Processe…", true, ["- rev. 200…"]⟩,
  ⟨"235", "Infant F…", false, []⟩,
  ⟨"236", "One-Way …", false, []⟩,
  ⟨"237", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"238", "Road Rac…", true, []⟩,
  ⟨"239", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"24", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"240", "Industri…", false, []⟩,
  ⟨"241", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"242", "Social S…", false, ["Reg. 4 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

