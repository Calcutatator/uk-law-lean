import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "A25 Newt…", false, []⟩,
  ⟨"208", "Rules of…", false, []⟩,
  ⟨"209", "Tourist …", false, ["Sch. For…"]⟩,
  ⟨"21", "Motor Ve…", false, []⟩,
  ⟨"210", "Environm…", false, []⟩,
  ⟨"211", "Groundwa…", false, []⟩,
  ⟨"212", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"213", "Welfare …", false, []⟩,
  ⟨"214", "Register…", false, []⟩,
  ⟨"215", "Wildlife…", false, []⟩,
  ⟨"216", "Conserva…", false, []⟩,
  ⟨"217", "Food Add…", true, ["- rev. 201…"]⟩,
  ⟨"218", "Road Rac…", true, []⟩,
  ⟨"219", "Road Rac…", true, []⟩,
  ⟨"22", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"220", "Road Rac…", true, []⟩,
  ⟨"221", "Road Rac…", true, []⟩,
  ⟨"222", "Employme…", false, []⟩,
  ⟨"223", "Marketin…", false, []⟩,
  ⟨"224", "Justice …", false, []⟩,
  ⟨"225", "Magistra…", false, []⟩,
  ⟨"226", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"227", "Local Go…", false, []⟩,
  ⟨"228", "Local Go…", false, []⟩,
  ⟨"229", "Rules of…", false, []⟩,
  ⟨"23", "Motor Ve…", false, []⟩,
  ⟨"230", "Crown Co…", false, []⟩,
  ⟨"231", "Social S…", false, []⟩,
  ⟨"232", "Waste (F…", false, []⟩,
  ⟨"233", "Plant He…", false, []⟩,
  ⟨"234", "Strategi…", false, []⟩,
  ⟨"235", "Passenge…", false, []⟩,
  ⟨"236", "Plastic …", false, ["Reg. 3 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …"]⟩,
  ⟨"237", "Industri…", false, ["Reg. 3 a…"]⟩,
  ⟨"238", "Chemical…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 7 a…"]⟩,
  ⟨"239", "Controls…", false, ["Reg. 2 a…", "Reg. 4 r…", "Reg. 4 i…", "Reg. 8 a…"]⟩,
  ⟨"24", "Motor Ve…", false, []⟩,
  ⟨"240", "Ozone - …", false, ["Reg. 2 a…"]⟩,
  ⟨"241", "Housing …", false, []⟩,
  ⟨"242", "Road Tra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

