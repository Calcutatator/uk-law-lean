import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"62", "Social S…", false, []⟩,
  ⟨"63", "Pensions…", false, []⟩,
  ⟨"64", "Pensions…", false, []⟩,
  ⟨"65", "Bereavem…", true, ["- rev. 201…"]⟩,
  ⟨"66", "Pensions…", false, []⟩,
  ⟨"67", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"68", "Mesothel…", true, ["- rev. 201…"]⟩,
  ⟨"69", "Personal…", false, ["Reg. 2 a…"]⟩,
  ⟨"7", "Educatio…", false, []⟩,
  ⟨"70", "Housing …", false, []⟩,
  ⟨"71", "Road Rac…", true, []⟩,
  ⟨"72", "Rates (S…", false, []⟩,
  ⟨"73", "Social S…", false, []⟩,
  ⟨"74", "Road Rac…", true, []⟩,
  ⟨"75", "Road Rac…", true, []⟩,
  ⟨"76", "Road Rac…", true, []⟩,
  ⟨"77", "Road Rac…", true, []⟩,
  ⟨"78", "Rural Ne…", false, []⟩,
  ⟨"79", "Social S…", false, ["Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"8", "Areas of…", false, ["- rev. wit…"]⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Water En…", false, ["Regs. am…", "Reg. 2 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 20 …", "Reg. 31 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 r…", "Sch. 3 s…", "Sch. 5 i…"]⟩,
  ⟨"82", "Road Rac…", true, []⟩,
  ⟨"83", "Planning…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 29 …", "Reg. 30 …", "Reg. 32 …", "Reg. 40 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 4 a…"]⟩,
  ⟨"84", "Rail Pas…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 r…"]⟩,
  ⟨"85", "Water Re…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 11 …", "Reg. 12 …", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"86", "Environm…", false, []⟩,
  ⟨"87", "Roads (E…", false, []⟩,
  ⟨"88", "Drainage…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 15 …", "Reg. 17 …"]⟩,
  ⟨"89", "Motor Cy…", false, []⟩,
  ⟨"9", "Housing …", false, []⟩,
  ⟨"90", "Equipmen…", false, ["Pt. 4 su…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 25 …", "Reg. 27a…", "Reg. 29 …", "Reg. 32 …", "Reg. 36 …", "Reg. 36A…", "Reg. 37 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Regs. 41…", "Reg. 42.…", "Reg. 44 …", "Reg. 46 …", "Reg. 47 …", "Reg. 48 …", "Reg. 50 …", "Reg. 54 …", "Reg. 56 …", "Reg. 57 …", "Reg. 58 …", "Reg. 59 …", "Reg. 61 …", "Reg. 71 …", "Reg. 71A…", "Reg. 72 …", "Sch. 1 a…", "Sch. 1A …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3A …", "Sch. 6 a…"]⟩,
  ⟨"91", "Health (…", false, []⟩,
  ⟨"92", "Road Rac…", true, []⟩,
  ⟨"93", "Traffic …", false, []⟩,
  ⟨"94", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"95", "Hannahst…", false, []⟩,
  ⟨"96", "Bann Dri…", false, []⟩,
  ⟨"97", "Orchard …", false, []⟩,
  ⟨"98", "A27 Poly…", false, []⟩
]
private def catalogueNumbers : List String := ["62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
