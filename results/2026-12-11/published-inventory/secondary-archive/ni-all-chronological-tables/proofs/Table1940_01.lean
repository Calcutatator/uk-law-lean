import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"166", "Unemploy…", true, ["- spent"]⟩,
  ⟨"167", "Contribu…", true, ["- spent"]⟩,
  ⟨"168", "Air Raid…", true, ["- spent"]⟩,
  ⟨"169", "Unemploy…", true, ["- spent"]⟩,
  ⟨"17", "Butter a…", true, ["- spent"]⟩,
  ⟨"170", "Markethi…", true, ["- spent"]⟩,
  ⟨"171", "Unemploy…", true, ["- spent"]⟩,
  ⟨"18", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"19", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Factorie…", false, ["Regs. 1,…"]⟩,
  ⟨"21", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"25", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Bacon In…", true, ["- rev. 194…"]⟩,
  ⟨"27", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"28", "National…", true, ["- spent"]⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"30", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"31", "Preparat…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"33", "King's S…", true, ["- expired"]⟩,
  ⟨"34", "Workmen'…", true, ["- spent"]⟩,
  ⟨"35", "Factorie…", false, []⟩,
  ⟨"36", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"37", "Agricult…", false, []⟩,
  ⟨"38", "Agricult…", false, []⟩,
  ⟨"39", "Unemploy…", true, ["- spent"]⟩,
  ⟨"4", "Defence …", true, ["- spent"]⟩,
  ⟨"40", "Unemploy…", true, ["- spent"]⟩,
  ⟨"41", "Factorie…", true, ["- spent"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Anatomy …", false, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Pigs Mar…", false, []⟩,
  ⟨"46", "Milk (Co…", false, ["- spent"]⟩,
  ⟨"47", "Importat…", false, ["- rev. 194…"]⟩,
  ⟨"48", "Unemploy…", false, ["- spent"]⟩,
  ⟨"49", "Factorie…", false, []⟩,
  ⟨"5", "County C…", true, ["- rev. 194…"]⟩,
  ⟨"50", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"51", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"52", "Railways…", true, ["- expired"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"55", "Queen's …", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["166", "167", "168", "169", "17", "170", "171", "18", "19", "20", "21", "24", "25", "26", "27", "28", "3", "30", "31", "32", "34", "35", "37", "38", "39", "4", "40", "41", "43", "45", "46", "47", "48", "49", "5", "50", "51", "52", "54", "55"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired] := by decide +kernel
