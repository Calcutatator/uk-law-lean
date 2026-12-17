import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Bus Lane…", false, []⟩,
  ⟨"172", "Road Rac…", true, []⟩,
  ⟨"173", "Motorway…", false, []⟩,
  ⟨"174", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Biosecur…", false, []⟩,
  ⟨"177", "College …", false, []⟩,
  ⟨"178", "Road Rac…", true, []⟩,
  ⟨"179", "Motor Ve…", false, []⟩,
  ⟨"18", "Rates (A…", false, []⟩,
  ⟨"180", "Control …", false, ["Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"181", "Motor Ve…", false, []⟩,
  ⟨"182", "Taxis (L…", true, ["- rev. 201…"]⟩,
  ⟨"183", "Penalty …", false, []⟩,
  ⟨"184", "Companie…", false, ["Art. 2 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"185", "Social F…", true, ["- rev. 202…"]⟩,
  ⟨"186", "Employer…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 13 …", "Reg. 14 …"]⟩,
  ⟨"187", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"188", "Air Qual…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 18 …", "Reg. 19 …", "Reg. 25 …", "Reg. 28 …", "Sch. 1 a…"]⟩,
  ⟨"189", "Road Rac…", true, []⟩,
  ⟨"19", "School A…", false, []⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Road Rac…", true, []⟩,
  ⟨"192", "Road Rac…", true, []⟩,
  ⟨"193", "Public S…", false, []⟩,
  ⟨"194", "Rate Rel…", false, []⟩,
  ⟨"195", "Census O…", true, ["- rev. 202…"]⟩,
  ⟨"196", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"197", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"198", "Marketin…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 15 …", "Regs. 15…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 21 …", "Reg. 25 …", "Sch. 1 a…", "Sch. 2 s…"]⟩,
  ⟨"199", "Foyle Ar…", false, ["Reg. 2 a…"]⟩,
  ⟨"2", "Wild Bir…", false, []⟩,
  ⟨"20", "Pensions…", false, []⟩,
  ⟨"200", "Social S…", false, ["Reg. 3 r…", "Reg. 9 r…"]⟩,
  ⟨"201", "Travelli…", false, []⟩,
  ⟨"202", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"203", "Weights …", false, []⟩,
  ⟨"204", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"205", "Prohibit…", false, []⟩,
  ⟨"206", "Waiting …", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

