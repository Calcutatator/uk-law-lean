import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"77", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"78", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Cattle (…", true, ["- spent"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"81", "Foreign …", true, ["- rev. 198…"]⟩,
  ⟨"82", "Importat…", true, ["- spent"]⟩,
  ⟨"83", "Election…", true, ["- spent"]⟩,
  ⟨"84", "Roads (S…", false, ["Am.- 196…", "Art. 3 r…", "Art. 4 r…", "Sch. 2. …", "Sch. 3 r…"]⟩,
  ⟨"85", "National…", false, ["Rev. in …"]⟩,
  ⟨"86", "Herbage …", true, ["- rev. 196…"]⟩,
  ⟨"87", "Order in…", false, []⟩,
  ⟨"88", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"9", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"90", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"91", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Local", true, []⟩,
  ⟨"94", "Soft Dri…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Poor Per…", true, ["- expired …"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Poultry …", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["77", "78", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "94", "95", "96", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel
