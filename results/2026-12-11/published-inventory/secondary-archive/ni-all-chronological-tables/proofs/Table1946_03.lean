import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"223", "Increase…", true, ["- rev. 194…"]⟩,
  ⟨"224", "Suppleme…", true, ["- spent"]⟩,
  ⟨"225", "Unemploy…", true, ["- spent"]⟩,
  ⟨"226", "Coal Sup…", true, ["- spent"]⟩,
  ⟨"227", "Local", true, []⟩,
  ⟨"228", "National…", true, ["- spent"]⟩,
  ⟨"229", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"23", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Family A…", true, ["- spent"]⟩,
  ⟨"25", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"26", "Public H…", true, ["- spent"]⟩,
  ⟨"27", "Public H…", true, ["- spent"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"3", "Coal Sup…", true, ["- spent"]⟩,
  ⟨"30", "Binder T…", true, ["- rev. 194…"]⟩,
  ⟨"31", "Disabled…", false, ["Am. - 19…"]⟩,
  ⟨"32", "County C…", true, ["- spent"]⟩,
  ⟨"33", "Wages Co…", true, ["- rev. by …"]⟩,
  ⟨"34", "Wages Co…", true, ["- rev. 198…"]⟩,
  ⟨"35", "Undertak…", true, ["- spent"]⟩,
  ⟨"36", "Preventi…", false, []⟩,
  ⟨"37", "Pharmace…", true, ["- spent"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Family A…", true, ["- spent"]⟩,
  ⟨"4", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"40", "Family A…", true, ["- spent"]⟩,
  ⟨"41", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"42", "Developm…", true, ["- spent"]⟩,
  ⟨"43", "Developm…", true, ["- spent"]⟩,
  ⟨"44", "Family A…", true, ["- spent"]⟩,
  ⟨"45", "Public H…", true, ["- spent"]⟩,
  ⟨"46", "Location…", true, ["- spent"]⟩,
  ⟨"47", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Ministri…", true, []⟩,
  ⟨"49", "Boot and…", true, ["- rev. 194…"]⟩,
  ⟨"5", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"50", "Disabled…", false, []⟩,
  ⟨"51", "Disabled…", false, []⟩,
  ⟨"52", "National…", true, ["- expired"]⟩,
  ⟨"53", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"54", "Unions a…", true, ["- spent"]⟩,
  ⟨"55", "Unemploy…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["223", "224", "225", "226", "228", "229", "23", "24", "25", "26", "27", "29", "3", "30", "31", "32", "33", "34", "35", "36", "37", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .spent] := by decide +kernel
