import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"242", "Electora…", true, ["- supersed…"]⟩,
  ⟨"243", "Housing …", true, ["- spent"]⟩,
  ⟨"244", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"245", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Mental H…", false, []⟩,
  ⟨"247", "Local", true, []⟩,
  ⟨"248", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"249", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"25", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"250", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"251", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"252", "Youth Em…", true, ["- rev. 196…"]⟩,
  ⟨"253", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"254", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"255", "Capital …", true, ["- spent"]⟩,
  ⟨"256", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"257", "Housing …", true, ["- expired"]⟩,
  ⟨"258", "Housing …", true, ["- spent"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Diseases…", true, ["- spent"]⟩,
  ⟨"28", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"29", "No Recor…", true, []⟩,
  ⟨"3", "National…", true, ["- spent"]⟩,
  ⟨"30", "Importat…", true, ["- expired"]⟩,
  ⟨"31", "Condense…", true, ["- rev. 197…"]⟩,
  ⟨"32", "Bee Pest…", true, ["- spent"]⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "O. appoi…", false, []⟩,
  ⟨"35", "Flour (C…", true, ["- rev. 196…"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Weights …", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["227", "228", "229", "23", "230", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "27", "28", "29", "3", "31", "32", "34", "35", "38"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .spent, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .expired, .spent, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
