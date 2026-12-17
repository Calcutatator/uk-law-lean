import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Storage …", true, ["- spent"]⟩,
  ⟨"100", "Waste of…", true, ["- rev. 194…"]⟩,
  ⟨"101", "Resident…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Determin…", true, ["- spent"]⟩,
  ⟨"103", "Suppleme…", true, ["- rev. 194…"]⟩,
  ⟨"104", "County C…", true, ["- spent"]⟩,
  ⟨"105", "King's S…", true, ["- expired"]⟩,
  ⟨"106", "Undertak…", true, ["- spent"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"109", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"11", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"110", "Trade Sc…", true, ["- rev. 195…"]⟩,
  ⟨"111", "Corn, Fe…", true, ["- rev. 194…"]⟩,
  ⟨"112", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"113", "Poisons …", true, ["- spent"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "National…", true, ["- spent"]⟩,
  ⟨"117", "Horticul…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Bricks (…", true, ["- rev. 194…"]⟩,
  ⟨"119", "Unemploy…", true, ["- spent"]⟩,
  ⟨"12", "Scutch M…", true, ["- rev. 194…"]⟩,
  ⟨"120", "Petty Se…", true, ["- spent"]⟩,
  ⟨"121", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"122", "Tillage …", true, ["- expired"]⟩,
  ⟨"123", "Bacon In…", true, ["- expired"]⟩,
  ⟨"124", "Contract…", true, ["- rev. 195…"]⟩,
  ⟨"125", "Road Veh…", true, ["- spent"]⟩,
  ⟨"126", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"127", "Exported…", true, ["- expired"]⟩,
  ⟨"128", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"129", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"13", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Sand and…", true, ["- rev. 194…"]⟩,
  ⟨"134", "Suppleme…", true, ["- spent"]⟩,
  ⟨"135", "Unemploy…", true, ["- spent"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Civil Au…", true, ["- spent"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "Suppleme…", true, ["- spent"]⟩,
  ⟨"141", "Unemploy…", true, ["- spent"]⟩,
  ⟨"142", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"143", "Contribu…", true, ["- spent"]⟩,
  ⟨"15", "Loans Gu…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Petty Se…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "104", "106", "108", "109", "11", "110", "111", "112", "113", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "133", "134", "135", "137", "140", "141", "142", "143", "15", "16"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .expired, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
