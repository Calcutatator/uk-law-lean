import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"50", "Temporar…", true, []⟩,
  ⟨"51", "Temporar…", true, []⟩,
  ⟨"52", "Temporar…", true, []⟩,
  ⟨"53", "Temporar…", true, []⟩,
  ⟨"54", "Feeding …", true, ["- expired"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Feeding …", true, ["- spent"]⟩,
  ⟨"57", "Public S…", true, ["- spent"]⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Bacon In…", true, ["- expired"]⟩,
  ⟨"60", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"61", "Temporar…", true, []⟩,
  ⟨"62", "Temporar…", true, []⟩,
  ⟨"63", "Temporar…", true, []⟩,
  ⟨"64", "Temporar…", true, []⟩,
  ⟨"65", "Temporar…", true, []⟩,
  ⟨"66", "Temporar…", true, []⟩,
  ⟨"67", "Temporar…", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Local", true, []⟩,
  ⟨"71", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Public E…", true, ["- expired"]⟩,
  ⟨"73", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"75", "Ulster 3…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Feeding …", true, ["- rev. 194…"]⟩,
  ⟨"77", "Unemploy…", true, ["- spent"]⟩,
  ⟨"78", "Temporar…", true, []⟩,
  ⟨"79", "Temporar…", true, []⟩,
  ⟨"8", "Fire Wat…", true, ["- rev. 194…"]⟩,
  ⟨"80", "Temporar…", true, []⟩,
  ⟨"81", "Temporar…", true, []⟩,
  ⟨"82", "Temporar…", true, []⟩,
  ⟨"83", "Temporar…", true, []⟩,
  ⟨"84", "Temporar…", true, []⟩,
  ⟨"85", "Civil De…", true, ["- spent"]⟩,
  ⟨"86", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .expired, .local, .spent, .spent, .local, .local, .expired, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .local, .local, .local, .local, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .local] := by decide +kernel

example : compare "5" "50" = .lt := by decide +kernel

