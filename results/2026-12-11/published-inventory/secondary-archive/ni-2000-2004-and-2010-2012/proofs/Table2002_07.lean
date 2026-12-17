import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"61", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"62", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"63", "Welfare …", false, []⟩,
  ⟨"64", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"65", "Century …", false, []⟩,
  ⟨"66", "Health a…", false, []⟩,
  ⟨"67", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"68", "Child Su…", false, []⟩,
  ⟨"69", "Health a…", false, []⟩,
  ⟨"7", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"70", "Units of…", true, ["- rev. 201…"]⟩,
  ⟨"71", "Weights …", true, ["- rev. 201…"]⟩,
  ⟨"72", "Less Fav…", false, []⟩,
  ⟨"73", "Health a…", false, []⟩,
  ⟨"74", "Occupati…", false, ["Regs. 2,…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 14 …"]⟩,
  ⟨"75", "Social S…", false, []⟩,
  ⟨"76", "Police (…", false, []⟩,
  ⟨"77", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"78", "Road Rac…", true, []⟩,
  ⟨"79", "Social S…", false, ["Appl. wi…", "Pts. 4A …", "Reg. 1 a…", "Reg. 1A …", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 3ZA…", "Reg. 3ZB…", "Reg. 3A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …"]⟩,
  ⟨"8", "Motor Ve…", false, []⟩,
  ⟨"80", "Social S…", false, ["Reg. 4 r…", "Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"81", "Trench P…", false, []⟩,
  ⟨"82", "Food (St…", true, ["- rev. 200…"]⟩,
  ⟨"83", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"84", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"85", "Optical …", false, ["Reg. 6 r…"]⟩,
  ⟨"86", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"87", "Social S…", false, []⟩,
  ⟨"88", "Dairy Pr…", true, ["- rev. 200…"]⟩,
  ⟨"89", "Social S…", false, []⟩,
  ⟨"9", "Off-Stre…", false, []⟩,
  ⟨"90", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"91", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"92", "Pharmace…", false, ["Reg. 7 r…"]⟩,
  ⟨"93", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"94", "Air Qual…", true, ["- rev. 200…"]⟩,
  ⟨"95", "Police S…", true, ["- rev. 200…"]⟩,
  ⟨"96", "Police S…", false, ["Regs. 1,…"]⟩,
  ⟨"97", "Social S…", false, []⟩,
  ⟨"98", "Guarante…", false, []⟩,
  ⟨"99", "Social S…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["61", "62", "63", "64", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "79", "8", "80", "82", "83", "84", "85", "86", "87", "88", "89", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
