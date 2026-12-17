import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"137", "Mineral …", true, ["- rev. 198…"]⟩,
  ⟨"138", "Laundry …", true, ["- rev. 198…"]⟩,
  ⟨"139", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Strangfo…", true, ["- rev. 198…"]⟩,
  ⟨"140", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Ulster S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"15", "Judicial…", true, ["- rev. 198…"]⟩,
  ⟨"150", "Prohibit…", false, []⟩,
  ⟨"151", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"152", "Motor Cy…", true, ["- rev. 198…"]⟩,
  ⟨"153", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"154", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Employme…", false, []⟩,
  ⟨"156", "Prohibit…", true, ["- rev. 197…"]⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Industri…", false, []⟩,
  ⟨"16", "Teachers…", false, []⟩,
  ⟨"160", "Industri…", false, []⟩,
  ⟨"161", "Industri…", false, []⟩,
  ⟨"162", "Industri…", false, []⟩,
  ⟨"163", "Industri…", false, []⟩,
  ⟨"164", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"165", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"166", "Aerated …", true, ["- spent"]⟩,
  ⟨"167", "Brush an…", true, ["- spent"]⟩,
  ⟨"168", "Pharmace…", true, ["- rev. 197…"]⟩,
  ⟨"169", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"17", "Road Tra…", true, ["- spent"]⟩,
  ⟨"170", "Industri…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .local, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

