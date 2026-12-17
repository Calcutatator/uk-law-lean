import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Waste of…", true, ["- rev. 195…"]⟩,
  ⟨"102", "Intoxica…", true, ["- expired"]⟩,
  ⟨"103", "National…", true, ["- spent"]⟩,
  ⟨"104", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"105", "Fire Pre…", true, ["- expired"]⟩,
  ⟨"106", "Conditio…", true, ["- rev. 195…"]⟩,
  ⟨"107", "Civil En…", true, ["- rev. 194…"]⟩,
  ⟨"108", "Emergenc…", true, ["- expired"]⟩,
  ⟨"109", "Road Tra…", true, ["- spent"]⟩,
  ⟨"11", "Unemploy…", true, ["- spent"]⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "National…", true, ["- spent"]⟩,
  ⟨"112", "National…", true, ["- spent"]⟩,
  ⟨"113", "Unemploy…", true, ["- expired"]⟩,
  ⟨"114", "Waste of…", true, ["- rev. 194…"]⟩,
  ⟨"115", "Excheque…", true, ["- rev. 194…"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Factorie…", false, []⟩,
  ⟨"12", "King's S…", true, ["- expired"]⟩,
  ⟨"120", "Unemploy…", true, ["- spent"]⟩,
  ⟨"121", "National…", true, ["- spent"]⟩,
  ⟨"122", "Parliame…", true, ["- expired"]⟩,
  ⟨"123", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"124", "Preparat…", true, ["- rev. 194…"]⟩,
  ⟨"125", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"126", "Poisons …", true, ["- spent"]⟩,
  ⟨"127", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"128", "Explosiv…", false, ["Am. - 19…"]⟩,
  ⟨"129", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Suppleme…", true, ["- rev. 194…"]⟩,
  ⟨"131", "Laundry …", true, ["- expired"]⟩,
  ⟨"132", "Contribu…", true, ["- spent"]⟩,
  ⟨"133", "National…", true, ["- spent"]⟩,
  ⟨"134", "National…", true, ["- rev. 194…"]⟩,
  ⟨"135", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"136", "Appointm…", true, ["- rev. 194…"]⟩,
  ⟨"137", "Fire Pre…", true, ["- expired"]⟩,
  ⟨"138", "Gas Cyli…", true, ["- rev. 199…"]⟩,
  ⟨"139", "Swine Fe…", true, ["- spent"]⟩,
  ⟨"14", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "111", "112", "113", "114", "115", "117", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "14"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .expired, .spent, .expired, .expired, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .local] := by decide +kernel
