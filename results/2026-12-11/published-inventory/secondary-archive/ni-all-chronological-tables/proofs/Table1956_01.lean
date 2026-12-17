import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"144", "Road Tra…", true, ["- spent"]⟩,
  ⟨"145", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"147", "Agricult…", true, ["- expired"]⟩,
  ⟨"148", "Family A…", true, ["- spent"]⟩,
  ⟨"149", "The Moto…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"150", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Northern…", true, ["- expired"]⟩,
  ⟨"152", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Malone a…", true, ["- spent"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Housing …", true, ["- expired"]⟩,
  ⟨"158", "Transpor…", true, ["- spent"]⟩,
  ⟨"159", "Transpor…", true, ["- spent"]⟩,
  ⟨"16", "The Supr…", true, ["- rev. 196…"]⟩,
  ⟨"160", "Transpor…", true, ["- spent"]⟩,
  ⟨"161", "Prison P…", true, ["- spent"]⟩,
  ⟨"162", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"165", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"166", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"167", "Capital …", true, ["- rev. 195…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Health S…", true, ["- spent"]⟩,
  ⟨"17", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Headage …", true, ["- expired"]⟩,
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"173", "Electora…", true, ["- spent"]⟩,
  ⟨"174", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"175", "Agricult…", true, ["- spent"]⟩,
  ⟨"176", "Road Veh…", false, []⟩,
  ⟨"177", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"178", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"179", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"18", "County C…", true, ["- spent"]⟩,
  ⟨"180", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"181", "Census o…", true, ["- expired"]⟩,
  ⟨"182", "Agricult…", false, ["Am.- 195…"]⟩,
  ⟨"183", "Bakehous…", true, ["- expired"]⟩,
  ⟨"184", "Headage …", true, ["- expired"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Fertilis…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Housing …", true, ["- spent"]⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Supreme …", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["144", "145", "146", "147", "148", "149", "15", "150", "152", "153", "155", "157", "158", "159", "16", "160", "161", "162", "164", "165", "166", "167", "169", "17", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "186", "187", "189"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
