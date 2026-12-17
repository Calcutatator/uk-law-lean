import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"244", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"246", "Industri…", false, []⟩,
  ⟨"247", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Foundrie…", true, ["- rev. 199…"]⟩,
  ⟨"249", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"25", "Children…", true, ["- rev. 199…"]⟩,
  ⟨"250", "Medicine…", true, ["- spent"]⟩,
  ⟨"251", "Planning…", false, []⟩,
  ⟨"252", "National…", true, ["- spent"]⟩,
  ⟨"253", "National…", true, ["- rev. 197…"]⟩,
  ⟨"254", "Sheep Im…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Ram Subs…", true, ["- spent"]⟩,
  ⟨"256", "Blackfac…", true, ["- rev. 197…"]⟩,
  ⟨"257", "National…", true, ["- spent"]⟩,
  ⟨"258", "Social S…", false, []⟩,
  ⟨"259", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"26", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"260", "Game Pre…", true, ["- expired"]⟩,
  ⟨"261", "Game Pre…", true, ["- expired"]⟩,
  ⟨"262", "National…", true, ["- spent"]⟩,
  ⟨"263", "National…", true, ["- rev. 197…"]⟩,
  ⟨"264", "Aerated …", false, []⟩,
  ⟨"265", "Agricult…", false, []⟩,
  ⟨"266", "Seeds Ac…", true, ["- spent"]⟩,
  ⟨"267", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"268", "Foyle Ar…", true, ["- spent"]⟩,
  ⟨"269", "Foyle Ar…", false, []⟩,
  ⟨"27", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"270", "Historic…", true, ["- spent"]⟩,
  ⟨"271", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"272", "Ulster C…", true, ["- rev. 197…"]⟩,
  ⟨"273", "Aerated …", false, []⟩,
  ⟨"274", "Conveyan…", true, ["- rev. 200…"]⟩,
  ⟨"275", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"276", "Planning…", true, ["- rev. 197…"]⟩,
  ⟨"277", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"278", "Leasehol…", false, []⟩,
  ⟨"279", "Teachers…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .expired, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

