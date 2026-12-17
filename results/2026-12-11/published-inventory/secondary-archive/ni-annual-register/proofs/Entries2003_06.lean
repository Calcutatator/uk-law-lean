import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"316", "Pensions…", false, []⟩,
  ⟨"317", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"318", "Race Rel…", false, []⟩,
  ⟨"319", "Control …", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 11 …", "Reg. 12 …", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"32", "Magistra…", true, ["- rev. 200…"]⟩,
  ⟨"320", "Health a…", false, []⟩,
  ⟨"321", "Castle S…", false, []⟩,
  ⟨"322", "Trunk Ro…", false, []⟩,
  ⟨"323", "Criminal…", false, ["Sch. cer…"]⟩,
  ⟨"324", "Misuse o…", false, []⟩,
  ⟨"325", "General …", false, []⟩,
  ⟨"326", "Off-Stre…", false, []⟩,
  ⟨"327", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"328", "Road Rac…", true, []⟩,
  ⟨"329", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Regs 2, …"]⟩,
  ⟨"33", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"330", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"331", "Trade Un…", true, ["- rev. 201…"]⟩,
  ⟨"332", "Employme…", false, []⟩,
  ⟨"333", "Markvill…", false, []⟩,
  ⟨"334", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"335", "Off-Stre…", false, []⟩,
  ⟨"336", "Industri…", false, []⟩,
  ⟨"337", "Occupati…", false, []⟩,
  ⟨"338", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"339", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"34", "Control …", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2A …", "Sch. 7 a…"]⟩,
  ⟨"340", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"341", "Race Rel…", false, []⟩,
  ⟨"342", "Air Qual…", false, ["Sch. am.…"]⟩,
  ⟨"343", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"344", "Access t…", false, ["Sch. 2. …"]⟩,
  ⟨"345", "Company …", false, []⟩,
  ⟨"346", "Company …", false, []⟩,
  ⟨"347", "Companie…", true, ["- rev. 201…"]⟩,
  ⟨"348", "Health a…", false, []⟩,
  ⟨"349", "Social F…", false, []⟩,
  ⟨"35", "Control …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 8 a…", "Sch. 2 a…"]⟩,
  ⟨"350", "Motor Ha…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

