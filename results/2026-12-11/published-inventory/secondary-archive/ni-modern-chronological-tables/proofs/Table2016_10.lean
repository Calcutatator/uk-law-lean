import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"75", "Zoonoses…", false, []⟩,
  ⟨"76", "Departme…", false, []⟩,
  ⟨"77", "Charitie…", false, []⟩,
  ⟨"78", "Pensions…", false, []⟩,
  ⟨"79", "Producer…", false, []⟩,
  ⟨"8", "Change o…", false, []⟩,
  ⟨"80", "State Pe…", false, []⟩,
  ⟨"81", "Modern S…", false, []⟩,
  ⟨"82", "Police P…", false, []⟩,
  ⟨"83", "Road Rac…", true, []⟩,
  ⟨"84", "Renewabl…", false, []⟩,
  ⟨"85", "Bus Lane…", false, ["Arts. 2-…", "Art. 7 r…", "Sch. rev…"]⟩,
  ⟨"86", "Control …", false, []⟩,
  ⟨"87", "Whole of…", false, []⟩,
  ⟨"88", "State Pe…", false, []⟩,
  ⟨"89", "Departme…", false, []⟩,
  ⟨"9", "Change o…", false, []⟩,
  ⟨"90", "Taxis Ac…", false, []⟩,
  ⟨"91", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"92", "Social S…", false, []⟩,
  ⟨"93", "Magistra…", false, []⟩,
  ⟨"94", "Magistra…", false, ["Rule 4 a…"]⟩,
  ⟨"95", "Waste (A…", false, []⟩,
  ⟨"96", "Waste Ma…", false, []⟩,
  ⟨"97", "Tobacco …", false, []⟩,
  ⟨"98", "Tobacco …", false, ["Sch. am.…"]⟩,
  ⟨"99", "Pensions…", false, []⟩
]
private def catalogueNumbers : List String := ["75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
