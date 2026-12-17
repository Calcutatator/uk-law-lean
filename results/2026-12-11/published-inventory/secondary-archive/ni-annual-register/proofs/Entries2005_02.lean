import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Occupati…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Sch. rev…"]⟩,
  ⟨"172", "Pension …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"173", "Pensions…", false, ["Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"174", "Independ…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 6. …", "Reg. 9A …", "Reg. 10 …", "Reg. 30 …", "Regs. 39…", "Reg. 42 …", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"175", "Nursing …", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 12 …", "Reg. 16 …", "Reg. 24 …", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"176", "Children…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 12 …", "Reg. 15 …", "Reg. 20 …", "Reg. 25 …", "Reg. 32 …", "Reg. 33 …", "Reg. 37 …", "Sch. 2 a…"]⟩,
  ⟨"177", "Electric…", false, []⟩,
  ⟨"178", "Care Tri…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 i…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 13 …", "Reg. 18 …", "Reg. 20 …", "Reg. 23 …", "Reg. 26 …", "Reg. 29 …", "Reg. 33 …", "Reg. 34 …", "Schs. 1,…", "Sch. 4 r…", "Sch. 6 a…", "Sch. 7 i…", "Sch. 7 a…"]⟩,
  ⟨"179", "Traffic …", false, []⟩,
  ⟨"18", "Sweetene…", true, ["- rev. 201…"]⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Teachers…", false, []⟩,
  ⟨"182", "Regulati…", false, ["Table su…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…"]⟩,
  ⟨"183", "Feedings…", false, []⟩,
  ⟨"184", "Medicate…", false, []⟩,
  ⟨"185", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"186", "Children…", false, []⟩,
  ⟨"187", "Gender R…", false, []⟩,
  ⟨"188", "Statutor…", false, []⟩,
  ⟨"189", "Children…", false, []⟩,
  ⟨"19", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"190", "Welfare …", false, []⟩,
  ⟨"191", "Rules of…", false, []⟩,
  ⟨"192", "Pensions…", false, []⟩,
  ⟨"193", "Occupati…", false, ["Reg. 2 a…"]⟩,
  ⟨"194", "Pension …", false, ["Reg. 2 r…"]⟩,
  ⟨"195", "Flush Ro…", false, []⟩,
  ⟨"196", "Route C5…", false, []⟩,
  ⟨"197", "Fortwill…", false, []⟩,
  ⟨"198", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"199", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Employer…", true, ["- rev. 200…"]⟩,
  ⟨"20", "Occupati…", false, []⟩,
  ⟨"200", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"201", "Miscella…", false, ["Regs. 3 …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"202", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"203", "Criminal…", false, []⟩,
  ⟨"204", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"205", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"206", "Local Go…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

