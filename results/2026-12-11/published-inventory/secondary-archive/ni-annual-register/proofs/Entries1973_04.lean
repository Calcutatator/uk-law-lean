import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Industri…", false, []⟩,
  ⟨"244", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Industri…", false, []⟩,
  ⟨"246", "Industri…", false, []⟩,
  ⟨"247", "Police A…", false, []⟩,
  ⟨"248", "Royal Ul…", false, ["- rev. wit…"]⟩,
  ⟨"249", "Order re…", false, ["Art. 25 …"]⟩,
  ⟨"25", "Industri…", false, []⟩,
  ⟨"250", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"252", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"253", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"254", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Industri…", false, []⟩,
  ⟨"256", "Transfer…", false, ["Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"257", "Industri…", false, ["- rev. 199…"]⟩,
  ⟨"258", "Industri…", false, ["- rev. 199…"]⟩,
  ⟨"259", "Health S…", false, []⟩,
  ⟨"26", "Local Go…", false, []⟩,
  ⟨"260", "Pharmace…", false, []⟩,
  ⟨"261", "National…", true, ["- spent"]⟩,
  ⟨"262", "Industri…", false, []⟩,
  ⟨"263", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"264", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"265", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"266", "Wart Dis…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Health S…", false, []⟩,
  ⟨"268", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"269", "National…", true, ["- spent"]⟩,
  ⟨"27", "Local", false, []⟩,
  ⟨"270", "Schedule…", true, ["- rev. SI …"]⟩,
  ⟨"271", "National…", true, ["- spent"]⟩,
  ⟨"272", "Local Go…", false, []⟩,
  ⟨"273", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"274", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"275", "No Detai…", true, []⟩,
  ⟨"276", "Local", true, []⟩,
  ⟨"277", "Local", true, []⟩,
  ⟨"278", "Local Go…", false, []⟩,
  ⟨"279", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .noClassifiedEnding, .local] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

