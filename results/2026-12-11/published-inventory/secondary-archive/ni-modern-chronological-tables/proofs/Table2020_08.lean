import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"75", "Direct P…", false, []⟩,
  ⟨"76", "Sea Fish…", false, ["Art. 2 a…"]⟩,
  ⟨"77", "Local Go…", false, []⟩,
  ⟨"78", "Children…", false, ["Reg. 10 …"]⟩,
  ⟨"79", "Educatio…", false, []⟩,
  ⟨"8", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"80", "Food Inf…", false, []⟩,
  ⟨"81", "Direct P…", false, []⟩,
  ⟨"82", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"83", "Census O…", false, []⟩,
  ⟨"84", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"85", "Universa…", false, []⟩,
  ⟨"86", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"87", "Social S…", false, []⟩,
  ⟨"88", "Motor Ve…", false, []⟩,
  ⟨"89", "Statutor…", false, []⟩,
  ⟨"9", "Police P…", false, []⟩,
  ⟨"90", "Health P…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 8 a…", "Regs. 8A…", "Reg. 11 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 i…", "Sch. 3 s…", "Sch. 3 a…", "Sch. 4 i…", "Sch. 4 s…", "Sch. 4 a…"]⟩,
  ⟨"91", "Rates (S…", false, []⟩,
  ⟨"92", "Rates (C…", false, []⟩,
  ⟨"93", "Sexual O…", false, []⟩,
  ⟨"94", "Direct P…", false, []⟩,
  ⟨"95", "Sea Fish…", false, []⟩,
  ⟨"96", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"97", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"98", "Student …", false, []⟩,
  ⟨"99", "Drumnago…", false, []⟩
]
private def catalogueNumbers : List String := ["75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
