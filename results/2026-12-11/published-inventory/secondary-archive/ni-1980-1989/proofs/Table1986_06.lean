import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"41", "Torrens …", false, []⟩,
  ⟨"42", "Old Benv…", false, []⟩,
  ⟨"43", "Benson S…", false, []⟩,
  ⟨"44", "Bryson S…", false, []⟩,
  ⟨"45", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"46", "Legal Ai…", false, []⟩,
  ⟨"47", "Legal Ad…", false, []⟩,
  ⟨"48", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"49", "Loughvie…", false, []⟩,
  ⟨"5", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"50", "Back Str…", false, []⟩,
  ⟨"51", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"52", "Misuse o…", false, ["Rev. wit…", "Reg. 6 a…"]⟩,
  ⟨"53", "Misuse o…", false, []⟩,
  ⟨"54", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"56", "Register…", false, []⟩,
  ⟨"57", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"58", "Market L…", false, []⟩,
  ⟨"59", "Roads (R…", false, []⟩,
  ⟨"6", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"60", "Medicine…", false, []⟩,
  ⟨"61", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"62", "One-Way …", false, []⟩,
  ⟨"63", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"64", "Statutor…", false, []⟩,
  ⟨"65", "General …", true, ["- rev. 199…"]⟩,
  ⟨"66", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Feeding …", true, ["- rev. 198…"]⟩,
  ⟨"68", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"69", "Medical …", true, ["- rev. 199…"]⟩,
  ⟨"7", "Level Cr…", true, ["- rev. 201…"]⟩,
  ⟨"70", "Road Rac…", true, []⟩,
  ⟨"71", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"72", "Social S…", false, []⟩,
  ⟨"73", "Annadale…", false, []⟩,
  ⟨"74", "Route B4…", false, []⟩,
  ⟨"75", "County C…", false, []⟩,
  ⟨"76", "District…", false, []⟩,
  ⟨"77", "District…", false, []⟩,
  ⟨"78", "Rates (R…", false, []⟩,
  ⟨"79", "Diseases…", false, []⟩,
  ⟨"8", "Little E…", false, []⟩,
  ⟨"80", "Local Go…", false, []⟩,
  ⟨"81", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"82", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Statutor…", false, ["Reg. 4 r…", "Reg. 6 r…", "Reg. 5 r…", "Reg. 9 r…"]⟩,
  ⟨"84", "Townhall…", false, []⟩,
  ⟨"85", "Back Str…", false, []⟩,
  ⟨"86", "Road Rac…", true, []⟩,
  ⟨"87", "Road Rac…", true, []⟩,
  ⟨"88", "County C…", false, []⟩,
  ⟨"89", "Magistra…", false, []⟩,
  ⟨"9", "Knocklei…", false, []⟩,
  ⟨"90", "Road Rac…", true, []⟩,
  ⟨"91", "Road Rac…", true, []⟩,
  ⟨"92", "Road Rac…", true, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"96", "Mental H…", false, []⟩,
  ⟨"97", "Stockman…", false, []⟩,
  ⟨"98", "Eden Str…", false, []⟩,
  ⟨"99", "Route A5…", false, []⟩
]
private def catalogueNumbers : List String := ["45", "46", "47", "48", "5", "51", "52", "53", "54", "55", "56", "57", "59", "6", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "71", "72", "75", "76", "77", "78", "79", "80", "81", "82", "83", "88", "89", "96"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
