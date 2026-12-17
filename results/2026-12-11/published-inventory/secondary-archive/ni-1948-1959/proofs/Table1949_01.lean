import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "National…", true, ["- spent"]⟩,
  ⟨"142", "National…", true, ["- rev. 197…"]⟩,
  ⟨"143", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"144", "Acquisit…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Public H…", true, ["- spent"]⟩,
  ⟨"146", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"147", "Civil Au…", true, ["- spent"]⟩,
  ⟨"148", "National…", true, ["- rev. 196…"]⟩,
  ⟨"149", "National…", true, ["- rev. 196…"]⟩,
  ⟨"15", "Factorie…", false, []⟩,
  ⟨"150", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"151", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Magillig…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"154", "National…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Superann…", false, ["Am.- 196…"]⟩,
  ⟨"156", "Superann…", false, []⟩,
  ⟨"157", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"158", "National…", true, ["- rev. 195…"]⟩,
  ⟨"159", "National…", true, ["- spent"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Aerated …", true, ["- rev. 197…"]⟩,
  ⟨"161", "National…", true, ["- rev. 196…"]⟩,
  ⟨"162", "National…", true, ["- rev. 196…"]⟩,
  ⟨"163", "Agricult…", true, ["- rev. 195…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Safe Mil…", true, ["- spent"]⟩,
  ⟨"167", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"168", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"169", "Factorie…", false, []⟩,
  ⟨"17", "National…", true, ["- spent"]⟩,
  ⟨"170", "Paper Bo…", false, []⟩,
  ⟨"171", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"172", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"173", "National…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"175", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"176", "Health S…", true, ["- spent"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "Local", true, []⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"180", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"181", "Health S…", true, ["- spent"]⟩,
  ⟨"182", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"183", "Sugar Co…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["140", "141", "142", "143", "144", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "18", "180", "181", "182", "183"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
