import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"38", "National…", true, ["- rev. 196…"]⟩,
  ⟨"39", "National…", true, ["- rev. 197…"]⟩,
  ⟨"4", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Training…", true, ["- expired"]⟩,
  ⟨"41", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"42", "Mental H…", true, ["- rev. 196…"]⟩,
  ⟨"43", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"44", "Superann…", false, []⟩,
  ⟨"45", "Training…", true, ["- expired"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Advertis…", true, ["- spent"]⟩,
  ⟨"49", "Health S…", true, ["- spent"]⟩,
  ⟨"5", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"50", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"51", "Foundrie…", false, ["- rev. wit…"]⟩,
  ⟨"52", "Road Veh…", true, ["- spent"]⟩,
  ⟨"53", "Goods Ve…", true, ["- rev. No.…"]⟩,
  ⟨"54", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Employme…", true, ["- rev. 197…"]⟩,
  ⟨"56", "Parliame…", true, ["- supersed…"]⟩,
  ⟨"57", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"58", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"59", "Milk Act…", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Milk Lic…", true, ["- expired"]⟩,
  ⟨"61", "National…", true, ["- rev. 197…"]⟩,
  ⟨"62", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"63", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"64", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"66", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"68", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"69", "Superann…", false, []⟩,
  ⟨"7", "Superann…", true, ["- rev. 196…"]⟩,
  ⟨"70", "Agricult…", false, []⟩,
  ⟨"71", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"72", "Employme…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Parliame…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "37" "38" = .lt := by decide +kernel

