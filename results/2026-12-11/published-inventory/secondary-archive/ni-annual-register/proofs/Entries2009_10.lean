import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"7", "Rates (S…", true, ["- rev. 201…"]⟩,
  ⟨"70", "Househol…", false, []⟩,
  ⟨"71", "Pre-Rele…", false, []⟩,
  ⟨"72", "Public S…", true, ["- rev. 202…"]⟩,
  ⟨"73", "Motor Ve…", false, []⟩,
  ⟨"74", "Pneumoco…", false, []⟩,
  ⟨"75", "Pensions…", false, []⟩,
  ⟨"76", "Waste Ma…", false, []⟩,
  ⟨"77", "Rates (M…", false, []⟩,
  ⟨"78", "Pension …", false, ["Reg. 2 r…"]⟩,
  ⟨"79", "Police P…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 20 …", "Reg. 37 …", "Reg. 39 …", "Reg. 43 …", "Reg. 48 …", "Reg. 49 …", "Reg. 52 …", "Reg. 72 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"8", "Conserva…", false, ["Sch. am.…"]⟩,
  ⟨"80", "Guarante…", false, []⟩,
  ⟨"81", "Criminal…", false, ["Rule 1 a…", "Rule 2 a…", "Rule 3 a…"]⟩,
  ⟨"82", "Parole C…", false, ["Rule 2 a…", "Rule 3 a…", "Rule 6 a…", "Rule 7 a…", "Rule 9 a…", "Rule 12 …", "Rule 22A…", "Rule 22B…", "Rule 22 …", "Rule 25 …", "Rule 26 …", "Rule 32 …", "Pts. 1-6…", "Pt. 8 in…", "Sch. 2 a…"]⟩,
  ⟨"83", "Electron…", false, []⟩,
  ⟨"84", "Special …", false, []⟩,
  ⟨"85", "Employer…", true, ["- rev. 201…"]⟩,
  ⟨"86", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"87", "Healthy …", false, []⟩,
  ⟨"88", "Health a…", false, []⟩,
  ⟨"89", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"9", "Prohibit…", false, []⟩,
  ⟨"90", "Social S…", false, []⟩,
  ⟨"91", "Communit…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Sch. am.…"]⟩,
  ⟨"92", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 8 r…"]⟩,
  ⟨"93", "Regional…", false, ["Reg. 1 a…", "Reg. 4 a…"]⟩,
  ⟨"94", "Northern…", false, []⟩,
  ⟨"95", "Regional…", false, ["Reg. 1 a…", "Reg. 4 a…"]⟩,
  ⟨"96", "Northern…", false, []⟩,
  ⟨"97", "Regional…", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 9 a…"]⟩,
  ⟨"98", "Patient …", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 9 a…"]⟩,
  ⟨"99", "Local Co…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Sch. app…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "69" "7" = .lt := by decide +kernel

