import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Motor Ve…", false, []⟩,
  ⟨"136", "Justice …", false, []⟩,
  ⟨"137", "Scrapie …", false, []⟩,
  ⟨"138", "Judicial…", false, []⟩,
  ⟨"139", "Withdraw…", true, []⟩,
  ⟨"14", "NI Polic…", false, []⟩,
  ⟨"140", "Taxi Lic…", false, []⟩,
  ⟨"141", "Occupati…", false, []⟩,
  ⟨"142", "Occupati…", false, ["Reg. 4 a…"]⟩,
  ⟨"143", "Salaries…", true, ["- rev. 201…"]⟩,
  ⟨"144", "Occupati…", false, []⟩,
  ⟨"145", "Violent …", false, []⟩,
  ⟨"146", "Construc…", false, ["Sch. 4 a…"]⟩,
  ⟨"147", "Social S…", false, []⟩,
  ⟨"148", "Taxis (T…", false, []⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Areas of…", false, ["- rev. wit…"]⟩,
  ⟨"150", "Withdraw…", true, []⟩,
  ⟨"151", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"152", "Water an…", false, []⟩,
  ⟨"153", "Parking …", false, ["Art. 3 r…"]⟩,
  ⟨"154", "Road Rac…", true, []⟩,
  ⟨"155", "Parking …", false, []⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Parking …", false, []⟩,
  ⟨"158", "Pensions…", false, []⟩,
  ⟨"159", "Planning…", false, []⟩,
  ⟨"16", "Rates (R…", false, []⟩,
  ⟨"160", "Motor Ve…", false, []⟩,
  ⟨"161", "Firefigh…", false, []⟩,
  ⟨"162", "Pensions…", false, []⟩,
  ⟨"163", "Health S…", false, []⟩,
  ⟨"164", "Driver a…", false, []⟩,
  ⟨"165", "Pension …", false, []⟩,
  ⟨"166", "Welfare …", false, []⟩,
  ⟨"167", "Prohibit…", false, []⟩,
  ⟨"168", "Road Rac…", true, []⟩,
  ⟨"169", "River Ro…", false, []⟩,
  ⟨"17", "Rates (E…", true, ["- rev. 202…"]⟩,
  ⟨"170", "Pharmace…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

