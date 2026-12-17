import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"27", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Police S…", true, ["- spent"]⟩,
  ⟨"34", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "Butter a…", true, ["- spent"]⟩,
  ⟨"37", "Milk and…", true, ["- spent"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"42", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"43", "Holidays…", true, ["- spent"]⟩,
  ⟨"44", "County a…", true, ["- rev. 196…"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Air-Raid…", true, ["- susp. by…"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Pigs Mar…", false, []⟩,
  ⟨"52", "King's S…", true, ["- expired"]⟩,
  ⟨"53", "Unemploy…", true, ["- spent"]⟩,
  ⟨"54", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"58", "Factorie…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Factorie…", false, []⟩,
  ⟨"6", "Unemploy…", true, ["- rev. 195…"]⟩,
  ⟨"60", "Factorie…", true, ["- rev. 194…"]⟩,
  ⟨"61", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"62", "Factorie…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .revocationRecorded, .local, .local, .local, .spent, .spent, .local, .spent, .spent, .local, .local, .expired, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .local, .local, .local, .local, .italicWithoutClassifiedEnding, .local, .noClassifiedEnding, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "26" "27" = .lt := by decide +kernel

