import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"273", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"274", "Electric…", false, []⟩,
  ⟨"275", "Trade Sc…", true, ["- spent"]⟩,
  ⟨"276", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"277", "Road Veh…", false, ["- rev. wit…"]⟩,
  ⟨"278", "Adoption…", false, []⟩,
  ⟨"279", "County C…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

