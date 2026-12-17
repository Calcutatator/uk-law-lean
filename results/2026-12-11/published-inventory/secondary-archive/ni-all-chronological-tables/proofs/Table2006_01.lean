import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Occupati…", false, ["Reg. 2 r…", "Reg. 5 r…", "Reg. 7 r…"]⟩,
  ⟨"142", "Statutor…", false, []⟩,
  ⟨"143", "Road Rac…", true, []⟩,
  ⟨"144", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"145", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"146", "Rates (C…", false, []⟩,
  ⟨"147", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"148", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…"]⟩,
  ⟨"149", "Occupati…", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 6A …", "Reg. 7A …", "Reg. 7ZA…", "Reg. 7B …", "Reg. 7C …", "Reg. 8A …", "Regs. 8B…"]⟩,
  ⟨"15", "Roads (C…", false, []⟩,
  ⟨"150", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"151", "Local Go…", false, []⟩,
  ⟨"152", "Police S…", false, []⟩,
  ⟨"153", "Road Rac…", true, ["- rev. 200…"]⟩,
  ⟨"154", "Weighing…", false, ["Reg. 7 a…", "Reg. 9 a…"]⟩,
  ⟨"155", "Pensions…", false, ["Reg. 1 a…", "Reg. 3 s…", "Reg. 3 r…", "Reg. 4 h…", "Reg. 4 a…", "Reg. 4A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9A …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …"]⟩,
  ⟨"156", "Pension …", false, []⟩,
  ⟨"157", "Weighing…", false, ["Reg. 8 a…", "Reg. 14 …"]⟩,
  ⟨"158", "Social S…", false, []⟩,
  ⟨"159", "Health a…", false, []⟩,
  ⟨"16", "Disabili…", false, []⟩,
  ⟨"160", "Occupati…", false, []⟩,
  ⟨"161", "Occupati…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 10 …", "Reg. 15 …"]⟩,
  ⟨"162", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"163", "Teachers…", false, []⟩,
  ⟨"164", "Zebra, P…", false, []⟩,
  ⟨"165", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"166", "Belvoir …", false, []⟩,
  ⟨"167", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"169", "Social F…", false, []⟩,
  ⟨"17", "Disabili…", false, []⟩,
  ⟨"170", "Judicial…", false, []⟩,
  ⟨"171", "Agricult…", false, []⟩,
  ⟨"172", "Agricult…", false, []⟩,
  ⟨"173", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"174", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Road Rac…", true, []⟩,
  ⟨"177", "Service …", false, ["Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Sch. 1 a…"]⟩,
  ⟨"178", "Social S…", false, []⟩,
  ⟨"179", "Road Rac…", true, []⟩,
  ⟨"18", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"180", "Welfare …", false, []⟩,
  ⟨"181", "Superann…", false, ["Art. 3 r…"]⟩,
  ⟨"182", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"183", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"184", "Social S…", false, []⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"187", "Seed Pot…", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 3 s…", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"188", "Superann…", false, []⟩
]
private def catalogueNumbers : List String := ["141", "142", "145", "146", "148", "149", "150", "151", "152", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "167", "168", "169", "17", "170", "172", "173", "177", "178", "18", "180", "181", "182", "183", "184", "186", "187", "188"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
