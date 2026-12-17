import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"41", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Increase…", false, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"49", "Payments…", true, ["- rev. 197…"]⟩,
  ⟨"5", "Cattle H…", false, []⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Police A…", false, []⟩,
  ⟨"54", "Electric…", true, ["- spent"]⟩,
  ⟨"55", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"56", "National…", true, ["- rev. 197…"]⟩,
  ⟨"57", "Royal Ul…", false, []⟩,
  ⟨"58", "National…", true, ["- spent"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Sheep He…", false, []⟩,
  ⟨"60", "Warble F…", true, ["- rev. 197…"]⟩,
  ⟨"61", "Parliame…", true, ["- spent"]⟩,
  ⟨"62", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"63", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"64", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Royal Ul…", false, []⟩,
  ⟨"66", "Royal Ul…", false, []⟩,
  ⟨"67", "Importat…", false, ["- rev. wit…"]⟩,
  ⟨"68", "Food (Co…", false, ["- rev. 199…"]⟩,
  ⟨"69", "Electric…", false, ["- rev. SI …"]⟩,
  ⟨"7", "College …", true, ["- rev. 197…"]⟩,
  ⟨"70", "Royal Ul…", false, ["- rev. 197…"]⟩,
  ⟨"71", "Cattle H…", false, []⟩,
  ⟨"72", "Sheep He…", false, []⟩,
  ⟨"73", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"74", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"75", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .local, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .local, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local] := by decide +kernel

example : compare "40" "41" = .lt := by decide +kernel

