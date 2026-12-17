import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"135", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"136", "Parking …", false, []⟩,
  ⟨"137", "Parking …", false, ["Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"138", "Attorney…", false, []⟩,
  ⟨"139", "Parking …", false, []⟩,
  ⟨"14", "Civil Le…", false, []⟩,
  ⟨"140", "Parking …", false, []⟩,
  ⟨"141", "Parking …", false, []⟩,
  ⟨"142", "Taxis (B…", false, []⟩,
  ⟨"143", "Parking …", false, ["Sch. 2 a…"]⟩,
  ⟨"144", "Parking …", false, []⟩,
  ⟨"145", "Road Rac…", true, []⟩,
  ⟨"146", "Taxi Bus…", false, []⟩,
  ⟨"147", "Waiting …", false, []⟩,
  ⟨"148", "Parking …", false, []⟩,
  ⟨"149", "Parking …", false, []⟩,
  ⟨"15", "Railways…", false, []⟩,
  ⟨"150", "One-Way …", false, []⟩,
  ⟨"151", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"152", "Universa…", false, ["Reg. 4 a…"]⟩,
  ⟨"153", "Withdraw…", true, []⟩,
  ⟨"154", "Safeguar…", false, []⟩,
  ⟨"155", "Industri…", false, ["Art. 6 a…"]⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Road Rac…", true, []⟩,
  ⟨"158", "Pension …", false, []⟩,
  ⟨"159", "Invasive…", false, ["Pt. 1 am…", "Pt. 3 am…", "Art. 2 a…"]⟩,
  ⟨"16", "Residues…", false, []⟩,
  ⟨"160", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"161", "Marketin…", false, []⟩,
  ⟨"162", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"163", "Mental C…", false, ["Art. 2 s…", "Art. 2 a…", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"164", "Mental C…", true, ["- rev. 201…"]⟩,
  ⟨"165", "Review T…", true, ["- rev. 201…"]⟩,
  ⟨"166", "Central …", false, []⟩,
  ⟨"167", "Millmoun…", false, []⟩,
  ⟨"168", "Parking …", false, []⟩,
  ⟨"169", "Tyndale …", false, []⟩,
  ⟨"17", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"170", "Monaghan…", false, []⟩,
  ⟨"171", "Waiting …", false, []⟩
]
private def catalogueNumbers : List String := ["135", "136", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
