import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"316", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"317", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"318", "Teachers…", false, ["Reg. 3 a…", "Reg. 7 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 6 a…"]⟩,
  ⟨"319", "Fire Ser…", false, []⟩,
  ⟨"32", "Canal Qu…", false, []⟩,
  ⟨"320", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"321", "Temporar…", true, []⟩,
  ⟨"322", "County C…", false, []⟩,
  ⟨"323", "Offshore…", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 7 a…"]⟩,
  ⟨"324", "Occupati…", false, []⟩,
  ⟨"325", "Pneumoco…", false, []⟩,
  ⟨"326", "Health a…", false, ["Pt. 2 am…", "Pt. 3 re…", "Pt. 5A i…", "Pt. 7 am…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 5A …", "Regs. 5A…", "Regs. 5B…", "Regs. 5F…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 19 …", "Reg. 20 …", "Reg. 23 …", "Reg. 25 …", "Regs. 25…", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 32 …", "Regs. 34…", "Reg. 36 …", "Reg. 37 …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 5 a…", "Sch. 7 a…", "Sch. 8 a…", "Sch. 10 …", "Sch. 11 …"]⟩,
  ⟨"327", "Royal Ul…", false, []⟩,
  ⟨"328", "Upper Dr…", false, []⟩,
  ⟨"329", "Egg Prod…", true, ["- rev. 200…"]⟩,
  ⟨"33", "Judicial…", false, []⟩,
  ⟨"330", "Extracti…", true, ["- rev. 201…"]⟩,
  ⟨"331", "Road Rac…", true, []⟩,
  ⟨"332", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"334", "Judgment…", false, []⟩,
  ⟨"335", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Temporar…", true, []⟩,
  ⟨"337", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"338", "Social S…", false, []⟩,
  ⟨"339", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"34", "Children…", false, []⟩,
  ⟨"340", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"341", "Social S…", false, []⟩,
  ⟨"342", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"343", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"344", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"345", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"346", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"347", "Great Pa…", false, []⟩,
  ⟨"348", "Hurkleto…", false, []⟩,
  ⟨"349", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"35", "Protecti…", false, []⟩,
  ⟨"350", "Social S…", false, ["Reg. 3 r…", "Reg. 7 r…", "Reg. 9 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

