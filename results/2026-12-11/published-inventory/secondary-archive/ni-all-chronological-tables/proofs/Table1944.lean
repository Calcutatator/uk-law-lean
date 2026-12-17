import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"100", "Corn, Fe…", true, ["- spent"]⟩,
  ⟨"101", "Local Go…", true, ["- spent"]⟩,
  ⟨"102", "Exported…", true, ["- expired"]⟩,
  ⟨"103", "Unemploy…", true, ["- spent"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Civil De…", true, ["- spent"]⟩,
  ⟨"106", "Civil De…", true, ["- spent"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Public E…", true, ["- rev 1949…"]⟩,
  ⟨"109", "Public E…", true, ["- rev 1949…"]⟩,
  ⟨"11", "Poisons …", true, ["- spent"]⟩,
  ⟨"110", "Coke Sup…", true, ["- rev. 195…"]⟩,
  ⟨"111", "Ministri…", false, ["Am. - 19…"]⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"12", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"16", "Food (Fe…", true, ["- spent"]⟩,
  ⟨"17", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"19", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"23", "Binder T…", true, ["- rev. 194…"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"27", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"3", "Scutch M…", true, ["- rev. 194…"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Lifting …", true, ["- rev. 194…"]⟩,
  ⟨"33", "National…", true, ["- spent"]⟩,
  ⟨"34", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"35", "National…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"38", "Waste of…", true, ["- spent"]⟩,
  ⟨"39", "Factorie…", false, ["- rev. wit…"]⟩,
  ⟨"4", "Railways…", true, ["- expired"]⟩,
  ⟨"40", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Ministri…", true, ["- spent"]⟩,
  ⟨"43", "Ministri…", false, ["Am. - 19…", "Appl. wi…"]⟩,
  ⟨"44", "Lifting …", true, ["- expired"]⟩,
  ⟨"45", "Coal Sup…", true, ["- spent"]⟩,
  ⟨"46", "Teachers…", true, ["- spent"]⟩,
  ⟨"47", "Housing …", true, ["- spent"]⟩,
  ⟨"48", "Secondar…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "105", "106", "108", "109", "11", "110", "111", "114", "12", "16", "17", "19", "2", "20", "22", "23", "26", "27", "3", "31", "32", "33", "34", "35", "37", "38", "39", "4", "42", "43", "44", "45", "46", "47", "48"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .expired, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .expired, .spent, .spent, .spent, .revocationRecorded] := by decide +kernel
