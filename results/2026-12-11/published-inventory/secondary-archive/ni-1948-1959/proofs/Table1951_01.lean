import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"139", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"14", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"140", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"141", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"142", "Training…", true, ["- expired"]⟩,
  ⟨"143", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"144", "Registra…", false, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "General …", true, ["- rev. 195…"]⟩,
  ⟨"15", "Superann…", true, ["- spent"]⟩,
  ⟨"150", "National…", true, ["- rev. 195…"]⟩,
  ⟨"151", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Londonde…", true, ["- spent"]⟩,
  ⟨"153", "Transpor…", true, ["- spent"]⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "National…", true, ["- spent"]⟩,
  ⟨"156", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"157", "National…", true, ["- rev. 196…"]⟩,
  ⟨"158", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"159", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"160", "Public B…", true, ["- spent"]⟩,
  ⟨"161", "National…", true, ["- rev. 195…"]⟩,
  ⟨"162", "Ministri…", false, []⟩,
  ⟨"163", "Dangerou…", true, ["- spent"]⟩,
  ⟨"164", "Road Veh…", false, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Local", true, []⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"169", "Employme…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"170", "Audit: E…", false, []⟩,
  ⟨"171", "Audit: E…", true, ["- spent"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"174", "National…", true, ["- rev. 196…"]⟩,
  ⟨"175", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"176", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"177", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"178", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"179", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"18", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"180", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"181", "National…", true, ["- rev. 196…"]⟩,
  ⟨"182", "National…", true, ["- spent"]⟩,
  ⟨"183", "Family A…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["139", "14", "140", "141", "142", "143", "144", "146", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "168", "169", "17", "170", "171", "173", "174", "175", "177", "178", "179", "18", "180", "181", "182", "183"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
