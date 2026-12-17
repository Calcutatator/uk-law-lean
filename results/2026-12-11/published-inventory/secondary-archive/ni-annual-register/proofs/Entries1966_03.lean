import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"208", "Registra…", false, []⟩,
  ⟨"209", "Cattle H…", true, ["- supersed…"]⟩,
  ⟨"21", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"210", "Local", true, []⟩,
  ⟨"211", "National…", false, []⟩,
  ⟨"212", "Contract…", false, []⟩,
  ⟨"213", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"214", "National…", true, ["- spent"]⟩,
  ⟨"215", "National…", true, ["- rev. 196…"]⟩,
  ⟨"216", "National…", true, ["- spent"]⟩,
  ⟨"217", "National…", true, ["- rev. 196…"]⟩,
  ⟨"218", "National…", true, ["- rev. 196…"]⟩,
  ⟨"219", "National…", true, ["- spent"]⟩,
  ⟨"22", "Capital …", true, ["- spent"]⟩,
  ⟨"220", "National…", true, ["- spent"]⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"224", "Local", true, []⟩,
  ⟨"225", "Local", true, []⟩,
  ⟨"226", "County C…", true, ["- spent"]⟩,
  ⟨"227", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"228", "Game Pre…", true, ["- expired"]⟩,
  ⟨"229", "Game Pre…", true, ["- expired"]⟩,
  ⟨"23", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"230", "Local", true, []⟩,
  ⟨"231", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"232", "Sunday B…", true, ["- expired"]⟩,
  ⟨"233", "National…", true, ["- spent"]⟩,
  ⟨"234", "National…", true, ["- rev. 196…"]⟩,
  ⟨"235", "National…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Federate…", false, ["Am. - 19…"]⟩,
  ⟨"237", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"238", "National…", true, ["- rev. 197…"]⟩,
  ⟨"239", "Health S…", true, ["- spent"]⟩,
  ⟨"24", "Local", false, []⟩,
  ⟨"240", "Cysticer…", true, ["- rev. 198…"]⟩,
  ⟨"241", "Cysticer…", true, ["- rev. 198…"]⟩,
  ⟨"242", "General …", true, ["- rev. S.I…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .revocationRecorded, .expired, .expired, .revocationRecorded, .local, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

