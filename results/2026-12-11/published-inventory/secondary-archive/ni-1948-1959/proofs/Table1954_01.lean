import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"140", "Entertai…", true, ["- spent"]⟩,
  ⟨"141", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"142", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"143", "Game Pre…", true, ["- expired"]⟩,
  ⟨"144", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"145", "Small Dw…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Gassing …", true, ["- rev. 195…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"15", "National…", true, ["- rev. 196…"]⟩,
  ⟨"150", "Electora…", true, ["- supersed…"]⟩,
  ⟨"151", "Blackfac…", true, ["- rev. by …"]⟩,
  ⟨"152", "Road Veh…", true, ["- spent"]⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Civil De…", true, ["- spent"]⟩,
  ⟨"156", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Marriage…", false, ["Am. - 19…"]⟩,
  ⟨"158", "Summary …", true, ["- spent"]⟩,
  ⟨"159", "County C…", true, ["- spent"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "County C…", true, ["- spent"]⟩,
  ⟨"161", "Non-Indi…", false, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Borough …", true, ["- spent"]⟩,
  ⟨"165", "Rural Di…", true, ["- spent"]⟩,
  ⟨"166", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"169", "Census o…", true, ["- expired"]⟩,
  ⟨"17", "Housing …", true, ["- expired"]⟩,
  ⟨"170", "Artifici…", true, ["- rev. 195…"]⟩,
  ⟨"171", "Malone T…", true, ["- expired"]⟩,
  ⟨"172", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"173", "Housing …", true, ["- spent"]⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"177", "Capital …", true, ["- rev. 195…"]⟩,
  ⟨"178", "Agricult…", true, ["- expired"]⟩,
  ⟨"179", "Civil Au…", true, ["- spent"]⟩,
  ⟨"18", "Housing …", true, ["- spent"]⟩,
  ⟨"180", "Flax Act…", true, ["- spent"]⟩,
  ⟨"181", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"182", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"183", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"184", "Bacon In…", true, ["- expired"]⟩,
  ⟨"185", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"186", "Baking W…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["140", "141", "142", "144", "145", "146", "149", "15", "150", "151", "152", "154", "155", "156", "157", "158", "159", "160", "164", "165", "166", "168", "169", "17", "170", "171", "172", "173", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded] := by decide +kernel
