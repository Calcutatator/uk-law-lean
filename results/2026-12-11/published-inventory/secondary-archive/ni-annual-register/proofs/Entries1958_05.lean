import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"84", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"85", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"86", "Health S…", true, ["- spent"]⟩,
  ⟨"87", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"88", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"89", "Pigs Mar…", false, []⟩,
  ⟨"9", "Local", false, []⟩,
  ⟨"90", "Educatio…", true, ["- spent"]⟩,
  ⟨"91", "Sale of …", true, ["- rev. 191…"]⟩,
  ⟨"92", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"93", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"97", "Teachers…", false, []⟩,
  ⟨"98", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"99", "Independ…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "83" "84" = .lt := by decide +kernel

