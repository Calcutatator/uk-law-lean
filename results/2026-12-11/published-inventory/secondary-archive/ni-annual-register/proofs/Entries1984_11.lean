import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"9", "Rosevale…", false, []⟩,
  ⟨"90", "Social S…", false, ["Appl. wi…"]⟩,
  ⟨"91", "Statutor…", false, []⟩,
  ⟨"92", "Social S…", false, ["Mod. - 1…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Regs. 5-…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 31 …", "Reg. 32 …", "Reg. 37 …", "Reg. 39 …", "Reg. 43 …"]⟩,
  ⟨"93", "Industri…", false, []⟩,
  ⟨"94", "Housing …", false, []⟩,
  ⟨"95", "Parsley …", true, ["- expired"]⟩,
  ⟨"96", "Marriage…", false, []⟩,
  ⟨"97", "Road Rac…", true, ["- expired"]⟩,
  ⟨"98", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Firemen'…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "89" "9" = .lt := by decide +kernel

