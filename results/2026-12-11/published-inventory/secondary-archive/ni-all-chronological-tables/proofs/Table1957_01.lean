import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Training…", true, ["- supersed…"]⟩,
  ⟨"142", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"143", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"144", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"145", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Betting …", true, ["- spent"]⟩,
  ⟨"147", "Mental H…", true, ["- spent"]⟩,
  ⟨"148", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"149", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"15", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"150", "Sale of …", true, ["- rev. 196…"]⟩,
  ⟨"151", "Milk (Am…", true, ["- rev. 196…"]⟩,
  ⟨"152", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"154", "Local Au…", true, ["- spent"]⟩,
  ⟨"155", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"156", "Prison (…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"158", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"159", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Civil Au…", true, ["- spent"]⟩,
  ⟨"160", "National…", true, ["- rev. 197…"]⟩,
  ⟨"161", "National…", true, ["- rev. 197…"]⟩,
  ⟨"162", "National…", true, ["- spent"]⟩,
  ⟨"163", "Health S…", true, ["- spent"]⟩,
  ⟨"164", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"165", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"166", "National…", true, ["- spent"]⟩,
  ⟨"167", "Civil Au…", true, ["- spent"]⟩,
  ⟨"168", "National…", true, ["- rev. 196…"]⟩,
  ⟨"169", "National…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Local Go…", true, ["- spent"]⟩,
  ⟨"170", "Criminal…", true, ["- spent"]⟩,
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Marketin…", true, ["- expired"]⟩,
  ⟨"173", "National…", true, ["- rev. 196…"]⟩,
  ⟨"174", "National…", true, ["- rev. 197…"]⟩,
  ⟨"175", "National…", true, ["- rev. 196…"]⟩,
  ⟨"176", "Marketin…", true, ["- expired"]⟩,
  ⟨"177", "Sea-Fish…", true, ["- rev. 197…"]⟩,
  ⟨"178", "National…", true, ["- rev. 197…"]⟩,
  ⟨"179", "National…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "172", "173", "174", "175", "177", "178", "179"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
