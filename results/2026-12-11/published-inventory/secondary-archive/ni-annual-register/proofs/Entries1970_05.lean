import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Reductio…", true, ["- spent"]⟩,
  ⟨"280", "Medicine…", false, []⟩,
  ⟨"281", "National…", true, ["- spent"]⟩,
  ⟨"282", "Hat, Cap…", true, ["- rev. 197…"]⟩,
  ⟨"283", "Turkey S…", true, ["- spent"]⟩,
  ⟨"284", "Turkey B…", true, ["- spent"]⟩,
  ⟨"285", "Local", true, []⟩,
  ⟨"286", "Legal Ai…", false, []⟩,
  ⟨"287", "Solicito…", true, ["- spent"]⟩,
  ⟨"288", "Agricult…", false, []⟩,
  ⟨"289", "Diseases…", false, []⟩,
  ⟨"29", "Family P…", false, []⟩,
  ⟨"290", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"291", "Census o…", true, ["- rev. 197…"]⟩,
  ⟨"292", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"293", "Local", true, []⟩,
  ⟨"294", "Erection…", true, ["- spent"]⟩,
  ⟨"295", "National…", true, ["- spent"]⟩,
  ⟨"296", "Road Fre…", false, ["Am.- 198…"]⟩,
  ⟨"297", "Northern…", true, ["- expired"]⟩,
  ⟨"298", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"299", "Nurses a…", true, ["- spent"]⟩,
  ⟨"3", "Transpor…", true, ["- spent"]⟩,
  ⟨"30", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"300", "Poultry …", false, []⟩,
  ⟨"301", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"302", "Legislat…", true, ["- spent"]⟩,
  ⟨"303", "Local", true, []⟩,
  ⟨"304", "Local", true, []⟩,
  ⟨"305", "Local", true, []⟩,
  ⟨"306", "Poultry …", false, []⟩,
  ⟨"307", "Poultry …", false, []⟩,
  ⟨"308", "Accredit…", true, ["- spent"]⟩,
  ⟨"309", "Roads (T…", true, ["- expired"]⟩,
  ⟨"31", "Electric…", true, ["- rev. SI1…"]⟩,
  ⟨"310", "Float Si…", true, ["- rev. 198…"]⟩,
  ⟨"311", "Pigs Mar…", false, []⟩,
  ⟨"312", "Selectiv…", true, ["- spent"]⟩,
  ⟨"313", "National…", true, ["- rev. 197…"]⟩,
  ⟨"314", "Petty Se…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .local, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .local, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .spent, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

