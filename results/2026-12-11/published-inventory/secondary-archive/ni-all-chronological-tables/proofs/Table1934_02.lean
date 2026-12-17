import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"73", "Represen…", true, ["- spent"]⟩,
  ⟨"74", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"75", "Poor Law…", true, ["- spent"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"79", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Joint Mi…", true, ["- expired"]⟩,
  ⟨"81", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"82", "Butter a…", true, ["- rev. 193…"]⟩,
  ⟨"83", "Goods Ve…", true, ["- rev. 195…"]⟩,
  ⟨"84", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"85", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"86", "Joint Mi…", true, ["- expired"]⟩,
  ⟨"87", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"88", "Joint Mi…", true, ["- expired"]⟩,
  ⟨"89", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"9", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"90", "Motor Ve…", false, ["- spent"]⟩,
  ⟨"91", "Road Veh…", false, ["- spent"]⟩,
  ⟨"92", "Slaughte…", false, ["- expired"]⟩,
  ⟨"93", "Pigs Mar…", false, ["- expired"]⟩,
  ⟨"94", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"95", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"96", "Weights …", true, ["- rev. 195…"]⟩,
  ⟨"97", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Motor Ve…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["725", "73", "74", "75", "78", "79", "81", "82", "83", "84", "85", "87", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.unmatchedNumber, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .expired, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
