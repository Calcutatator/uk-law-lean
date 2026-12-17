import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"140", "Not prin…", true, []⟩,
  ⟨"141", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Not prin…", true, []⟩,
  ⟨"143", "Industri…", false, []⟩,
  ⟨"144", "Industri…", false, []⟩,
  ⟨"145", "Forestry…", false, []⟩,
  ⟨"146", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"147", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"148", "Medicine…", false, []⟩,
  ⟨"149", "Treatmen…", true, ["- spent"]⟩,
  ⟨"15", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"150", "Forest P…", true, ["- rev. 201…"]⟩,
  ⟨"151", "Not prin…", true, []⟩,
  ⟨"152", "Not prin…", true, []⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Young Of…", true, ["- rev. 198…"]⟩,
  ⟨"156", "Recreati…", false, []⟩,
  ⟨"157", "Not prin…", true, []⟩,
  ⟨"158", "Judgment…", false, ["- rev. wit…"]⟩,
  ⟨"159", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"161", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"162", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"163", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"164", "One-Way …", false, ["Sch. 1 a…"]⟩,
  ⟨"165", "Not prin…", true, []⟩,
  ⟨"166", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"167", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"169", "One-Way …", false, []⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Local", true, []⟩,
  ⟨"171", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"172", "Industri…", false, []⟩,
  ⟨"173", "Roads (C…", true, ["- rev. 198…"]⟩,
  ⟨"174", "Superann…", false, []⟩,
  ⟨"175", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"176", "Legal Ad…", false, []⟩,
  ⟨"177", "Legal Ad…", true, ["- rev. (SI…"]⟩,
  ⟨"178", "Prohibit…", false, []⟩,
  ⟨"179", "European…", false, ["- rev. 198…", "Art. 3 a…", "Art. 3A …"]⟩,
  ⟨"18", "Coroners…", false, []⟩,
  ⟨"180", "Off Stre…", true, ["- spent"]⟩,
  ⟨"181", "Not prin…", true, []⟩,
  ⟨"182", "Industri…", false, []⟩,
  ⟨"183", "Industri…", false, []⟩,
  ⟨"184", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"185", "Notice o…", false, ["- rev. wit…"]⟩,
  ⟨"186", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"187", "Employme…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["14", "143", "144", "145", "146", "147", "149", "15", "150", "154", "155", "156", "158", "159", "160", "161", "162", "163", "164", "166", "167", "168", "169", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "182", "183", "184", "185", "186", "187"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
