import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"192", "Industri…", false, []⟩,
  ⟨"193", "Mental H…", false, ["Pt. 3A i…", "Rules 2 …", "Rules 3A…", "Rule 8 a…", "Rules 16…", "Rules 21…", "Rule 26 …", "Rule 29 …", "Rule 29A…", "Rule 30 …", "Rule 31 …", "Sch. am.…"]⟩,
  ⟨"194", "Electora…", true, ["- rev. 198…"]⟩,
  ⟨"195", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"196", "Road Rac…", true, []⟩,
  ⟨"197", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Road Rac…", true, []⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "Horned C…", false, []⟩,
  ⟨"20", "Control …", false, []⟩,
  ⟨"200", "Royal Ul…", false, ["Reg. 3 a…", "Reg. 4 a…", "Regs. 5,…", "Reg. 10 …", "Reg. 12 …"]⟩,
  ⟨"201", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"202", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"203", "Rules of…", false, []⟩,
  ⟨"204", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"205", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"206", "Redundan…", true, ["- rev. 199…"]⟩,
  ⟨"207", "Pneumoco…", false, []⟩,
  ⟨"208", "Pneumoco…", false, ["- rev. wit…"]⟩,
  ⟨"209", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"21", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"210", "Legal Ai…", false, []⟩,
  ⟨"211", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Pensions…", false, []⟩,
  ⟨"214", "Game Bir…", true, ["- expired"]⟩,
  ⟨"215", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"216", "Prohibit…", false, ["Sch. 2 a…"]⟩,
  ⟨"217", "Road Rac…", true, []⟩,
  ⟨"218", "County C…", false, []⟩,
  ⟨"219", "Magistra…", false, ["Rules 2,…"]⟩,
  ⟨"22", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"220", "Roads (T…", true, []⟩,
  ⟨"221", "Child Be…", false, []⟩,
  ⟨"222", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Suppleme…", false, []⟩,
  ⟨"224", "Industri…", false, []⟩,
  ⟨"225", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"227", "Meat Pro…", true, ["- rev. 200…"]⟩,
  ⟨"228", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"229", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Statutor…", false, ["Art. 2 r…", "Art. 3 a…"]⟩,
  ⟨"230", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Supreme …", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["192", "193", "194", "195", "197", "2", "20", "200", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "218", "219", "22", "221", "222", "223", "224", "225", "226", "227", "228", "229", "23", "230", "231", "232"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
