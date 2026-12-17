import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"57", "Gaming M…", false, []⟩,
  ⟨"58", "Educatio…", false, ["Reg. 3 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"59", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"6", "Criminal…", false, []⟩,
  ⟨"60", "Rates (R…", false, []⟩,
  ⟨"61", "Social S…", false, []⟩,
  ⟨"62", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"63", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"64", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"65", "Museums …", false, []⟩,
  ⟨"66", "Pensions…", false, []⟩,
  ⟨"67", "Mines (S…", true, ["- rev. 201…"]⟩,
  ⟨"68", "Courses …", false, []⟩,
  ⟨"69", "Meat (St…", true, ["- rev. 199…"]⟩,
  ⟨"7", "Children…", false, []⟩,
  ⟨"70", "Route A2…", false, []⟩,
  ⟨"71", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"72", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"74", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"75", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"76", "Public S…", false, []⟩,
  ⟨"77", "Electric…", false, []⟩,
  ⟨"78", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Royal Ul…", false, []⟩,
  ⟨"8", "Child Su…", false, ["Reg. 1 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 11 …"]⟩,
  ⟨"80", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"81", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Regs. 6,…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"82", "Further …", false, []⟩,
  ⟨"83", "Health S…", false, []⟩,
  ⟨"84", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"85", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Optical …", false, []⟩,
  ⟨"87", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"88", "Proceeds…", false, ["Sch. 1 a…", "Schs. 2,…", "Sch. 2 A…", "Sch. 3 A…"]⟩,
  ⟨"89", "Legal Ai…", false, []⟩,
  ⟨"9", "General …", true, ["- rev. 200…"]⟩,
  ⟨"90", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"91", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"93", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"94", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"95", "Pharmace…", false, []⟩
]
private def catalogueNumbers : List String := ["57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "81", "82", "83", "84", "85", "86", "88", "89", "9", "90", "91", "92", "93", "94", "95"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
