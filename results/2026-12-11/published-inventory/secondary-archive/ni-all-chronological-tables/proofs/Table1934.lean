import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Prosecut…", true, ["- spent"]⟩,
  ⟨"101", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"102", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"103", "Milk and…", true, ["- spent"]⟩,
  ⟨"104", "National…", true, ["- rev. 193…"]⟩,
  ⟨"105", "Railways…", true, ["- rev. 198…"]⟩,
  ⟨"106", "County O…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"109", "Motor Ca…", true, ["- rev. 197…"]⟩,
  ⟨"11", "Land Law…", true, ["Am. - 19…"]⟩,
  ⟨"110", "Certific…", true, ["- rev. 193…"]⟩,
  ⟨"111", "Certific…", true, ["- rev. 193…"]⟩,
  ⟨"112", "Census o…", true, ["- expired"]⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Milk and…", true, ["- spent"]⟩,
  ⟨"115", "Statutor…", true, ["- spent"]⟩,
  ⟨"116", "St. Mary…", true, ["- spent"]⟩,
  ⟨"117", "Local Go…", true, ["- spent"]⟩,
  ⟨"118", "Contribu…", true, ["- spent"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Local Co…", true, ["- spent"]⟩,
  ⟨"120", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"121", "Butter a…", true, ["- rev. 193…"]⟩,
  ⟨"122", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"123", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"124", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"125", "Unemploy…", true, ["- rev.1936…"]⟩,
  ⟨"126", "Unemploy…", true, ["- spent"]⟩,
  ⟨"127", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "National…", true, ["- rev. 193…"]⟩,
  ⟨"13", "Local Co…", true, ["- spent"]⟩,
  ⟨"130", "Moneylen…", true, ["- rev. 196…"]⟩,
  ⟨"131", "Unemploy…", true, ["- rev.1936…"]⟩,
  ⟨"14", "Local Co…", true, ["- spent"]⟩,
  ⟨"15", "Marketin…", true, ["- spent"]⟩,
  ⟨"16", "Marketin…", false, []⟩,
  ⟨"17", "National…", true, ["- rev. 193…"]⟩,
  ⟨"18", "Drainage…", true, ["- spent"]⟩,
  ⟨"19", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Housing …", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"25", "Drainage…", true, ["- spent"]⟩,
  ⟨"26", "Parliame…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["100", "101", "102", "103", "104", "105", "106", "108", "109", "11", "110", "111", "112", "114", "115", "116", "117", "118", "12", "120", "121", "122", "123", "124", "125", "126", "127", "129", "13", "130", "131", "15", "16", "17", "18", "19", "20", "24", "25", "26"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired] := by decide +kernel
