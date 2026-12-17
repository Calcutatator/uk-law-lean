import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"147", "Industri…", false, []⟩,
  ⟨"148", "Industri…", false, []⟩,
  ⟨"149", "Industri…", false, []⟩,
  ⟨"15", "Royal Ul…", false, ["Am.- 197…"]⟩,
  ⟨"150", "Ulster C…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"152", "County C…", false, []⟩,
  ⟨"153", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"154", "Civil Ev…", true, ["- spent"]⟩,
  ⟨"155", "National…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"157", "Fireman'…", true, ["- rev. 197…"]⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"16", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"160", "National…", true, ["- spent"]⟩,
  ⟨"161", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"162", "National…", true, ["- spent"]⟩,
  ⟨"163", "Sheep Im…", true, ["- rev. 197…"]⟩,
  ⟨"164", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"165", "Royal Ul…", false, []⟩,
  ⟨"166", "Brush an…", false, []⟩,
  ⟨"167", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"169", "Licence …", false, ["Am.- 197…"]⟩,
  ⟨"17", "Rabies (…", true, ["- rev. SI …"]⟩,
  ⟨"170", "Industri…", false, []⟩,
  ⟨"171", "Vehicles…", false, []⟩,
  ⟨"172", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"173", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Northern…", false, []⟩,
  ⟨"176", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"177", "National…", true, ["- spent"]⟩,
  ⟨"178", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Civil Au…", true, ["- spent"]⟩,
  ⟨"180", "Smoke Co…", false, ["- rev with…"]⟩,
  ⟨"181", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"182", "National…", true, ["- spent"]⟩,
  ⟨"183", "Housing …", false, []⟩,
  ⟨"184", "Grammar …", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178", "18", "180", "181", "182", "183", "184"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
