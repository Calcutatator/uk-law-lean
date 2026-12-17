import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"57", "Rates (R…", false, ["Art. 3 a…"]⟩,
  ⟨"58", "Hill Liv…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"6", "Fresh Me…", false, ["- rev. wit…"]⟩,
  ⟨"60", "Trunk Ro…", false, []⟩,
  ⟨"61", "Trunk Ro…", false, []⟩,
  ⟨"62", "Road Rac…", true, []⟩,
  ⟨"63", "Road Rac…", true, []⟩,
  ⟨"64", "Guarante…", false, []⟩,
  ⟨"65", "Industri…", false, ["- rev with…"]⟩,
  ⟨"66", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"67", "Unfair D…", false, ["- rev with…"]⟩,
  ⟨"68", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"69", "Health a…", false, []⟩,
  ⟨"7", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"70", "Health a…", false, ["Reg. 1 a…", "Reg. 7 a…", "Reg. 17 …"]⟩,
  ⟨"71", "State Sc…", true, ["- rev. 199…"]⟩,
  ⟨"72", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Social S…", false, []⟩,
  ⟨"74", "Mineral …", false, []⟩,
  ⟨"75", "M1-M2 Li…", false, []⟩,
  ⟨"76", "Roads (S…", false, ["Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"77", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"78", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"8", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"80", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"81", "Welfare …", false, ["Reg. 2 r…"]⟩,
  ⟨"82", "Child Be…", false, []⟩,
  ⟨"83", "Child Be…", false, []⟩,
  ⟨"84", "Pensions…", false, []⟩,
  ⟨"85", "Elm Stre…", false, []⟩,
  ⟨"86", "Magistra…", false, ["Rules re…"]⟩,
  ⟨"87", "Statutor…", true, ["- rev 1994…"]⟩,
  ⟨"88", "Social S…", false, []⟩,
  ⟨"89", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"9", "Movement…", true, ["- rev. 199…"]⟩,
  ⟨"90", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"91", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"93", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"94", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Magistra…", false, []⟩,
  ⟨"97", "General …", true, ["- rev. 199…"]⟩,
  ⟨"98", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Motor Ve…", false, ["Reg. 3 a…", "Reg. 5 a…"]⟩
]
private def catalogueNumbers : List String := ["57", "58", "59", "6", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "86", "87", "88", "89", "90", "91", "92", "93", "94", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
