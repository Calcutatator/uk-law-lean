import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Intercha…", false, ["Am.- 197…"]⟩,
  ⟨"62", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Transpor…", false, []⟩,
  ⟨"64", "Foot and…", true, ["- spent"]⟩,
  ⟨"65", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"66", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"67", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"68", "Superann…", true, ["- spent"]⟩,
  ⟨"69", "Road Fre…", false, ["Am.- 197…"]⟩,
  ⟨"7", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"70", "Training…", true, ["- expired"]⟩,
  ⟨"71", "Road Ser…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Voluntar…", true, ["- rev. 197…"]⟩,
  ⟨"73", "Voluntar…", true, ["- rev. 197…"]⟩,
  ⟨"74", "Parliame…", true, ["- spent"]⟩,
  ⟨"75", "Voluntar…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Pig Prod…", true, ["- rev. 197…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Mink (Im…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Roads (S…", false, ["Am.- 196…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"81", "Apples a…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Employme…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Northern…", false, []⟩,
  ⟨"86", "Sheep He…", true, ["- rev. 196…"]⟩,
  ⟨"87", "Cattle H…", true, ["- spent"]⟩,
  ⟨"88", "Ministri…", false, []⟩,
  ⟨"89", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"9", "Poultry …", false, []⟩,
  ⟨"90", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"91", "Dangerou…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"93", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"94", "Family A…", false, ["Am. with…", "Am.- 197…"]⟩,
  ⟨"95", "Housing …", true, ["- spent"]⟩,
  ⟨"96", "Health S…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded] := by decide +kernel

example : compare "6" "60" = .lt := by decide +kernel

