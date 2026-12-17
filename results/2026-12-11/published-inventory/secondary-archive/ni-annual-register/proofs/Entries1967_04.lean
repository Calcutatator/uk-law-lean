import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Housing …", true, ["- spent"]⟩,
  ⟨"244", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"245", "Warble F…", true, ["- spent"]⟩,
  ⟨"246", "Land Dev…", false, []⟩,
  ⟨"247", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Local", true, []⟩,
  ⟨"249", "Roads (S…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"250", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Local Au…", true, ["- spent"]⟩,
  ⟨"252", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"253", "Determin…", true, ["- spent"]⟩,
  ⟨"254", "Electric…", true, ["- spent"]⟩,
  ⟨"255", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"256", "Local", true, []⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Census o…", true, ["- expired"]⟩,
  ⟨"259", "Local", true, []⟩,
  ⟨"26", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"260", "Local", true, []⟩,
  ⟨"261", "Local", true, []⟩,
  ⟨"262", "Belfast …", true, ["- spent"]⟩,
  ⟨"263", "Licence …", true, ["- rev. 197…"]⟩,
  ⟨"264", "Industri…", true, ["- spent"]⟩,
  ⟨"265", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"266", "Carcinog…", false, ["- rev. wit…"]⟩,
  ⟨"267", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"268", "Poisons …", true, ["- spent"]⟩,
  ⟨"269", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"27", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"270", "Poisons …", true, ["- spent"]⟩,
  ⟨"271", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"272", "Foyle Ar…", false, ["Am. - 19…"]⟩,
  ⟨"273", "National…", true, ["- spent"]⟩,
  ⟨"274", "Developm…", true, ["- spent"]⟩,
  ⟨"275", "Registra…", true, ["- rev. 201…"]⟩,
  ⟨"276", "Foyle Ar…", false, []⟩,
  ⟨"277", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"278", "Weights …", false, []⟩,
  ⟨"279", "Health S…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .local, .expired, .local, .revocationRecorded, .local, .local, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

