import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Pharmace…", true, ["- spent"]⟩,
  ⟨"316", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"317", "Cattle S…", false, []⟩,
  ⟨"318", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"319", "Housing …", true, ["- spent"]⟩,
  ⟨"32", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"33", "Health S…", true, ["- spent"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"37", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"38", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"39", "Bee Pest…", true, ["- rev. 197…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"46", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"48", "Milk Mar…", false, []⟩,
  ⟨"49", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"5", "County C…", false, []⟩,
  ⟨"50", "National…", true, ["- rev. 200…"]⟩,
  ⟨"51", "Legal Ai…", false, []⟩,
  ⟨"52", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"53", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"54", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"55", "Legal Ai…", true, ["- rev. 197…"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Transpor…", true, ["- spent"]⟩,
  ⟨"58", "Intoxica…", true, ["- expired"]⟩,
  ⟨"59", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"60", "Training…", true, ["- expired"]⟩,
  ⟨"61", "Increase…", true, ["- spent"]⟩,
  ⟨"62", "Births, …", true, ["- rev. 197…"]⟩,
  ⟨"63", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .expired, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .local] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

