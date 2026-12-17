import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"81", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"82", "Public H…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"84", "Motor Ve…", false, []⟩,
  ⟨"85", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"86", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"87", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"88", "Johnes' …", true, ["- rev. 199…"]⟩,
  ⟨"89", "Legal Ai…", false, []⟩,
  ⟨"9", "Social S…", false, []⟩,
  ⟨"90", "Legal Ad…", false, ["Reg. 4 -…"]⟩,
  ⟨"91", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"92", "One-Way …", false, []⟩,
  ⟨"93", "Welfare …", false, ["Reg. 2 r…"]⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Road Rac…", true, []⟩,
  ⟨"97", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"98", "Health a…", false, []⟩,
  ⟨"99", "Charges …", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
