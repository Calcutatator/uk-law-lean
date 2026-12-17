import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"280", "County C…", false, ["Sch. am.…"]⟩,
  ⟨"281", "Local", true, []⟩,
  ⟨"282", "Local", true, []⟩,
  ⟨"283", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"284", "Northern…", false, []⟩,
  ⟨"285", "Local", true, []⟩,
  ⟨"286", "National…", true, ["- rev. 197…"]⟩,
  ⟨"287", "Housing …", false, []⟩,
  ⟨"288", "Housing …", false, []⟩,
  ⟨"289", "Water Ac…", false, []⟩,
  ⟨"29", "Roads (T…", true, ["- expired"]⟩,
  ⟨"290", "Medicine…", true, ["- spent"]⟩,
  ⟨"291", "National…", true, ["- spent"]⟩,
  ⟨"292", "Local", true, []⟩,
  ⟨"293", "Local", true, []⟩,
  ⟨"294", "Local", true, []⟩,
  ⟨"295", "Local", true, []⟩,
  ⟨"296", "Local", true, []⟩,
  ⟨"297", "Local", true, []⟩,
  ⟨"298", "Local", true, []⟩,
  ⟨"299", "Local", true, []⟩,
  ⟨"3", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"30", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"300", "Local", true, []⟩,
  ⟨"301", "Local", true, []⟩,
  ⟨"302", "Local", true, []⟩,
  ⟨"303", "Local", true, []⟩,
  ⟨"304", "Local", true, []⟩,
  ⟨"305", "Local", true, []⟩,
  ⟨"306", "Local", true, []⟩,
  ⟨"307", "Local", true, []⟩,
  ⟨"308", "Local", true, []⟩,
  ⟨"309", "Local", true, []⟩,
  ⟨"31", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"310", "Local", true, []⟩,
  ⟨"311", "Local", true, []⟩,
  ⟨"312", "Local", true, []⟩,
  ⟨"313", "Local", true, []⟩,
  ⟨"314", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .local, .local, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .expired, .spent, .spent, .local, .local, .local, .local, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .local, .local, .local, .local, .local, .local, .revocationRecorded, .local, .local, .local, .local, .local] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

