import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"70", "Diseases…", false, []⟩,
  ⟨"71", "Charges …", false, []⟩,
  ⟨"72", "Pharmace…", false, []⟩,
  ⟨"73", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"74", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"75", "Medicine…", false, []⟩,
  ⟨"76", "Mental H…", false, []⟩,
  ⟨"77", "Charity …", false, ["Rules ap…"]⟩,
  ⟨"78", "Trade Un…", false, ["Art. 7 s…"]⟩,
  ⟨"79", "Recognit…", false, ["Art. 2 r…"]⟩,
  ⟨"8", "The Hous…", false, []⟩,
  ⟨"80", "Pension …", false, ["Reg. 4 a…"]⟩,
  ⟨"81", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"82", "Social S…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 7 a…"]⟩,
  ⟨"83", "Food Hyg…", false, []⟩,
  ⟨"84", "Waste Ma…", false, ["Reg. 4 s…"]⟩,
  ⟨"85", "Road Rac…", true, []⟩,
  ⟨"86", "Ballynam…", false, []⟩,
  ⟨"87", "One-way …", false, []⟩,
  ⟨"88", "Extingui…", false, ["Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"89", "Road Rac…", true, []⟩,
  ⟨"9", "Legal Ai…", false, []⟩,
  ⟨"90", "Juries (…", false, []⟩,
  ⟨"91", "Educatio…", false, []⟩,
  ⟨"92", "Environm…", false, []⟩,
  ⟨"93", "Legal Ai…", false, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Cascum R…", false, []⟩,
  ⟨"96", "Social S…", false, []⟩,
  ⟨"97", "Social S…", false, []⟩,
  ⟨"98", "Healthy …", false, []⟩,
  ⟨"99", "Organic …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["70", "71", "72", "73", "74", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
