import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"233", "Youth Em…", true, ["- spent"]⟩,
  ⟨"234", "Local", true, []⟩,
  ⟨"235", "Engineer…", true, ["- rev. 199…"]⟩,
  ⟨"236", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"237", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"238", "Census o…", true, ["- expired"]⟩,
  ⟨"239", "National…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Salmon R…", true, ["- rev. 196…"]⟩,
  ⟨"240", "National…", true, ["- rev. 197…"]⟩,
  ⟨"241", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"242", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"243", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"244", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"247", "Hat, Cap…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Youth Em…", true, ["- spent"]⟩,
  ⟨"249", "Colleges…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Annual C…", true, ["- rev. 196…"]⟩,
  ⟨"250", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"251", "Local", true, []⟩,
  ⟨"252", "National…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"254", "Sunday B…", true, ["- expired"]⟩,
  ⟨"255", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"256", "Tourist …", true, ["- rev. 201…"]⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Potato R…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Roads (S…", false, ["Art. 2 a…", "Sch. am.…"]⟩,
  ⟨"26", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"260", "Housing …", true, ["- spent"]⟩,
  ⟨"261", "Night-dr…", true, ["- rev. SI …"]⟩,
  ⟨"262", "Housing …", true, ["- spent"]⟩,
  ⟨"263", "Local", true, []⟩,
  ⟨"264", "Belfast …", true, ["- rev. 199…"]⟩,
  ⟨"265", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"266", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"267", "Road Veh…", false, ["- rev. wit…"]⟩,
  ⟨"268", "Local", true, []⟩,
  ⟨"269", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"27", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"270", "Technica…", true, ["- spent"]⟩,
  ⟨"271", "Housing …", true, ["- spent"]⟩,
  ⟨"272", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"273", "Diseases…", true, ["- rev. SI …"]⟩,
  ⟨"274", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"275", "Artifici…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["233", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250", "252", "253", "255", "256", "258", "259", "26", "260", "261", "262", "265", "266", "267", "269", "27", "270", "271", "272", "273", "274", "275"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
