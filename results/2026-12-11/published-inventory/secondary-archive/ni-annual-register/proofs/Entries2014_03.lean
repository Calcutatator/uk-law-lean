import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Police A…", false, []⟩,
  ⟨"208", "Groundwa…", false, []⟩,
  ⟨"209", "Sea Fish…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"21", "Misuse o…", false, []⟩,
  ⟨"210", "Road Rac…", true, []⟩,
  ⟨"211", "Parking …", false, []⟩,
  ⟨"212", "Road Rac…", true, []⟩,
  ⟨"213", "Pensions…", false, []⟩,
  ⟨"214", "Road Rac…", true, []⟩,
  ⟨"215", "Health a…", false, []⟩,
  ⟨"216", "Motor Ve…", false, []⟩,
  ⟨"217", "Road Rac…", true, []⟩,
  ⟨"218", "General …", false, ["Reg. 2 r…"]⟩,
  ⟨"219", "Crown Co…", false, []⟩,
  ⟨"22", "Rates (R…", false, []⟩,
  ⟨"220", "Rules of…", false, []⟩,
  ⟨"221", "Magistra…", false, []⟩,
  ⟨"222", "Criminal…", false, []⟩,
  ⟨"223", "Food Inf…", false, ["Pt. 4 in…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 10 …", "Reg. 12 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 6 r…", "Sch. 7 r…"]⟩,
  ⟨"224", "Control …", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 18 …", "Reg. 24 …"]⟩,
  ⟨"225", "Health a…", false, []⟩,
  ⟨"226", "Jobseeke…", false, []⟩,
  ⟨"227", "Motor Ve…", false, []⟩,
  ⟨"228", "Private …", false, []⟩,
  ⟨"229", "Level Cr…", false, []⟩,
  ⟨"23", "Gangmast…", false, ["Sch. am.…"]⟩,
  ⟨"230", "Road Tra…", false, []⟩,
  ⟨"231", "Road Tra…", false, []⟩,
  ⟨"232", "Road Tra…", false, []⟩,
  ⟨"233", "Road Tra…", false, []⟩,
  ⟨"234", "Road Tra…", false, []⟩,
  ⟨"235", "Social S…", false, []⟩,
  ⟨"236", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"237", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"238", "Taxis (2…", false, []⟩,
  ⟨"239", "Taxi Dri…", false, ["Reg. 13 …"]⟩,
  ⟨"24", "Parking …", false, []⟩,
  ⟨"240", "Parking …", false, []⟩,
  ⟨"241", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"242", "One-Way …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

