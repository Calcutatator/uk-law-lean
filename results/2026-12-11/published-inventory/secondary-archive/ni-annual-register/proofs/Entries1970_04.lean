import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Local", true, []⟩,
  ⟨"244", "Local", true, []⟩,
  ⟨"245", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"246", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Magee Un…", false, []⟩,
  ⟨"249", "Carbon D…", true, ["- rev. 198…"]⟩,
  ⟨"25", "Roads (S…", false, ["Am.- 197…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"250", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"252", "Local", true, []⟩,
  ⟨"253", "Control …", true, ["- rev. 197…"]⟩,
  ⟨"254", "Ulster S…", false, []⟩,
  ⟨"255", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"256", "Local", true, []⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Health S…", false, []⟩,
  ⟨"259", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"26", "Roads Tr…", true, ["- rev. 197…"]⟩,
  ⟨"260", "Local", true, []⟩,
  ⟨"261", "Medicine…", false, []⟩,
  ⟨"262", "Medicine…", false, []⟩,
  ⟨"263", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"264", "Census o…", true, ["- spent"]⟩,
  ⟨"265", "Roads (T…", true, ["- expired"]⟩,
  ⟨"266", "Public R…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"268", "Health S…", true, ["- spent"]⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Road Tra…", true, ["- spent"]⟩,
  ⟨"270", "National…", true, ["- spent"]⟩,
  ⟨"271", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"272", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"273", "National…", true, ["- rev. 197…"]⟩,
  ⟨"274", "General …", true, ["- rev. SI …"]⟩,
  ⟨"275", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"276", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"277", "Diseases…", true, ["- rev. 197…"]⟩,
  ⟨"278", "Soft Dri…", true, ["- rev. 197…"]⟩,
  ⟨"279", "National…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

