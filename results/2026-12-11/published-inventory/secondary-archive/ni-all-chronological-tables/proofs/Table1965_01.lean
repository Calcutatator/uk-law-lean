import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"142", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Joint Nu…", false, []⟩,
  ⟨"144", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Nurses a…", false, []⟩,
  ⟨"147", "New Town…", false, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "First-ai…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Game Pre…", true, ["- expired"]⟩,
  ⟨"150", "First-ai…", true, ["- rev. 198…"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"156", "Marketin…", false, ["- supersed…"]⟩,
  ⟨"157", "Game Pre…", true, ["- expired"]⟩,
  ⟨"158", "Game Pre…", true, ["- expired"]⟩,
  ⟨"159", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"16", "Goods Ve…", true, ["- rev. 196…"]⟩,
  ⟨"160", "External…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"164", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"167", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"168", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"169", "Health S…", true, ["- spent"]⟩,
  ⟨"17", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"170", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"171", "Stock Tr…", true, ["- rev. 196…"]⟩,
  ⟨"172", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"173", "National…", true, ["- rev. 196…"]⟩,
  ⟨"174", "Local", false, []⟩,
  ⟨"175", "Diseases…", false, ["Am.- 196…", "Saved. -…", "Art. 3 a…", "Art. 4 a…", "Art. 4 r…", "Order ex…"]⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "5% Ulste…", true, ["- spent"]⟩,
  ⟨"178", "Local", true, []⟩,
  ⟨"179", "Local", true, []⟩,
  ⟨"18", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"180", "Local", true, []⟩,
  ⟨"181", "Local", true, []⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Local", true, []⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"187", "Lead Pro…", true, ["- rev. 198…"]⟩,
  ⟨"188", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Census o…", true, ["- spent"]⟩,
  ⟨"190", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"191", "Limavady…", true, ["- spent"]⟩,
  ⟨"192", "Ulster S…", false, []⟩,
  ⟨"193", "Local", true, []⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "Ulster S…", false, []⟩,
  ⟨"196", "Local", true, []⟩,
  ⟨"197", "Local", true, []⟩,
  ⟨"198", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"199", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"2", "Coroners…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"200", "Road Veh…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["142", "143", "144", "146", "147", "149", "150", "155", "156", "159", "16", "160", "161", "163", "164", "166", "167", "168", "169", "17", "170", "171", "172", "173", "175", "177", "18", "186", "187", "188", "19", "190", "191", "192", "195", "198", "199", "2", "20", "200"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
