import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"192", "One-Way …", false, []⟩,
  ⟨"193", "Road Rac…", true, []⟩,
  ⟨"194", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"195", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"196", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"197", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Food Saf…", true, ["- rev. 201…"]⟩,
  ⟨"199", "Temporar…", true, []⟩,
  ⟨"2", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"20", "Time Off…", false, []⟩,
  ⟨"200", "Temporar…", true, []⟩,
  ⟨"201", "Blood Te…", false, []⟩,
  ⟨"202", "Social S…", false, []⟩,
  ⟨"203", "Food Saf…", false, ["Art. 6 r…", "Art. 7 r…", "Art. 8 r…", "Art. 12 …", "Art. 13 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1 P…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 r…", "Sch. 4 a…", "Sch. 5 r…", "Sch. 6 r…", "Sch. 10 …"]⟩,
  ⟨"204", "Income-R…", false, []⟩,
  ⟨"205", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"206", "Road Rac…", true, []⟩,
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
  ⟨"242", "Sealing …", false, []⟩,
  ⟨"243", "Redundan…", false, []⟩
]
private def catalogueNumbers : List String := ["192", "194", "195", "196", "197", "198", "2", "20", "201", "202", "203", "204", "205", "209", "21", "210", "213", "214", "215", "216", "218", "219", "220", "221", "222", "223", "224", "230", "231", "232", "233", "235", "236", "237", "238", "239", "24", "240", "242", "243"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
