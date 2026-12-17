import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"191", "Farm Div…", false, []⟩,
  ⟨"192", "Family C…", false, []⟩,
  ⟨"193", "Income S…", false, []⟩,
  ⟨"194", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"195", "Trunk Ro…", false, []⟩,
  ⟨"196", "Sheep Sc…", false, []⟩,
  ⟨"197", "Export o…", true, ["- rev. 198…"]⟩,
  ⟨"198", "Portmore…", false, []⟩,
  ⟨"199", "Former R…", false, []⟩,
  ⟨"2", "Licensin…", false, []⟩,
  ⟨"20", "Social F…", false, ["Appl. wi…", "Reg. 2 s…", "Reg. 2 a…"]⟩,
  ⟨"200", "Industri…", false, []⟩,
  ⟨"201", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"202", "Licensin…", false, []⟩,
  ⟨"203", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"204", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"205", "Family C…", false, ["Reg. 4 r…"]⟩,
  ⟨"206", "Misuse o…", true, ["- rev. 200…"]⟩,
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
  ⟨"235", "Game Bir…", false, []⟩
]
private def catalogueNumbers : List String := ["191", "192", "193", "194", "196", "197", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "225", "226", "227", "228", "23", "233", "234", "235"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
