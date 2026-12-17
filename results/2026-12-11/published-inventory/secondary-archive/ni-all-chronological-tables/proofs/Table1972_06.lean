import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"5", "Cattle H…", false, []⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Police A…", false, []⟩,
  ⟨"54", "Electric…", true, ["- spent"]⟩,
  ⟨"55", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"56", "National…", true, ["- rev. 197…"]⟩,
  ⟨"57", "Royal Ul…", false, []⟩,
  ⟨"58", "National…", true, ["- spent"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Sheep He…", false, []⟩,
  ⟨"60", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"61", "Parliame…", true, ["- spent"]⟩,
  ⟨"62", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"63", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"64", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Royal Ul…", false, []⟩,
  ⟨"66", "Royal Ul…", false, []⟩,
  ⟨"67", "Importat…", false, ["- rev. wit…"]⟩,
  ⟨"68", "Food (Co…", false, ["- rev. 199…"]⟩,
  ⟨"69", "Electric…", false, ["- rev. SI …"]⟩,
  ⟨"7", "College …", true, ["- rev. 197…"]⟩,
  ⟨"70", "Royal Ul…", false, ["- rev. 197…"]⟩,
  ⟨"71", "Cattle H…", false, []⟩,
  ⟨"72", "Sheep He…", false, []⟩,
  ⟨"73", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"74", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"75", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "Raising …", true, ["- spent"]⟩,
  ⟨"82", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Superann…", false, []⟩,
  ⟨"84", "Housing …", true, ["- spent"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Pigs (Fe…", true, ["- rev. 197…"]⟩,
  ⟨"87", "Superann…", false, []⟩,
  ⟨"88", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"89", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"9", "Mollusca…", false, ["Art. 4 s…"]⟩,
  ⟨"90", "Movement…", true, ["- rev. 197…"]⟩,
  ⟨"91", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Training…", false, []⟩,
  ⟨"93", "Teachers…", true, ["- spent"]⟩,
  ⟨"94", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"95", "Sea Fish…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["5", "53", "55", "56", "57", "58", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "8", "81", "82", "83", "84", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
