import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"229", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"230", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"232", "New Town…", false, []⟩,
  ⟨"233", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"234", "National…", true, ["- spent"]⟩,
  ⟨"235", "National…", true, ["- spent"]⟩,
  ⟨"236", "Industri…", false, []⟩,
  ⟨"237", "No Detai…", true, []⟩,
  ⟨"238", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"239", "National…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"240", "Local", true, []⟩,
  ⟨"241", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"242", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"243", "Housing …", true, ["- spent"]⟩,
  ⟨"244", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"245", "Warble F…", true, ["- spent"]⟩,
  ⟨"246", "Land Dev…", false, []⟩,
  ⟨"247", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Local", true, []⟩,
  ⟨"249", "Roads (S…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"250", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Local Au…", true, ["- spent"]⟩,
  ⟨"252", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"253", "Determin…", true, ["- spent"]⟩,
  ⟨"254", "Electric…", true, ["- spent"]⟩,
  ⟨"255", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"256", "Local", true, []⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Census o…", true, ["- expired"]⟩,
  ⟨"259", "Local", true, []⟩,
  ⟨"26", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"260", "Local", true, []⟩,
  ⟨"261", "Local", true, []⟩,
  ⟨"262", "Belfast …", true, ["- spent"]⟩,
  ⟨"263", "Licence …", true, ["- rev. 197…"]⟩,
  ⟨"264", "Industri…", true, ["- spent"]⟩,
  ⟨"265", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"266", "Carcinog…", false, ["- rev. wit…"]⟩,
  ⟨"267", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"268", "Poisons …", true, ["- spent"]⟩,
  ⟨"269", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"27", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"270", "Poisons …", true, ["- spent"]⟩,
  ⟨"271", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"272", "Foyle Ar…", false, ["Am. - 19…"]⟩,
  ⟨"273", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["229", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "241", "242", "243", "244", "245", "246", "247", "249", "250", "251", "252", "253", "254", "255", "258", "26", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .spent] := by decide +kernel
