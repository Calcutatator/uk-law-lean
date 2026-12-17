import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Occupati…", false, []⟩,
  ⟨"172", "Pension …", false, []⟩,
  ⟨"173", "Disabled…", false, []⟩,
  ⟨"174", "Renewabl…", false, []⟩,
  ⟨"175", "Employme…", false, []⟩,
  ⟨"176", "Employme…", false, []⟩,
  ⟨"177", "Public S…", false, []⟩,
  ⟨"178", "Welfare …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 4D …", "Reg. 4E …", "Reg. 4H …", "Regs. 4B…", "Reg. 7 a…", "Reg. 8A …", "Reg. 9A …", "Reg. 9 a…", "Reg. 10 …", "Regs. 10…", "Reg. 13 …"]⟩,
  ⟨"179", "Road Rac…", true, []⟩,
  ⟨"18", "Rates (T…", false, ["Art. 2 r…"]⟩,
  ⟨"180", "Tobacco …", false, ["Sch. sub…"]⟩,
  ⟨"181", "Road Tra…", false, []⟩,
  ⟨"182", "Road Tra…", false, []⟩,
  ⟨"183", "Local Go…", false, []⟩,
  ⟨"184", "Public S…", false, []⟩,
  ⟨"185", "Thorburn…", false, []⟩,
  ⟨"186", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"187", "Weights …", false, []⟩,
  ⟨"188", "Social S…", false, []⟩,
  ⟨"189", "Social S…", false, ["Sch. am.…"]⟩,
  ⟨"19", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"190", "Seed Pot…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 21 …", "Reg. 24A…", "Reg. 25 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"191", "Sex Disc…", false, []⟩,
  ⟨"192", "Occupati…", false, []⟩,
  ⟨"193", "Child Su…", false, []⟩,
  ⟨"194", "Penalty …", false, []⟩,
  ⟨"195", "Pensions…", false, []⟩,
  ⟨"196", "Automati…", true, ["- rev. 201…"]⟩,
  ⟨"197", "Criminal…", false, []⟩,
  ⟨"198", "Criminal…", false, []⟩,
  ⟨"199", "Access t…", false, []⟩,
  ⟨"2", "Passenge…", false, []⟩,
  ⟨"20", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"200", "Legal Ai…", false, []⟩,
  ⟨"201", "Legal Ai…", false, []⟩,
  ⟨"202", "Civil Le…", false, []⟩,
  ⟨"203", "Insolven…", false, []⟩,
  ⟨"204", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"205", "General …", false, ["Sch. am.…"]⟩,
  ⟨"206", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

