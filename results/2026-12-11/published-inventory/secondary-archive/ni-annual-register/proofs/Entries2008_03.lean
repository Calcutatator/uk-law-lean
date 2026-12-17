import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"242", "Police P…", false, ["Reg. 4 a…", "Reg. 8 a…", "Reg. 14 …", "Reg. 19 …", "Reg. 23 …", "Pt. 8 in…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

