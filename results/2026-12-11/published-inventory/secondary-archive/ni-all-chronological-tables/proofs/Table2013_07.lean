import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"74", "Recovery…", false, []⟩,
  ⟨"75", "Policing…", false, []⟩,
  ⟨"76", "Zoonoses…", false, []⟩,
  ⟨"77", "Misuse o…", false, []⟩,
  ⟨"78", "Misuse o…", false, []⟩,
  ⟨"79", "Automati…", true, ["- rev. 201…"]⟩,
  ⟨"8", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"80", "Rates (U…", false, []⟩,
  ⟨"81", "Costs Pr…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 a…", "Reg. 6 i…"]⟩,
  ⟨"82", "Crown Co…", false, []⟩,
  ⟨"83", "Pensions…", false, []⟩,
  ⟨"84", "New Fire…", false, ["Art 4. r…"]⟩,
  ⟨"85", "Firefigh…", true, ["- rev. 201…"]⟩,
  ⟨"86", "Register…", false, []⟩,
  ⟨"87", "Road Rac…", true, []⟩,
  ⟨"88", "Road Rac…", true, []⟩,
  ⟨"89", "Magistra…", false, []⟩,
  ⟨"9", "Waiting …", false, []⟩,
  ⟨"90", "Superann…", false, []⟩,
  ⟨"91", "Pensions…", false, []⟩,
  ⟨"92", "Gas and …", false, []⟩,
  ⟨"93", "Electric…", false, []⟩,
  ⟨"94", "Electric…", false, []⟩,
  ⟨"95", "Pension …", false, []⟩,
  ⟨"96", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"97", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"98", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"99", "Traffic …", false, []⟩
]
private def catalogueNumbers : List String := ["74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
