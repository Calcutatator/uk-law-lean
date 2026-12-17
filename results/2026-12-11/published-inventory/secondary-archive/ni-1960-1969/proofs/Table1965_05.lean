import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "National…", true, ["- rev. 197…"]⟩,
  ⟨"81", "County C…", true, ["- spent"]⟩,
  ⟨"82", "School P…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Local", true, []⟩,
  ⟨"84", "Postgrad…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Cattle (…", true, ["- spent in…"]⟩,
  ⟨"87", "Legal Ai…", false, []⟩,
  ⟨"88", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"91", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"92", "Foyle Ar…", true, ["- spent"]⟩,
  ⟨"93", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"94", "Silage P…", true, ["- spent"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "General …", true, ["- rev. 196…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Readymad…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["80", "81", "82", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "96", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
