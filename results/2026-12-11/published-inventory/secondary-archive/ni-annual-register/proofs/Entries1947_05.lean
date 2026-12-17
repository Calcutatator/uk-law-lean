import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"9", "Kiers Sp…", false, ["Am. - 19…", "Regs. 17…"]⟩,
  ⟨"90", "Fire Ser…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"92", "Emergenc…", true, ["- spent"]⟩,
  ⟨"93", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"94", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"95", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"96", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"97", "Order ce…", true, ["- spent"]⟩,
  ⟨"98", "Armagh a…", true, ["- spent"]⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local] := by decide +kernel

example : compare "89" "9" = .lt := by decide +kernel

