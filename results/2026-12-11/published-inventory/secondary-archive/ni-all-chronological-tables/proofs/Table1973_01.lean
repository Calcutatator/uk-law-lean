import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"137", "Educatio…", true, ["- spent"]⟩,
  ⟨"138", "Nurses a…", false, []⟩,
  ⟨"139", "District…", true, ["- rev. 198…"]⟩,
  ⟨"14", "Magistra…", false, ["- rev. 197…"]⟩,
  ⟨"140", "Local Go…", false, ["Am. - SI…"]⟩,
  ⟨"141", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"142", "Medicine…", false, []⟩,
  ⟨"143", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"144", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"145", "Dundrod …", true, ["- rev. 197…"]⟩,
  ⟨"146", "National…", false, ["Saved. -…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Gas (App…", false, []⟩,
  ⟨"15", "Pension …", false, []⟩,
  ⟨"150", "Local Go…", false, []⟩,
  ⟨"151", "Water an…", false, []⟩,
  ⟨"152", "Transfer…", false, []⟩,
  ⟨"153", "Educatio…", false, []⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "Building…", false, []⟩,
  ⟨"156", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"157", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"158", "Water Ch…", false, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Adoption…", false, []⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Rate Reb…", false, []⟩,
  ⟨"163", "Rates (E…", true, ["- rev. SI …"]⟩,
  ⟨"164", "National…", true, ["- rev. 199…"]⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"167", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"168", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"169", "National…", true, ["- spent"]⟩,
  ⟨"17", "European…", false, []⟩,
  ⟨"170", "Diseases…", true, ["- rev. SI …"]⟩,
  ⟨"171", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"172", "Industri…", false, []⟩,
  ⟨"173", "Electora…", false, []⟩,
  ⟨"174", "College …", true, ["- rev. 197…"]⟩,
  ⟨"175", "National…", false, []⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"178", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"179", "Misuse o…", false, ["Regs. ap…", "Am. - 19…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Sch. 1 a…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "Misuse o…", false, ["Am. - 19…", "Reg. 4 a…"]⟩
]
private def catalogueNumbers : List String := ["137", "138", "139", "14", "140", "141", "143", "144", "145", "146", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "16", "162", "163", "164", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "177", "178", "179", "180"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
