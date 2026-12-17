import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"139", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Foot and…", true, ["- rev. 200…"]⟩,
  ⟨"140", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Housing …", true, ["- spent"]⟩,
  ⟨"142", "Tomato (…", true, ["- rev. 197…"]⟩,
  ⟨"143", "Cauliflo…", true, ["- rev. 197…"]⟩,
  ⟨"144", "Public H…", false, []⟩,
  ⟨"145", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Redundan…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Redundan…", true, ["- rev. 197…"]⟩,
  ⟨"148", "Teachers…", true, ["- spent"]⟩,
  ⟨"149", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"15", "Fishing …", true, ["- rev. 196…"]⟩,
  ⟨"150", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"151", "Selectiv…", true, ["- spent"]⟩,
  ⟨"152", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"153", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"154", "Sunday B…", true, ["- expired"]⟩,
  ⟨"155", "Poisons …", true, ["- spent"]⟩,
  ⟨"156", "Poisons …", false, ["- rev. wit…"]⟩,
  ⟨"157", "Fertilis…", true, ["- supersed…"]⟩,
  ⟨"158", "Industri…", false, []⟩,
  ⟨"159", "Industri…", false, []⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Industri…", false, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Industri…", false, []⟩,
  ⟨"163", "Industri…", true, ["- spent"]⟩,
  ⟨"164", "Industri…", false, []⟩,
  ⟨"165", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"166", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"167", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Maintain…", true, ["- rev. 197…"]⟩,
  ⟨"169", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"17", "Health S…", true, ["- spent"]⟩,
  ⟨"170", "Family A…", true, ["- spent"]⟩,
  ⟨"171", "Health a…", true, ["- spent"]⟩,
  ⟨"172", "National…", true, ["- rev. 197…"]⟩,
  ⟨"173", "National…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Family A…", true, ["- spent"]⟩,
  ⟨"175", "Magistra…", false, ["Rule 2 a…", "Rules 3,…", "Rule 5 a…", "Rules 6,…"]⟩,
  ⟨"176", "National…", true, ["- spent"]⟩,
  ⟨"177", "Roads (S…", false, ["Am. - 19…"]⟩,
  ⟨"178", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"179", "Maintain…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["139", "14", "140", "141", "142", "143", "144", "147", "148", "149", "15", "150", "151", "152", "153", "155", "156", "157", "158", "159", "160", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
