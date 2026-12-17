import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"208", "Control …", false, []⟩,
  ⟨"209", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"21", "Social F…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"210", "Control …", false, []⟩,
  ⟨"211", "Insolven…", false, []⟩,
  ⟨"212", "Credit U…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Criminal…", false, []⟩,
  ⟨"214", "Personal…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"215", "Legal Ai…", true, ["- rev. 199…"]⟩,
  ⟨"216", "Mental H…", false, []⟩,
  ⟨"217", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"218", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"219", "Agricult…", true, ["- rev. 199…"]⟩,
  ⟨"22", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"220", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"221", "Emergenc…", false, ["Rules re…"]⟩,
  ⟨"222", "Glenlea …", false, []⟩,
  ⟨"223", "Hillview…", false, []⟩,
  ⟨"224", "Seymour …", false, []⟩,
  ⟨"225", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"227", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"228", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Coffee a…", true, ["- rev. 200…"]⟩,
  ⟨"230", "Road Rac…", true, []⟩,
  ⟨"231", "Road Rac…", true, []⟩,
  ⟨"232", "Former R…", true, []⟩,
  ⟨"233", "Ulster S…", false, []⟩,
  ⟨"234", "County C…", false, []⟩,
  ⟨"235", "Game Bir…", false, []⟩,
  ⟨"236", "Industri…", false, []⟩,
  ⟨"237", "Wages (1…", false, []⟩,
  ⟨"238", "Wages Co…", false, []⟩,
  ⟨"239", "Wages Co…", false, []⟩,
  ⟨"24", "Dangerou…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"241", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Pneumoco…", false, ["Reg. 3 a…", "Reg. 5 m…", "Regs. 5,…", "Reg. 6 m…", "Reg. 7 a…", "Reg. 7 m…", "Sch. sub…", "Sch. am.…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

