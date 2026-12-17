import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "New Indu…", true, ["- spent"]⟩,
  ⟨"100", "Bacon In…", true, ["- spent"]⟩,
  ⟨"101", "Bacon In…", true, ["- spent"]⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Intoxica…", true, ["- expired"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Re-Housi…", true, ["- spent"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Exportat…", true, ["- rev. 199…"]⟩,
  ⟨"11", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"110", "Potato M…", true, ["- rev. 194…"]⟩,
  ⟨"111", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"112", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"113", "Bacon In…", true, ["- spent"]⟩,
  ⟨"114", "Bacon In…", true, ["- rev. 193…"]⟩,
  ⟨"115", "Bacon In…", true, ["- spent"]⟩,
  ⟨"116", "Milk (Gr…", true, ["- expired"]⟩,
  ⟨"117", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"118", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "County C…", true, ["- spent"]⟩,
  ⟨"120", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"121", "Bacon In…", true, ["- spent"]⟩,
  ⟨"122", "Teachers…", true, ["- spent"]⟩,
  ⟨"123", "Teachers…", true, ["- spent"]⟩,
  ⟨"124", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"125", "Civil De…", true, ["- rev. 194…"]⟩,
  ⟨"126", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"127", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"128", "National…", true, ["- spent"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Hackney …", true, ["- rev. 197…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "Butter a…", true, ["- spent"]⟩,
  ⟨"133", "Governme…", true, ["- rev. 194…"]⟩,
  ⟨"134", "Pigs Mar…", true, ["- rev. 195…"]⟩,
  ⟨"135", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"137", "Unemploy…", true, ["- spent"]⟩,
  ⟨"138", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"139", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"14", "Electric…", true, ["- spent"]⟩,
  ⟨"140", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"141", "National…", true, ["- spent"]⟩,
  ⟨"142", "Unemploy…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "103", "106", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "127", "128", "13", "131", "132", "133", "134", "135", "136", "137", "138", "139", "14", "140", "141", "142"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .expired, .spent, .spent, .local, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .italicWithoutClassifiedEnding, .spent, .expired] := by decide +kernel
