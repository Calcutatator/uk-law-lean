import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "National…", true, ["- rev. 196…"]⟩,
  ⟨"208", "National…", true, ["- spent"]⟩,
  ⟨"209", "National…", true, ["- rev. 197…"]⟩,
  ⟨"21", "National…", true, ["- spent"]⟩,
  ⟨"210", "Registra…", true, ["- spent"]⟩,
  ⟨"211", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"212", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"214", "National…", false, ["- rev. wit…"]⟩,
  ⟨"215", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"216", "Local", true, []⟩,
  ⟨"22", "National…", false, ["Am. - 19…", "Appl. wi…"]⟩,
  ⟨"23", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"24", "Health A…", true, ["- rev. 196…"]⟩,
  ⟨"25", "National…", true, ["- spent"]⟩,
  ⟨"26", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"27", "Potato R…", true, ["- rev. 196…"]⟩,
  ⟨"28", "National…", true, ["- rev. 196…"]⟩,
  ⟨"29", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"3", "Ulster S…", false, []⟩,
  ⟨"30", "Superann…", false, []⟩,
  ⟨"31", "Marketin…", true, ["- spent"]⟩,
  ⟨"32", "Disabled…", false, []⟩,
  ⟨"33", "Housing …", true, ["- expired"]⟩,
  ⟨"34", "General …", true, ["- rev. 196…"]⟩,
  ⟨"35", "County C…", false, []⟩,
  ⟨"36", "Joint Nu…", true, ["- spent"]⟩,
  ⟨"37", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"38", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"4", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Disabled…", false, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"47", "Fox Dest…", true, ["- rev. 197…"]⟩,
  ⟨"48", "Coroners…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .noClassifiedEnding, .local, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

