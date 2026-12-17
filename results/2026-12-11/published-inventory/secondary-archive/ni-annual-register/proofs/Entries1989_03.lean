import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"208", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"209", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"21", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"210", "Rules of…", false, []⟩,
  ⟨"211", "County C…", false, []⟩,
  ⟨"212", "Game Bir…", false, []⟩,
  ⟨"213", "New Lodg…", false, []⟩,
  ⟨"214", "Blacks R…", false, []⟩,
  ⟨"215", "Ardoyne …", false, []⟩,
  ⟨"216", "European…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Matrimon…", false, []⟩,
  ⟨"218", "European…", true, ["- rev. 200…"]⟩,
  ⟨"219", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"22", "Educatio…", false, ["Sch. am.…"]⟩,
  ⟨"220", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"221", "Marketin…", false, ["Regs. 7,…"]⟩,
  ⟨"222", "Medicine…", false, []⟩,
  ⟨"223", "Mackey S…", false, []⟩,
  ⟨"224", "Carrigar…", false, []⟩,
  ⟨"225", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Environm…", true, ["- rev. 199…"]⟩,
  ⟨"227", "Financia…", false, []⟩,
  ⟨"228", "General …", true, ["- rev. 199…"]⟩,
  ⟨"229", "Food Lab…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"230", "Friendly…", true, ["- rev. 199…"]⟩,
  ⟨"231", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"233", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"234", "Motor Ve…", false, ["Reg. 3 a…", "Reg. 4 s…", "Reg. 8 a…", "Reg. 11 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 s…"]⟩,
  ⟨"235", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"236", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"237", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"238", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Set-Asid…", false, []⟩,
  ⟨"24", "Home Los…", false, []⟩,
  ⟨"240", "Pneumoco…", false, []⟩,
  ⟨"241", "Road Rac…", true, []⟩,
  ⟨"242", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

