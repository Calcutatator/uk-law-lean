import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"81", "Middlepa…", false, []⟩,
  ⟨"82", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Dental C…", false, ["Reg. 3 r…"]⟩,
  ⟨"84", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"85", "Infant F…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Income-R…", false, ["Reg. 2 r…"]⟩,
  ⟨"87", "Explosiv…", false, ["Regs. Co…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 26 …"]⟩,
  ⟨"88", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"89", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"9", "Traffic …", false, []⟩,
  ⟨"90", "Temporar…", true, []⟩,
  ⟨"91", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"92", "Route UR…", false, []⟩,
  ⟨"93", "Control …", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 4A …"]⟩,
  ⟨"94", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"95", "Health a…", false, ["Pt. 2 am…", "Pt. 8 re…", "Regs. ap…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 2B …", "Reg. 2C …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 5 e…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7 s…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 13B…", "Reg. 14 …", "Reg. 14A…", "Reg. 14C…", "Regs. 14…", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Regs. 17…", "Reg. 17A…", "Reg. 18 …", "Reg. 19 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Regs. 31…", "Reg. 31A…", "Reg. 31B…", "Reg. 31D…", "Reg. 31E…", "Reg. 31F…", "Reg. 31G…", "Reg. 31H…", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Reg. 52 …", "Reg. 53 …", "Regs. 53…", "Reg. 54 …", "Reg. 55 …", "Reg. 57 …", "Reg. 58 …", "Reg. 59 …", "Reg. 59A…", "Reg. 60 …", "Reg. 62A…", "Reg. 63 …", "Reg. 64 …", "Reg. 65 …", "Reg. 66 …", "Reg. 67 …", "Reg. 67-…", "Reg. 68 …", "Reg. 70 …", "Reg. 71 …", "Reg. 72 …", "Reg. 73 …", "Regs. 73…", "Reg. 73B…", "Reg. 73G…", "Reg. 73H…", "Reg. 73J…", "Reg. 74 …", "Reg. 75 …", "Reg. 76 …", "Reg. 77 …", "Reg. 78 …", "Reg. 81 …", "Reg. 82 …", "Reg. 83A…", "Reg. 83B…", "Reg. 84 …", "Reg. 85 …", "Reg. 86A…", "Reg. 87 …", "Reg. 87A…", "Reg. 88 …", "Reg. 89A…", "Reg. 93 …", "Reg. 94 …", "Reg. 96 …", "Reg. 97 …", "Reg. 97C…", "Reg. 97D…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2A …"]⟩,
  ⟨"96", "Departme…", false, []⟩,
  ⟨"97", "Animals,…", true, ["- rev. 199…"]⟩,
  ⟨"98", "Road Rac…", true, []⟩,
  ⟨"99", "Schools …", false, ["Reg. 3 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "80" "81" = .lt := by decide +kernel

