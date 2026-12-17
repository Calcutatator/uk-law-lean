import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"24", "National…", true, ["- spent"]⟩,
  ⟨"25", "Headage …", true, ["- expired"]⟩,
  ⟨"26", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Housing …", true, ["- expired"]⟩,
  ⟨"29", "Housing …", true, ["- spent"]⟩,
  ⟨"3", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"30", "Queen's …", true, ["- rev. 198…"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"33", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"34", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"37", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"38", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Importat…", true, ["- expired"]⟩,
  ⟨"4", "Headage …", true, ["- expired"]⟩,
  ⟨"40", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"41", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Training…", true, ["- expired"]⟩,
  ⟨"43", "Milk Mar…", false, ["Am. - 19…"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "National…", true, ["- rev. 195…"]⟩,
  ⟨"46", "Administ…", false, []⟩,
  ⟨"47", "Non-Cont…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Aid to I…", true, ["- rev. 195…"]⟩,
  ⟨"5", "Rate of …", true, ["- expired"]⟩,
  ⟨"50", "Parliame…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"52", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Forestry…", false, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Water Su…", false, ["Am. - 19…", "Rule 6 r…", "Sch. am.…"]⟩,
  ⟨"57", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Agricult…", true, ["- expired"]⟩,
  ⟨"6", "Bee Pest…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .expired, .revocationRecorded, .local, .expired, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .local, .expired, .revocationRecorded] := by decide +kernel

example : compare "23" "24" = .lt := by decide +kernel

