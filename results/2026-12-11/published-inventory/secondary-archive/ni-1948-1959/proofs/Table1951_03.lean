import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"227", "Local Go…", true, ["- expired"]⟩,
  ⟨"228", "Housing …", true, ["- expired"]⟩,
  ⟨"23", "Grass Se…", true, ["- spent"]⟩,
  ⟨"24", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"25", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Agricult…", true, ["- rev. 195…"]⟩,
  ⟨"28", "O. confi…", true, ["- spent"]⟩,
  ⟨"29", "O. confi…", true, ["- spent"]⟩,
  ⟨"3", "Artifici…", true, ["- spent"]⟩,
  ⟨"30", "Road Veh…", true, ["- expired"]⟩,
  ⟨"31", "National…", true, ["- rev. 195…"]⟩,
  ⟨"32", "Health S…", false, []⟩,
  ⟨"33", "Petty Se…", true, ["- spent"]⟩,
  ⟨"34", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"35", "Governme…", true, ["- spent"]⟩,
  ⟨"36", "Governme…", true, ["- spent"]⟩,
  ⟨"37", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"38", "National…", true, ["- rev. 196…"]⟩,
  ⟨"39", "National…", true, ["- rev. 197…"]⟩,
  ⟨"4", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Training…", true, ["- expired"]⟩,
  ⟨"41", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"42", "Mental H…", true, ["- rev. 196…"]⟩,
  ⟨"43", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"44", "Superann…", false, []⟩,
  ⟨"45", "Training…", true, ["- expired"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Advertis…", true, ["- spent"]⟩,
  ⟨"49", "Health S…", true, ["- spent"]⟩,
  ⟨"5", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"50", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"51", "Foundrie…", false, ["- rev. wit…"]⟩,
  ⟨"52", "Road Veh…", true, ["- spent"]⟩,
  ⟨"53", "Goods Ve…", true, ["- rev. No.…"]⟩,
  ⟨"54", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Employme…", true, ["- rev. 197…"]⟩,
  ⟨"56", "Parliame…", true, ["- supersed…"]⟩,
  ⟨"57", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"58", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"59", "Milk Act…", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Milk Lic…", true, ["- expired"]⟩,
  ⟨"61", "National…", true, ["- rev. 197…"]⟩,
  ⟨"62", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"63", "Fire Ser…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["227", "228", "23", "27", "28", "29", "3", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "4", "40", "41", "42", "43", "44", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "59", "60", "61", "62", "63"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .expired, .spent, .revocationRecorded, .spent, .spent, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
