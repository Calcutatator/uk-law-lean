import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Road Rac…", true, []⟩,
  ⟨"172", "Trunk Ro…", false, []⟩,
  ⟨"173", "Whole of…", false, []⟩,
  ⟨"174", "Private …", false, []⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Diseases…", false, []⟩,
  ⟨"177", "Carriage…", false, []⟩,
  ⟨"178", "Police S…", false, []⟩,
  ⟨"179", "Control …", false, ["Reg. 11 …", "Sch. 2 a…"]⟩,
  ⟨"18", "Road Tra…", false, ["Reg. 1 a…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"180", "Food Add…", true, ["- rev. 201…"]⟩,
  ⟨"181", "Jobseeke…", false, []⟩,
  ⟨"182", "Children…", false, []⟩,
  ⟨"183", "Local Go…", false, ["Regs. re…"]⟩,
  ⟨"184", "Student …", true, ["- rev. 201…"]⟩,
  ⟨"185", "Potatoes…", true, ["- rev. 202…"]⟩,
  ⟨"186", "Building…", false, []⟩,
  ⟨"187", "Building…", false, []⟩,
  ⟨"188", "Penalty …", true, ["- rev. 201…"]⟩,
  ⟨"189", "Magistra…", false, []⟩,
  ⟨"19", "Road Tra…", false, ["Reg. 8 a…", "Reg. 19 …", "Reg. 20 …"]⟩,
  ⟨"190", "Magistra…", false, []⟩,
  ⟨"191", "Prison S…", false, []⟩,
  ⟨"192", "Building…", false, ["Regs. ap…", "Pt. M in…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 11 …", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Reg. 38 …", "Reg. 40 …", "Reg. 43 …", "Regs. 43…", "Reg. 43B…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"193", "Cycle Ro…", false, []⟩,
  ⟨"194", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"195", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"196", "Durham S…", false, []⟩,
  ⟨"197", "Control …", false, ["Art. 10 …", "Sch. 1 r…"]⟩,
  ⟨"198", "Bus Lane…", false, ["Arts. 2 …", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"199", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"2", "Official…", false, ["Sch. am.…"]⟩,
  ⟨"20", "High Hed…", false, []⟩,
  ⟨"200", "Cycle Ro…", false, []⟩,
  ⟨"201", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"202", "Parking …", false, ["Art. 4 a…", "Art. 10 …", "Art. 17 …", "Art. 18 …", "Sch. 3 a…", "Schs. 4 …"]⟩,
  ⟨"203", "Penalty …", false, []⟩,
  ⟨"204", "Road Rac…", true, []⟩,
  ⟨"205", "Road Rac…", true, []⟩,
  ⟨"206", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

