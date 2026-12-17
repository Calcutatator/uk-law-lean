import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"71", "Optical …", false, ["Reg. 6 r…"]⟩,
  ⟨"72", "Dental C…", false, []⟩,
  ⟨"73", "Employme…", false, []⟩,
  ⟨"74", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"75", "Colours …", true, ["- rev. 200…"]⟩,
  ⟨"76", "Smoke Fl…", true, ["- rev. 201…"]⟩,
  ⟨"77", "Industri…", false, []⟩,
  ⟨"78", "Animal a…", false, ["- rev. wit…"]⟩,
  ⟨"79", "Crown Co…", false, ["Rule 1 a…"]⟩,
  ⟨"8", "Hawthorn…", false, []⟩,
  ⟨"80", "Crown Co…", false, []⟩,
  ⟨"81", "Guarante…", false, []⟩,
  ⟨"82", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"83", "Pension …", false, []⟩,
  ⟨"84", "Pension …", false, ["Regs. ap…"]⟩,
  ⟨"85", "Contract…", false, ["Reg. 4 r…"]⟩,
  ⟨"86", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"87", "Road Rac…", true, []⟩,
  ⟨"88", "Road Rac…", true, []⟩,
  ⟨"89", "Road Rac…", true, []⟩,
  ⟨"9", "Kilfaran…", false, ["Regs. 1,…"]⟩,
  ⟨"90", "Transfro…", false, []⟩,
  ⟨"91", "Pension …", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 15 …", "Reg. 23 …", "Reg. 25 …", "Reg. 28 …", "Reg. 29 …", "Reg. 32 …", "Reg. 37A…", "Reg. 38 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 45 …", "Reg. 46 …", "Reg. 49 …", "Reg. 53A…", "Reg. 54 …", "Reg. 56 …", "Reg. 57 …", "Reg. 58 …", "Reg. 62 …", "Reg. 68 …", "Regs. 73…", "Pt. III …", "Pt. IV s…"]⟩,
  ⟨"92", "Occupati…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Sch. add…"]⟩,
  ⟨"93", "Register…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5A …"]⟩,
  ⟨"94", "Transfer…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 s…"]⟩,
  ⟨"95", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"96", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"97", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"98", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"99", "Regulati…", false, ["Reg. 2 a…", "Reg. 8 a…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 3 r…", "Sch. 8 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "70" "71" = .lt := by decide +kernel

