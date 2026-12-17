import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Roads (S…", false, []⟩,
  ⟨"46", "Road Fre…", false, []⟩,
  ⟨"47", "Pigs (Fe…", false, []⟩,
  ⟨"48", "Eggs (Fe…", true, ["- rev. 197…"]⟩,
  ⟨"49", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Bacon Cu…", false, []⟩,
  ⟨"53", "Educatio…", true, ["- spent"]⟩,
  ⟨"54", "Employme…", true, ["- expired"]⟩,
  ⟨"55", "Restrict…", true, ["- rev. 199…"]⟩,
  ⟨"56", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"57", "Councill…", true, ["- rev. 197…"]⟩,
  ⟨"58", "Animals …", true, ["- rev. 197…"]⟩,
  ⟨"59", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"60", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"61", "Local", true, []⟩,
  ⟨"62", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Medicine…", false, []⟩,
  ⟨"64", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"65", "No Detai…", true, []⟩,
  ⟨"66", "Recordin…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Beef Her…", false, []⟩,
  ⟨"68", "Sheep He…", false, []⟩,
  ⟨"69", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Restrict…", true, ["- rev. 198…"]⟩,
  ⟨"71", "Governme…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Criminal…", false, ["Sch. sub…"]⟩,
  ⟨"73", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"75", "New West…", false, []⟩,
  ⟨"76", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Social S…", false, ["Am. - 19…", "Reg. 2 r…"]⟩,
  ⟨"78", "Social S…", false, ["Mod. - 1…", "Regs. 2,…"]⟩,
  ⟨"79", "Sugar Co…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Social S…", false, []⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Option M…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Option M…", false, []⟩,
  ⟨"85", "Option M…", false, []⟩,
  ⟨"86", "Social S…", false, []⟩,
  ⟨"87", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"88", "Catering…", true, ["- rev. 198…"]⟩,
  ⟨"89", "Baking W…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["45", "46", "47", "48", "49", "50", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "64", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "80", "81", "83", "84", "85", "86", "87", "88", "89"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
