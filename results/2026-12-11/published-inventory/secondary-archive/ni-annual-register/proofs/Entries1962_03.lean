import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"208", "Transit …", false, ["Am. - 19…"]⟩,
  ⟨"209", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"21", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"210", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"211", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"214", "Local", true, []⟩,
  ⟨"215", "Northern…", true, ["- expired"]⟩,
  ⟨"216", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"217", "Housing …", true, ["- spent"]⟩,
  ⟨"218", "Family A…", true, ["- rev. 199…"]⟩,
  ⟨"219", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"22", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"220", "Sunday B…", true, ["- expired"]⟩,
  ⟨"221", "Increase…", false, []⟩,
  ⟨"222", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"223", "Brucello…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Milk (Am…", true, ["- rev. 196…"]⟩,
  ⟨"225", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"226", "Housing …", true, ["- spent"]⟩,
  ⟨"227", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"228", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"229", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"23", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"230", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"231", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"232", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Mental H…", false, []⟩,
  ⟨"234", "Spring T…", true, ["- expired"]⟩,
  ⟨"235", "Housing …", true, ["- expired"]⟩,
  ⟨"236", "Local", true, []⟩,
  ⟨"237", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"238", "Housing …", true, ["- spent"]⟩,
  ⟨"239", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"24", "Foyle Fi…", false, []⟩,
  ⟨"240", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"241", "Radioact…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Radioact…", false, ["Art. 2 a…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .expired, .local, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

