import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Prohibit…", false, ["Sch. am.…"]⟩,
  ⟨"280", "Water an…", false, []⟩,
  ⟨"281", "Pollutio…", false, []⟩,
  ⟨"282", "Water an…", false, []⟩,
  ⟨"283", "Energy (…", false, []⟩,
  ⟨"284", "Electric…", false, []⟩,
  ⟨"285", "Electric…", true, ["- rev. 200…"]⟩,
  ⟨"286", "Transfer…", false, []⟩,
  ⟨"287", "Pharmace…", false, []⟩,
  ⟨"288", "Educatio…", false, ["Sch. 1 m…"]⟩,
  ⟨"289", "Electric…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Sch. 3 a…"]⟩,
  ⟨"29", "Street W…", false, []⟩,
  ⟨"290", "Industri…", false, ["Sch. am.…"]⟩,
  ⟨"291", "Construc…", true, ["- rev. 201…"]⟩,
  ⟨"292", "General …", false, []⟩,
  ⟨"293", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"294", "Waste (A…", false, []⟩,
  ⟨"295", "Social S…", false, ["Order mo…"]⟩,
  ⟨"296", "Legal Ai…", false, []⟩,
  ⟨"297", "Register…", false, []⟩,
  ⟨"298", "Social S…", false, []⟩,
  ⟨"299", "Construc…", false, []⟩,
  ⟨"3", "Registra…", true, ["- rev. 201…"]⟩,
  ⟨"30", "Rates (U…", false, []⟩,
  ⟨"300", "Medicine…", false, []⟩,
  ⟨"301", "Addition…", false, ["Reg. 2 a…", "Reg. 4 a…"]⟩,
  ⟨"302", "Road Tra…", false, []⟩,
  ⟨"303", "Electric…", false, []⟩,
  ⟨"304", "Spreadab…", true, ["- rev 2008…"]⟩,
  ⟨"305", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"306", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"307", "Bovine P…", true, ["- rev 2008…"]⟩,
  ⟨"308", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"309", "Educatio…", false, []⟩,
  ⟨"31", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"310", "Road Rac…", true, []⟩,
  ⟨"311", "Traffic …", false, []⟩,
  ⟨"312", "Harbour …", true, ["- rev. 201…"]⟩,
  ⟨"313", "Folly La…", false, []⟩,
  ⟨"314", "Products…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

