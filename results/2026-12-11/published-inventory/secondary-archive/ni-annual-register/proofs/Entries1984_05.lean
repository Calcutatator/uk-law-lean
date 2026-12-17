import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "St. Anne…", false, []⟩,
  ⟨"280", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"281", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"282", "Level Cr…", true, ["- rev. 200…"]⟩,
  ⟨"283", "Factorie…", false, ["Reg. 5 r…", "Sch. 3 r…"]⟩,
  ⟨"284", "Road Rac…", true, []⟩,
  ⟨"285", "Route C2…", false, []⟩,
  ⟨"286", "Murray's…", false, []⟩,
  ⟨"287", "Edlingha…", false, []⟩,
  ⟨"288", "Borough …", false, []⟩,
  ⟨"289", "Church R…", false, []⟩,
  ⟨"29", "Tamar St…", false, []⟩,
  ⟨"290", "Route C3…", false, []⟩,
  ⟨"291", "Game Bir…", true, ["- expired"]⟩,
  ⟨"292", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"293", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"294", "Road Rac…", true, []⟩,
  ⟨"295", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"296", "Restrict…", false, []⟩,
  ⟨"297", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"298", "Motor Ha…", false, []⟩,
  ⟨"299", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"30", "Gotha St…", false, []⟩,
  ⟨"300", "Health a…", false, ["Art. 3 a…", "Sch. am.…"]⟩,
  ⟨"301", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"302", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"303", "Medicine…", true, ["- spent"]⟩,
  ⟨"304", "Restrict…", false, []⟩,
  ⟨"305", "Road Rac…", true, []⟩,
  ⟨"306", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"307", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"308", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"309", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"31", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Homes In…", false, ["- rev. wit…"]⟩,
  ⟨"311", "Blood Te…", false, []⟩,
  ⟨"312", "Kiln Str…", false, []⟩,
  ⟨"313", "Cupar St…", false, []⟩,
  ⟨"314", "Durham S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

