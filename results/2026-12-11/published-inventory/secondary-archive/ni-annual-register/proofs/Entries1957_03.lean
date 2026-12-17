import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"208", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"209", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"21", "Bee Pest…", true, ["- rev. 196…"]⟩,
  ⟨"210", "National…", true, ["- rev. 197…"]⟩,
  ⟨"211", "Health S…", true, ["- spent"]⟩,
  ⟨"212", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"213", "Northern…", true, ["- expired"]⟩,
  ⟨"214", "Royal Ul…", false, []⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Local", true, []⟩,
  ⟨"217", "Local", true, []⟩,
  ⟨"218", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"219", "Teachers…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "National…", true, ["- spent"]⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "No Detai…", true, []⟩,
  ⟨"223", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"224", "Poison R…", true, ["- expired"]⟩,
  ⟨"225", "National…", true, ["- spent"]⟩,
  ⟨"226", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"228", "General …", true, ["- rev. 195…"]⟩,
  ⟨"229", "Local", true, []⟩,
  ⟨"23", "Civil Au…", true, ["- spent"]⟩,
  ⟨"230", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"231", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"232", "Local", false, []⟩,
  ⟨"233", "Land Law…", false, ["- rev. 195…"]⟩,
  ⟨"234", "National…", false, ["- rev. 196…"]⟩,
  ⟨"235", "National…", false, ["- spent"]⟩,
  ⟨"236", "National…", false, ["- spent"]⟩,
  ⟨"237", "Increase…", false, []⟩,
  ⟨"238", "Census o…", false, ["- expired"]⟩,
  ⟨"239", "National…", false, ["- rev. 197…"]⟩,
  ⟨"24", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"240", "National…", false, ["- rev. 196…"]⟩,
  ⟨"241", "National…", true, ["- rev. 197…"]⟩,
  ⟨"242", "National…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

