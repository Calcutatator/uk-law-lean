import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Loans fo…", false, []⟩,
  ⟨"280", "Parking …", false, ["Reg. 3 a…"]⟩,
  ⟨"281", "Social S…", false, []⟩,
  ⟨"282", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"283", "Health P…", false, []⟩,
  ⟨"284", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"285", "Employme…", false, []⟩,
  ⟨"286", "Provisio…", false, []⟩,
  ⟨"287", "Social S…", false, []⟩,
  ⟨"288", "Jobseeke…", false, []⟩,
  ⟨"289", "Social S…", false, []⟩,
  ⟨"29", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"290", "Road Rac…", true, []⟩,
  ⟨"291", "Health P…", false, []⟩,
  ⟨"292", "Health P…", false, []⟩,
  ⟨"293", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"294", "Parking …", false, []⟩,
  ⟨"295", "Prohibit…", false, []⟩,
  ⟨"296", "Traffic …", false, []⟩,
  ⟨"297", "Female G…", false, []⟩,
  ⟨"298", "Occupati…", false, []⟩,
  ⟨"299", "General …", false, []⟩,
  ⟨"3", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"30", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"300", "Pension …", false, []⟩,
  ⟨"301", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"302", "Universa…", false, []⟩,
  ⟨"303", "Universa…", false, []⟩,
  ⟨"304", "Insolven…", true, ["- rev. 202…"]⟩,
  ⟨"305", "Taxis (T…", false, []⟩,
  ⟨"306", "Parking …", false, []⟩,
  ⟨"307", "Roads (S…", false, []⟩,
  ⟨"308", "Roads (S…", false, []⟩,
  ⟨"309", "Road Rac…", true, []⟩,
  ⟨"31", "Local Go…", false, []⟩,
  ⟨"310", "Rock fie…", false, []⟩,
  ⟨"311", "Magistra…", false, []⟩,
  ⟨"312", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"313", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"314", "Occupati…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

