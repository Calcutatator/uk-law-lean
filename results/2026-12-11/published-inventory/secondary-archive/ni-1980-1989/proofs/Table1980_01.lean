import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"163", "Not prin…", true, []⟩,
  ⟨"164", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Bankrupt…", true, ["- spent"]⟩,
  ⟨"166", "Administ…", false, []⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"169", "Superann…", true, ["- rev. 200…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"171", "Social S…", false, []⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Road Fre…", false, []⟩,
  ⟨"174", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"175", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "Boot and…", true, ["- rev. w.e…"]⟩,
  ⟨"178", "Boot and…", true, ["- rev. w.e…"]⟩,
  ⟨"179", "Not prin…", true, []⟩,
  ⟨"18", "Child Be…", false, ["- rev. 198…"]⟩,
  ⟨"180", "Industri…", false, []⟩,
  ⟨"181", "Not prin…", true, []⟩,
  ⟨"182", "Not prin…", true, []⟩,
  ⟨"183", "Not prin…", true, []⟩,
  ⟨"184", "Not prin…", true, []⟩,
  ⟨"185", "Not prin…", true, []⟩,
  ⟨"186", "Local", true, []⟩,
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Educatio…", false, ["Am. - 19…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Payment …", false, []⟩,
  ⟨"190", "Police C…", false, ["Am. - 19…", "Reg. 13 …", "Reg. 17 …", "Reg. 18 …", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"193", "Not prin…", true, []⟩,
  ⟨"194", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"195", "Movement…", true, ["- rev. 199…"]⟩,
  ⟨"196", "Foyle Br…", false, []⟩,
  ⟨"197", "Industri…", false, []⟩,
  ⟨"198", "Pharmace…", true, ["- rev. 198…"]⟩,
  ⟨"199", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"20", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"200", "Road Hau…", true, ["- rev. w.e…"]⟩,
  ⟨"201", "Road Hau…", true, ["- rev. w.e…"]⟩,
  ⟨"202", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"203", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"206", "Local", true, []⟩,
  ⟨"207", "Roads (S…", false, ["Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"208", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"209", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Oil Lamp…", true, ["- rev. SI …"]⟩,
  ⟨"210", "Bees (19…", false, []⟩,
  ⟨"211", "Importat…", true, ["- rev. 200…"]⟩,
  ⟨"212", "Social S…", false, []⟩,
  ⟨"213", "Housing …", false, ["- rev. (wi…"]⟩,
  ⟨"214", "Not prin…", true, []⟩,
  ⟨"215", "Not prin…", true, []⟩,
  ⟨"216", "Social S…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["164", "165", "166", "168", "169", "170", "171", "173", "174", "175", "177", "178", "18", "180", "188", "19", "190", "192", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "205", "207", "208", "209", "21", "210", "211", "212", "213", "216"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
