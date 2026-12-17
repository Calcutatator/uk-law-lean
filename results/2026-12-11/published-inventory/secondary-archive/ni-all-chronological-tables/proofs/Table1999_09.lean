import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"88", "Family P…", false, []⟩,
  ⟨"89", "Roads (E…", true, []⟩,
  ⟨"9", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"90", "Health a…", false, ["Regs. Ex…", "Regs. ap…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 s…", "Reg. 4 e…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"91", "Class Si…", false, ["- rev. wit…"]⟩,
  ⟨"92", "Family H…", false, []⟩,
  ⟨"93", "Spreadab…", true, ["- rev. 199…"]⟩,
  ⟨"94", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"95", "Legal Ad…", false, []⟩,
  ⟨"96", "Health a…", false, []⟩,
  ⟨"97", "Medicine…", false, []⟩,
  ⟨"98", "Sex Disc…", true, ["- rev. 201…"]⟩,
  ⟨"99", "Proceeds…", false, []⟩
]
private def catalogueNumbers : List String := ["88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
