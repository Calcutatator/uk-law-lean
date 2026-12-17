import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"51", "Contract…", false, []⟩,
  ⟨"52", "Automati…", true, ["- rev. 201…"]⟩,
  ⟨"53", "Occupati…", false, []⟩,
  ⟨"54", "Occupati…", false, []⟩,
  ⟨"55", "Mesothel…", false, []⟩,
  ⟨"56", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"57", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"58", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"59", "Mesothel…", true, ["- rev. 201…"]⟩,
  ⟨"6", "Withdraw…", true, []⟩,
  ⟨"60", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"61", "Rates (S…", false, []⟩,
  ⟨"62", "Public S…", false, []⟩,
  ⟨"63", "Pensions…", false, []⟩,
  ⟨"64", "Human Me…", false, []⟩,
  ⟨"65", "Bereavem…", true, ["- rev. 201…"]⟩,
  ⟨"66", "Welfare …", false, []⟩,
  ⟨"67", "Valuatio…", false, []⟩,
  ⟨"68", "New NAV …", false, []⟩,
  ⟨"69", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"7", "Withdraw…", true, []⟩,
  ⟨"70", "Parking …", false, []⟩,
  ⟨"71", "Parking …", false, []⟩,
  ⟨"72", "Crescent…", false, []⟩,
  ⟨"73", "Gardiner…", false, []⟩,
  ⟨"74", "Linsfort…", false, []⟩,
  ⟨"75", "U1371 (u…", false, []⟩,
  ⟨"76", "Limavady…", false, []⟩,
  ⟨"77", "Condense…", false, []⟩,
  ⟨"78", "Jam and …", false, []⟩,
  ⟨"79", "Employme…", false, []⟩,
  ⟨"8", "Educatio…", false, ["Sch. am.…"]⟩,
  ⟨"80", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"81", "Road Rac…", true, []⟩,
  ⟨"82", "Road Rac…", true, []⟩,
  ⟨"83", "Road Rac…", true, []⟩,
  ⟨"84", "Road Rac…", true, []⟩,
  ⟨"85", "Motor Ve…", false, []⟩,
  ⟨"86", "Goods Ve…", false, []⟩,
  ⟨"87", "Motor Ve…", false, []⟩,
  ⟨"88", "Road Veh…", false, []⟩,
  ⟨"89", "Public S…", false, []⟩
]
private def catalogueNumbers : List String := ["51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
