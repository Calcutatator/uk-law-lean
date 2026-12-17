import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"197", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Divorce …", true, ["- rev. 201…"]⟩,
  ⟨"199", "Industri…", false, []⟩,
  ⟨"2", "Capacity…", true, ["- rev. 199…"]⟩,
  ⟨"20", "Former R…", false, []⟩,
  ⟨"200", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"201", "Public S…", false, []⟩,
  ⟨"202", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"203", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"204", "Personal…", false, ["Reg. 1 a…", "Reg. 2 a…", "Regs. 3,…", "Reg. 4 a…"]⟩,
  ⟨"205", "Personal…", false, ["Reg. 1 a…", "Reg. 3 a…"]⟩,
  ⟨"206", "Weights …", true, ["- rev. 199…"]⟩,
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
  ⟨"242", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"243", "Magistra…", false, []⟩,
  ⟨"244", "Industri…", false, []⟩,
  ⟨"245", "Sludge (…", false, []⟩,
  ⟨"246", "Companie…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"247", "Somerset…", false, []⟩,
  ⟨"248", "Census R…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["197", "198", "199", "2", "200", "201", "202", "203", "204", "205", "206", "207", "210", "211", "212", "213", "215", "217", "218", "219", "22", "220", "221", "222", "223", "224", "225", "226", "23", "232", "234", "237", "238", "239", "24", "243", "244", "245", "246", "248"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
