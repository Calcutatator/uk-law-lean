import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"57", "Foul Hoo…", true, ["- rev. 198…"]⟩,
  ⟨"58", "Medicine…", false, []⟩,
  ⟨"59", "River Ba…", false, ["- rev. 198…"]⟩,
  ⟨"6", "Administ…", true, ["- rev. 198…"]⟩,
  ⟨"60", "Mink (Im…", false, ["Reg. 7 a…"]⟩,
  ⟨"61", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"62", "Premium …", true, ["- spent"]⟩,
  ⟨"63", "Special …", true, ["- spent"]⟩,
  ⟨"64", "Subsidy …", false, []⟩,
  ⟨"65", "Charitie…", false, []⟩,
  ⟨"66", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"67", "Treatmen…", false, []⟩,
  ⟨"68", "Social S…", false, []⟩,
  ⟨"69", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"7", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"70", "Skimmed …", false, []⟩,
  ⟨"71", "Valuatio…", true, ["- rev. SI …"]⟩,
  ⟨"72", "Valuatio…", true, ["- rev. SI …"]⟩,
  ⟨"73", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Legal Ai…", false, []⟩,
  ⟨"75", "Legal Ad…", false, []⟩,
  ⟨"76", "Artifici…", true, ["- rev. 198…"]⟩,
  ⟨"77", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"78", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Departme…", false, []⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Industri…", false, []⟩,
  ⟨"83", "Industri…", false, []⟩,
  ⟨"84", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"85", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Licence …", false, []⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Sheep He…", false, []⟩,
  ⟨"9", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"90", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Royal Ul…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "56" "57" = .lt := by decide +kernel

