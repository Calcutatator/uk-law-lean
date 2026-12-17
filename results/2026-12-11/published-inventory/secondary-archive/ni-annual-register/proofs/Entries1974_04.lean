import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"244", "Live Sto…", false, []⟩,
  ⟨"245", "Poisons …", true, ["- spent"]⟩,
  ⟨"246", "Poisons …", true, ["- rev. 198…"]⟩,
  ⟨"247", "Emergenc…", true, ["- spent"]⟩,
  ⟨"248", "Health S…", false, ["Reg. 14 …"]⟩,
  ⟨"249", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"250", "Insuranc…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Insuranc…", true, ["- rev. 198…"]⟩,
  ⟨"252", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"253", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"254", "Roads (S…", false, []⟩,
  ⟨"255", "Statutor…", true, ["- spent"]⟩,
  ⟨"256", "Misuse o…", false, []⟩,
  ⟨"257", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"258", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"259", "Pensions…", false, []⟩,
  ⟨"26", "Retail B…", true, ["- rev. 198…"]⟩,
  ⟨"260", "Wild Bir…", false, []⟩,
  ⟨"261", "Local", true, []⟩,
  ⟨"262", "Local", true, []⟩,
  ⟨"263", "Limited …", false, []⟩,
  ⟨"264", "Pensions…", false, []⟩,
  ⟨"265", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"266", "Stock Tr…", false, []⟩,
  ⟨"267", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"268", "Road Hau…", true, ["- rev. 198…"]⟩,
  ⟨"269", "Laundry …", true, ["- rev. 198…"]⟩,
  ⟨"27", "Motor Fu…", false, []⟩,
  ⟨"270", "Laundry …", true, ["- rev. 198…"]⟩,
  ⟨"271", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"272", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"273", "Housing …", false, []⟩,
  ⟨"274", "Housing …", false, []⟩,
  ⟨"275", "Smoke Co…", false, ["- rev with…"]⟩,
  ⟨"276", "Gas (Met…", true, ["- rev. 197…"]⟩,
  ⟨"277", "Pensions…", false, []⟩,
  ⟨"278", "Fox Dest…", false, []⟩,
  ⟨"279", "Pensions…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

