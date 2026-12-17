import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Road Rac…", true, []⟩,
  ⟨"316", "Road Rac…", true, []⟩,
  ⟨"317", "Tullaghm…", false, []⟩,
  ⟨"318", "Knockagh…", false, []⟩,
  ⟨"319", "Children…", false, ["Art. 3 r…", "Sch. 1 r…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"32", "Water Re…", false, ["- rev. wit…"]⟩,
  ⟨"320", "Planning…", false, []⟩,
  ⟨"321", "Pensions…", false, []⟩,
  ⟨"322", "Gilford …", false, []⟩,
  ⟨"323", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"324", "Children…", false, ["Appl. wi…", "Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"325", "Passenge…", false, ["Regs. 2,…"]⟩,
  ⟨"326", "Court Se…", false, []⟩,
  ⟨"327", "Whole of…", false, []⟩,
  ⟨"328", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"329", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"33", "Social S…", false, []⟩,
  ⟨"330", "Fish Hea…", true, ["- rev. 200…"]⟩,
  ⟨"331", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"332", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"333", "T4 Lisbu…", false, []⟩,
  ⟨"334", "T5 Craig…", false, []⟩,
  ⟨"335", "Electric…", false, ["Reg. 15 …"]⟩,
  ⟨"336", "Special …", false, ["Sch. am.…"]⟩,
  ⟨"337", "Special …", false, []⟩,
  ⟨"338", "Dunhill …", false, []⟩,
  ⟨"339", "Special …", false, []⟩,
  ⟨"34", "Social S…", false, []⟩,
  ⟨"340", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"341", "Police S…", false, ["Sch. rev…"]⟩,
  ⟨"342", "Pension …", false, []⟩,
  ⟨"343", "Pension …", false, []⟩,
  ⟨"344", "Pension …", false, ["Reg. 3 a…"]⟩,
  ⟨"345", "Employme…", false, []⟩,
  ⟨"346", "Off-Stre…", false, []⟩,
  ⟨"347", "Prohibit…", false, []⟩,
  ⟨"348", "Road Rac…", true, []⟩,
  ⟨"349", "Shrimp F…", false, ["Art. 2 a…"]⟩,
  ⟨"35", "Poultry …", true, ["- rev. 201…"]⟩,
  ⟨"350", "Sea Fish…", false, ["Art. 24 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

