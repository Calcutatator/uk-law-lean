import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Parliame…", true, ["- expired"]⟩,
  ⟨"101", "School F…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"103", "Regulati…", true, ["- rev. 192…"]⟩,
  ⟨"104", "Parliame…", true, ["- expired"]⟩,
  ⟨"105", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"106", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"107", "Docks Re…", true, ["- rev. 198…"]⟩,
  ⟨"108", "Contribu…", true, ["- spent"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "National…", true, ["- rev. 192…"]⟩,
  ⟨"111", "Audit an…", false, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "National…", true, ["- spent"]⟩,
  ⟨"115", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"116", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Public S…", true, ["- rev. 193…"]⟩,
  ⟨"12", "Agricult…", true, ["- spent"]⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Horse Br…", true, ["- spent"]⟩,
  ⟨"122", "Horse Br…", true, ["- spent"]⟩,
  ⟨"123", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"16", "Poisons,…", false, []⟩,
  ⟨"17", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"2", "Factory …", true, ["- spent"]⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"21", "Civil Bi…", true, ["- spent"]⟩,
  ⟨"22", "Parliame…", true, ["- expired"]⟩,
  ⟨"23", "Civil Se…", true, ["- rev. 193…"]⟩,
  ⟨"24", "Payment …", true, ["- rev. 193…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Contribu…", true, ["- spent"]⟩,
  ⟨"28", "Marketin…", true, ["- rev. 192…"]⟩,
  ⟨"29", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"3", "Intoxica…", true, ["- spent"]⟩,
  ⟨"30", "Payment …", true, ["- spent"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "No Detai…", true, []⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"36", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Claims T…", true, ["- expired"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Live Sto…", true, ["- rev. 195…"]⟩,
  ⟨"41", "Civil Bi…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Emergenc…", true, ["- spent"]⟩,
  ⟨"44", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"45", "Extra an…", true, ["- rev. 193…"]⟩,
  ⟨"46", "Labourer…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["100", "101", "102", "103", "104", "105", "106", "107", "108", "110", "111", "114", "115", "116", "119", "12", "121", "122", "123", "16", "17", "2", "21", "22", "23", "24", "27", "28", "29", "3", "30", "35", "36", "39", "40", "41", "43", "44", "45", "46"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
