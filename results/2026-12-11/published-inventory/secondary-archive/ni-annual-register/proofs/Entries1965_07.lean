import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"91", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"92", "Foyle Ar…", true, ["- spent"]⟩,
  ⟨"93", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"94", "Silage P…", true, ["- spent"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "General …", true, ["- rev. 196…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Readymad…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .spent, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "90" "91" = .lt := by decide +kernel

