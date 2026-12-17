import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"135", "", false, ["Marine P…"]⟩,
  ⟨"136", "", false, ["Student …"]⟩,
  ⟨"137", "", false, ["Coronavi…"]⟩,
  ⟨"138", "", false, ["Coronavi…"]⟩,
  ⟨"139", "", false, ["Coronavi…"]⟩,
  ⟨"14", "(C. 2)", false, ["Organ an…"]⟩,
  ⟨"140", "", false, ["Coronavi…"]⟩,
  ⟨"141", "", false, ["Public S…"]⟩,
  ⟨"142", "(C.9)", false, ["Justice …"]⟩,
  ⟨"143", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"144", "Mesothel…", false, []⟩,
  ⟨"145", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"146", "Occupati…", false, []⟩,
  ⟨"147", "Benefit …", false, []⟩,
  ⟨"148", "Occupati…", false, []⟩,
  ⟨"149", "Local Go…", false, []⟩,
  ⟨"15", "", false, ["Insolven…"]⟩,
  ⟨"150", "Social S…", false, []⟩,
  ⟨"151", "Social S…", false, []⟩,
  ⟨"152", "Parking …", false, []⟩,
  ⟨"153", "Killinch…", false, []⟩,
  ⟨"154", "Parking …", false, []⟩,
  ⟨"155", "Statutor…", false, []⟩,
  ⟨"156", "Parental…", false, []⟩,
  ⟨"157", "Parental…", false, []⟩,
  ⟨"158", "Occupati…", false, []⟩,
  ⟨"159", "Universi…", false, []⟩,
  ⟨"16", "", false, ["Police A…"]⟩,
  ⟨"160", "Parking …", false, ["Sch. 2 a…"]⟩,
  ⟨"161", "Waiting …", false, []⟩,
  ⟨"162", "Violent …", false, []⟩,
  ⟨"163", "Aquatic …", false, []⟩,
  ⟨"164", "Court of…", false, []⟩,
  ⟨"165", "Judgment…", false, []⟩,
  ⟨"166", "County C…", false, []⟩,
  ⟨"167", "Family P…", false, []⟩,
  ⟨"168", "", false, ["Motor Ve…"]⟩,
  ⟨"169", "", false, ["Court of…"]⟩,
  ⟨"17", "", false, ["Rehabili…"]⟩,
  ⟨"170", "", false, ["Magistra…"]⟩
]
private def catalogueNumbers : List String := ["135", "136", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
