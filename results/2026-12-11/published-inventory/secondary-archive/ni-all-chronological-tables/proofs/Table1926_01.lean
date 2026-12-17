import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"47", "Poisons …", true, ["- rev. 192…"]⟩,
  ⟨"48", "Unemploy…", true, ["- expired"]⟩,
  ⟨"49", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"5", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"50", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"51", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"52", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"53", "Contribu…", true, ["- expired"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Landing …", true, ["- rev. 195…"]⟩,
  ⟨"57", "Contribu…", true, ["- expired"]⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"6", "National…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"61", "Local", true, []⟩,
  ⟨"62", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Marketin…", true, ["- rev. 192…"]⟩,
  ⟨"65", "Arms and…", true, ["- spent"]⟩,
  ⟨"66", "Drainage…", true, ["- spent"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Landing …", true, ["- rev. 196…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Peat Mos…", true, ["- rev. 193…"]⟩,
  ⟨"71", "General …", true, ["- expired"]⟩,
  ⟨"72", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Intoxica…", true, ["- expired"]⟩,
  ⟨"76", "Public E…", true, ["- spent"]⟩,
  ⟨"77", "Teachers…", true, ["- spent"]⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Unemploy…", true, ["- spent"]⟩,
  ⟨"84", "Educatio…", true, ["- supersed…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Grinding…", true, ["- rev. 195…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Gas, Rat…", true, ["- expired"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", false, []⟩,
  ⟨"93", "Local", false, []⟩,
  ⟨"94", "Local", false, []⟩,
  ⟨"95", "Swine Fe…", false, ["- rev. 200…"]⟩,
  ⟨"96", "Local", true, []⟩,
  ⟨"97", "Drainage…", true, ["- rev. 193…"]⟩,
  ⟨"98", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["47", "48", "49", "5", "50", "51", "52", "53", "56", "57", "59", "6", "60", "62", "64", "65", "66", "69", "70", "71", "72", "75", "76", "77", "83", "84", "88", "9", "95", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
