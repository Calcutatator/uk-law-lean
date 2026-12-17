import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"198", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"199", "County C…", false, []⟩,
  ⟨"2", "On-Stree…", false, []⟩,
  ⟨"20", "Deposits…", false, []⟩,
  ⟨"200", "Safeguar…", false, ["Art. 3 a…"]⟩,
  ⟨"201", "Safeguar…", false, []⟩,
  ⟨"202", "Safeguar…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"203", "Safeguar…", false, ["Reg. 3 a…"]⟩,
  ⟨"204", "College …", false, []⟩,
  ⟨"205", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"206", "Old Carr…", false, []⟩,
  ⟨"207", "Medicine…", false, []⟩,
  ⟨"208", "Medicine…", false, []⟩,
  ⟨"209", "Road Rac…", true, []⟩,
  ⟨"21", "Heath an…", true, ["- rev. 200…"]⟩,
  ⟨"210", "Road Rac…", true, []⟩,
  ⟨"211", "Road Rac…", true, []⟩,
  ⟨"212", "Road Rac…", true, []⟩,
  ⟨"213", "Road Rac…", true, []⟩,
  ⟨"214", "Road Rac…", true, []⟩,
  ⟨"215", "Bus Lane…", false, []⟩,
  ⟨"216", "Roads (S…", false, []⟩,
  ⟨"217", "Criminal…", false, []⟩,
  ⟨"218", "Road Rac…", true, []⟩,
  ⟨"219", "General …", true, ["- rev. 201…"]⟩,
  ⟨"22", "Rules of…", false, []⟩,
  ⟨"220", "Loading …", false, []⟩,
  ⟨"221", "Meadowvi…", false, []⟩,
  ⟨"222", "Pharmace…", false, []⟩,
  ⟨"223", "Road Tra…", false, []⟩,
  ⟨"224", "Road Rac…", true, []⟩,
  ⟨"225", "Magistra…", false, []⟩,
  ⟨"226", "Valuatio…", false, ["Reg. 3 a…"]⟩,
  ⟨"227", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"228", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"229", "Loading …", false, []⟩,
  ⟨"23", "Criminal…", false, ["Sch. am.…"]⟩,
  ⟨"230", "Taxis (A…", false, []⟩,
  ⟨"231", "Quality …", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 15A…", "Sch. 1 s…", "Sch. 4 a…"]⟩,
  ⟨"232", "Foyle an…", false, []⟩,
  ⟨"233", "Safeguar…", false, []⟩,
  ⟨"234", "Disclosu…", false, []⟩,
  ⟨"235", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"236", "Disabili…", false, []⟩,
  ⟨"237", "Drinking…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 9 r…"]⟩,
  ⟨"238", "Firefigh…", false, []⟩,
  ⟨"239", "Spreadab…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…"]⟩,
  ⟨"24", "Family P…", false, []⟩,
  ⟨"240", "Reportin…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"241", "Energy P…", false, []⟩,
  ⟨"242", "Police P…", false, ["Reg. 4 a…", "Reg. 8 a…", "Reg. 14 …", "Reg. 19 …", "Reg. 23 …", "Pt. 8 in…"]⟩,
  ⟨"243", "Police P…", false, []⟩,
  ⟨"244", "Road Tra…", false, []⟩,
  ⟨"245", "Motor Ha…", false, []⟩,
  ⟨"246", "Waiting …", false, []⟩,
  ⟨"247", "Waiting …", false, []⟩,
  ⟨"248", "Legal ai…", false, []⟩,
  ⟨"249", "Care Tri…", false, []⟩,
  ⟨"25", "Pig Prod…", false, ["Art. 2 r…"]⟩,
  ⟨"250", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"251", "Magistra…", false, []⟩,
  ⟨"252", "Magistra…", false, []⟩
]
private def catalogueNumbers : List String := ["198", "199", "20", "200", "201", "202", "203", "205", "21", "217", "219", "22", "222", "223", "225", "226", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "248", "249", "25", "250", "251", "252"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
