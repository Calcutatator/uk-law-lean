import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"189", "Gangmast…", false, ["Reg. 3 a…"]⟩,
  ⟨"19", "Police S…", false, []⟩,
  ⟨"190", "Travelli…", false, []⟩,
  ⟨"191", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"192", "Departme…", false, []⟩,
  ⟨"193", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"194", "Road Rac…", true, []⟩,
  ⟨"195", "Medicine…", false, []⟩,
  ⟨"196", "Medicine…", false, []⟩,
  ⟨"197", "Medicine…", false, []⟩,
  ⟨"198", "Loading …", false, []⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "Official…", true, ["- rev. 200…"]⟩,
  ⟨"20", "Personal…", true, ["- rev. 200…"]⟩,
  ⟨"200", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"201", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"202", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"203", "Social S…", false, []⟩,
  ⟨"204", "Quarries…", false, ["Reg. 2 a…"]⟩,
  ⟨"205", "Quarries…", false, ["Reg. 3 a…", "Sch. 2 a…"]⟩,
  ⟨"206", "Labour R…", false, ["- rev. wit…"]⟩,
  ⟨"207", "Pharmace…", false, []⟩,
  ⟨"208", "Countrys…", false, []⟩,
  ⟨"209", "Environm…", false, []⟩,
  ⟨"21", "Insolven…", false, []⟩,
  ⟨"210", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"211", "Common A…", true, ["- rev. 201…"]⟩,
  ⟨"212", "Employme…", false, []⟩,
  ⟨"213", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"214", "Misuse o…", false, []⟩,
  ⟨"215", "Planning…", false, ["Rule. 2 …"]⟩,
  ⟨"216", "Loading …", false, []⟩,
  ⟨"217", "Ceramic …", true, ["- rev. 201…"]⟩,
  ⟨"218", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"219", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"22", "Insolven…", false, []⟩,
  ⟨"220", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"221", "Road Rac…", true, []⟩,
  ⟨"222", "Planning…", false, []⟩,
  ⟨"223", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"224", "Public A…", false, []⟩,
  ⟨"225", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"226", "Whole of…", false, []⟩,
  ⟨"227", "Bearnagh…", false, []⟩,
  ⟨"228", "Dunnalon…", false, []⟩,
  ⟨"229", "Dublin R…", false, []⟩,
  ⟨"23", "Insolven…", false, []⟩,
  ⟨"230", "Mountpot…", false, []⟩,
  ⟨"231", "Pensions…", false, []⟩,
  ⟨"232", "Agricult…", false, []⟩,
  ⟨"233", "Planning…", false, ["Rule 2 a…", "Rule 3 a…"]⟩,
  ⟨"234", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"235", "Gangmast…", false, []⟩,
  ⟨"236", "Road Rac…", true, []⟩,
  ⟨"237", "Railways…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 7A …", "Reg. 13 …", "Reg. 16A…", "Reg. 16 …", "Reg. 18 …", "Reg. 18A…", "Reg. 21 …", "Reg. 25 …", "Reg. 27 …", "Sch. 2 a…", "Sch. 3 s…", "Sch. 3 r…", "Sch. 6 i…", "Sch. 7 i…", "Sch. 7 a…"]⟩
]
private def catalogueNumbers : List String := ["189", "19", "190", "192", "193", "2", "20", "200", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "217", "218", "219", "22", "220", "222", "223", "224", "225", "226", "23", "231", "232", "233", "234", "235", "237"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
