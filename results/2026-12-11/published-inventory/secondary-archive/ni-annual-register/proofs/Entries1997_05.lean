import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Registra…", false, ["Regs. 2,…", "Sch. am.…", "Sch. For…"]⟩,
  ⟨"280", "Road Tra…", false, []⟩,
  ⟨"281", "Route C4…", false, []⟩,
  ⟨"282", "Road Rac…", true, []⟩,
  ⟨"283", "Prohibit…", false, []⟩,
  ⟨"284", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"285", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"286", "Protecti…", false, []⟩,
  ⟨"287", "Medicine…", false, []⟩,
  ⟨"288", "Medicine…", false, []⟩,
  ⟨"289", "On-Stree…", false, []⟩,
  ⟨"29", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"290", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"291", "Route U3…", false, []⟩,
  ⟨"292", "Rosewood…", false, []⟩,
  ⟨"293", "Clanconn…", false, []⟩,
  ⟨"294", "Route U3…", false, []⟩,
  ⟨"295", "Court Fu…", false, []⟩,
  ⟨"296", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"298", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"299", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"3", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"30", "Route C2…", false, []⟩,
  ⟨"300", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"301", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"302", "Road Rac…", true, []⟩,
  ⟨"303", "Road Rac…", true, []⟩,
  ⟨"304", "Road Rac…", true, []⟩,
  ⟨"305", "Road Veh…", true, ["- rev. 200…"]⟩,
  ⟨"306", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"307", "Educatio…", false, []⟩,
  ⟨"308", "Public S…", false, []⟩,
  ⟨"309", "Road Rac…", true, []⟩,
  ⟨"31", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"310", "Road Rac…", true, []⟩,
  ⟨"311", "Road Rac…", true, []⟩,
  ⟨"312", "Teachers…", false, ["Reg. 3 a…", "Reg. 6 r…"]⟩,
  ⟨"313", "Companie…", false, []⟩,
  ⟨"314", "Companie…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

