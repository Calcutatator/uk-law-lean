import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"144", "Health S…", true, ["- spent"]⟩,
  ⟨"145", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"146", "Local Au…", true, ["- spent"]⟩,
  ⟨"147", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"148", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"149", "Bee Pest…", true, ["- rev. 194…"]⟩,
  ⟨"15", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"150", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Factorie…", false, []⟩,
  ⟨"152", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"153", "Utility …", true, ["- spent"]⟩,
  ⟨"154", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Health S…", true, ["- spent"]⟩,
  ⟨"157", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"158", "Intoxica…", true, ["- expired"]⟩,
  ⟨"159", "Health S…", true, ["- spent"]⟩,
  ⟨"16", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"160", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"161", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"162", "National…", true, ["- spent"]⟩,
  ⟨"163", "National…", true, ["- spent"]⟩,
  ⟨"164", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Catering…", true, ["- rev. 196…"]⟩,
  ⟨"166", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"167", "Public H…", true, ["- spent"]⟩,
  ⟨"168", "Public H…", true, ["- spent"]⟩,
  ⟨"169", "Health S…", true, ["- spent"]⟩,
  ⟨"17", "Increase…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Health S…", true, ["- rev. 194…"]⟩,
  ⟨"171", "Public H…", true, ["- spent"]⟩,
  ⟨"172", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"173", "Public H…", true, ["- spent"]⟩,
  ⟨"174", "Public H…", true, ["- rev. SI …"]⟩,
  ⟨"175", "Health S…", true, ["- spent"]⟩,
  ⟨"176", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"177", "Housing …", false, ["- rev. 195…"]⟩,
  ⟨"178", "Public H…", true, ["- spent"]⟩,
  ⟨"179", "Housing …", true, ["- expired"]⟩,
  ⟨"18", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"180", "Portadow…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent] := by decide +kernel
