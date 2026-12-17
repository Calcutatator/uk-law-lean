import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"242", "General …", true, ["- rev. S.I…"]⟩,
  ⟨"243", "Colourin…", true, ["- rev. 197…"]⟩,
  ⟨"244", "Local", true, []⟩,
  ⟨"245", "Royal Ul…", false, []⟩,
  ⟨"246", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"247", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"248", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"249", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Ulster S…", false, []⟩,
  ⟨"250", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"252", "Stock Tr…", true, ["- rev. 197…"]⟩,
  ⟨"253", "National…", false, []⟩,
  ⟨"254", "National…", false, []⟩,
  ⟨"255", "Ulster S…", false, []⟩,
  ⟨"256", "Tourist …", true, ["- rev. 201…"]⟩,
  ⟨"257", "County C…", false, ["Rule 8 a…"]⟩,
  ⟨"258", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Housing …", true, ["- spent"]⟩,
  ⟨"26", "Road Tra…", false, []⟩,
  ⟨"260", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"261", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Private …", false, ["- rev. wit…"]⟩,
  ⟨"263", "Agricult…", true, ["- spent"]⟩,
  ⟨"264", "Petty Se…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["220", "222", "223", "226", "227", "23", "231", "233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
