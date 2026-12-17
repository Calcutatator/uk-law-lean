import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"208", "Lead in …", true, ["- rev. 197…"]⟩,
  ⟨"209", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"21", "Northern…", true, ["- spent"]⟩,
  ⟨"210", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"211", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"212", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"214", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"215", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"216", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"217", "Housing …", true, ["- spent"]⟩,
  ⟨"218", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"219", "National…", false, []⟩,
  ⟨"22", "Health S…", true, ["- spent"]⟩,
  ⟨"220", "Family A…", false, []⟩,
  ⟨"221", "National…", true, ["- rev. 197…"]⟩,
  ⟨"222", "National…", true, ["- spent"]⟩,
  ⟨"223", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"224", "National…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"225", "Northern…", true, ["- expired"]⟩,
  ⟨"226", "Local", true, []⟩,
  ⟨"227", "Agricult…", true, ["- spent"]⟩,
  ⟨"228", "Agricult…", true, ["- spent"]⟩,
  ⟨"229", "Census o…", true, ["- expired"]⟩,
  ⟨"23", "National…", true, ["- rev. 196…"]⟩,
  ⟨"230", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"231", "Sunday B…", true, ["- expired"]⟩,
  ⟨"232", "Local", true, []⟩,
  ⟨"233", "Local", true, []⟩,
  ⟨"234", "Spring T…", true, ["- rev. 199…"]⟩,
  ⟨"235", "Spring T…", true, ["- expired"]⟩,
  ⟨"236", "Small Gr…", false, []⟩,
  ⟨"237", "Housing …", true, ["- spent"]⟩,
  ⟨"238", "Poison L…", true, ["- spent"]⟩,
  ⟨"239", "No Recor…", true, []⟩,
  ⟨"24", "National…", true, ["- rev. 196…"]⟩,
  ⟨"240", "Poison (…", true, ["- expired"]⟩,
  ⟨"241", "National…", true, ["- spent"]⟩,
  ⟨"242", "Electora…", true, ["- supersed…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .expired, .local, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .expired, .local, .local, .revocationRecorded, .expired, .noClassifiedEnding, .spent, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .expired, .spent, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

