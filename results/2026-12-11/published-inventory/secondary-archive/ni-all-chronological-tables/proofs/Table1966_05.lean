import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"307", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"308", "Office a…", false, []⟩,
  ⟨"309", "Warble F…", true, ["- expired"]⟩,
  ⟨"31", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"310", "Spring T…", true, ["- spent"]⟩,
  ⟨"311", "Power Pr…", true, ["- rev. 199…"]⟩,
  ⟨"312", "Milk (Su…", true, ["- expired"]⟩,
  ⟨"313", "Destruct…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Industri…", true, ["- spent"]⟩,
  ⟨"315", "Pharmace…", true, ["- spent"]⟩,
  ⟨"316", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"317", "Cattle S…", false, []⟩,
  ⟨"318", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"319", "Housing …", true, ["- spent"]⟩,
  ⟨"32", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"33", "Health S…", true, ["- spent"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"37", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"38", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"39", "Bee Pest…", true, ["- rev. 197…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"46", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"48", "Milk Mar…", false, []⟩,
  ⟨"49", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"5", "County C…", false, []⟩,
  ⟨"50", "National…", true, ["- rev. 200…"]⟩,
  ⟨"51", "Legal Ai…", false, []⟩,
  ⟨"52", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"53", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"54", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"55", "Legal Ai…", true, ["- rev. 197…"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Transpor…", true, ["- spent"]⟩,
  ⟨"58", "Intoxica…", true, ["- expired"]⟩,
  ⟨"59", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"60", "Training…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["307", "308", "309", "310", "311", "312", "313", "314", "315", "316", "317", "318", "319", "32", "33", "35", "36", "37", "38", "39", "40", "42", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "57", "58", "59", "6", "60"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .expired, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel
