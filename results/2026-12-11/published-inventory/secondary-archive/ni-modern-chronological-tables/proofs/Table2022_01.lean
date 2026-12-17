import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"136", "Parental…", false, []⟩,
  ⟨"137", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"138", "Road Rac…", true, []⟩,
  ⟨"139", "Road Rac…", true, []⟩,
  ⟨"14", "Universa…", false, []⟩,
  ⟨"140", "Road Rac…", true, []⟩,
  ⟨"141", "Road Rac…", true, []⟩,
  ⟨"142", "Licensin…", false, []⟩,
  ⟨"143", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"144", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"145", "Police A…", false, []⟩,
  ⟨"146", "Domestic…", false, []⟩,
  ⟨"147", "Agricult…", false, []⟩,
  ⟨"148", "Police P…", false, []⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Housing …", false, []⟩,
  ⟨"150", "Road Rac…", true, []⟩,
  ⟨"151", "Coronavi…", true, ["- rev. 202…"]⟩,
  ⟨"152", "Road Rac…", true, []⟩,
  ⟨"153", "Health a…", false, []⟩,
  ⟨"154", "Licensin…", false, []⟩,
  ⟨"155", "Firefigh…", false, []⟩,
  ⟨"156", "Health a…", false, []⟩,
  ⟨"157", "Coronavi…", false, []⟩,
  ⟨"158", "County C…", false, []⟩,
  ⟨"159", "Pensions…", false, []⟩,
  ⟨"16", "Health P…", false, ["- rev. wit…"]⟩,
  ⟨"160", "Coronavi…", false, []⟩,
  ⟨"161", "Children…", false, []⟩,
  ⟨"162", "Health &…", false, []⟩,
  ⟨"163", "Local Go…", false, []⟩,
  ⟨"164", "Medical …", false, []⟩,
  ⟨"165", "Social F…", true, ["- rev. 202…"]⟩,
  ⟨"166", "Parental…", true, ["- rev. 202…"]⟩,
  ⟨"167", "Statutor…", true, ["- rev. 202…"]⟩,
  ⟨"168", "Parental…", true, ["- rev. 202…"]⟩,
  ⟨"169", "Statutor…", false, []⟩,
  ⟨"17", "Rates (M…", false, []⟩,
  ⟨"170", "Statutor…", false, []⟩,
  ⟨"171", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["136", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
