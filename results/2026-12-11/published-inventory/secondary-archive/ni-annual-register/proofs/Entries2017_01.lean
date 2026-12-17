import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"136", "Cycle Ro…", false, []⟩,
  ⟨"137", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"138", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"139", "Public S…", false, []⟩,
  ⟨"14", "Magistra…", false, []⟩,
  ⟨"140", "Motor Ve…", false, []⟩,
  ⟨"141", "Taxi Lic…", false, []⟩,
  ⟨"142", "Universa…", true, ["- rev. 201…"]⟩,
  ⟨"143", "Discreti…", false, []⟩,
  ⟨"144", "Universa…", false, []⟩,
  ⟨"145", "Universa…", false, []⟩,
  ⟨"146", "Universa…", false, []⟩,
  ⟨"147", "Universa…", false, []⟩,
  ⟨"148", "Employme…", false, []⟩,
  ⟨"149", "Road Rac…", true, []⟩,
  ⟨"15", "County C…", false, []⟩,
  ⟨"150", "Road Rac…", true, []⟩,
  ⟨"151", "Road Rac…", true, []⟩,
  ⟨"152", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"153", "Road Rac…", true, []⟩,
  ⟨"154", "Road Rac…", true, []⟩,
  ⟨"155", "Seed Pot…", false, []⟩,
  ⟨"156", "Health a…", false, []⟩,
  ⟨"157", "Material…", false, []⟩,
  ⟨"158", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"159", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"16", "Court of…", false, []⟩,
  ⟨"160", "Parking …", false, []⟩,
  ⟨"161", "Glenwood…", false, []⟩,
  ⟨"162", "Loading …", false, []⟩,
  ⟨"163", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"164", "Roads (S…", false, []⟩,
  ⟨"165", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"166", "Welfare …", false, []⟩,
  ⟨"167", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"168", "Prohibit…", true, ["- rev. 202…"]⟩,
  ⟨"169", "One-Way …", false, []⟩,
  ⟨"17", "Family P…", false, []⟩,
  ⟨"170", "B3 Tandr…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

