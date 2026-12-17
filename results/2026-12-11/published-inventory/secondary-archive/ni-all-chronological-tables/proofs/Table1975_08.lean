import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
private def catalogueNumbers : List String := ["87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
