import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"225", "Pensions…", false, []⟩,
  ⟨"226", "Increase…", false, []⟩,
  ⟨"227", "Control …", true, ["- spent"]⟩,
  ⟨"228", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"229", "Census o…", true, ["- expired"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"230", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"231", "Health S…", true, ["- spent"]⟩,
  ⟨"232", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"233", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"234", "Fishery …", true, ["- rev. 195…"]⟩,
  ⟨"24", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"25", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Ryegrass…", true, ["- rev. 195…"]⟩,
  ⟨"27", "Training…", true, ["- expired."]⟩,
  ⟨"28", "General …", true, ["- rev. 195…"]⟩,
  ⟨"29", "General …", true, ["- rev. 195…"]⟩,
  ⟨"3", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"30", "Milk Fun…", true, ["- spent"]⟩,
  ⟨"31", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"32", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"33", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Prisons …", true, ["- rev. 195…"]⟩,
  ⟨"36", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"37", "Utility …", true, ["- rev. 195…"]⟩,
  ⟨"38", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"4", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"40", "Tourist …", true, ["- rev. 196…"]⟩,
  ⟨"41", "Foyle Fi…", true, ["- spent"]⟩,
  ⟨"42", "Health S…", true, ["- spent"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Housing …", true, ["- spent"]⟩,
  ⟨"45", "Business…", true, ["- spent"]⟩,
  ⟨"46", "National…", true, ["- rev. 196…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Dunganno…", true, ["- spent"]⟩,
  ⟨"49", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"52", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"53", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"54", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"55", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"57", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"58", "Retail C…", true, ["- rev. 195…"]⟩,
  ⟨"59", "Summary …", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["225", "226", "227", "228", "229", "230", "231", "232", "233", "234", "24", "26", "27", "28", "3", "30", "31", "33", "35", "36", "38", "39", "4", "40", "41", "42", "44", "45", "46", "48", "49", "50", "51", "52", "54", "55", "56", "57", "58", "59"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
