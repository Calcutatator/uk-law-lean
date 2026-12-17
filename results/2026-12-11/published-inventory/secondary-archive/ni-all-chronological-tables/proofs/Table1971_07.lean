import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"42", "Scutch M…", false, []⟩,
  ⟨"43", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"44", "Royal Ul…", false, []⟩,
  ⟨"45", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"46", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"47", "Reductio…", true, ["- spent"]⟩,
  ⟨"48", "Civil Au…", true, ["- spent"]⟩,
  ⟨"49", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"5", "Judgment…", true, ["- rev. 197…"]⟩,
  ⟨"50", "Eggs (Fe…", true, ["- rev. 197…"]⟩,
  ⟨"51", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"52", "Fertilis…", false, ["Am.- 197…"]⟩,
  ⟨"53", "Federate…", false, []⟩,
  ⟨"54", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"55", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"56", "Exported…", true, ["- rev. 197…"]⟩,
  ⟨"57", "Exported…", false, []⟩,
  ⟨"58", "Agricult…", false, []⟩,
  ⟨"59", "Decimal …", false, []⟩,
  ⟨"6", "Roads (S…", false, ["Am. - 19…"]⟩,
  ⟨"60", "Pigs (Fe…", false, []⟩,
  ⟨"61", "Mycoplas…", true, ["- rev. 197…"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Resident…", true, ["- rev. 197…"]⟩,
  ⟨"68", "Welfare …", false, []⟩,
  ⟨"69", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"7", "Road Tra…", false, ["Am. - 19…"]⟩,
  ⟨"70", "Bee-Keep…", true, ["- spent"]⟩,
  ⟨"71", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Registra…", false, []⟩,
  ⟨"74", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"75", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"76", "Cattle H…", false, []⟩,
  ⟨"77", "Sheep He…", false, []⟩,
  ⟨"78", "Jurors (…", true, ["- spent"]⟩,
  ⟨"79", "Maintena…", false, []⟩,
  ⟨"8", "Exotic A…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "National…", true, ["- spent"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Ulster C…", true, ["- spent"]⟩,
  ⟨"85", "Pigs Mar…", false, []⟩
]
private def catalogueNumbers : List String := ["42", "43", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "67", "68", "69", "7", "70", "71", "72", "74", "75", "76", "77", "78", "79", "8", "81", "83", "84", "85"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding] := by decide +kernel
