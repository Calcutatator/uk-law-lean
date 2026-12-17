import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"80", "National…", true, ["- rev. 196…"]⟩,
  ⟨"81", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"82", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Health S…", false, []⟩,
  ⟨"84", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"85", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"86", "Intoxica…", true, ["- expired"]⟩,
  ⟨"87", "Horses (…", true, ["- rev. 199…"]⟩,
  ⟨"88", "Training…", true, ["- expired"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"91", "State Ex…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"93", "Order in…", true, ["- spent"]⟩,
  ⟨"94", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Regs. re…", true, ["- rev. 195…"]⟩,
  ⟨"97", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"98", "Transpor…", true, ["- spent"]⟩,
  ⟨"99", "National…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["80", "81", "82", "83", "85", "86", "87", "88", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
