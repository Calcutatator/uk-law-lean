import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Inquiry …", false, []⟩,
  ⟨"172", "New Fire…", false, []⟩,
  ⟨"173", "Gas and …", false, []⟩,
  ⟨"174", "Renewabl…", false, []⟩,
  ⟨"175", "Rules of…", false, []⟩,
  ⟨"176", "Road Rac…", true, []⟩,
  ⟨"177", "Control …", false, []⟩,
  ⟨"178", "Healthy …", false, []⟩,
  ⟨"179", "Local Go…", false, []⟩,
  ⟨"18", "County C…", false, []⟩,
  ⟨"180", "Specifie…", false, []⟩,
  ⟨"181", "Sex Disc…", false, []⟩,
  ⟨"182", "Child Su…", false, []⟩,
  ⟨"183", "Local Go…", false, []⟩,
  ⟨"184", "Road Rac…", true, []⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"187", "Loading …", false, []⟩,
  ⟨"188", "Frome St…", false, []⟩,
  ⟨"189", "Allocati…", false, []⟩,
  ⟨"19", "County C…", false, []⟩,
  ⟨"190", "Child Su…", false, []⟩,
  ⟨"191", "Social F…", false, []⟩,
  ⟨"192", "Criminal…", false, []⟩,
  ⟨"193", "Road Rac…", true, []⟩,
  ⟨"194", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"195", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"196", "Road Tra…", false, []⟩,
  ⟨"197", "Road Tra…", false, []⟩,
  ⟨"198", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"199", "Employer…", true, ["- rev. 201…"]⟩,
  ⟨"2", "Employme…", false, ["Reg. 4 r…"]⟩,
  ⟨"20", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"200", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"201", "Child Ma…", false, ["Art. 3 a…", "Art. 4 e…"]⟩,
  ⟨"202", "Rules of…", false, []⟩,
  ⟨"203", "Magistra…", false, []⟩,
  ⟨"204", "Optical …", false, []⟩,
  ⟨"205", "Smoke Co…", false, ["Sch. am.…"]⟩,
  ⟨"206", "Biocidal…", false, ["Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 16 …", "Reg. 18 …", "Reg. 24 …", "Sch. 1 a…", "Sch. 2 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

