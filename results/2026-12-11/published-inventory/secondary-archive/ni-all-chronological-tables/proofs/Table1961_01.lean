import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"145", "Petty Se…", true, ["- spent"]⟩,
  ⟨"146", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Seine Ne…", true, ["- rev. 197…"]⟩,
  ⟨"148", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"149", "National…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"15", "County D…", true, ["- spent"]⟩,
  ⟨"150", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"151", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"152", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"153", "Sunday B…", true, ["- expired"]⟩,
  ⟨"154", "Handicap…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"159", "Antioxid…", true, ["- rev. 196…"]⟩,
  ⟨"16", "Transpor…", true, ["- spent"]⟩,
  ⟨"160", "Labellin…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Ice-Crea…", true, ["- rev. 196…"]⟩,
  ⟨"162", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"163", "Secondme…", true, ["- rev. 198…"]⟩,
  ⟨"164", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Marketin…", true, ["- spent"]⟩,
  ⟨"166", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"167", "Seeds Re…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "National…", true, ["- spent"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"171", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"172", "General …", true, ["- rev. 196…"]⟩,
  ⟨"173", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"174", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"175", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"176", "Royal Ul…", false, []⟩,
  ⟨"177", "Ulster S…", false, ["Am. - 19…"]⟩,
  ⟨"178", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"179", "National…", true, ["- rev. 197…"]⟩,
  ⟨"18", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"180", "National…", true, ["- rev. 197…"]⟩,
  ⟨"181", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Rope, Tw…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"184", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"185", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"186", "Business…", false, ["Am. - 19…"]⟩
]
private def catalogueNumbers : List String := ["145", "146", "147", "148", "149", "15", "150", "151", "152", "154", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "169", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
