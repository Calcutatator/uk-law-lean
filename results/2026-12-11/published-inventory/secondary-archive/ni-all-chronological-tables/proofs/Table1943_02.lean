import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"66", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"67", "National…", true, ["- spent"]⟩,
  ⟨"68", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"69", "National…", true, ["- spent"]⟩,
  ⟨"7", "Railways…", true, ["- expired"]⟩,
  ⟨"70", "Lifting …", true, ["- expired"]⟩,
  ⟨"71", "Public H…", true, ["- spent"]⟩,
  ⟨"72", "Control …", true, ["- spent"]⟩,
  ⟨"73", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Conditio…", true, ["- rev. 195…"]⟩,
  ⟨"75", "Unemploy…", true, ["- spent"]⟩,
  ⟨"76", "National…", true, ["- spent"]⟩,
  ⟨"77", "Intoxica…", true, ["- expired"]⟩,
  ⟨"78", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"79", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"8", "Fertilis…", true, ["- spent"]⟩,
  ⟨"80", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"81", "Hire-Pur…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Fees to …", true, ["- rev. 196…"]⟩,
  ⟨"83", "Control …", true, ["- spent"]⟩,
  ⟨"84", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"85", "Unemploy…", true, ["- spent"]⟩,
  ⟨"86", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"87", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Conserva…", true, ["- expired"]⟩,
  ⟨"9", "Warble F…", true, ["- rev.1947…"]⟩,
  ⟨"90", "Poisons …", true, ["- spent"]⟩,
  ⟨"91", "Oats (Co…", true, ["- spent"]⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Public S…", true, ["- spent"]⟩,
  ⟨"94", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Workmen'…", true, ["- spent"]⟩,
  ⟨"96", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"97", "National…", true, ["- spent"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "93", "94", "95", "96", "97"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .spent, .revocationRecorded, .spent, .expired, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .expired, .italicWithoutClassifiedEnding, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent] := by decide +kernel
