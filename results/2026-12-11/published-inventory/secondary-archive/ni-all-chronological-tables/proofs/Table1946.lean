import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local Au…", true, ["- spent"]⟩,
  ⟨"100", "Domestic…", true, ["- rev. 194…"]⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "National…", true, ["- spent"]⟩,
  ⟨"103", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"104", "Sanitary…", true, ["- spent"]⟩,
  ⟨"105", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"106", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"108", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"109", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"11", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"110", "Road Veh…", true, ["- spent"]⟩,
  ⟨"111", "Cylinder…", true, ["- spent"]⟩,
  ⟨"112", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"115", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"116", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"117", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "King's S…", true, ["- expired"]⟩,
  ⟨"120", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"121", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"122", "National…", true, ["- spent"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Factorie…", false, ["Preamble…", "Am. - 19…", "Regs. 1,…", "Regs. 3,…"]⟩,
  ⟨"125", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"126", "Readymad…", true, ["- rev. 194…"]⟩,
  ⟨"127", "Unemploy…", true, ["- spent"]⟩,
  ⟨"128", "Coal Sup…", true, ["- rev. 194…"]⟩,
  ⟨"129", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"13", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"130", "Pre-cast…", true, ["- expired"]⟩,
  ⟨"131", "Potato M…", true, ["- rev. 196…"]⟩,
  ⟨"132", "Retail B…", true, ["- spent"]⟩,
  ⟨"133", "Shirt Ma…", true, ["- rev. 194…"]⟩,
  ⟨"134", "Laundry …", true, ["- spent"]⟩,
  ⟨"135", "Baking W…", true, ["- spent"]⟩,
  ⟨"136", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Readymad…", true, ["- rev. 194…"]⟩,
  ⟨"138", "Boot and…", true, ["- rev. 194…"]⟩,
  ⟨"139", "Disabled…", false, []⟩,
  ⟨"14", "Disabled…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "114", "115", "116", "117", "118", "120", "121", "122", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "14"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
