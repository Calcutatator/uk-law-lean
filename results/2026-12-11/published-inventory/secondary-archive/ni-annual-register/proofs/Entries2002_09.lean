import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"50", "Passenge…", false, []⟩,
  ⟨"51", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"52", "Road Tra…", false, []⟩,
  ⟨"53", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"54", "Register…", false, []⟩,
  ⟨"55", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"56", "Domestic…", false, ["- rev. wit…"]⟩,
  ⟨"57", "Social S…", false, []⟩,
  ⟨"58", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"59", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"6", "Fisherie…", false, ["- rev. wit…"]⟩,
  ⟨"60", "Legal Ai…", false, ["- rev. wit…"]⟩,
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
  ⟨"86", "Social S…", false, ["Reg. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "5" "50" = .lt := by decide +kernel

