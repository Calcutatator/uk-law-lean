import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"54", "Valuatio…", true, ["- spent"]⟩,
  ⟨"55", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"56", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Contract…", true, ["- spent"]⟩,
  ⟨"58", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"59", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"6", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"60", "Further …", true, ["- rev. 195…"]⟩,
  ⟨"61", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"66", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"67", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"68", "General …", true, ["- rev. 196…"]⟩,
  ⟨"69", "National…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"71", "Public R…", true, ["- rev. 199…"]⟩,
  ⟨"72", "National…", true, ["- rev. 196…"]⟩,
  ⟨"73", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"74", "National…", true, ["- rev. 196…"]⟩,
  ⟨"75", "Heating …", true, ["- rev. 197…"]⟩,
  ⟨"76", "Housing …", true, ["- spent"]⟩,
  ⟨"77", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"78", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Housing …", true, ["- expired"]⟩,
  ⟨"8", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"80", "National…", true, ["- rev. 196…"]⟩,
  ⟨"81", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"82", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Health S…", false, []⟩,
  ⟨"84", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"85", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"86", "Intoxica…", true, ["- expired"]⟩,
  ⟨"87", "Horses (…", true, ["- rev. 199…"]⟩,
  ⟨"88", "Training…", true, ["- expired"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Intermed…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .local, .revocationRecorded] := by decide +kernel

example : compare "53" "54" = .lt := by decide +kernel

