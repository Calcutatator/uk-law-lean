import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"148", "Mental H…", true, ["- spent"]⟩,
  ⟨"149", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"15", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"150", "Poultry …", true, ["- spent"]⟩,
  ⟨"151", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"153", "NI 33/4 …", true, ["- rev. 195…"]⟩,
  ⟨"154", "Examinat…", true, ["- rev. 197…"]⟩,
  ⟨"155", "National…", true, ["- rev. 187…"]⟩,
  ⟨"156", "Diseases…", true, ["- rev. 195…"]⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Nurses A…", true, ["- spent"]⟩,
  ⟨"160", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"161", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"162", "Scutch M…", true, ["- spent"]⟩,
  ⟨"163", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"164", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"165", "Audit - …", true, ["- rev. 195…"]⟩,
  ⟨"166", "Health S…", true, ["- spent"]⟩,
  ⟨"167", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"168", "Probatio…", false, []⟩,
  ⟨"169", "Fire Ser…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"171", "Agricult…", false, ["Am.- 195…"]⟩,
  ⟨"172", "Royal Ul…", false, []⟩,
  ⟨"173", "Factorie…", true, ["- spent"]⟩,
  ⟨"174", "Superann…", false, []⟩,
  ⟨"175", "Federate…", false, []⟩,
  ⟨"176", "Foreign …", true, ["- rev. 196…"]⟩,
  ⟨"177", "Small Dw…", true, ["- rev. 195…"]⟩,
  ⟨"178", "Mental H…", true, ["- spent"]⟩,
  ⟨"179", "Ulster S…", true, ["- spent"]⟩,
  ⟨"18", "Nurses A…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Governme…", true, ["- spent"]⟩,
  ⟨"181", "Northern…", true, ["- spent"]⟩,
  ⟨"182", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"183", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"184", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"185", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"186", "Northern…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
