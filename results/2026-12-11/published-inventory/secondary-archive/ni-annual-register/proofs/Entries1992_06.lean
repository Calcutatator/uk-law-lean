import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"316", "Remunera…", false, []⟩,
  ⟨"317", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"318", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"319", "Roads (S…", false, ["Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"32", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A,…", "Reg. 2C …", "Reg. 2ZA…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 r…", "Regs. 5A…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 s…", "Reg. 9 r…", "Reg. 9A …", "Reg. 10 …", "Regs. 10…", "Reg. 10A…", "Reg. 10B…", "Reg. 10C…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Regs. 12…", "Reg. 12B…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2A …"]⟩,
  ⟨"320", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"321", "Anatomy …", false, []⟩,
  ⟨"322", "Traffic …", false, []⟩,
  ⟨"323", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"324", "Route U4…", false, []⟩,
  ⟨"325", "One-Way …", false, []⟩,
  ⟨"326", "Industri…", false, []⟩,
  ⟨"327", "Income-R…", true, ["- rev. 199…"]⟩,
  ⟨"328", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"329", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"33", "Dogs (Ex…", false, []⟩,
  ⟨"330", "Social S…", false, []⟩,
  ⟨"331", "Road Rac…", true, []⟩,
  ⟨"332", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"333", "Imported…", true, ["- rev. 199…"]⟩,
  ⟨"334", "Temporar…", true, []⟩,
  ⟨"335", "Register…", false, ["- rev. wit…"]⟩,
  ⟨"336", "Level Cr…", false, []⟩,
  ⟨"337", "Level Cr…", false, []⟩,
  ⟨"338", "Level Cr…", false, []⟩,
  ⟨"339", "Child Su…", true, ["- rev. 200…"]⟩,
  ⟨"34", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"340", "Child Su…", false, ["Appl. wi…", "Rev. wit…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 8 r…", "Reg. 8D …", "Reg. 10 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Reg. 19 …", "Reg. 20 …", "Reg. 22 …", "Reg. 29 …", "Reg. 31 …", "Reg. 31A…", "Regs. 38…", "Reg. 39 …", "Reg. 39Z…", "Reg. 51A…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"341", "Child Su…", false, ["Appl. wi…", "Rev. wit…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 10A…", "Reg. 10B…", "Reg. 10C…", "Reg. 11 …", "Reg. 15 …", "Reg. 18 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3B …", "Sch. 4 r…", "Sch. 4 a…"]⟩,
  ⟨"342", "Child Su…", false, ["Ref to -…", "Pt. II h…", "Pt. III …", "Pt. IV r…", "Reg. 1 a…", "Reg. 2 a…", "Regs. 1,…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 10A…", "Reg. 10B…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …"]⟩,
  ⟨"343", "Carmeen …", false, []⟩,
  ⟨"344", "Taxis (L…", true, ["- rev. 201…"]⟩,
  ⟨"345", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"346", "Mourne V…", false, []⟩,
  ⟨"347", "Child Su…", false, []⟩,
  ⟨"348", "Temporar…", true, []⟩,
  ⟨"349", "Pinkerto…", false, []⟩,
  ⟨"35", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"350", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

