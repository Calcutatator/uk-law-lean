import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"66", "Marketin…", false, ["Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"67", "Equine I…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 17 …"]⟩,
  ⟨"68", "Humane T…", false, []⟩,
  ⟨"69", "Spring T…", false, ["Sch. 1 a…"]⟩,
  ⟨"7", "Welfare …", false, ["Art. 1 r…", "Art. 2 r…"]⟩,
  ⟨"70", "Pensions…", false, []⟩,
  ⟨"71", "Public S…", false, []⟩,
  ⟨"72", "Bereavem…", true, ["- rev. 201…"]⟩,
  ⟨"73", "Plant He…", false, []⟩,
  ⟨"74", "Disabled…", false, []⟩,
  ⟨"75", "Road Rac…", false, []⟩,
  ⟨"76", "Energy P…", false, []⟩,
  ⟨"77", "Social S…", false, []⟩,
  ⟨"78", "Road Rac…", true, []⟩,
  ⟨"79", "Road Rac…", true, []⟩,
  ⟨"8", "Rules of…", false, []⟩,
  ⟨"80", "Damages …", false, []⟩,
  ⟨"81", "Nutrient…", false, ["Pt. 10 i…", "Reg. 3 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 16 …", "Reg. 20 …", "Reg. 21 …", "Reg. 27 …", "Reg. 31 …", "Reg. 32 …", "Reg. 35 …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 8 i…"]⟩,
  ⟨"82", "Animal H…", false, []⟩,
  ⟨"83", "Waste (F…", false, []⟩,
  ⟨"84", "Register…", false, []⟩,
  ⟨"85", "Common A…", false, []⟩,
  ⟨"86", "Allocati…", false, []⟩,
  ⟨"87", "Road Rac…", true, []⟩,
  ⟨"88", "Road Rac…", true, []⟩,
  ⟨"89", "Social S…", false, []⟩,
  ⟨"9", "Food Saf…", false, ["Reg. 5 a…"]⟩,
  ⟨"90", "Social S…", false, []⟩,
  ⟨"91", "Road Rac…", false, []⟩,
  ⟨"92", "Employme…", false, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Footpath…", false, []⟩,
  ⟨"95", "Whole of…", false, []⟩,
  ⟨"96", "Finvoy S…", false, []⟩,
  ⟨"97", "Kilkinam…", false, []⟩,
  ⟨"98", "Bramble …", false, []⟩,
  ⟨"99", "Plant He…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
