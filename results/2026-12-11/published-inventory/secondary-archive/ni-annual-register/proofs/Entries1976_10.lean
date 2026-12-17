import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"93", "Road Tra…", true, ["- spent"]⟩,
  ⟨"94", "Housing …", false, []⟩,
  ⟨"95", "Teacher …", false, []⟩,
  ⟨"96", "Local", true, []⟩,
  ⟨"97", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"98", "Social S…", false, []⟩,
  ⟨"99", "Social S…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Regs 9A,…", "Reg. 9B …", "Reg. 9C …", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 11A…", "Reg. 11B…", "Reg. 14 …", "Reg. 16 …", "Sch. 1 s…", "Sch. 1 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "92" "93" = .lt := by decide +kernel

