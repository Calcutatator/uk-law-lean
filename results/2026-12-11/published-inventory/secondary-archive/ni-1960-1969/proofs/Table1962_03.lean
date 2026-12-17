import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"242", "Radioact…", false, ["Art. 2 a…"]⟩,
  ⟨"243", "Radioact…", true, ["- rev. 196…"]⟩,
  ⟨"244", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"245", "Radioact…", true, ["- rev. 196…"]⟩,
  ⟨"246", "Radioact…", false, []⟩,
  ⟨"247", "Radioact…", false, ["- rev. 196…"]⟩,
  ⟨"248", "Radioact…", false, ["Art. 4 a…"]⟩,
  ⟨"249", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"25", "Importat…", true, ["- spent"]⟩,
  ⟨"250", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"251", "Radioact…", true, ["- rev. 198…"]⟩,
  ⟨"252", "Public H…", true, ["- spent"]⟩,
  ⟨"253", "Local", true, []⟩,
  ⟨"254", "Local", true, []⟩,
  ⟨"26", "Ram Subs…", false, ["- rev. wit…"]⟩,
  ⟨"27", "Family A…", true, ["- spent"]⟩,
  ⟨"28", "Teachers…", false, []⟩,
  ⟨"29", "National…", true, ["- rev. 196…"]⟩,
  ⟨"3", "Nurses a…", true, ["- spent"]⟩,
  ⟨"30", "National…", true, ["- rev. 196…"]⟩,
  ⟨"31", "National…", true, ["- spent"]⟩,
  ⟨"32", "National…", true, ["- rev. 197…"]⟩,
  ⟨"33", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"34", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"35", "National…", true, ["- spent"]⟩,
  ⟨"36", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Local", false, []⟩,
  ⟨"4", "Poultry …", false, ["- rev. wit…"]⟩,
  ⟨"40", "Public H…", false, []⟩,
  ⟨"41", "Coroners…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local Go…", false, ["Am. - 19…"]⟩,
  ⟨"43", "Ministri…", false, []⟩,
  ⟨"44", "Roads (S…", true, ["- spent"]⟩,
  ⟨"45", "Health S…", true, ["- spent"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Mental H…", true, ["- spent"]⟩,
  ⟨"48", "Aid to I…", true, ["- rev. 196…"]⟩,
  ⟨"49", "Training…", true, ["- expired"]⟩,
  ⟨"5", "Educatio…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["232", "233", "234", "235", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "250", "251", "252", "26", "27", "28", "31", "32", "33", "34", "35", "36", "4", "41", "42", "43", "44", "45", "47", "48", "49", "5"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .expired, .expired, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded] := by decide +kernel
