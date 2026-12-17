import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"5", "Statutor…", true, ["- rev. 198…"]⟩,
  ⟨"50", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"51", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"52", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"54", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Grasslan…", false, []⟩,
  ⟨"56", "General …", true, ["- rev. 199…"]⟩,
  ⟨"57", "General …", false, ["Reg. 2 a…", "Reg. 2 r…", "Regs. 3,…"]⟩,
  ⟨"58", "Medicine…", false, []⟩,
  ⟨"59", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"6", "Magistra…", false, []⟩,
  ⟨"60", "Road Tra…", false, []⟩,
  ⟨"61", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"62", "Road Rac…", true, []⟩,
  ⟨"63", "Notifica…", true, ["- rev. 199…"]⟩,
  ⟨"64", "Schedule…", false, []⟩,
  ⟨"65", "Warble F…", false, []⟩,
  ⟨"66", "Industri…", false, []⟩,
  ⟨"67", "Industri…", false, []⟩,
  ⟨"68", "Rates (A…", true, ["- rev. 200…"]⟩,
  ⟨"69", "General …", true, ["- rev. 199…"]⟩,
  ⟨"7", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Road Rac…", true, []⟩,
  ⟨"71", "Road Rac…", true, []⟩,
  ⟨"72", "Back Str…", false, []⟩,
  ⟨"73", "Lord Str…", false, []⟩,
  ⟨"74", "Eglantin…", false, []⟩,
  ⟨"75", "North St…", false, []⟩,
  ⟨"76", "Route C2…", false, []⟩,
  ⟨"77", "Judgment…", false, []⟩,
  ⟨"78", "Judgment…", false, ["Appl. - …", "Rule 11 …"]⟩,
  ⟨"79", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"8", "Intestat…", false, ["Reg. 2 a…"]⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"82", "Wildlife…", false, []⟩,
  ⟨"83", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Suppleme…", false, []⟩,
  ⟨"85", "Road Rac…", true, []⟩,
  ⟨"86", "Restrict…", true, ["- rev. 199…"]⟩,
  ⟨"87", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"88", "Eia Stre…", false, []⟩,
  ⟨"89", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"9", "Administ…", true, ["- rev. 200…"]⟩,
  ⟨"90", "Consumer…", false, []⟩,
  ⟨"91", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"92", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Ballysil…", false, []⟩,
  ⟨"96", "Back Str…", false, []⟩,
  ⟨"97", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"98", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Road Rac…", true, []⟩
]
private def catalogueNumbers : List String := ["5", "50", "53", "54", "55", "56", "57", "59", "6", "60", "61", "63", "64", "65", "66", "67", "68", "69", "7", "77", "78", "79", "8", "81", "82", "83", "84", "86", "87", "89", "9", "90", "91", "92", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
