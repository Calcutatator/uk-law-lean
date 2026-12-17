import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"78", "Parking …", false, []⟩,
  ⟨"79", "Parking …", false, []⟩,
  ⟨"8", "Mental H…", false, []⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Licensin…", false, []⟩,
  ⟨"82", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"83", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"84", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"85", "Educatio…", false, []⟩,
  ⟨"86", "Financia…", false, []⟩,
  ⟨"87", "Financia…", false, []⟩,
  ⟨"88", "Financia…", false, []⟩,
  ⟨"89", "Financia…", false, []⟩,
  ⟨"9", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"90", "Financia…", false, []⟩,
  ⟨"91", "Health P…", true, ["- rev 2021…"]⟩,
  ⟨"92", "Pensions…", false, []⟩,
  ⟨"93", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"94", "Financia…", false, []⟩,
  ⟨"95", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"96", "Health P…", false, []⟩,
  ⟨"97", "Health P…", false, []⟩,
  ⟨"98", "Coronavi…", false, []⟩,
  ⟨"99", "Health P…", true, ["- rev. 202…"]⟩
]
private def catalogueNumbers : List String := ["78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
