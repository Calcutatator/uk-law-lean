import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Bankrupt…", false, []⟩,
  ⟨"71", "Companie…", false, []⟩,
  ⟨"72", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"73", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Dressmak…", false, ["Sch. 1 -…", "Sch. 2 -…"]⟩,
  ⟨"75", "Dressmak…", true, ["- rev. by …"]⟩,
  ⟨"76", "Fixed Pe…", true, ["- rev. 198…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Motor Ha…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Plant Pe…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Fertilis…", false, []⟩,
  ⟨"81", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"82", "Social S…", false, []⟩,
  ⟨"83", "Housing …", true, ["- rev. SI …"]⟩,
  ⟨"84", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Not prin…", true, []⟩,
  ⟨"86", "On-Stree…", true, ["- spent"]⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Ulster S…", false, []⟩,
  ⟨"89", "Ulster S…", false, []⟩,
  ⟨"9", "Housing …", false, []⟩,
  ⟨"90", "Sea-Fish…", false, []⟩,
  ⟨"91", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"92", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Control …", false, []⟩,
  ⟨"94", "Control …", false, []⟩,
  ⟨"95", "Control …", false, []⟩,
  ⟨"96", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"97", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"98", "Lobsters…", false, []⟩,
  ⟨"99", "Lobsters…", false, ["Order ex…"]⟩
]
private def catalogueNumbers : List String := ["70", "71", "72", "73", "74", "75", "76", "78", "79", "80", "81", "82", "83", "84", "86", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
