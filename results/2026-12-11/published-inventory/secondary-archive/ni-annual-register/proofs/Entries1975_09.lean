import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"85", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"87", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"88", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"89", "Social S…", false, ["Reg. 3 a…"]⟩,
  ⟨"9", "Orchard …", false, []⟩,
  ⟨"90", "Social S…", false, ["Am. - 19…", "Sch. 1 a…", "Sch. 1 P…"]⟩,
  ⟨"91", "Insuranc…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Social S…", false, ["Am. - 19…", "Mod. - S…"]⟩,
  ⟨"94", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"96", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"97", "National…", true, ["- rev. 197…"]⟩,
  ⟨"98", "Social S…", false, ["Am. - 19…", "Reg. 1 a…", "Reg. 1A …", "Reg. 2 s…", "Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"99", "Social S…", false, ["Am. - 19…", "Reg. 4 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "84" "85" = .lt := by decide +kernel

