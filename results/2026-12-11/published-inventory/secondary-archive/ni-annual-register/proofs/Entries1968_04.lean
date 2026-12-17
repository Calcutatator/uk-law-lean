import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"244", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"247", "Hat, Cap…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Youth Em…", true, ["- spent"]⟩,
  ⟨"249", "Colleges…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Annual C…", true, ["- rev. 196…"]⟩,
  ⟨"250", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"251", "Local", true, []⟩,
  ⟨"252", "National…", true, ["- rev. 200…"]⟩,
  ⟨"253", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"254", "Sunday B…", true, ["- expired"]⟩,
  ⟨"255", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"256", "Tourist …", true, ["- rev. 201…"]⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Potato R…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Roads (S…", false, ["Art. 2 a…", "Sch. am.…"]⟩,
  ⟨"26", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"260", "Housing …", true, ["- spent"]⟩,
  ⟨"261", "Night-dr…", true, ["- rev. SI …"]⟩,
  ⟨"262", "Housing …", true, ["- spent"]⟩,
  ⟨"263", "Local", true, []⟩,
  ⟨"264", "Belfast …", true, ["- rev. 199…"]⟩,
  ⟨"265", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"266", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"267", "Road Veh…", false, ["- rev. wit…"]⟩,
  ⟨"268", "Local", true, []⟩,
  ⟨"269", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"27", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"270", "Technica…", true, ["- spent"]⟩,
  ⟨"271", "Housing …", true, ["- spent"]⟩,
  ⟨"272", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"273", "Diseases…", true, ["- rev. SI …"]⟩,
  ⟨"274", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"275", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"276", "Local", true, []⟩,
  ⟨"277", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"278", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"279", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"28", "Family A…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "243" "244" = .lt := by decide +kernel

