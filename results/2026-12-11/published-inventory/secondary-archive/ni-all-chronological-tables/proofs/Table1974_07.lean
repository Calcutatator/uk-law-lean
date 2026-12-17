import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"87", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"88", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"89", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"9", "Cattle H…", false, ["Am. - 19…"]⟩,
  ⟨"90", "Protecti…", true, ["- spent"]⟩,
  ⟨"91", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Health S…", false, []⟩,
  ⟨"94", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Premium …", true, ["- rev. 197…"]⟩,
  ⟨"96", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"98", "Beef Mar…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Suppleme…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
