import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"54", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"56", "Register…", false, []⟩,
  ⟨"57", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"58", "Market L…", false, []⟩,
  ⟨"59", "Roads (R…", false, []⟩,
  ⟨"6", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"60", "Medicine…", false, []⟩,
  ⟨"61", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"62", "One-Way …", false, []⟩,
  ⟨"63", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"64", "Statutor…", false, []⟩,
  ⟨"65", "General …", true, ["- rev. 199…"]⟩,
  ⟨"66", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Feeding …", true, ["- rev. 198…"]⟩,
  ⟨"68", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"69", "Medical …", true, ["- rev. 199…"]⟩,
  ⟨"7", "Level Cr…", true, ["- rev. 201…"]⟩,
  ⟨"70", "Road Rac…", true, []⟩,
  ⟨"71", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"72", "Social S…", false, []⟩,
  ⟨"73", "Annadale…", false, []⟩,
  ⟨"74", "Route B4…", false, []⟩,
  ⟨"75", "County C…", false, []⟩,
  ⟨"76", "District…", false, []⟩,
  ⟨"77", "District…", false, []⟩,
  ⟨"78", "Rates (R…", false, []⟩,
  ⟨"79", "Diseases…", false, []⟩,
  ⟨"8", "Little E…", false, []⟩,
  ⟨"80", "Local Go…", false, []⟩,
  ⟨"81", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"82", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Statutor…", false, ["Reg. 4 r…", "Reg. 6 r…", "Reg. 5 r…", "Reg. 9 r…"]⟩,
  ⟨"84", "Townhall…", false, []⟩,
  ⟨"85", "Back Str…", false, []⟩,
  ⟨"86", "Road Rac…", true, []⟩,
  ⟨"87", "Road Rac…", true, []⟩,
  ⟨"88", "County C…", false, []⟩,
  ⟨"89", "Magistra…", false, []⟩,
  ⟨"9", "Knocklei…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "53" "54" = .lt := by decide +kernel

