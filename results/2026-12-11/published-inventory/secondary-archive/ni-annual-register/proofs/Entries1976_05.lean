import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"280", "Local", true, []⟩,
  ⟨"281", "Departme…", true, []⟩,
  ⟨"282", "Mourne C…", true, ["- rev. 197…"]⟩,
  ⟨"283", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"284", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"285", "General …", true, ["- rev. 199…"]⟩,
  ⟨"286", "Industri…", false, []⟩,
  ⟨"287", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"288", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"289", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"29", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"291", "Water (T…", true, ["- spent"]⟩,
  ⟨"292", "State Sc…", true, ["- rev. 197…"]⟩,
  ⟨"293", "Councill…", true, ["- rev. 197…"]⟩,
  ⟨"294", "Housing …", false, []⟩,
  ⟨"295", "Housing …", false, []⟩,
  ⟨"296", "Beet See…", true, ["- rev. 199…"]⟩,
  ⟨"297", "Vegetabl…", true, ["- rev. 199…"]⟩,
  ⟨"298", "Oil and …", true, ["- rev. 199…"]⟩,
  ⟨"299", "Fodder P…", true, ["- rev. 199…"]⟩,
  ⟨"3", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"30", "Ulster S…", false, []⟩,
  ⟨"300", "Cereal S…", true, ["- rev. 199…"]⟩,
  ⟨"301", "Weights …", false, []⟩,
  ⟨"302", "Rate Reb…", true, ["- rev. 197…"]⟩,
  ⟨"303", "Local", true, []⟩,
  ⟨"304", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"305", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"306", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"307", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"308", "Compensa…", false, []⟩,
  ⟨"309", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"31", "Royal Ul…", false, ["Pt. III …"]⟩,
  ⟨"310", "Local", true, []⟩,
  ⟨"311", "Local", true, []⟩,
  ⟨"312", "Local", true, []⟩,
  ⟨"313", "Medicine…", false, []⟩,
  ⟨"314", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"315", "Insuranc…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "28" "280" = .lt := by decide +kernel

