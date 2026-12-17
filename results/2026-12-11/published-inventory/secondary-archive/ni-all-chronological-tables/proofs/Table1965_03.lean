import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"245", "Ministri…", false, []⟩,
  ⟨"246", "Contract…", false, []⟩,
  ⟨"247", "Local", true, []⟩,
  ⟨"248", "Contract…", false, []⟩,
  ⟨"249", "Notifica…", false, []⟩,
  ⟨"25", "Wages Co…", false, []⟩,
  ⟨"250", "Contract…", false, []⟩,
  ⟨"251", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"252", "Housing …", true, ["- spent"]⟩,
  ⟨"253", "Sunday B…", true, ["- expired"]⟩,
  ⟨"254", "Poultry …", true, ["- spent"]⟩,
  ⟨"255", "Industri…", true, ["- rev. 196…"]⟩,
  ⟨"256", "Herbage …", true, ["- spent"]⟩,
  ⟨"257", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"258", "Local", true, []⟩,
  ⟨"259", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"26", "Poisons …", true, ["- spent"]⟩,
  ⟨"260", "Poor Per…", true, ["- spent"]⟩,
  ⟨"261", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"262", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"263", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"264", "Local", true, []⟩,
  ⟨"265", "Local", true, []⟩,
  ⟨"266", "Local", true, []⟩,
  ⟨"267", "Industri…", true, ["- rev. 196…"]⟩,
  ⟨"268", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"270", "Local", true, []⟩,
  ⟨"271", "Local", true, []⟩,
  ⟨"272", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"273", "Spring T…", true, ["- spent"]⟩,
  ⟨"274", "Docks (T…", true, ["- rev. 198…"]⟩,
  ⟨"275", "Washing …", true, ["- rev. 199…"]⟩,
  ⟨"276", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"277", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"278", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"279", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"28", "Welfare …", true, ["- spent"]⟩,
  ⟨"280", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"281", "Local", true, []⟩,
  ⟨"282", "Local", true, []⟩,
  ⟨"283", "County C…", false, []⟩,
  ⟨"284", "Land Dev…", false, ["Am.- 196…"]⟩,
  ⟨"285", "Land Dev…", false, []⟩,
  ⟨"286", "Roads (S…", false, ["Am.- 196…", "Sch. 3 i…"]⟩,
  ⟨"287", "Housing …", true, ["- spent"]⟩,
  ⟨"288", "Children…", true, ["- rev. 196…"]⟩,
  ⟨"289", "Housing …", true, ["- expired"]⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"30", "Dangerou…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["245", "246", "248", "249", "25", "250", "251", "252", "254", "255", "256", "257", "259", "26", "260", "261", "262", "263", "267", "268", "27", "272", "273", "274", "275", "276", "277", "278", "279", "28", "280", "283", "284", "285", "286", "287", "288", "289", "3", "30"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent] := by decide +kernel
