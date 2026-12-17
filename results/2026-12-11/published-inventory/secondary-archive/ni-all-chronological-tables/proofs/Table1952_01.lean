import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"143", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"144", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"145", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"147", "National…", true, ["- rev. 196…"]⟩,
  ⟨"148", "Family A…", true, ["- spent"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Factorie…", false, []⟩,
  ⟨"150", "Preventi…", false, []⟩,
  ⟨"151", "Lough Er…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"153", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"154", "Foot-and…", true, ["- spent"]⟩,
  ⟨"155", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"156", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"157", "Ulster S…", false, []⟩,
  ⟨"158", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"159", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"160", "Local Go…", true, ["- rev. 195…"]⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"163", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"164", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"166", "Non-Cont…", true, ["- rev. 196…"]⟩,
  ⟨"167", "Salaries…", true, ["- spent"]⟩,
  ⟨"168", "Foot-and…", true, ["- spent"]⟩,
  ⟨"169", "Governme…", true, ["- spent"]⟩,
  ⟨"17", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"170", "Northern…", true, ["- spent"]⟩,
  ⟨"171", "Family A…", true, ["- spent"]⟩,
  ⟨"172", "National…", true, ["- spent"]⟩,
  ⟨"173", "Health S…", true, ["- spent"]⟩,
  ⟨"174", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"175", "National…", true, ["- rev. 197…"]⟩,
  ⟨"176", "National…", true, ["- spent"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "Local Go…", true, ["- expired"]⟩,
  ⟨"179", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"18", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"180", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"181", "Transpor…", true, ["- spent"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"184", "Health S…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["143", "144", "145", "146", "147", "148", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "160", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "179", "18", "180", "181", "183", "184"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
