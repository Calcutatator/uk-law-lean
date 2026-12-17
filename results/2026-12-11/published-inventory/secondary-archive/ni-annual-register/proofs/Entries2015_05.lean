import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Local Go…", false, []⟩,
  ⟨"280", "Planning…", false, []⟩,
  ⟨"281", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"282", "Non-Comm…", false, []⟩,
  ⟨"283", "Road Rac…", true, []⟩,
  ⟨"284", "Transpor…", false, []⟩,
  ⟨"285", "Public P…", false, []⟩,
  ⟨"286", "Common A…", false, []⟩,
  ⟨"287", "Renewabl…", false, []⟩,
  ⟨"288", "Hazardou…", false, []⟩,
  ⟨"289", "Local Go…", false, []⟩,
  ⟨"29", "Police (…", false, []⟩,
  ⟨"290", "Criminal…", false, []⟩,
  ⟨"291", "Road Rac…", true, []⟩,
  ⟨"292", "Road Rac…", true, []⟩,
  ⟨"293", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"294", "Teachers…", false, []⟩,
  ⟨"295", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"296", "Criminal…", false, []⟩,
  ⟨"297", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"298", "Prohibit…", false, []⟩,
  ⟨"299", "Parking …", false, []⟩,
  ⟨"3", "Public S…", false, []⟩,
  ⟨"30", "Rathdown…", false, []⟩,
  ⟨"300", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"301", "Waste Ma…", false, []⟩,
  ⟨"302", "Lands Tr…", false, []⟩,
  ⟨"303", "One-Way …", false, []⟩,
  ⟨"304", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"305", "Control …", false, []⟩,
  ⟨"306", "A29 Moy …", false, []⟩,
  ⟨"307", "Pensions…", false, []⟩,
  ⟨"308", "Pensions…", false, []⟩,
  ⟨"309", "Occupati…", false, ["Pt. 2 am…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3A …", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 6A …", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8A …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 11A…", "Reg. 11B…", "Reg. 11C…", "Reg. 13A…", "Reg. 21 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 30 …", "Reg. 33 …"]⟩,
  ⟨"31", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"310", "Occupati…", false, []⟩,
  ⟨"311", "Social S…", false, []⟩,
  ⟨"312", "Road Rac…", true, []⟩,
  ⟨"313", "Road Rac…", true, []⟩,
  ⟨"314", "Parking …", false, ["Art. 2 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

