import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"244", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"245", "Pig Prod…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"247", "Child Be…", false, []⟩,
  ⟨"248", "Child Be…", false, []⟩,
  ⟨"249", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"25", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"250", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"251", "Maintena…", true, ["- rev. 197…"]⟩,
  ⟨"252", "Solicito…", false, []⟩,
  ⟨"253", "Solicito…", false, []⟩,
  ⟨"254", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Social S…", true, []⟩,
  ⟨"256", "Rabies (…", false, []⟩,
  ⟨"257", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"258", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"259", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"260", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"261", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"262", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"263", "Harbours…", false, []⟩,
  ⟨"264", "Tourist …", false, []⟩,
  ⟨"265", "Industri…", false, []⟩,
  ⟨"266", "Industri…", false, []⟩,
  ⟨"267", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"268", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"270", "Milk Rec…", false, []⟩,
  ⟨"271", "Employme…", false, []⟩,
  ⟨"272", "Social S…", false, ["- rev. 198…"]⟩,
  ⟨"273", "Workmen'…", false, ["- rev. 198…"]⟩,
  ⟨"274", "Medicine…", false, []⟩,
  ⟨"275", "Social S…", false, []⟩,
  ⟨"276", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"277", "Pensions…", false, []⟩,
  ⟨"278", "Pensions…", false, []⟩,
  ⟨"279", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

