import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Danube S…", false, []⟩,
  ⟨"280", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"281", "Off -Str…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Social S…", false, []⟩,
  ⟨"283", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"284", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"285", "Payments…", false, []⟩,
  ⟨"286", "Fertilis…", false, ["- rev. wit…"]⟩,
  ⟨"287", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"288", "Educatio…", false, []⟩,
  ⟨"289", "Curricul…", false, ["Art. 2 r…", "Art. 7 s…"]⟩,
  ⟨"29", "Ardagh C…", false, []⟩,
  ⟨"290", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"291", "Curricul…", true, ["- rev. 199…"]⟩,
  ⟨"292", "Curricul…", false, ["Art. 2 r…", "Art. 6 s…"]⟩,
  ⟨"293", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"294", "Industri…", false, []⟩,
  ⟨"295", "Industri…", false, []⟩,
  ⟨"296", "Criminal…", false, []⟩,
  ⟨"297", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"298", "Colleges…", false, []⟩,
  ⟨"299", "Route C2…", false, []⟩,
  ⟨"3", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Bovine O…", true, ["- rev. 199…"]⟩,
  ⟨"300", "Tavanagh…", false, []⟩,
  ⟨"301", "Food Hyg…", true, ["- rev. 199…"]⟩,
  ⟨"302", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"303", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"304", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"305", "Income R…", false, ["Reg. 4 r…"]⟩,
  ⟨"306", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"307", "Social S…", false, []⟩,
  ⟨"308", "Industri…", false, []⟩,
  ⟨"309", "Company …", false, []⟩,
  ⟨"31", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"310", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"311", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"312", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"313", "Travelli…", false, []⟩,
  ⟨"314", "Set- Asi…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

