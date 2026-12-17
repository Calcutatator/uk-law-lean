import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"14", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"140", "Mental H…", false, ["- spent"]⟩,
  ⟨"141", "Baking W…", false, ["- rev. 196…"]⟩,
  ⟨"142", "Poisons …", false, ["- spent"]⟩,
  ⟨"143", "Poisons …", false, ["- rev. wit…"]⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Apples a…", true, ["- rev. 197…"]⟩,
  ⟨"148", "National…", true, ["- spent"]⟩,
  ⟨"149", "Offices …", true, ["- rev. 198…"]⟩,
  ⟨"15", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"150", "Offices …", true, ["- rev. 198…"]⟩,
  ⟨"151", "Offices …", true, ["- rev. 198…"]⟩,
  ⟨"152", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"153", "Industri…", false, []⟩,
  ⟨"154", "Industri…", false, []⟩,
  ⟨"155", "Meat Pie…", true, ["- rev. 198…"]⟩,
  ⟨"156", "Sausage …", true, ["- rev. 198…"]⟩,
  ⟨"157", "Canned M…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Electric…", false, []⟩,
  ⟨"159", "Electric…", true, ["- expired"]⟩,
  ⟨"16", "Local", false, []⟩,
  ⟨"160", "Ulster F…", true, ["- expired"]⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Sunday B…", true, ["- expired"]⟩,
  ⟨"166", "Local Au…", true, ["- rev. 198…"]⟩,
  ⟨"167", "Drift Ne…", true, ["- rev. 196…"]⟩,
  ⟨"168", "Health S…", true, ["- spent"]⟩,
  ⟨"169", "Horticul…", false, []⟩,
  ⟨"17", "Increase…", false, []⟩,
  ⟨"170", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"171", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"176", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"177", "Abstract…", true, ["- rev. 196…"]⟩,
  ⟨"178", "Stands f…", false, []⟩,
  ⟨"179", "Importat…", false, ["Saved. -…"]⟩,
  ⟨"18", "Royal Ul…", false, []⟩,
  ⟨"180", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"181", "Quail O.", true, ["- rev. 197…"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Further …", true, ["- rev. 197…"]⟩,
  ⟨"184", "Warble F…", true, ["- expired"]⟩,
  ⟨"185", "Industri…", false, []⟩,
  ⟨"186", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"187", "Office a…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["14", "140", "141", "142", "143", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "160", "166", "167", "168", "169", "17", "170", "171", "175", "176", "177", "178", "179", "18", "180", "181", "183", "184", "185", "186", "187"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
