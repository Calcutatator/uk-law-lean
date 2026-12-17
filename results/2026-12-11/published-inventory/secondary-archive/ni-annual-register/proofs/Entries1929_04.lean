import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Salaries…", true, ["- rev. 193…"]⟩,
  ⟨"89", "Midwives…", false, ["- rev. 197…"]⟩,
  ⟨"9", "Diseases…", true, ["- rev. 192…"]⟩,
  ⟨"90", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"96", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"99", "Public H…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "86" "87" = .lt := by decide +kernel

