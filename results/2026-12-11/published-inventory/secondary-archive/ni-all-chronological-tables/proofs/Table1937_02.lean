import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Horse Br…", true, ["- spent"]⟩,
  ⟨"57", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"58", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"59", "Unemploy…", true, ["- spent"]⟩,
  ⟨"6", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Road and…", true, ["- expired"]⟩,
  ⟨"61", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"62", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"63", "Ancient …", true, ["- rev. 197…"]⟩,
  ⟨"64", "New Indu…", true, ["- rev. 193…"]⟩,
  ⟨"65", "Marketin…", true, ["- spent"]⟩,
  ⟨"66", "Intoxica…", true, ["- expired"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"7", "Movement…", true, ["- rev. 195…"]⟩,
  ⟨"70", "Local Go…", true, ["- expired"]⟩,
  ⟨"71", "Local Go…", true, ["- expired"]⟩,
  ⟨"72", "Unemploy…", true, ["- spent"]⟩,
  ⟨"73", "National…", true, ["- spent"]⟩,
  ⟨"74", "Agricult…", true, ["- spent"]⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"77", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"78", "Milk (Gr…", true, ["- rev. 193…"]⟩,
  ⟨"79", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"8", "Superann…", true, ["- spent"]⟩,
  ⟨"80", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Local Go…", true, ["- spent"]⟩,
  ⟨"83", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"84", "Residuar…", true, ["- rev. 194…"]⟩,
  ⟨"85", "Unemploy…", true, ["- spent"]⟩,
  ⟨"86", "Parliame…", true, ["- expired"]⟩,
  ⟨"87", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Joint Mi…", true, ["- spent"]⟩,
  ⟨"89", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Contribu…", true, ["- spent"]⟩,
  ⟨"94", "Contribu…", true, ["- spent"]⟩,
  ⟨"95", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"96", "Poor Law…", true, ["- spent"]⟩,
  ⟨"97", "Dangerou…", true, ["- spent"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Petty Se…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "69", "7", "70", "71", "72", "73", "74", "76", "77", "78", "79", "8", "80", "82", "83", "84", "85", "86", "87", "88", "89", "93", "94", "95", "96", "97", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .expired, .expired, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .expired, .spent, .spent, .spent] := by decide +kernel
