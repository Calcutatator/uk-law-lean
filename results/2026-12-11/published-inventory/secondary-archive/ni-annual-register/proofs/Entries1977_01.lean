import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Erucic A…", true, ["- rev. 201…"]⟩,
  ⟨"136", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"137", "Electric…", true, ["- rev. SI …"]⟩,
  ⟨"138", "Transpor…", false, []⟩,
  ⟨"139", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"14", "Pensions…", false, []⟩,
  ⟨"140", "Teachers…", false, []⟩,
  ⟨"141", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Social S…", false, []⟩,
  ⟨"145", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"146", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"15", "Educatio…", true, ["- spent"]⟩,
  ⟨"150", "Employme…", false, []⟩,
  ⟨"151", "Resettle…", false, []⟩,
  ⟨"152", "Alkali, …", true, ["- rev. 198…"]⟩,
  ⟨"153", "Land Reg…", false, []⟩,
  ⟨"154", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"155", "Land Reg…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Land Reg…", false, []⟩,
  ⟨"157", "Industri…", false, []⟩,
  ⟨"158", "Industri…", false, []⟩,
  ⟨"159", "Industri…", false, []⟩,
  ⟨"16", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"160", "Industri…", false, []⟩,
  ⟨"161", "Industri…", false, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 4 a…", "Sch. 4 r…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "European…", true, ["- rev. 199…"]⟩,
  ⟨"166", "Social S…", false, ["Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"167", "Pensions…", false, ["- rev. wit…"]⟩,
  ⟨"168", "Police (…", false, []⟩,
  ⟨"169", "College …", true, ["- rev. 197…"]⟩,
  ⟨"17", "Cinemato…", false, []⟩,
  ⟨"170", "Medicine…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

