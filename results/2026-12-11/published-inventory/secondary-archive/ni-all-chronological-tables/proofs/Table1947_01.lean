import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"147", "Public H…", true, ["- spent"]⟩,
  ⟨"148", "Laundry …", true, ["- rev. 194…"]⟩,
  ⟨"149", "Restrict…", true, ["- spent"]⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"150", "Pensions…", false, []⟩,
  ⟨"151", "Registra…", false, ["- rev. 196…"]⟩,
  ⟨"152", "Factorie…", false, ["Am. - 19…"]⟩,
  ⟨"153", "Training…", true, ["- rev. 194…"]⟩,
  ⟨"154", "Factorie…", true, ["- rev. 195…"]⟩,
  ⟨"155", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Public H…", true, ["- spent"]⟩,
  ⟨"158", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"159", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"16", "National…", true, ["- spent"]⟩,
  ⟨"160", "Order no…", true, ["- spent"]⟩,
  ⟨"161", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"162", "Domestic…", true, ["- spent"]⟩,
  ⟨"163", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Technica…", true, ["- rev. 195…"]⟩,
  ⟨"166", "Secondar…", true, ["- expired"]⟩,
  ⟨"167", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"169", "Public H…", true, ["- spent"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "National…", true, ["- spent"]⟩,
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Jurors' …", true, ["- spent"]⟩,
  ⟨"173", "Public H…", true, ["- spent"]⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"176", "Order Ap…", true, ["- spent"]⟩,
  ⟨"177", "Tillage …", true, ["- expired"]⟩,
  ⟨"178", "Public H…", true, ["- spent"]⟩,
  ⟨"179", "Housing …", true, ["- expired"]⟩,
  ⟨"18", "Baking W…", true, ["- spent"]⟩,
  ⟨"180", "Local", true, []⟩,
  ⟨"181", "Bacon In…", true, ["- expired"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Minute o…", true, ["- spent"]⟩,
  ⟨"185", "National…", true, ["- spent"]⟩,
  ⟨"186", "Public H…", true, ["- spent"]⟩,
  ⟨"187", "Order ma…", true, ["- rev. 195…"]⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Health A…", true, ["- rev. 194…"]⟩,
  ⟨"190", "Sugar Co…", true, ["- rev. 194…"]⟩,
  ⟨"191", "Malone T…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["147", "148", "149", "150", "151", "152", "153", "154", "155", "157", "158", "159", "16", "160", "161", "162", "163", "165", "166", "167", "168", "169", "170", "172", "173", "175", "176", "177", "178", "179", "18", "181", "184", "185", "186", "187", "189", "19", "190", "191"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .expired, .spent, .expired, .spent, .expired, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel
