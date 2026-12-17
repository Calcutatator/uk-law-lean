import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"89", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"90", "No-Contr…", true, ["- rev. 196…"]⟩,
  ⟨"91", "Health A…", true, ["- rev. 196…"]⟩,
  ⟨"92", "Housing …", true, ["- spent"]⟩,
  ⟨"93", "Friendly…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Industri…", true, ["- rev. 196…"]⟩,
  ⟨"95", "State Ex…", true, ["- spent"]⟩,
  ⟨"96", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"97", "National…", false, ["- rev. wit…"]⟩,
  ⟨"98", "Intoxica…", true, ["- expired"]⟩,
  ⟨"99", "Teachers…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded] := by decide +kernel

example : compare "88" "89" = .lt := by decide +kernel

