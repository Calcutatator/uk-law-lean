import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"32", "Road Tar…", true, ["- spent"]⟩,
  ⟨"33", "Excheque…", true, ["- expired"]⟩,
  ⟨"34", "Packing …", true, ["- rev. 199…"]⟩,
  ⟨"35", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"36", "Rope, Tw…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Juvenile…", true, ["- rev. 196…"]⟩,
  ⟨"38", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"39", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"4", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Bee Pest…", true, ["- spent"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"44", "Adoption…", true, ["- rev. 196…"]⟩,
  ⟨"45", "Northern…", false, []⟩,
  ⟨"46", "Public H…", true, ["- rev. 195…"]⟩,
  ⟨"47", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Civil Au…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Order in…", true, ["- expired"]⟩,
  ⟨"5", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"50", "Milk and…", true, ["- rev.1952…"]⟩,
  ⟨"51", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"52", "Parliame…", true, ["susperse…"]⟩,
  ⟨"53", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"57", "Children…", true, ["- spent"]⟩,
  ⟨"58", "Probatio…", false, []⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"60", "National…", true, ["- rev. 195…"]⟩,
  ⟨"61", "Local", true, []⟩,
  ⟨"62", "Aerated …", true, ["- rev. 197…"]⟩,
  ⟨"63", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"64", "Coke Sup…", true, ["- spent"]⟩,
  ⟨"65", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"67", "National…", true, ["- rev 1962…"]⟩,
  ⟨"68", "Road Veh…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .local, .local, .revocationRecorded, .spent, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "31" "32" = .lt := by decide +kernel

