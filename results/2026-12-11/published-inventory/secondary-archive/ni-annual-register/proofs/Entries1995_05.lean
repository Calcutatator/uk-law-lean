import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Marketin…", false, []⟩,
  ⟨"280", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Regs. 3,…"]⟩,
  ⟨"281", "Road Rac…", true, []⟩,
  ⟨"282", "County C…", false, []⟩,
  ⟨"283", "Industri…", false, []⟩,
  ⟨"284", "Repairs …", true, ["- rev. 199…"]⟩,
  ⟨"285", "One-Way …", false, []⟩,
  ⟨"286", "Health a…", false, ["Reg. 5 r…"]⟩,
  ⟨"287", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"288", "Temporar…", true, []⟩,
  ⟨"289", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"29", "Register…", false, []⟩,
  ⟨"290", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"291", "Insolven…", false, []⟩,
  ⟨"292", "One-Way …", false, []⟩,
  ⟨"293", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"294", "Airports…", false, []⟩,
  ⟨"295", "Ballybri…", false, []⟩,
  ⟨"296", "Mines an…", true, ["- rev. 201…"]⟩,
  ⟨"297", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"298", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"299", "Secure T…", false, []⟩,
  ⟨"3", "Gas Safe…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Lagansid…", false, []⟩,
  ⟨"300", "Road Rac…", true, []⟩,
  ⟨"301", "Social S…", false, ["Sch. 2 r…", "Sch. 4 a…"]⟩,
  ⟨"302", "Traffic …", false, []⟩,
  ⟨"303", "Secondar…", true, ["- rev. 199…"]⟩,
  ⟨"304", "Arts Cou…", false, []⟩,
  ⟨"305", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"306", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"307", "One- Way…", false, []⟩,
  ⟨"308", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"309", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"31", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"310", "Route A4…", false, []⟩,
  ⟨"311", "Control …", false, ["Art. 1A …"]⟩,
  ⟨"312", "Companie…", false, ["Sch. am.…"]⟩,
  ⟨"313", "Companie…", false, []⟩,
  ⟨"314", "Owenbeg …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

