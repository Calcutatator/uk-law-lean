import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"35", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"36", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"37", "Special …", true, ["- rev. 195…"]⟩,
  ⟨"38", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"39", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"4", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"40", "Further …", true, ["- rev. 195…"]⟩,
  ⟨"41", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Pig Mark…", false, []⟩,
  ⟨"43", "Transpor…", true, ["- spent"]⟩,
  ⟨"44", "National…", true, ["- expired"]⟩,
  ⟨"45", "Civil Au…", true, ["- spent"]⟩,
  ⟨"46", "Importat…", true, ["- expired"]⟩,
  ⟨"47", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Family A…", true, ["- spent"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Training…", true, ["- expired"]⟩,
  ⟨"52", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"53", "Aid to I…", true, ["- spent"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"56", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"59", "Housing …", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Housing …", true, ["- spent"]⟩,
  ⟨"61", "Hat, Cap…", true, ["- rev. 195…"]⟩,
  ⟨"62", "Hat, Cap…", true, ["- rev. 195…"]⟩,
  ⟨"63", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"64", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"65", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"66", "Housing …", true, ["- spent"]⟩,
  ⟨"67", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"68", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"70", "County C…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .spent, .expired, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .expired, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "34" "35" = .lt := by decide +kernel

