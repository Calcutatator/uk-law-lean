import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"140", "Disabled…", false, []⟩,
  ⟨"141", "Public H…", true, ["- spent"]⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Shirt Ma…", true, ["- rev. 194…"]⟩,
  ⟨"144", "Quarries…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Rope Twi…", true, ["- spent"]⟩,
  ⟨"146", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Governme…", true, ["- expired"]⟩,
  ⟨"149", "Scutch M…", true, ["- spent"]⟩,
  ⟨"15", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"150", "National…", true, ["- spent"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"154", "Public H…", true, ["- spent"]⟩,
  ⟨"155", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"156", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"157", "Wholesal…", true, ["- rev. 194…"]⟩,
  ⟨"158", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"159", "General …", true, ["- rev. 194…"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Chromium…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Summary …", false, ["Am. - 19…", "Appl. wi…"]⟩,
  ⟨"162", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"163", "Domestic…", true, ["- expired"]⟩,
  ⟨"164", "Wholesal…", true, ["- rev. 194…"]⟩,
  ⟨"165", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"166", "National…", true, ["- spent"]⟩,
  ⟨"167", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Aerated …", true, ["- rev. 194…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Dressmak…", true, ["- rev. 194…"]⟩,
  ⟨"171", "Dressmak…", true, ["- rev. 194…"]⟩,
  ⟨"172", "Sugar Co…", true, ["- rev. 194…"]⟩,
  ⟨"173", "Shirt Ma…", true, ["- rev. 194…"]⟩,
  ⟨"174", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"175", "Aerated …", true, ["- rev. 194…"]⟩,
  ⟨"176", "National…", true, ["- spent"]⟩,
  ⟨"177", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"178", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"179", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"18", "Emergenc…", true, ["- spent"]⟩,
  ⟨"180", "Unemploy…", true, ["- spent"]⟩,
  ⟨"181", "Port San…", true, ["- rev. 194…"]⟩,
  ⟨"182", "Tillage …", true, ["- spent"]⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Royal Ul…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["140", "141", "143", "144", "145", "146", "149", "15", "150", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "184"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
