import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"84", "Companie…", false, []⟩,
  ⟨"85", "Cattle H…", false, []⟩,
  ⟨"86", "Sheep He…", false, []⟩,
  ⟨"87", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "County C…", false, []⟩,
  ⟨"90", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"91", "Educatio…", false, []⟩,
  ⟨"92", "Vehicles…", false, []⟩,
  ⟨"93", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"94", "Local Go…", false, []⟩,
  ⟨"95", "Stock Tr…", false, []⟩,
  ⟨"96", "Local Go…", false, []⟩,
  ⟨"97", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"98", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"99", "Public H…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "83" "84" = .lt := by decide +kernel

