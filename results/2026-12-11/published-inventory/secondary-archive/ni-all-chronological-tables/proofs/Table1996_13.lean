import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"88", "Temporar…", true, []⟩,
  ⟨"89", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"9", "Marking …", false, []⟩,
  ⟨"90", "Pensions…", false, []⟩,
  ⟨"91", "Pensions…", false, []⟩,
  ⟨"92", "Income-R…", false, ["Reg. 2 -…"]⟩,
  ⟨"93", "Income-R…", false, ["Reg. 1 a…", "Regs. 3,…", "Regs. 7,…", "Regs. 10…"]⟩,
  ⟨"94", "Occupati…", false, ["- rev. 201…"]⟩,
  ⟨"95", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"96", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"98", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Child Su…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
