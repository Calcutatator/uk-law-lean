import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "One-Way …", false, []⟩,
  ⟨"208", "Companie…", false, []⟩,
  ⟨"209", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Social S…", false, ["Sch. 2 a…"]⟩,
  ⟨"210", "Little B…", false, []⟩,
  ⟨"211", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Road Rac…", true, []⟩,
  ⟨"213", "Road Rac…", true, []⟩,
  ⟨"214", "Control …", false, []⟩,
  ⟨"215", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"216", "Road Rac…", true, []⟩,
  ⟨"217", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"218", "Communit…", true, ["- rev. 200…"]⟩,
  ⟨"219", "Foyle Ar…", false, []⟩,
  ⟨"22", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"220", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"221", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"222", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"223", "Sheep Sc…", false, []⟩,
  ⟨"224", "Clovelly…", false, []⟩,
  ⟨"225", "Milk (Co…", true, ["- rev. SI …"]⟩,
  ⟨"226", "Road Rac…", true, []⟩,
  ⟨"227", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"228", "Financia…", false, []⟩,
  ⟨"229", "Milk Reg…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"230", "Social S…", false, []⟩,
  ⟨"231", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"233", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Magistra…", false, ["Rules 2,…", "Rule 4 r…", "Rules. 5…", "Rule 10 …", "Rule 22 …", "Sch. am.…"]⟩,
  ⟨"235", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"236", "One-Way …", false, []⟩,
  ⟨"237", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"238", "Prohibit…", false, []⟩,
  ⟨"239", "Poisons …", false, []⟩,
  ⟨"24", "Magistra…", false, ["Rules 2,…", "Sch. am.…"]⟩,
  ⟨"240", "Poisons …", false, []⟩,
  ⟨"241", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"242", "Control …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

