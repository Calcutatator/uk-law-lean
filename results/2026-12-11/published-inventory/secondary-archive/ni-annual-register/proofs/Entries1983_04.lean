import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"244", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"245", "Not prin…", true, []⟩,
  ⟨"246", "Local", true, []⟩,
  ⟨"247", "Suppleme…", false, ["Reg. 3 r…"]⟩,
  ⟨"248", "Prison R…", true, ["- rev. 199…"]⟩,
  ⟨"249", "Young Of…", true, ["- rev. 199…"]⟩,
  ⟨"25", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"250", "Industri…", false, []⟩,
  ⟨"251", "Not prin…", true, []⟩,
  ⟨"252", "Roads (C…", false, ["Order am…", "Sch. rev…"]⟩,
  ⟨"253", "Local", true, []⟩,
  ⟨"254", "Local", true, []⟩,
  ⟨"255", "Control …", false, []⟩,
  ⟨"256", "Not prin…", true, []⟩,
  ⟨"257", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"258", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Not prin…", true, []⟩,
  ⟨"26", "Condense…", true, ["- rev. 200…"]⟩,
  ⟨"260", "Social S…", false, ["- rev. 198…"]⟩,
  ⟨"261", "Not prin…", true, []⟩,
  ⟨"262", "Local", true, []⟩,
  ⟨"263", "Protecte…", false, []⟩,
  ⟨"264", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"265", "Sweetene…", true, ["- rev. 199…"]⟩,
  ⟨"266", "Rent (Fo…", true, ["- rev. 200…"]⟩,
  ⟨"267", "Rent Boo…", true, ["- rev. 200…"]⟩,
  ⟨"268", "Housing …", false, []⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Rates (R…", true, ["- expired"]⟩,
  ⟨"270", "Supreme …", false, []⟩,
  ⟨"271", "Local", true, []⟩,
  ⟨"272", "Local", true, []⟩,
  ⟨"273", "Local", true, []⟩,
  ⟨"274", "Local", true, []⟩,
  ⟨"275", "Local", true, []⟩,
  ⟨"276", "Housing …", false, []⟩,
  ⟨"277", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Not prin…", true, []⟩,
  ⟨"279", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .expired, .noClassifiedEnding, .local, .local, .local, .local, .local, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .local] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

