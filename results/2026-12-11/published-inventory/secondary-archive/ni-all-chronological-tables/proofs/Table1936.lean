import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Road and…", true, ["- spent"]⟩,
  ⟨"100", "Unemploy…", true, ["- spent"]⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "National…", true, ["- rev. 193…"]⟩,
  ⟨"104", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"105", "Eggs, Ma…", true, ["- spent"]⟩,
  ⟨"106", "County C…", true, ["- rev. 194…"]⟩,
  ⟨"107", "Local Go…", true, ["- rev. 193…"]⟩,
  ⟨"108", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"109", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"11", "Road and…", true, ["- expired"]⟩,
  ⟨"110", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Intoxica…", true, ["- expired"]⟩,
  ⟨"113", "Gas Cyli…", true, ["- rev. 199…"]⟩,
  ⟨"114", "Butter a…", true, ["- spent"]⟩,
  ⟨"115", "Rural Di…", true, ["- spent"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Unemploy…", true, ["- spent"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Eggs, Ma…", true, ["- spent"]⟩,
  ⟨"12", "Goods Ve…", true, ["- spent"]⟩,
  ⟨"120", "National…", true, ["- expired"]⟩,
  ⟨"121", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"122", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"123", "Unemploy…", true, ["- spent"]⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Unemploy…", true, ["- spent"]⟩,
  ⟨"126", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"127", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"128", "Unemploy…", true, ["- spent"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Petty Se…", true, ["- spent"]⟩,
  ⟨"132", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"133", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"134", "Eggs, Ma…", true, ["- spent"]⟩,
  ⟨"135", "Parliame…", true, ["- expired"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "National…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Teachers…", true, ["- spent"]⟩,
  ⟨"140", "Local Au…", true, ["- rev. 194…"]⟩,
  ⟨"141", "Slaughte…", true, ["- expired"]⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Agricult…", true, ["- spent"]⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"146", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"147", "Unemploy…", true, ["- spent"]⟩,
  ⟨"148", "Unemploy…", true, ["- spent"]⟩,
  ⟨"149", "Superann…", false, []⟩
]
private def catalogueNumbers : List String := ["10", "100", "103", "104", "105", "106", "107", "108", "109", "110", "112", "113", "114", "115", "117", "119", "12", "120", "121", "122", "123", "125", "126", "127", "128", "131", "132", "133", "134", "135", "139", "14", "140", "141", "143", "145", "146", "147", "148", "149"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding] := by decide +kernel
