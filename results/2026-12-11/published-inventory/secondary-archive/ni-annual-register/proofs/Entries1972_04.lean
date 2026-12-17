import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Belfast …", true, ["- spent"]⟩,
  ⟨"244", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"247", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Friendly…", false, ["Am.-1975…", "Sch. 2 a…"]⟩,
  ⟨"249", "Local", true, []⟩,
  ⟨"25", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"250", "Local", true, []⟩,
  ⟨"251", "Local", true, []⟩,
  ⟨"252", "Ministri…", false, []⟩,
  ⟨"253", "Ministri…", false, []⟩,
  ⟨"254", "Coroners…", false, []⟩,
  ⟨"255", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"256", "Aid to I…", false, ["- rev. wit…"]⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Local", true, []⟩,
  ⟨"259", "Local", true, []⟩,
  ⟨"26", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"260", "Local", true, []⟩,
  ⟨"261", "Local", true, []⟩,
  ⟨"262", "Local", true, []⟩,
  ⟨"263", "Pensions…", false, ["Am. - SI…"]⟩,
  ⟨"264", "Pensions…", false, []⟩,
  ⟨"265", "Increase…", false, []⟩,
  ⟨"266", "Royal Ul…", false, ["- rev. 197…"]⟩,
  ⟨"267", "Pensions…", false, ["- rev. 198…"]⟩,
  ⟨"268", "Livestoc…", false, []⟩,
  ⟨"269", "Road Tra…", false, ["- rev. 197…"]⟩,
  ⟨"27", "Judgemen…", true, ["- spent"]⟩,
  ⟨"270", "Medicine…", false, []⟩,
  ⟨"271", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"272", "Local", true, []⟩,
  ⟨"273", "Local", true, []⟩,
  ⟨"274", "Local", true, []⟩,
  ⟨"275", "Bread an…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"277", "Companie…", false, ["Am. with…"]⟩,
  ⟨"278", "Weights …", false, ["Reg. 3 r…"]⟩,
  ⟨"279", "Institut…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

