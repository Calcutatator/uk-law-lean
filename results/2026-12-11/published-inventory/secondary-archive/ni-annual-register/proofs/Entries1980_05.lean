import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"28", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"280", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"281", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"282", "Preventi…", true, ["- rev. 198…"]⟩,
  ⟨"283", "Sealing …", true, ["- rev. 198…"]⟩,
  ⟨"284", "Importat…", true, ["- spent"]⟩,
  ⟨"285", "General …", true, ["- rev. 199…"]⟩,
  ⟨"286", "Milk (Am…", false, ["- rev. reg…"]⟩,
  ⟨"287", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"288", "Public U…", true, ["- rev. 198…"]⟩,
  ⟨"289", "Child Be…", false, []⟩,
  ⟨"29", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"291", "Herring …", false, []⟩,
  ⟨"292", "Meat Ins…", true, ["- rev. 198…"]⟩,
  ⟨"293", "Rates (P…", false, []⟩,
  ⟨"294", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"296", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"297", "Local", true, []⟩,
  ⟨"298", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"299", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"30", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"300", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"301", "Local", true, []⟩,
  ⟨"302", "College …", true, ["- rev. 198…"]⟩,
  ⟨"303", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"304", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"305", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"306", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"307", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"308", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"309", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"31", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"310", "Local", true, []⟩,
  ⟨"311", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"312", "Industri…", false, ["Am. - 19…"]⟩,
  ⟨"313", "Local", true, []⟩,
  ⟨"314", "Official…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

