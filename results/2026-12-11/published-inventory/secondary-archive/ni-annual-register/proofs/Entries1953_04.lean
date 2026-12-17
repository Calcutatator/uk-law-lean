import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"90", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"91", "State Ex…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"93", "Order in…", true, ["- spent"]⟩,
  ⟨"94", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Regs. re…", true, ["- rev. 195…"]⟩,
  ⟨"97", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"98", "Transpor…", true, ["- spent"]⟩,
  ⟨"99", "National…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel

example : compare "9" "90" = .lt := by decide +kernel

