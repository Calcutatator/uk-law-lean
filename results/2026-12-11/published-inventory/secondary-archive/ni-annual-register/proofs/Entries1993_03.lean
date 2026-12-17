import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"208", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"209", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"21", "Electric…", true, ["- rev. 201…"]⟩,
  ⟨"210", "Road Rac…", true, []⟩,
  ⟨"211", "Hughes C…", false, []⟩,
  ⟨"212", "Control …", false, []⟩,
  ⟨"213", "On-Stree…", false, []⟩,
  ⟨"214", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"215", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"216", "Road Rac…", true, []⟩,
  ⟨"217", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"218", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"219", "Welfare …", false, ["Reg. 4 r…"]⟩,
  ⟨"22", "Arbour S…", false, []⟩,
  ⟨"220", "Companie…", false, []⟩,
  ⟨"221", "Offshore…", true, ["- rev. 200…"]⟩,
  ⟨"222", "Social S…", false, []⟩,
  ⟨"223", "Royal Ul…", false, []⟩,
  ⟨"224", "Moyard P…", false, []⟩,
  ⟨"225", "Level Cr…", false, []⟩,
  ⟨"226", "Level Cr…", false, []⟩,
  ⟨"227", "Level Cr…", false, []⟩,
  ⟨"228", "Brantwoo…", false, []⟩,
  ⟨"229", "Social S…", false, []⟩,
  ⟨"23", "Drumawil…", false, []⟩,
  ⟨"230", "Kilmakev…", false, []⟩,
  ⟨"231", "Temporar…", true, []⟩,
  ⟨"232", "Road Rac…", true, []⟩,
  ⟨"233", "Income-R…", false, ["Reg. 1 a…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"234", "Health a…", false, ["Reg. 8 r…"]⟩,
  ⟨"235", "Income S…", false, []⟩,
  ⟨"236", "Emulsifi…", true, ["- rev. 199…"]⟩,
  ⟨"237", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"238", "Road Rac…", true, []⟩,
  ⟨"239", "Sheep Sc…", false, []⟩,
  ⟨"24", "Radioact…", false, []⟩,
  ⟨"240", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"242", "Temporar…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

