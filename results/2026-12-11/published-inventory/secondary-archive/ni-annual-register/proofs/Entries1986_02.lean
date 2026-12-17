import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"172", "Daisyfie…", false, []⟩,
  ⟨"173", "Traffic …", false, []⟩,
  ⟨"174", "Mental H…", false, ["Reg. 2 a…", "Reg. 3 s…", "Regs. 4,…", "Sch. am.…"]⟩,
  ⟨"175", "Magistra…", false, []⟩,
  ⟨"176", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"177", "One-Way …", false, []⟩,
  ⟨"178", "Wheatfie…", true, ["- rev. 200…"]⟩,
  ⟨"179", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 s…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 12A…", "Reg. 13A…", "Reg. 13B…", "Reg. 15 …", "Reg. 18 …", "Reg. 18A…", "Reg. 18B…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Regs. 28…", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 36 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"18", "Nursing …", true, ["- Null and…"]⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Linn Roa…", false, []⟩,
  ⟨"182", "Route DR…", false, []⟩,
  ⟨"183", "Route UR…", false, []⟩,
  ⟨"184", "Rules of…", false, []⟩,
  ⟨"185", "Public H…", false, []⟩,
  ⟨"186", "Road Rac…", true, []⟩,
  ⟨"187", "Road Rac…", true, []⟩,
  ⟨"188", "Notifica…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Fairhill…", false, []⟩,
  ⟨"19", "Home Pur…", false, []⟩,
  ⟨"190", "Route C2…", false, []⟩,
  ⟨"191", "Industri…", false, []⟩,
  ⟨"192", "Industri…", false, []⟩,
  ⟨"193", "Mental H…", false, ["Pt. 3A i…", "Rules 2 …", "Rules 3A…", "Rule 8 a…", "Rules 16…", "Rules 21…", "Rule 26 …", "Rule 29 …", "Rule 29A…", "Rule 30 …", "Rule 31 …", "Sch. am.…"]⟩,
  ⟨"194", "Electora…", true, ["- rev. 198…"]⟩,
  ⟨"195", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"196", "Road Rac…", true, []⟩,
  ⟨"197", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Road Rac…", true, []⟩,
  ⟨"199", "Road Rac…", true, []⟩,
  ⟨"2", "Horned C…", false, []⟩,
  ⟨"20", "Control …", false, []⟩,
  ⟨"200", "Royal Ul…", false, ["Reg. 3 a…", "Reg. 4 a…", "Regs. 5,…", "Reg. 10 …", "Reg. 12 …"]⟩,
  ⟨"201", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"202", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"203", "Rules of…", false, []⟩,
  ⟨"204", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"205", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"206", "Redundan…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

