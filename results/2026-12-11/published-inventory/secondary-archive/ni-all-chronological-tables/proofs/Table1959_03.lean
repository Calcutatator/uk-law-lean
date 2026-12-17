import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"48", "Pharmace…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Ulster S…", false, []⟩,
  ⟨"53", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"55", "O. appro…", true, ["- spent"]⟩,
  ⟨"56", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"57", "O. appoi…", true, ["- spent"]⟩,
  ⟨"58", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"59", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"6", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Accredit…", true, ["supersed…"]⟩,
  ⟨"62", "School H…", true, ["- spent"]⟩,
  ⟨"63", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"64", "National…", true, ["- rev. 196…"]⟩,
  ⟨"65", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"66", "National…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"68", "Milk (Am…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"70", "Roads (S…", false, ["Am. - 19…", "Sch. 2 r…"]⟩,
  ⟨"71", "Swine Fe…", true, ["- rev. 196…"]⟩,
  ⟨"72", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Fabrics …", false, []⟩,
  ⟨"76", "Superann…", false, []⟩,
  ⟨"77", "Agricult…", false, []⟩,
  ⟨"78", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"81", "Jurors' …", true, ["- rev. 197…"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Poisons …", true, ["- spent"]⟩,
  ⟨"86", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"87", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"88", "Housing …", true, ["- spent"]⟩,
  ⟨"89", "Ulster S…", false, ["Am. - 19…"]⟩
]
private def catalogueNumbers : List String := ["48", "49", "5", "52", "53", "54", "55", "56", "57", "58", "59", "6", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "75", "76", "77", "78", "79", "8", "80", "81", "83", "84", "85", "86", "87", "88", "89"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding] := by decide +kernel
