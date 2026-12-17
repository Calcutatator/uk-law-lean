import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"37", "Pharmace…", true, ["- spent"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Family A…", true, ["- spent"]⟩,
  ⟨"4", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"40", "Family A…", true, ["- spent"]⟩,
  ⟨"41", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"42", "Developm…", true, ["- spent"]⟩,
  ⟨"43", "Developm…", true, ["- spent"]⟩,
  ⟨"44", "Family A…", true, ["- spent"]⟩,
  ⟨"45", "Public H…", true, ["- spent"]⟩,
  ⟨"46", "Location…", true, ["- spent"]⟩,
  ⟨"47", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Ministri…", true, []⟩,
  ⟨"49", "Boot and…", true, ["- rev. 194…"]⟩,
  ⟨"5", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"50", "Disabled…", false, []⟩,
  ⟨"51", "Disabled…", false, []⟩,
  ⟨"52", "National…", true, ["- expired"]⟩,
  ⟨"53", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"54", "Unions a…", true, ["- spent"]⟩,
  ⟨"55", "Unemploy…", true, ["- spent"]⟩,
  ⟨"56", "National…", true, ["- spent"]⟩,
  ⟨"57", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"58", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"59", "Poison R…", true, ["- rev. 195…"]⟩,
  ⟨"6", "Parliame…", true, ["- spent"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Electora…", true, ["- spent"]⟩,
  ⟨"62", "Poor Pri…", true, ["- rev. 196…"]⟩,
  ⟨"63", "Increase…", true, ["- rev. 194…"]⟩,
  ⟨"64", "County O…", true, ["- spent"]⟩,
  ⟨"65", "Woodwork…", true, ["- rev. 199…"]⟩,
  ⟨"66", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"69", "Potato M…", true, ["- spent"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Local", true, []⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .local, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .spent, .spent, .expired, .expired, .revocationRecorded, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .expired, .spent, .local, .local, .local, .local] := by decide +kernel

example : compare "36" "37" = .lt := by decide +kernel

