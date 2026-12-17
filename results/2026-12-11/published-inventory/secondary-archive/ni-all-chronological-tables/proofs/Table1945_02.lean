import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"67", "Parliame…", true, ["- spent"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Excessiv…", true, ["- spent"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Housing …", true, ["- spent"]⟩,
  ⟨"71", "Sale of …", true, ["- rev. 195…"]⟩,
  ⟨"72", "National…", true, ["- spent"]⟩,
  ⟨"73", "Location…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"77", "Preventi…", false, ["Am. - 19…"]⟩,
  ⟨"78", "Restrict…", true, ["- spent"]⟩,
  ⟨"79", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Intoxica…", true, ["- expired"]⟩,
  ⟨"81", "Restrict…", true, ["- spent"]⟩,
  ⟨"82", "Restrict…", true, ["- spent"]⟩,
  ⟨"83", "Restrict…", true, ["- spent"]⟩,
  ⟨"84", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"85", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"88", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"89", "Lifting …", true, ["- expired"]⟩,
  ⟨"9", "Retail C…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"92", "Acquisit…", true, ["- spent"]⟩,
  ⟨"93", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"94", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"95", "Pre-Cast…", true, ["- expired"]⟩,
  ⟨"96", "Pharmace…", true, ["- rev. 194…"]⟩,
  ⟨"97", "Drainage…", true, ["- spent"]⟩,
  ⟨"98", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"99", "Disabled…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["67", "68", "69", "70", "71", "72", "73", "77", "78", "80", "81", "82", "83", "84", "85", "87", "88", "89", "9", "91", "92", "93", "94", "95", "96", "97", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .local, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .spent, .spent, .spent, .expired, .spent, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent] := by decide +kernel
