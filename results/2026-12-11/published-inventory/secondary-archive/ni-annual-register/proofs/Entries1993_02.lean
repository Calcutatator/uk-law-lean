import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Medicine…", false, []⟩,
  ⟨"172", "Medicine…", false, []⟩,
  ⟨"173", "Plastic …", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 i…", "Sch. 3 a…"]⟩,
  ⟨"174", "Child Su…", false, []⟩,
  ⟨"175", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"176", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"177", "Route A5…", false, []⟩,
  ⟨"178", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"179", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"18", "Dundrum …", false, []⟩,
  ⟨"180", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"181", "Superann…", false, []⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Friendly…", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Code of …", false, ["- rev. wit…"]⟩,
  ⟨"186", "Code of …", false, []⟩,
  ⟨"187", "Colleges…", false, []⟩,
  ⟨"188", "Temporar…", true, []⟩,
  ⟨"189", "West Str…", false, []⟩,
  ⟨"19", "Provisio…", true, ["- rev. 199…"]⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"192", "Animal B…", true, ["- rev. 200…"]⟩,
  ⟨"193", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"194", "Magistra…", false, []⟩,
  ⟨"195", "Social S…", false, ["Reg. 1 a…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"196", "Road Rac…", true, []⟩,
  ⟨"197", "Forest R…", true, ["- rev. 200…"]⟩,
  ⟨"198", "Part XXI…", false, []⟩,
  ⟨"199", "Companie…", false, []⟩,
  ⟨"2", "Temporar…", true, []⟩,
  ⟨"20", "Personal…", false, ["Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 9 a…", "Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"200", "Companie…", false, []⟩,
  ⟨"201", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"202", "Disabled…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 3A …", "Reg. 3AA…", "Regs. 3A…", "Regs. 3E…", "Reg. 3F …", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 s…", "Reg. 5 s…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 8 a…", "Reg. 8A …", "Reg. 8B …", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Sch. sub…", "Sch. am.…"]⟩,
  ⟨"203", "Level Cr…", false, []⟩,
  ⟨"204", "Belfast …", true, ["- rev. 199…"]⟩,
  ⟨"205", "Quality …", true, ["- rev. 200…"]⟩,
  ⟨"206", "Child Su…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

