import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"572", "Medicine…", false, []⟩,
  ⟨"573", "Medicine…", false, []⟩,
  ⟨"574", "Medicine…", false, []⟩,
  ⟨"58", "Road Rac…", true, []⟩,
  ⟨"59", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"6", "Disabili…", false, ["Reg. 3 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 14 …"]⟩,
  ⟨"60", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"61", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"62", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"63", "Electric…", false, []⟩,
  ⟨"64", "Electric…", false, []⟩,
  ⟨"65", "Health a…", false, []⟩,
  ⟨"66", "Rates (R…", false, ["Art. 2 a…", "Art. 3 a…"]⟩,
  ⟨"67", "Emulsifi…", true, ["- rev. 199…"]⟩,
  ⟨"68", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"69", "Pensions…", false, []⟩,
  ⟨"7", "Social S…", false, ["Reg. 11 …", "Reg. 12 …", "Reg. 17 …", "Reg. 25 …", "Sch. 5 m…", "Sch. 7 a…"]⟩,
  ⟨"70", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"71", "Dangerou…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Regs. 5,…", "Regs. 8,…", "Reg. 8 s…", "Reg. 10 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"72", "Public U…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Road Rac…", true, []⟩,
  ⟨"74", "Road Rac…", true, []⟩,
  ⟨"75", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"76", "Unfair D…", false, ["- rev. 199…"]⟩,
  ⟨"77", "Seed Pot…", false, ["- rev. 199…"]⟩,
  ⟨"78", "Disabili…", false, ["Reg. 2 a…", "Reg. 2 m…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 6 m…", "Reg. 6A …", "Reg. 7 a…", "Regs. 7A…", "Reg. 7A …", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 14 …", "Reg. 15 …", "Reg. 15A…", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 34 …", "Reg. 37 …", "Reg. 38 …", "Reg. 39 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 46 …", "Reg. 46A…", "Reg. 47 …", "Reg. 48 …", "Reg. 48A…", "Reg. 51 …", "Reg. 51A…", "Reg. 52 …", "Reg. 53 …", "Reg. 53A…", "Reg. 54 …", "Reg. 54A…", "Reg. 55 …", "Reg. 56 …", "Reg. 56A…", "Reg. 57 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3 m…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 4 m…", "Sch. 5 a…", "Sch. 5 m…", "Sch. 5, …"]⟩,
  ⟨"79", "Pressure…", true, ["- rev. 200…"]⟩,
  ⟨"8", "Criminal…", false, []⟩,
  ⟨"80", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"81", "Road Rac…", true, []⟩,
  ⟨"82", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Schs.1, …"]⟩,
  ⟨"84", "Human Or…", false, []⟩,
  ⟨"85", "Income-R…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"87", "Electric…", false, []⟩,
  ⟨"88", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"89", "Electric…", false, []⟩,
  ⟨"9", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"90", "Electric…", false, []⟩,
  ⟨"91", "Electric…", false, []⟩,
  ⟨"92", "Electric…", false, []⟩,
  ⟨"93", "Electric…", false, []⟩,
  ⟨"94", "Disabili…", false, []⟩,
  ⟨"95", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"96", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Planning…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "75", "76", "77", "78", "79", "8", "80", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
