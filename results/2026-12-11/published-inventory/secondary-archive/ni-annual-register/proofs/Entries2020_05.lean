import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Pension …", false, ["Art. 2 r…"]⟩,
  ⟨"280", "Administ…", false, []⟩,
  ⟨"281", "Employme…", false, []⟩,
  ⟨"282", "Bus Oper…", false, []⟩,
  ⟨"283", "Occupati…", false, []⟩,
  ⟨"284", "Waste (A…", false, []⟩,
  ⟨"285", "Waste (C…", false, []⟩,
  ⟨"286", "Food (Mi…", false, []⟩,
  ⟨"287", "Health P…", false, []⟩,
  ⟨"288", "Health P…", false, []⟩,
  ⟨"289", "Health P…", false, []⟩,
  ⟨"29", "Public S…", false, []⟩,
  ⟨"290", "Health P…", false, ["Regs. am…", "Reg. 1 a…"]⟩,
  ⟨"291", "Food and…", false, []⟩,
  ⟨"292", "Planning…", false, []⟩,
  ⟨"293", "Plant He…", false, ["Reg. 44 …", "Sch. 2 a…"]⟩,
  ⟨"294", "Marketin…", false, []⟩,
  ⟨"295", "Educatio…", false, []⟩,
  ⟨"296", "Further …", false, []⟩,
  ⟨"297", "State Pe…", false, []⟩,
  ⟨"298", "State Pe…", false, []⟩,
  ⟨"299", "Motor Ve…", false, []⟩,
  ⟨"3", "Industri…", false, []⟩,
  ⟨"30", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"300", "Planning…", false, []⟩,
  ⟨"301", "Seed Mar…", false, ["Reg. 1 a…"]⟩,
  ⟨"302", "Seeds (V…", false, []⟩,
  ⟨"303", "EU Ferti…", false, []⟩,
  ⟨"304", "Fluorina…", false, []⟩,
  ⟨"305", "Gas (Amd…", false, []⟩,
  ⟨"306", "Electric…", false, []⟩,
  ⟨"307", "Electric…", false, []⟩,
  ⟨"308", "Rate Rel…", false, []⟩,
  ⟨"309", "Special …", false, []⟩,
  ⟨"31", "Electric…", false, []⟩,
  ⟨"310", "Addition…", true, ["- rev. 202…"]⟩,
  ⟨"311", "Parking …", false, []⟩,
  ⟨"312", "Parking …", false, []⟩,
  ⟨"313", "Parking …", false, []⟩,
  ⟨"314", "Waiting …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

