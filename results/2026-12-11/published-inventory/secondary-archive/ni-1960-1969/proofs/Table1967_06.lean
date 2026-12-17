import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"43", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"44", "Office a…", true, ["- rev. 201…"]⟩,
  ⟨"45", "Office a…", false, ["Art. 2 r…", "Sch. 1 r…"]⟩,
  ⟨"46", "Office a…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Office a…", true, ["- rev. 198…"]⟩,
  ⟨"48", "Factorie…", true, ["- rev. 198…"]⟩,
  ⟨"49", "Reductio…", true, ["- spent"]⟩,
  ⟨"5", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"50", "Lands Tr…", true, ["- spent"]⟩,
  ⟨"51", "Food (Co…", true, ["- rev. 199…"]⟩,
  ⟨"52", "Superann…", false, []⟩,
  ⟨"53", "Roads (S…", false, ["- rev. 197…"]⟩,
  ⟨"54", "Sand Was…", false, ["- rev. 196…"]⟩,
  ⟨"55", "Health S…", false, ["Am. - 19…", "Reg. 18 …", "Regs. 23…"]⟩,
  ⟨"56", "Training…", true, ["- expired"]⟩,
  ⟨"57", "New Town…", false, []⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…", "Sch 3 am…", "Sch. 3 r…"]⟩,
  ⟨"6", "Annual C…", true, ["- rev. 196…"]⟩,
  ⟨"60", "County F…", true, ["- spent"]⟩,
  ⟨"61", "Selectiv…", false, ["- spent"]⟩,
  ⟨"62", "Brucello…", false, ["- rev. 197…"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Pig Prod…", true, ["- rev. 196…"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Cattle H…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"69", "Superann…", true, ["- spent"]⟩,
  ⟨"7", "Salmon R…", true, ["- rev. 196…"]⟩,
  ⟨"70", "Local", true, []⟩,
  ⟨"71", "Intoxica…", true, ["- expired"]⟩,
  ⟨"72", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"73", "Sheep He…", true, ["- rev. 196…"]⟩,
  ⟨"74", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"75", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "General …", true, ["- rev. SI …"]⟩,
  ⟨"82", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Office a…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"86", "National…", true, ["- rev. 196…"]⟩,
  ⟨"87", "National…", true, ["- rev. 197…"]⟩,
  ⟨"88", "Suppleme…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["43", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "59", "6", "60", "61", "62", "64", "66", "68", "69", "7", "71", "72", "73", "74", "75", "76", "8", "81", "82", "83", "84", "86", "87", "88"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
