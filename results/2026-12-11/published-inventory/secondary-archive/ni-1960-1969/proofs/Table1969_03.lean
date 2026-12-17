import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"231", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"232", "National…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Meat (St…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Local", true, []⟩,
  ⟨"235", "Teachers…", true, ["- spent"]⟩,
  ⟨"236", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Roads (S…", false, []⟩,
  ⟨"238", "Industri…", false, []⟩,
  ⟨"239", "Industri…", false, []⟩,
  ⟨"24", "Londonde…", false, []⟩,
  ⟨"240", "Local", true, []⟩,
  ⟨"241", "Insuranc…", true, ["- spent"]⟩,
  ⟨"242", "Insuranc…", true, ["- rev. 198…"]⟩,
  ⟨"243", "Local", true, []⟩,
  ⟨"244", "Training…", true, ["- spent"]⟩,
  ⟨"245", "Housing …", true, ["- spent"]⟩,
  ⟨"246", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"247", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"248", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"249", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"250", "Roads (S…", false, ["Am.- 197…", "Sch. 2 r…"]⟩,
  ⟨"251", "Industri…", false, []⟩,
  ⟨"252", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"253", "Local", true, []⟩,
  ⟨"254", "National…", true, ["- spent"]⟩,
  ⟨"255", "National…", true, ["- spent"]⟩,
  ⟨"256", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"257", "National…", true, ["- spent"]⟩,
  ⟨"258", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"259", "Marketin…", true, ["- rev. 197…"]⟩,
  ⟨"26", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"260", "7% Ulste…", true, ["- spent"]⟩,
  ⟨"261", "Local", true, []⟩,
  ⟨"262", "Local", true, []⟩,
  ⟨"263", "National…", true, ["- spent"]⟩,
  ⟨"264", "Industri…", false, []⟩,
  ⟨"265", "Industri…", false, []⟩,
  ⟨"266", "Industri…", false, []⟩,
  ⟨"267", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"268", "Civil Au…", true, ["- spent"]⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Office a…", false, ["- rev. wit…"]⟩,
  ⟨"270", "Electora…", true, ["- spent"]⟩,
  ⟨"271", "Census o…", true, ["- spent"]⟩,
  ⟨"272", "Orchard …", true, ["- spent"]⟩,
  ⟨"273", "Motor Ve…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["231", "232", "233", "235", "236", "237", "238", "239", "24", "241", "242", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "254", "255", "256", "257", "258", "259", "26", "260", "263", "264", "265", "266", "267", "268", "27", "270", "271", "272", "273"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded] := by decide +kernel
