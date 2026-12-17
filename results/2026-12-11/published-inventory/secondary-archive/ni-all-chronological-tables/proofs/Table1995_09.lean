import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"498", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"499", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"5", "County C…", false, []⟩,
  ⟨"50", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"500", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"51", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"52", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"53", "Back Str…", false, []⟩,
  ⟨"54", "Artifici…", false, []⟩,
  ⟨"55", "Rates (R…", false, []⟩,
  ⟨"56", "General …", true, ["- rev. 199…"]⟩,
  ⟨"57", "New Valu…", false, []⟩,
  ⟨"58", "New Valu…", false, []⟩,
  ⟨"59", "Social S…", false, []⟩,
  ⟨"6", "Causeway…", true, ["- rev. 200…"]⟩,
  ⟨"60", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"61", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"62", "Guarante…", false, []⟩,
  ⟨"63", "Medicine…", false, []⟩,
  ⟨"64", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"65", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"66", "Experime…", false, []⟩,
  ⟨"67", "Disabili…", false, ["Reg. 2 r…", "Reg. 4 a…"]⟩,
  ⟨"68", "Route U8…", false, []⟩,
  ⟨"69", "Statutor…", true, ["- rev. SI …"]⟩,
  ⟨"7", "Occupati…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"70", "Statutor…", false, []⟩,
  ⟨"71", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"72", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"74", "Statutor…", false, ["Reg. 2 r…"]⟩,
  ⟨"75", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"76", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"78", "Planning…", false, ["Applied …", "Rev. in …", "Reg. 2 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 18A…", "Reg. 19 …", "Sch. 1 a…", "Sch. 1 P…", "Sch. 2 a…"]⟩,
  ⟨"79", "Social S…", false, []⟩,
  ⟨"8", "Prison a…", false, ["Pts. 1 -…", "Pt. 13A …", "Pt. 16 h…", "Rule 2 a…", "Rule 3 a…", "Rule 4 a…", "Rule 7 a…", "Rule 12 …", "Rule 14 …", "Rule 17 …", "Rule 18 …", "Rule 20 …", "Rule 21 …", "Rule 26 …", "Rule 27 …", "Rule 28 …", "Rule 29 …", "Rule 30 …", "Rule 32 …", "Rule 34 …", "Rule 34A…", "Rule 36 …", "Rule 38 …", "Rule 39 …", "Rules 39…", "Rule 40 …", "Rule 41 …", "Rule 42 …", "Rules 43…", "Rule 45 …", "Rule 47 …", "Rule 48 …", "Rule 48A…", "Rules 48…", "Rule 48B…", "Rule 48C…", "Rule 50A…", "Rule 51 …", "Rule 55 …", "Rule 59 …", "Rule 67 …", "Rule 68A…", "Rule 68B…", "Rule 68C…", "Rule 68D…", "Rule 69 …", "Rule 71 …", "Rule 73 …", "Rule 73A…", "Rule 74 …", "Rule 75 …", "Rule 76 …", "Rule 77 …", "Rule 78 …", "Rule 79 …", "Rule 79A…", "Rule 79B…", "Rule 79C…", "Rule 79E…", "Rule 79F…", "Rule 79G…", "Rules 79…", "Rule 79I…", "Rule 79J…", "Rule 79K…", "Rule 79L…", "Rule 79M…", "Rule 79N…", "Rule 80 …", "Rule 81 …", "Rule 82 …", "Rule 83 …", "Rule 83A…", "Rule 85 …", "Rule 86 …", "Rule 87 …", "Rule 88 …", "Rule 88A…", "Rule 92 …", "Rule 93 …", "Rule 94A…", "Rule 95 …", "Rule 96 …", "Rule 105…", "Rule 109…", "Rule 119…", "Rule 120…", "Rule 122…", "Rule 123…", "Rule 124…", "Rule 125…"]⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Middlepa…", false, []⟩,
  ⟨"82", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Dental C…", false, ["Reg. 3 r…"]⟩,
  ⟨"84", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"85", "Infant F…", true, ["- rev. 200…"]⟩,
  ⟨"86", "Income-R…", false, ["Reg. 2 r…"]⟩,
  ⟨"87", "Explosiv…", false, ["Regs. Co…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 26 …"]⟩,
  ⟨"88", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"89", "Housing …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["498", "499", "5", "50", "51", "52", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "64", "65", "67", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "82", "83", "84", "85", "86", "87", "88", "89"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
