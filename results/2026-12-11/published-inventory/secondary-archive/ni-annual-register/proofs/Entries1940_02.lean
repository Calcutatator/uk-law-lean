import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Unemploy…", true, ["- spent"]⟩,
  ⟨"18", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"19", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Factorie…", false, ["Regs. 1,…"]⟩,
  ⟨"21", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"25", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Bacon In…", true, ["- rev. 194…"]⟩,
  ⟨"27", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"28", "National…", true, ["- spent"]⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"30", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"31", "Preparat…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"33", "King's S…", true, ["- expired"]⟩,
  ⟨"34", "Workmen'…", true, ["- spent"]⟩,
  ⟨"35", "Factorie…", false, []⟩,
  ⟨"36", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"37", "Agricult…", false, []⟩,
  ⟨"38", "Agricult…", false, []⟩,
  ⟨"39", "Unemploy…", true, ["- spent"]⟩,
  ⟨"4", "Defence …", true, ["- spent"]⟩,
  ⟨"40", "Unemploy…", true, ["- spent"]⟩,
  ⟨"41", "Factorie…", true, ["- spent"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Anatomy …", false, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Pigs Mar…", false, []⟩,
  ⟨"46", "Milk (Co…", false, ["- spent"]⟩,
  ⟨"47", "Importat…", false, ["- rev. 194…"]⟩,
  ⟨"48", "Unemploy…", false, ["- spent"]⟩,
  ⟨"49", "Factorie…", false, []⟩,
  ⟨"5", "County C…", true, ["- rev. 194…"]⟩,
  ⟨"50", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"51", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"52", "Railways…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .expired, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .spent, .spent, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

