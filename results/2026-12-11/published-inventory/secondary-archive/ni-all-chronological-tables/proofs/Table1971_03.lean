import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"233", "Planning…", false, []⟩,
  ⟨"234", "Industri…", false, []⟩,
  ⟨"235", "Governme…", false, []⟩,
  ⟨"236", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Cattle I…", false, []⟩,
  ⟨"238", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"239", "Industri…", false, []⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"240", "Industri…", false, []⟩,
  ⟨"241", "Industri…", false, []⟩,
  ⟨"242", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"243", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"244", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"246", "Industri…", false, []⟩,
  ⟨"247", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Foundrie…", true, ["- rev. 199…"]⟩,
  ⟨"249", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"25", "Children…", true, ["- rev. 199…"]⟩,
  ⟨"250", "Medicine…", true, ["- spent"]⟩,
  ⟨"251", "Planning…", false, []⟩,
  ⟨"252", "National…", true, ["- spent"]⟩,
  ⟨"253", "National…", true, ["- rev. 197…"]⟩,
  ⟨"254", "Sheep Im…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Ram Subs…", true, ["- spent"]⟩,
  ⟨"256", "Blackfac…", true, ["- rev. 197…"]⟩,
  ⟨"257", "National…", true, ["- spent"]⟩,
  ⟨"258", "Social S…", false, []⟩,
  ⟨"259", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"26", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"260", "Game Pre…", true, ["- expired"]⟩,
  ⟨"261", "Game Pre…", true, ["- expired"]⟩,
  ⟨"262", "National…", true, ["- spent"]⟩,
  ⟨"263", "National…", true, ["- rev. 197…"]⟩,
  ⟨"264", "Aerated …", false, []⟩,
  ⟨"265", "Agricult…", false, []⟩,
  ⟨"266", "Seeds Ac…", true, ["- spent"]⟩,
  ⟨"267", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"268", "Foyle Ar…", true, ["- spent"]⟩,
  ⟨"269", "Foyle Ar…", false, []⟩,
  ⟨"27", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"270", "Historic…", true, ["- spent"]⟩,
  ⟨"271", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"272", "Ulster C…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["233", "234", "235", "236", "237", "238", "239", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
