import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"55", "Grasslan…", false, []⟩,
  ⟨"56", "General …", true, ["- rev. 199…"]⟩,
  ⟨"57", "General …", false, ["Reg. 2 a…", "Reg. 2 r…", "Regs. 3,…"]⟩,
  ⟨"58", "Medicine…", false, []⟩,
  ⟨"59", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"6", "Magistra…", false, []⟩,
  ⟨"60", "Road Tra…", false, []⟩,
  ⟨"61", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"62", "Road Rac…", true, []⟩,
  ⟨"63", "Notifica…", true, ["- rev. 199…"]⟩,
  ⟨"64", "Schedule…", false, []⟩,
  ⟨"65", "Warble F…", false, []⟩,
  ⟨"66", "Industri…", false, []⟩,
  ⟨"67", "Industri…", false, []⟩,
  ⟨"68", "Rates (A…", true, ["- rev. 200…"]⟩,
  ⟨"69", "General …", true, ["- rev. 199…"]⟩,
  ⟨"7", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Road Rac…", true, []⟩,
  ⟨"71", "Road Rac…", true, []⟩,
  ⟨"72", "Back Str…", false, []⟩,
  ⟨"73", "Lord Str…", false, []⟩,
  ⟨"74", "Eglantin…", false, []⟩,
  ⟨"75", "North St…", false, []⟩,
  ⟨"76", "Route C2…", false, []⟩,
  ⟨"77", "Judgment…", false, []⟩,
  ⟨"78", "Judgment…", false, ["Appl. - …", "Rule 11 …"]⟩,
  ⟨"79", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"8", "Intestat…", false, ["Reg. 2 a…"]⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"82", "Wildlife…", false, []⟩,
  ⟨"83", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Suppleme…", false, []⟩,
  ⟨"85", "Road Rac…", true, []⟩,
  ⟨"86", "Restrict…", true, ["- rev. 199…"]⟩,
  ⟨"87", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"88", "Eia Stre…", false, []⟩,
  ⟨"89", "Judgment…", true, ["- rev. 198…"]⟩,
  ⟨"9", "Administ…", true, ["- rev. 200…"]⟩,
  ⟨"90", "Consumer…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "54" "55" = .lt := by decide +kernel

