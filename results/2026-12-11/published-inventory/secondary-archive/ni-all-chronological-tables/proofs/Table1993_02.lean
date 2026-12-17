import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"195", "Social S…", false, ["Reg. 1 a…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"196", "Road Rac…", true, []⟩,
  ⟨"197", "Forest R…", true, ["- rev. 200…"]⟩,
  ⟨"198", "Part XXI…", false, []⟩,
  ⟨"199", "Companie…", false, []⟩,
  ⟨"2", "Temporar…", true, []⟩,
  ⟨"20", "Personal…", false, ["Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 9 a…", "Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"200", "Companie…", false, []⟩,
  ⟨"201", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"202", "Disabled…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 3A …", "Reg. 3AA…", "Regs. 3A…", "Regs. 3E…", "Reg. 3F …", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 s…", "Reg. 5 s…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 8 a…", "Reg. 8A …", "Reg. 8B …", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Sch. sub…", "Sch. am.…"]⟩,
  ⟨"203", "Level Cr…", false, []⟩,
  ⟨"204", "Belfast …", true, ["- rev. 199…"]⟩,
  ⟨"205", "Quality …", true, ["- rev. 200…"]⟩,
  ⟨"206", "Child Su…", false, []⟩,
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
  ⟨"242", "Temporar…", true, []⟩,
  ⟨"243", "Kernan G…", false, []⟩,
  ⟨"244", "Laganban…", false, []⟩,
  ⟨"245", "Route A1…", false, []⟩,
  ⟨"246", "Motor Ve…", false, []⟩
]
private def catalogueNumbers : List String := ["195", "197", "198", "199", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209", "21", "212", "213", "214", "215", "217", "218", "219", "220", "221", "222", "223", "225", "226", "227", "229", "233", "234", "235", "236", "237", "239", "24", "240", "246"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
