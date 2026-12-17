import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Coroners…", true, ["- rev. 197…"]⟩,
  ⟨"172", "Meetings…", true, ["- rev. 197…"]⟩,
  ⟨"173", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"174", "Governme…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"176", "Preserva…", true, ["- rev. 197…"]⟩,
  ⟨"177", "Cheese (…", true, ["- rev. 199…"]⟩,
  ⟨"178", "Judicial…", false, ["- rev. wit…"]⟩,
  ⟨"179", "Fire Aut…", false, []⟩,
  ⟨"18", "National…", true, ["- rev. 197…"]⟩,
  ⟨"180", "Selectiv…", false, []⟩,
  ⟨"181", "Resettle…", false, ["- rev. wit…"]⟩,
  ⟨"182", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Medicine…", false, []⟩,
  ⟨"184", "Medicine…", false, []⟩,
  ⟨"185", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"186", "Local", true, []⟩,
  ⟨"187", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"188", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Game Pre…", true, ["- expired"]⟩,
  ⟨"193", "Calculat…", false, []⟩,
  ⟨"194", "Social S…", false, []⟩,
  ⟨"195", "College …", true, ["- rev. 197…"]⟩,
  ⟨"196", "Miscella…", true, ["- rev. 198…"]⟩,
  ⟨"197", "Antioxid…", true, ["- rev. 197…"]⟩,
  ⟨"198", "Local", true, []⟩,
  ⟨"199", "Local", true, []⟩,
  ⟨"2", "Sheep He…", false, []⟩,
  ⟨"20", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"200", "Rates (M…", true, ["- rev. 198…"]⟩,
  ⟨"201", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"202", "Dressmak…", false, ["- rev. 197…"]⟩,
  ⟨"203", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"204", "Local", true, []⟩,
  ⟨"205", "Local", true, []⟩,
  ⟨"206", "European…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .local, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

