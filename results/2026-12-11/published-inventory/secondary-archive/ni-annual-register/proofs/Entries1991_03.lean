import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Finch Gr…", false, []⟩,
  ⟨"208", "Hazelbro…", false, []⟩,
  ⟨"209", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"21", "Farm and…", false, []⟩,
  ⟨"210", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"211", "Road Rac…", true, []⟩,
  ⟨"212", "Temporar…", false, []⟩,
  ⟨"213", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"214", "Food Saf…", false, []⟩,
  ⟨"215", "Detentio…", false, []⟩,
  ⟨"216", "Food Lab…", true, ["- rev. 199…"]⟩,
  ⟨"217", "Springhi…", false, []⟩,
  ⟨"218", "School A…", true, ["- rev. 199…"]⟩,
  ⟨"219", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"22", "Belmont …", false, []⟩,
  ⟨"220", "Criminal…", false, []⟩,
  ⟨"221", "Criminal…", true, ["- rev. 199…"]⟩,
  ⟨"222", "General …", true, ["- rev. 199…"]⟩,
  ⟨"223", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"224", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"225", "Route B9…", false, []⟩,
  ⟨"226", "Laburnum…", false, []⟩,
  ⟨"227", "Ferndale…", false, []⟩,
  ⟨"228", "Road Rac…", true, []⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Former R…", false, []⟩,
  ⟨"230", "Statutor…", false, []⟩,
  ⟨"231", "Rules of…", false, ["Rule 5 a…"]⟩,
  ⟨"232", "Rules of…", false, []⟩,
  ⟨"233", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"234", "Fair Hil…", false, []⟩,
  ⟨"235", "Oil Fuel…", true, ["- rev. SI …"]⟩,
  ⟨"236", "Intensiv…", false, ["Arts. 2,…", "Sch. sub…"]⟩,
  ⟨"237", "Poultry …", true, ["- rev. 199…"]⟩,
  ⟨"238", "Genetic …", false, ["- rev. wit…"]⟩,
  ⟨"239", "Mines (M…", true, ["- rev. 201…"]⟩,
  ⟨"24", "Control …", true, ["- rev. 202…"]⟩,
  ⟨"240", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Drumcor …", false, []⟩,
  ⟨"242", "Sealing …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

