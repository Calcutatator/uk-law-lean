import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"208", "Housing …", false, []⟩,
  ⟨"209", "Housing …", false, []⟩,
  ⟨"21", "Industri…", false, []⟩,
  ⟨"210", "Road Fre…", false, ["Am.- 198…", "Reg. 5 s…"]⟩,
  ⟨"211", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"212", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"213", "Salaries…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"215", "Warrenpo…", false, []⟩,
  ⟨"216", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"217", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"218", "National…", true, ["- rev. 197…"]⟩,
  ⟨"219", "Payments…", true, ["- spent"]⟩,
  ⟨"22", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"220", "Institut…", true, ["- spent"]⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "National…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Ware Pot…", false, []⟩,
  ⟨"224", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"226", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"227", "Local", true, []⟩,
  ⟨"228", "Teachers…", true, ["- spent"]⟩,
  ⟨"229", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"23", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"230", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"231", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"232", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Misuse o…", false, []⟩,
  ⟨"234", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"235", "Universi…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Housing …", false, []⟩,
  ⟨"238", "Local", true, []⟩,
  ⟨"239", "Departme…", false, []⟩,
  ⟨"24", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Medicine…", false, []⟩,
  ⟨"241", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"242", "Health a…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

