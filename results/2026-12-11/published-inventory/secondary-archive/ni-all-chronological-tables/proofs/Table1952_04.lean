import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"6", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"60", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"61", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"62", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"63", "Road Veh…", true, ["- expired"]⟩,
  ⟨"64", "Housing …", true, ["- spent"]⟩,
  ⟨"65", "National…", true, ["- rev. 196…"]⟩,
  ⟨"66", "Fire Ser…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"68", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Parrots …", true, ["- spent"]⟩,
  ⟨"7", "Dogs (Li…", true, ["- spent"]⟩,
  ⟨"70", "Local Go…", false, []⟩,
  ⟨"71", "Housing …", true, ["- expired"]⟩,
  ⟨"72", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"74", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"75", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Foot-and…", true, ["- spent"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Employme…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"80", "Rent Res…", false, ["Am.- 195…"]⟩,
  ⟨"81", "Foot-and…", true, ["- rev. 197…"]⟩,
  ⟨"82", "National…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"84", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"86", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"87", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"88", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"89", "Royal Ul…", false, []⟩,
  ⟨"9", "O. in Co…", true, ["- spent"]⟩,
  ⟨"90", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"91", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Foot-and…", true, ["- spent"]⟩,
  ⟨"93", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"94", "Intoxica…", true, ["- expired"]⟩,
  ⟨"95", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"97", "Housing …", true, ["- spent"]⟩,
  ⟨"98", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"99", "Foyle Ar…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["6", "60", "61", "63", "64", "65", "66", "67", "68", "69", "70", "71", "74", "78", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "92", "93", "94", "95", "96", "97", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
