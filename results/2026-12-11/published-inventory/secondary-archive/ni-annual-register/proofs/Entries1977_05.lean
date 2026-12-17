import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Barnacle…", true, ["- spent"]⟩,
  ⟨"280", "Social S…", false, ["Am. - 19…", "Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"281", "Rate Reb…", true, ["- rev. 197…"]⟩,
  ⟨"282", "Local", true, []⟩,
  ⟨"283", "Administ…", false, []⟩,
  ⟨"284", "Medicine…", false, []⟩,
  ⟨"285", "County C…", false, []⟩,
  ⟨"286", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"287", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"288", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Superann…", false, ["Arts. 2,…"]⟩,
  ⟨"29", "Teachers…", false, []⟩,
  ⟨"290", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"291", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"292", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"293", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"294", "Redundan…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Seeds Ac…", false, []⟩,
  ⟨"296", "Compensa…", false, []⟩,
  ⟨"297", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"298", "Local", true, []⟩,
  ⟨"299", "Local", true, []⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Housing …", false, []⟩,
  ⟨"300", "Local", true, []⟩,
  ⟨"301", "Electric…", true, ["- rev. SI …"]⟩,
  ⟨"302", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"303", "Industri…", false, []⟩,
  ⟨"304", "Industri…", false, []⟩,
  ⟨"305", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"306", "Social S…", false, []⟩,
  ⟨"307", "Social S…", false, []⟩,
  ⟨"308", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"309", "Legal Ai…", false, []⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"310", "Passenge…", true, ["- rev. 197…"]⟩,
  ⟨"311", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"312", "Students…", true, ["- rev. 197…"]⟩,
  ⟨"313", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"314", "Occupati…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .local, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

