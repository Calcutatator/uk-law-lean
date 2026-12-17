import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"208", "Forest R…", true, ["- rev. 197…"]⟩,
  ⟨"209", "Seeds (A…", false, []⟩,
  ⟨"21", "Marketin…", false, ["Art. 3 a…", "Art. 5 s…", "Sch. add…"]⟩,
  ⟨"210", "Health a…", false, []⟩,
  ⟨"211", "Local Go…", false, ["Sch. am.…"]⟩,
  ⟨"212", "European…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Housing …", false, []⟩,
  ⟨"214", "Housing …", false, []⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"217", "Local", true, []⟩,
  ⟨"218", "Local", true, []⟩,
  ⟨"219", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"22", "Eggs (Fe…", true, ["- rev. 198…"]⟩,
  ⟨"220", "Local", true, []⟩,
  ⟨"221", "Births, …", true, ["- rev. 197…"]⟩,
  ⟨"222", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"226", "National…", false, ["Am. - 19…"]⟩,
  ⟨"227", "Local Go…", false, ["Am. - 19…"]⟩,
  ⟨"228", "Road Veh…", false, ["- rev. wit…"]⟩,
  ⟨"229", "Local", true, []⟩,
  ⟨"23", "European…", true, ["- rev. 198…"]⟩,
  ⟨"230", "Local", true, []⟩,
  ⟨"231", "Roads (S…", false, ["Am. - 19…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"232", "Vegetabl…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"234", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"235", "Electora…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"238", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"239", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"240", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"241", "Planning…", true, ["- spent"]⟩,
  ⟨"242", "Local Go…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

