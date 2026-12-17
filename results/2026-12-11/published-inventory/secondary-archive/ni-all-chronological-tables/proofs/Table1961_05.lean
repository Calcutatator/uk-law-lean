import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"8", "Belfast …", true, ["- rev. 196…"]⟩,
  ⟨"80", "National…", true, ["- spent"]⟩,
  ⟨"81", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"82", "National…", true, ["- rev.1967…"]⟩,
  ⟨"83", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Marketin…", true, ["- spent"]⟩,
  ⟨"85", "National…", true, ["- rev. 196…"]⟩,
  ⟨"86", "National…", false, ["Am. - 19…"]⟩,
  ⟨"87", "Accredit…", true, ["- supersed…"]⟩,
  ⟨"88", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Transpor…", true, ["- spent"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"92", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"93", "Royal Ul…", false, []⟩,
  ⟨"94", "Ulster S…", false, []⟩,
  ⟨"95", "Land Law…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Northern…", true, ["- spent"]⟩,
  ⟨"97", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"98", "Arsenic …", true, ["- rev. 201…"]⟩,
  ⟨"99", "Colourin…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["8", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "91", "93", "94", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
