import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"280", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"281", "Food (Lo…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"283", "Road Rac…", true, []⟩,
  ⟨"284", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"285", "Social S…", false, []⟩,
  ⟨"286", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"287", "Curricul…", false, []⟩,
  ⟨"288", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"29", "Medicine…", false, []⟩,
  ⟨"290", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"291", "Dromara …", false, []⟩,
  ⟨"292", "Kirkland…", false, []⟩,
  ⟨"293", "HIV Test…", true, ["- rev. 201…"]⟩,
  ⟨"294", "Pensions…", false, []⟩,
  ⟨"295", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"296", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Superann…", false, []⟩,
  ⟨"298", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"299", "General …", true, ["- rev. 199…"]⟩,
  ⟨"3", "Angling …", false, []⟩,
  ⟨"30", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"300", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"301", "Game Bir…", false, []⟩,
  ⟨"302", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"303", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"304", "Occupati…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 3 r…", "Regs. 4 …", "Reg. 18 …", "Regs. 18…", "Reg. 20 …", "Reg. 22 …", "Regs. 25…", "Regs. 27…", "Regs. 32…"]⟩,
  ⟨"305", "Temporar…", true, []⟩,
  ⟨"306", "Medicine…", false, []⟩,
  ⟨"307", "Insuranc…", true, ["- rev. 200…"]⟩,
  ⟨"308", "Temporar…", true, []⟩,
  ⟨"309", "Road Rac…", true, []⟩,
  ⟨"31", "Magistra…", false, []⟩,
  ⟨"310", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"311", "Medicine…", false, []⟩,
  ⟨"312", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"313", "Rules of…", false, []⟩,
  ⟨"314", "Legal Ai…", false, ["Rule 2 a…", "Rule 3 r…", "Rule 4 a…", "Rule 6 a…", "Rule 9 a…", "Rule 12 …", "Rule 15 …", "Rule 16 …", "Sch. 1 a…", "Sch. 2 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

