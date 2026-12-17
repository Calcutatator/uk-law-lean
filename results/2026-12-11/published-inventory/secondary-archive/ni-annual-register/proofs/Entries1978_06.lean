import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"316", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"317", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"318", "Local", true, []⟩,
  ⟨"319", "Motor Ha…", false, []⟩,
  ⟨"32", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"320", "Retail B…", true, ["- rev. 198…"]⟩,
  ⟨"321", "Artifici…", false, []⟩,
  ⟨"322", "Babies' …", true, ["- rev. SI …"]⟩,
  ⟨"323", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"324", "Health S…", false, ["Am. - 19…"]⟩,
  ⟨"325", "Coroners…", false, []⟩,
  ⟨"326", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"327", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"328", "Local", true, []⟩,
  ⟨"329", "Perambul…", false, ["rev. in …"]⟩,
  ⟨"33", "Agricult…", false, []⟩,
  ⟨"330", "Local", true, []⟩,
  ⟨"331", "Companie…", true, ["- spent"]⟩,
  ⟨"332", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"333", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"334", "Educatio…", true, ["- rev. 198…"]⟩,
  ⟨"335", "Homes In…", true, ["- rev. 197…"]⟩,
  ⟨"336", "Prison R…", true, ["- rev. 198…"]⟩,
  ⟨"337", "Legal Ad…", false, []⟩,
  ⟨"338", "Legal Ad…", false, []⟩,
  ⟨"339", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"340", "Remand (…", false, []⟩,
  ⟨"341", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"342", "Cosmetic…", true, ["- rev. SI …"]⟩,
  ⟨"343", "Local", true, []⟩,
  ⟨"344", "Local", true, []⟩,
  ⟨"345", "Local", true, []⟩,
  ⟨"346", "Royal Ul…", false, ["Pt. 3 re…"]⟩,
  ⟨"347", "Ulster S…", false, []⟩,
  ⟨"348", "Pollutio…", false, []⟩,
  ⟨"349", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"35", "State Sc…", true, ["- rev. 198…"]⟩,
  ⟨"350", "Control …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

