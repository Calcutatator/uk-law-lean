import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Racolpa …", false, []⟩,
  ⟨"208", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"209", "Genetica…", false, ["Sch. am.…"]⟩,
  ⟨"21", "Rates (R…", false, []⟩,
  ⟨"210", "Material…", true, ["- rev. 200…"]⟩,
  ⟨"211", "Road Rac…", true, []⟩,
  ⟨"212", "Road Tra…", false, []⟩,
  ⟨"213", "Prohibit…", false, []⟩,
  ⟨"214", "Loughsho…", false, []⟩,
  ⟨"215", "Westrock…", false, []⟩,
  ⟨"216", "Road Rac…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Seagoe R…", false, []⟩,
  ⟨"218", "Kirk Roa…", false, []⟩,
  ⟨"219", "Unfair A…", false, []⟩,
  ⟨"22", "Motor Ve…", false, []⟩,
  ⟨"220", "Road Rac…", true, []⟩,
  ⟨"221", "Children…", false, ["Reg. 8 a…"]⟩,
  ⟨"222", "Planning…", false, ["Regs. re…", "Applied …", "Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 7 r…", "Reg. 5A …", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 12,…", "Reg. 14 …", "Reg. 15 …", "Reg. 16A…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"223", "Medicine…", false, []⟩,
  ⟨"224", "Seven Mi…", false, []⟩,
  ⟨"225", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"226", "Health a…", false, []⟩,
  ⟨"227", "Registra…", false, ["Reg. 2 a…"]⟩,
  ⟨"228", "Road Rac…", true, []⟩,
  ⟨"229", "Pollutio…", true, ["- rev. 200…"]⟩,
  ⟨"23", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"230", "Health a…", false, []⟩,
  ⟨"231", "Pharmace…", false, ["Regs. 14…"]⟩,
  ⟨"232", "Food Pro…", false, []⟩,
  ⟨"233", "Feed (Co…", true, ["- rev. 200…"]⟩,
  ⟨"234", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"235", "Medicine…", false, []⟩,
  ⟨"236", "Loading …", false, []⟩,
  ⟨"237", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"238", "Medicine…", false, []⟩,
  ⟨"239", "Medicine…", false, []⟩,
  ⟨"24", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"240", "Medicine…", false, []⟩,
  ⟨"241", "Road Tra…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11A…", "Reg. 13 …", "Reg. 15 …", "Sch. 2 a…"]⟩,
  ⟨"242", "Criminal…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

