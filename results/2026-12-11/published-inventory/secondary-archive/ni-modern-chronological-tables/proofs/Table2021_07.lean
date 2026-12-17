import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"40", "Direct P…", false, []⟩,
  ⟨"41", "Private …", false, []⟩,
  ⟨"42", "Direct P…", false, []⟩,
  ⟨"43", "NI Reser…", false, []⟩,
  ⟨"44", "Zoonoses…", false, []⟩,
  ⟨"45", "Covid-19…", false, []⟩,
  ⟨"46", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"47", "Recovery…", false, []⟩,
  ⟨"48", "Guarante…", false, []⟩,
  ⟨"49", "Ballybol…", false, []⟩,
  ⟨"5", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"50", "Educatio…", false, []⟩,
  ⟨"51", "Magistra…", false, []⟩,
  ⟨"52", "Covid-19…", false, []⟩,
  ⟨"53", "Employme…", false, []⟩,
  ⟨"54", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"55", "Pneumoco…", false, []⟩,
  ⟨"56", "Public S…", false, []⟩,
  ⟨"57", "Planning…", false, []⟩,
  ⟨"58", "Social S…", false, []⟩,
  ⟨"59", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"6", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"60", "Occupati…", false, []⟩,
  ⟨"61", "Corporat…", false, []⟩,
  ⟨"62", "Bus Oper…", false, []⟩,
  ⟨"63", "Agricult…", false, []⟩,
  ⟨"64", "Social S…", false, []⟩,
  ⟨"65", "Sea Fish…", true, ["- rev. 202…"]⟩,
  ⟨"66", "Automati…", false, []⟩,
  ⟨"67", "Universa…", false, []⟩,
  ⟨"68", "Travel A…", false, []⟩,
  ⟨"69", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"7", "Coronavi…", false, []⟩,
  ⟨"70", "Housing …", false, []⟩,
  ⟨"71", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"72", "Energy P…", false, []⟩,
  ⟨"73", "Employme…", true, ["- rev. 202…"]⟩,
  ⟨"74", "Business…", true, ["- rev. 202…"]⟩,
  ⟨"75", "Corporat…", false, []⟩,
  ⟨"76", "Withdraw…", true, []⟩,
  ⟨"77", "Parking …", true, ["- rev. 202…"]⟩
]
private def catalogueNumbers : List String := ["40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "77"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
