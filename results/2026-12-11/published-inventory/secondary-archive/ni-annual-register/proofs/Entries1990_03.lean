import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"208", "Road Rac…", true, []⟩,
  ⟨"209", "Road Rac…", true, []⟩,
  ⟨"21", "Route DR…", false, []⟩,
  ⟨"210", "Export o…", true, ["- rev. 199…"]⟩,
  ⟨"211", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"212", "Blood Te…", false, []⟩,
  ⟨"213", "Income S…", false, []⟩,
  ⟨"214", "Former R…", false, []⟩,
  ⟨"215", "Intensiv…", true, ["- rev. 199…"]⟩,
  ⟨"216", "Road Rac…", true, []⟩,
  ⟨"217", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"218", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"219", "Spirit D…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 s…", "Reg. 4 r…", "Reg. 5 a…", "Reg 5A i…", "Sch. sub…"]⟩,
  ⟨"22", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"220", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"221", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"222", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"223", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"224", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"225", "Taxis (D…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Farm and…", false, []⟩,
  ⟨"227", "Medicine…", false, []⟩,
  ⟨"228", "Medicine…", false, []⟩,
  ⟨"229", "Kimona D…", false, []⟩,
  ⟨"23", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"230", "Murphy C…", false, []⟩,
  ⟨"231", "Ardowen,…", false, []⟩,
  ⟨"232", "Farm and…", false, []⟩,
  ⟨"233", "Road Rac…", true, []⟩,
  ⟨"234", "County C…", false, []⟩,
  ⟨"235", "Route B5…", false, []⟩,
  ⟨"236", "Former R…", false, []⟩,
  ⟨"237", "Lotterie…", true, ["- rev. 199…"]⟩,
  ⟨"238", "Gaming a…", false, ["Art. 2 r…"]⟩,
  ⟨"239", "Game Bir…", false, []⟩,
  ⟨"24", "Criminal…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Road Rac…", true, []⟩,
  ⟨"241", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"242", "Medicine…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

