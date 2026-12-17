import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Grammar …", false, ["Reg. 6 a…", "Reg. 6 s…"]⟩,
  ⟨"172", "Food (Co…", true, ["- rev. 200…"]⟩,
  ⟨"173", "Road Rac…", true, []⟩,
  ⟨"174", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"175", "One-Way …", false, []⟩,
  ⟨"176", "Roads (C…", false, []⟩,
  ⟨"177", "Electric…", true, ["- rev. 200…"]⟩,
  ⟨"178", "Electric…", false, ["Reg. 2 a…"]⟩,
  ⟨"179", "Electric…", false, []⟩,
  ⟨"18", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"180", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"181", "Food Pro…", false, []⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Homes In…", false, ["- rev. wit…"]⟩,
  ⟨"184", "Certifie…", false, []⟩,
  ⟨"185", "Extingui…", false, []⟩,
  ⟨"186", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Fertilis…", false, ["Am. - 19…", "Mod. - 2…", "Reg. 1 r…", "Reg. 1A …", "Reg. 2 r…", "Reg. 2A …", "Reg. 2B …", "Reg. 3A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"188", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"189", "One-Way …", false, []⟩,
  ⟨"19", "Judgment…", true, ["- rev. 199…"]⟩,
  ⟨"190", "Oilseeds…", true, ["- rev. SI …"]⟩,
  ⟨"191", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"192", "Pharmace…", true, ["- rev. 199…"]⟩,
  ⟨"193", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"194", "Pensions…", true, ["- rev. 199…"]⟩,
  ⟨"195", "Control …", false, ["Sch. 2 r…"]⟩,
  ⟨"196", "Health a…", false, []⟩,
  ⟨"197", "Teachers…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Criminal…", true, ["- rev. 199…"]⟩,
  ⟨"199", "Diseases…", false, []⟩,
  ⟨"2", "Freight …", false, ["Regs. 2,…", "Reg. 7 r…", "Regs. 7,…"]⟩,
  ⟨"20", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Regs. 2A…", "Reg. 2A …", "Reg. 2B …", "Reg. 2C …", "Reg. 2 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 s…", "Reg. 7 r…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8 s…", "Reg. 8 r…", "Regs. 8A…", "Reg. 8A …", "Reg. 8BA…", "Regs. 8C…", "Reg. 9 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"200", "General …", true, ["- rev. 199…"]⟩,
  ⟨"201", "Income-R…", false, ["Reg. 1 a…", "Reg. 4 a…"]⟩,
  ⟨"202", "Crown Co…", false, []⟩,
  ⟨"203", "Social S…", false, []⟩,
  ⟨"204", "Rules of…", false, []⟩,
  ⟨"205", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"206", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

