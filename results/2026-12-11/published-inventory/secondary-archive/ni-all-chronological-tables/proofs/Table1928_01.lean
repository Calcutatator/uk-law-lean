import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"37", "First-ai…", true, ["- rev. 193…"]⟩,
  ⟨"38", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"39", "Jury: Re…", true, ["- rev. 194…"]⟩,
  ⟨"4", "Gas, Rat…", true, ["- expired"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Staffing…", true, ["- rev. 193…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Fertilis…", true, ["- rev. 193…"]⟩,
  ⟨"44", "Self-Ind…", true, ["- rev. 196…"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"48", "Old Age …", true, ["- expired"]⟩,
  ⟨"49", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Legitima…", true, ["- rev. 196…"]⟩,
  ⟨"58", "Sacks (C…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Fertilis…", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "County C…", true, ["- expired"]⟩,
  ⟨"61", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Swine Fe…", true, ["- rev. 193…"]⟩,
  ⟨"66", "Acquisit…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Acquisit…", true, ["- spent"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "King's S…", true, ["- rev. 194…"]⟩,
  ⟨"7", "County S…", true, ["- rev. 195…"]⟩,
  ⟨"70", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"71", "Civil Se…", true, ["- spent"]⟩,
  ⟨"72", "Roads Im…", true, ["- spent"]⟩,
  ⟨"73", "Unemploy…", true, ["- expired"]⟩,
  ⟨"74", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"75", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"76", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Housing …", true, ["- spent"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "National…", true, ["- spent"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Petty Se…", true, ["- rev. 193…"]⟩,
  ⟨"84", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"87", "Game Cer…", true, ["- spent"]⟩,
  ⟨"88", "Foreign …", true, ["- rev. 198…"]⟩,
  ⟨"89", "National…", true, ["- rev. 193…"]⟩,
  ⟨"9", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"90", "National…", true, ["- rev. 193…"]⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"93", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Unemploy…", true, ["- rev. 193…"]⟩
]
private def catalogueNumbers : List String := ["37", "38", "39", "4", "41", "43", "44", "47", "48", "49", "56", "57", "58", "59", "60", "61", "65", "66", "67", "69", "7", "70", "71", "72", "73", "74", "75", "78", "81", "83", "84", "86", "87", "88", "89", "9", "90", "92", "93", "96"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded] := by decide +kernel
