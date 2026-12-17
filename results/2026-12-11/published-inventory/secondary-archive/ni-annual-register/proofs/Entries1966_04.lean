import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"264", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"265", "Private …", false, []⟩,
  ⟨"266", "Warble F…", true, ["- expired"]⟩,
  ⟨"267", "Local", true, []⟩,
  ⟨"268", "Northern…", true, ["- expired"]⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Bacon Cu…", false, ["Am. - 19…"]⟩,
  ⟨"270", "Ulster S…", false, []⟩,
  ⟨"271", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"272", "Redundan…", true, ["- rev. 196…"]⟩,
  ⟨"273", "Industri…", false, []⟩,
  ⟨"274", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"275", "Industri…", true, ["- spent"]⟩,
  ⟨"276", "County C…", false, ["Am. - 19…", "Rule 1 a…", "Sch. am.…"]⟩,
  ⟨"277", "Magistra…", false, ["Am.- 197…", "Rule 1 a…", "Sch. am.…"]⟩,
  ⟨"278", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Housing …", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .expired, .local, .expired, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

