import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"170", "Pharmace…", false, []⟩,
  ⟨"171", "Occupati…", false, []⟩,
  ⟨"172", "Pension …", false, []⟩,
  ⟨"173", "Disabled…", false, []⟩
]
private def catalogueNumbers : List String := ["136", "137", "138", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
