import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"84", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Cattle H…", false, []⟩,
  ⟨"87", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"88", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"89", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"9", "Cattle H…", false, ["Am. - 19…"]⟩,
  ⟨"90", "Protecti…", true, ["- spent"]⟩,
  ⟨"91", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Health S…", false, []⟩,
  ⟨"94", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Premium …", true, ["- rev. 197…"]⟩,
  ⟨"96", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"98", "Beef Mar…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Suppleme…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "83" "84" = .lt := by decide +kernel

