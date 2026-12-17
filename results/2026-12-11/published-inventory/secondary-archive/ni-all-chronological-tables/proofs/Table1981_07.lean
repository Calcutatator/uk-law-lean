import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"413", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"414", "Communit…", true, ["- rev. 198…"]⟩,
  ⟨"415", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"416", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"417", "Restrict…", false, []⟩,
  ⟨"418", "Local", true, []⟩,
  ⟨"419", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Rate Reb…", false, ["Subst. -…"]⟩,
  ⟨"420", "Local", true, []⟩,
  ⟨"421", "Medicine…", false, []⟩,
  ⟨"422", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"43", "Homes In…", false, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Births, …", true, ["- rev. 198…"]⟩,
  ⟨"46", "Diseases…", true, ["- rev. SI …"]⟩,
  ⟨"47", "Rates (R…", true, ["- expired"]⟩,
  ⟨"48", "Not prin…", true, []⟩,
  ⟨"49", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"5", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"50", "Sea Fish…", false, []⟩,
  ⟨"51", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"52", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"54", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"56", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"57", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"58", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Agricult…", true, ["- rev. 200…"]⟩,
  ⟨"60", "General …", false, ["Reg. 2 r…", "Reg. 2 a…", "Reg. 3 r…"]⟩,
  ⟨"61", "General …", true, ["- rev. 199…"]⟩,
  ⟨"62", "Remissio…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"64", "Urban Cl…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Register…", false, []⟩,
  ⟨"66", "Footways…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"68", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"69", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"7", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"71", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"72", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"73", "Housing …", false, []⟩,
  ⟨"74", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"75", "Industri…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["413", "414", "415", "416", "417", "419", "42", "43", "45", "46", "47", "49", "5", "50", "51", "52", "53", "54", "55", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
