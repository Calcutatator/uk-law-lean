import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "Further …", true, ["- rev. 197…"]⟩,
  ⟨"211", "Companie…", false, []⟩,
  ⟨"212", "County a…", true, ["- spent"]⟩,
  ⟨"213", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"214", "Northern…", true, ["- expired"]⟩,
  ⟨"215", "Slaughte…", false, []⟩,
  ⟨"216", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"217", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"218", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"219", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "4.5% Uls…", false, ["- rev. wit…"]⟩,
  ⟨"221", "Radioact…", true, ["- rev. 199…"]⟩,
  ⟨"222", "Radioact…", false, ["- rev. 201…", "Art. 3 a…"]⟩,
  ⟨"223", "Local", true, []⟩,
  ⟨"224", "Wild Bir…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"226", "Superann…", false, []⟩,
  ⟨"227", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"228", "Census o…", true, ["- expired"]⟩,
  ⟨"229", "Sunday B…", true, ["- expired"]⟩,
  ⟨"23", "Roads (S…", false, ["Am.- 196…"]⟩,
  ⟨"230", "Marketin…", true, ["- spent"]⟩,
  ⟨"231", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"232", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Motorway…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Coypus O…", false, []⟩,
  ⟨"235", "Armagh a…", true, ["- spent"]⟩,
  ⟨"236", "National…", true, ["- rev. 196…"]⟩,
  ⟨"237", "National…", true, ["- rev. 196…"]⟩,
  ⟨"238", "Housing …", true, ["- spent"]⟩,
  ⟨"239", "Spring T…", true, ["- expired"]⟩,
  ⟨"24", "Housing …", true, ["- spent"]⟩,
  ⟨"240", "Ulster T…", false, []⟩,
  ⟨"241", "National…", false, []⟩,
  ⟨"242", "Capital …", true, ["- spent"]⟩,
  ⟨"243", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .local] := by decide +kernel

example : compare "207" "208" = .lt := by decide +kernel

