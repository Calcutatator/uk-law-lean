import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Legal Ai…", false, []⟩,
  ⟨"244", "Legal Ai…", false, ["- rev. wit…"]⟩,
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
  ⟨"279", "Teachers…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .local, .local, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

