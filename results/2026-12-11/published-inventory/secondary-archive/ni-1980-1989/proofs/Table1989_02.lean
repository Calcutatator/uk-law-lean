import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"191", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"192", "Road Rac…", true, []⟩,
  ⟨"193", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"194", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"195", "Road Rac…", true, []⟩,
  ⟨"196", "Road Rac…", true, []⟩,
  ⟨"197", "Health a…", false, []⟩,
  ⟨"198", "Central …", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"199", "New East…", false, []⟩,
  ⟨"2", "Artifici…", false, ["- rev. wit…"]⟩,
  ⟨"20", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"200", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"201", "Harbour …", false, ["Reg. 5 a…"]⟩,
  ⟨"202", "Roads (T…", true, []⟩,
  ⟨"203", "Motor Ve…", false, ["Reg. 1A …", "Reg. 2 s…"]⟩,
  ⟨"204", "Roads (T…", false, []⟩,
  ⟨"205", "Route DR…", false, []⟩,
  ⟨"206", "Former R…", false, []⟩,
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
  ⟨"238", "Motor Ve…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["191", "193", "194", "197", "198", "2", "20", "200", "201", "203", "204", "207", "208", "209", "21", "210", "211", "212", "216", "217", "218", "219", "22", "220", "221", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
