import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"90", "Exercise…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Lifting …", true, ["- expired"]⟩,
  ⟨"92", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"93", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"94", "National…", true, ["- spent"]⟩,
  ⟨"95", "Newry Po…", true, ["- spent"]⟩,
  ⟨"96", "Clearanc…", true, ["- spent"]⟩,
  ⟨"97", "National…", true, ["- spent"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .local, .local] := by decide +kernel

example : compare "9" "90" = .lt := by decide +kernel

