import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"142", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"143", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Leasehol…", false, []⟩,
  ⟨"147", "Regulati…", true, ["- expired"]⟩,
  ⟨"148", "Roads (T…", true, ["- expired"]⟩,
  ⟨"149", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"15", "Children…", false, []⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"152", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"153", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"154", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"155", "Intoxica…", false, []⟩,
  ⟨"156", "Gas Mete…", true, ["- rev. 197…"]⟩,
  ⟨"157", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"159", "Draft Ne…", true, ["- rev. 198…"]⟩,
  ⟨"16", "National…", true, ["- spent"]⟩,
  ⟨"160", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Preserva…", true, ["- rev. 197…"]⟩,
  ⟨"162", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Licensin…", true, ["- rev. 198…"]⟩,
  ⟨"167", "Electora…", false, []⟩,
  ⟨"168", "National…", true, ["- rev. 197…"]⟩,
  ⟨"169", "National…", true, ["- spent"]⟩,
  ⟨"17", "Agricult…", false, []⟩,
  ⟨"170", "Road Tra…", false, []⟩,
  ⟨"171", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "County C…", false, []⟩,
  ⟨"174", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Health A…", true, ["- spent"]⟩,
  ⟨"176", "Land Reg…", true, ["- spent"]⟩,
  ⟨"177", "Local", true, []⟩,
  ⟨"178", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"179", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"18", "Friendly…", false, []⟩,
  ⟨"180", "Magistra…", false, ["Sch. 2 a…"]⟩,
  ⟨"181", "Ulster M…", false, []⟩,
  ⟨"182", "Public H…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Public H…", true, ["- rev. 200…"]⟩,
  ⟨"184", "Magistra…", false, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["141", "142", "143", "146", "147", "148", "149", "15", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "166", "167", "168", "169", "17", "170", "171", "173", "174", "175", "176", "178", "179", "18", "180", "181", "182", "183", "184"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
