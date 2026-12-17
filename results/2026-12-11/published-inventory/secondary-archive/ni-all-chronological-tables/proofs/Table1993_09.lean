import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"60", "Social S…", false, []⟩,
  ⟨"61", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"62", "Guarante…", false, []⟩,
  ⟨"63", "Companie…", false, []⟩,
  ⟨"64", "Companie…", false, []⟩,
  ⟨"65", "Companie…", false, []⟩,
  ⟨"66", "Companie…", false, []⟩,
  ⟨"67", "Companie…", false, []⟩,
  ⟨"68", "Rates (R…", false, ["Arts. 2,…"]⟩,
  ⟨"69", "Temporar…", true, []⟩,
  ⟨"7", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"70", "Register…", false, []⟩,
  ⟨"71", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"72", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"73", "Child Su…", true, ["- rev. 200…"]⟩,
  ⟨"74", "Health a…", false, []⟩,
  ⟨"75", "Register…", false, []⟩,
  ⟨"76", "Register…", true, ["- rev. 200…"]⟩,
  ⟨"77", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"78", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Temporar…", true, []⟩,
  ⟨"8", "Radioact…", false, []⟩,
  ⟨"80", "Temporar…", true, []⟩,
  ⟨"81", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"82", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"83", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"84", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"85", "Undersiz…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Public S…", false, []⟩,
  ⟨"87", "Route U8…", false, []⟩,
  ⟨"88", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"89", "Rathkyle…", false, []⟩,
  ⟨"9", "Olive Oi…", false, []⟩,
  ⟨"90", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"91", "Resident…", true, ["- rev. 200…"]⟩,
  ⟨"92", "Nursing …", true, ["- rev. 200…"]⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Larne Ro…", false, []⟩,
  ⟨"97", "Child Ma…", false, ["Regs. re…"]⟩,
  ⟨"98", "Child Su…", false, []⟩,
  ⟨"99", "Social F…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["60", "61", "62", "63", "64", "65", "66", "67", "68", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "88", "9", "90", "91", "92", "94", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
