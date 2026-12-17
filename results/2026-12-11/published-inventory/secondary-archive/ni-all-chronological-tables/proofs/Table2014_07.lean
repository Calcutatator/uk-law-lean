import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"6", "Disert R…", false, []⟩,
  ⟨"60", "Gas (Ind…", false, []⟩,
  ⟨"61", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"62", "Pneumoco…", false, []⟩,
  ⟨"63", "Mesothel…", false, []⟩,
  ⟨"64", "Legal Ai…", false, []⟩,
  ⟨"65", "Statutor…", false, []⟩,
  ⟨"66", "Common A…", false, []⟩,
  ⟨"67", "Valuatio…", false, []⟩,
  ⟨"68", "Rates (S…", false, []⟩,
  ⟨"69", "Rates (U…", false, []⟩,
  ⟨"7", "Parking …", false, []⟩,
  ⟨"70", "Teachers…", true, ["- rev. 201…"]⟩,
  ⟨"71", "General …", true, ["- rev. 201…"]⟩,
  ⟨"72", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"73", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"74", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"75", "Guarante…", false, []⟩,
  ⟨"76", "Pensions…", false, []⟩,
  ⟨"77", "Fluorina…", true, ["- rev. 201…"]⟩,
  ⟨"78", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"79", "Occupati…", false, ["Reg. 2 a…", "Reg 2 re…", "Reg. 4 a…", "Reg. 8 a…", "Reg. 8A …", "Reg. 12A…", "Reg. 12 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Reg. 17A…", "Regs. 18…", "Reg. 18A…", "Reg. 18B…", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Regs. 22…", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 29A…", "Reg. 29B…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6A …", "Sch. 7 a…", "Sch. 8 a…", "Sch. 9A …", "Sch. 9B …", "Sch. 9 r…"]⟩,
  ⟨"8", "Green Ro…", false, []⟩,
  ⟨"80", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Regs. 5,…"]⟩,
  ⟨"81", "Automati…", false, ["Art. 3 r…"]⟩,
  ⟨"82", "Annesbor…", false, []⟩,
  ⟨"83", "Parking …", false, ["Art. 2 r…"]⟩,
  ⟨"84", "One-Way …", false, []⟩,
  ⟨"85", "Roads (S…", false, []⟩,
  ⟨"86", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"87", "Educatio…", false, []⟩,
  ⟨"88", "Employme…", false, ["Reg. 7 a…", "Reg. 10 …", "Reg. 18 …"]⟩,
  ⟨"89", "Occupati…", false, []⟩,
  ⟨"9", "Landlord…", false, ["Reg. 2 a…", "Reg. 9 s…"]⟩,
  ⟨"90", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"91", "Trewmoun…", false, []⟩,
  ⟨"92", "Single C…", false, ["Reg. 2 r…", "Reg. 6 r…", "w/e 13/1…", "Reg. 8 r…"]⟩,
  ⟨"93", "Occupati…", false, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Road Rac…", true, []⟩
]
private def catalogueNumbers : List String := ["6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel
