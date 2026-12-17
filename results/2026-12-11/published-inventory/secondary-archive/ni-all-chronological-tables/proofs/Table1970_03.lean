import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"223", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"224", "Friendly…", false, []⟩,
  ⟨"225", "Industri…", false, []⟩,
  ⟨"226", "Local", true, []⟩,
  ⟨"227", "Local", true, []⟩,
  ⟨"228", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"229", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"23", "Family A…", true, ["- spent"]⟩,
  ⟨"230", "Industri…", false, []⟩,
  ⟨"231", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"232", "National…", false, []⟩,
  ⟨"233", "National…", false, []⟩,
  ⟨"234", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"235", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"237", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"238", "Developm…", false, []⟩,
  ⟨"239", "Schedule…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Sheep Sc…", false, ["Am. - 19…", "Art. 3 a…", "Arts. 11…", "Art. 13 …", "Arts. 14…", "Art. 17 …", "Sch. am.…"]⟩,
  ⟨"241", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"242", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"243", "Local", true, []⟩,
  ⟨"244", "Local", true, []⟩,
  ⟨"245", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"246", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Magee Un…", false, []⟩,
  ⟨"249", "Carbon D…", true, ["- rev. 198…"]⟩,
  ⟨"25", "Roads (S…", false, ["Am.- 197…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"250", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"252", "Local", true, []⟩,
  ⟨"253", "Control …", true, ["- rev. 197…"]⟩,
  ⟨"254", "Ulster S…", false, []⟩,
  ⟨"255", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"256", "Local", true, []⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Health S…", false, []⟩,
  ⟨"259", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"26", "Roads Tr…", true, ["- rev. 197…"]⟩,
  ⟨"260", "Local", true, []⟩,
  ⟨"261", "Medicine…", false, []⟩,
  ⟨"262", "Medicine…", false, []⟩,
  ⟨"263", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"264", "Census o…", true, ["- spent"]⟩,
  ⟨"265", "Roads (T…", true, ["- expired"]⟩,
  ⟨"266", "Public R…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"268", "Health S…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["223", "224", "225", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "245", "246", "247", "248", "249", "25", "250", "251", "253", "254", "255", "258", "259", "26", "263", "264", "265", "266", "267", "268"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
