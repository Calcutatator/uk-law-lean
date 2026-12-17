import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"17", "Agricult…", true, ["- rev. 194…"]⟩,
  ⟨"18", "NI 3 per…", true, ["- rev. 195…"]⟩,
  ⟨"19", "NI Loans…", true, ["- spent"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "NI Loans…", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "National…", true, ["- spent"]⟩,
  ⟨"23", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"24", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"25", "Ulster 3…", true, ["- rev. 195…"]⟩,
  ⟨"26", "National…", true, ["- spent"]⟩,
  ⟨"27", "Poisons …", true, ["- spent"]⟩,
  ⟨"28", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"29", "Exported…", true, ["- spent"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Dyeing a…", true, ["- expired"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"33", "Food (Ho…", true, ["- expired"]⟩,
  ⟨"34", "Venereal…", true, ["- spent"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Contract…", true, ["- rev. 195…"]⟩,
  ⟨"38", "King's S…", true, ["- expired"]⟩,
  ⟨"39", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"4", "National…", true, ["- spent"]⟩,
  ⟨"40", "Contribu…", true, ["- spent"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Lifting …", true, ["- expired"]⟩,
  ⟨"47", "Preparat…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"50", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Food (In…", true, ["- expired"]⟩,
  ⟨"53", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"54", "Londonde…", true, ["- expired"]⟩,
  ⟨"55", "Belfast …", true, ["- expired"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Vessels …", true, ["- spent"]⟩,
  ⟨"59", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"6", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"60", "National…", true, ["- spent"]⟩,
  ⟨"61", "Civil Au…", true, ["- spent"]⟩,
  ⟨"62", "Public S…", true, ["- spent"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Control …", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["17", "18", "19", "20", "22", "23", "24", "25", "26", "27", "28", "29", "30", "32", "33", "34", "36", "37", "39", "4", "40", "41", "42", "46", "47", "5", "50", "52", "53", "54", "55", "58", "59", "6", "60", "61", "62", "63", "64", "65"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .expired, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .expired, .spent, .spent, .expired, .spent, .spent, .spent, .local, .revocationRecorded, .spent] := by decide +kernel
