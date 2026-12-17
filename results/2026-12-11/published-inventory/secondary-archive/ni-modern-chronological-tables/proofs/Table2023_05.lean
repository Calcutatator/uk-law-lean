import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"82", "", false, ["Parking …"]⟩,
  ⟨"83", "", false, ["Parking …"]⟩,
  ⟨"84", "", false, ["Parking …"]⟩,
  ⟨"85", "", false, ["Social F…"]⟩,
  ⟨"86", "", false, ["Social F…"]⟩,
  ⟨"87", "(C.6)", false, ["Justice …"]⟩,
  ⟨"88", "Road Rac…", true, []⟩,
  ⟨"89", "Whole of…", false, []⟩,
  ⟨"9", "", false, ["Level Cr…"]⟩,
  ⟨"90", "Universa…", false, []⟩,
  ⟨"91", "Pensions…", true, ["- rev. 202…"]⟩,
  ⟨"92", "Waiting …", false, []⟩,
  ⟨"93", "Social S…", false, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Planning…", false, []⟩,
  ⟨"96", "Social S…", false, []⟩,
  ⟨"97", "Social S…", false, []⟩,
  ⟨"98", "Agricult…", false, []⟩,
  ⟨"99", "Industri…", false, []⟩
]
private def catalogueNumbers : List String := ["82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
