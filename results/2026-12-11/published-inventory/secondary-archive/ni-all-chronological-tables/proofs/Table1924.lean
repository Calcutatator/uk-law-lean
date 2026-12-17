import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Street C…", true, ["- rev. 192…"]⟩,
  ⟨"10", "Public B…", true, ["- spent"]⟩,
  ⟨"100", "National…", true, ["- rev. 192…"]⟩,
  ⟨"101", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"102", "No Detai…", true, []⟩,
  ⟨"103", "Industri…", true, ["- spent"]⟩,
  ⟨"104", "Unemploy…", true, ["- spent"]⟩,
  ⟨"105", "Unemploy…", true, ["- spent"]⟩,
  ⟨"106", "Housing …", true, ["- rev. 192…"]⟩,
  ⟨"107", "Petty Se…", true, ["- rev. 192…"]⟩,
  ⟨"108", "Prisons …", true, ["- rev. 192…"]⟩,
  ⟨"109", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"11", "Insuranc…", true, ["- rev. 192…"]⟩,
  ⟨"110", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"111", "Black Sc…", true, ["- rev. 192…"]⟩,
  ⟨"112", "Colorado…", true, ["- rev. 193…"]⟩,
  ⟨"113", "Labourer…", true, ["- spent"]⟩,
  ⟨"114", "County I…", true, ["- spent"]⟩,
  ⟨"115", "Irish Sa…", false, []⟩,
  ⟨"116", "Labourer…", true, ["- spent"]⟩,
  ⟨"117TO177", "Local", true, []⟩,
  ⟨"12", "Grants t…", true, ["- spent"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"14", "No Detai…", true, []⟩,
  ⟨"15", "Rates of…", true, ["- rev. 192…"]⟩,
  ⟨"16", "Workmen'…", true, ["- rev. 192…"]⟩,
  ⟨"17", "Public B…", true, ["- spent"]⟩,
  ⟨"18", "Intoxica…", true, ["- spent"]⟩,
  ⟨"19", "Educatio…", true, ["- expired"]⟩,
  ⟨"2", "County a…", true, ["- rev. 194…"]⟩,
  ⟨"20", "County S…", true, ["- rev. 192…"]⟩,
  ⟨"21", "National…", true, ["- expired"]⟩,
  ⟨"22", "Poor Law…", true, ["- expired"]⟩,
  ⟨"23", "Night Em…", true, ["- rev. 193…"]⟩,
  ⟨"24", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"25", "No Detai…", true, []⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "No Detai…", true, []⟩,
  ⟨"28", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"29", "Workmen'…", true, ["- rev. 193…"]⟩,
  ⟨"3", "Guardian…", true, ["- spent"]⟩,
  ⟨"30", "Medical …", true, ["- rev. 193…"]⟩,
  ⟨"31", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Public E…", true, ["- rev. 193…"]⟩,
  ⟨"33", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"34", "National…", true, ["- rev. 192…"]⟩,
  ⟨"35", "Teachers…", true, ["- spent"]⟩,
  ⟨"36", "County a…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Royal Ul…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "103", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "116", "12", "15", "16", "17", "18", "19", "2", "20", "21", "22", "24", "28", "29", "3", "30", "31", "32", "33", "34", "35", "36", "37"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired] := by decide +kernel
