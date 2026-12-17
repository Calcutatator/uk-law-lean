import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Parliame…", true, ["- expired"]⟩,
  ⟨"102", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"103", "Evening …", true, ["- rev. 194…"]⟩,
  ⟨"104", "Governme…", true, ["- spent"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"107", "Secondar…", true, ["- rev. 192…"]⟩,
  ⟨"108", "Foot-and…", true, ["- spent"]⟩,
  ⟨"109", "Licensin…", true, ["- rev. 195…"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Road Fun…", true, ["- spent"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Fisherie…", true, ["- rev. 196…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Weights …", true, ["- spent"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Industri…", false, []⟩,
  ⟨"119", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Dangerou…", true, ["- spent"]⟩,
  ⟨"121", "Educatio…", true, ["- spent"]⟩,
  ⟨"122", "National…", true, ["- spent"]⟩,
  ⟨"123", "Unemploy…", true, ["- spent"]⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Roads Im…", true, ["- spent"]⟩,
  ⟨"127", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Rating a…", true, ["- spent"]⟩,
  ⟨"131", "Malone T…", true, ["- rev. 192…"]⟩,
  ⟨"132", "Non-Cont…", true, ["- rev. 193…"]⟩,
  ⟨"133", "National…", true, ["- expired"]⟩,
  ⟨"134", "Public H…", true, ["- spent"]⟩,
  ⟨"135", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"136", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"15", "Housing,…", true, ["- rev. 193…"]⟩,
  ⟨"16", "Probatio…", true, ["- spent"]⟩,
  ⟨"17", "Methylat…", true, ["- rev. 195…"]⟩,
  ⟨"18", "Civil Se…", true, ["- rev. 195…"]⟩,
  ⟨"19", "Vehicle …", true, ["- rev. 198…"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Local", true, []⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Housing …", true, ["- rev. 192…"]⟩,
  ⟨"23", "Residuar…", true, ["- rev. 194…"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Swine Fe…", true, ["- rev. 192…"]⟩,
  ⟨"27", "Licensin…", true, ["- rev. 197…"]⟩,
  ⟨"28", "Lights o…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Entertai…", true, ["- spent"]⟩,
  ⟨"33", "Resident…", true, ["- rev. 193…"]⟩,
  ⟨"34", "Secondar…", true, ["- rev. 192…"]⟩,
  ⟨"35", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"36", "National…", true, ["- rev. 193…"]⟩
]
private def catalogueNumbers : List String := ["101", "102", "103", "104", "106", "107", "108", "109", "110", "113", "115", "117", "118", "119", "120", "122", "123", "126", "127", "129", "130", "131", "132", "133", "134", "135", "136", "16", "18", "19", "22", "23", "27", "28", "31", "32", "33", "34", "35", "36"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
