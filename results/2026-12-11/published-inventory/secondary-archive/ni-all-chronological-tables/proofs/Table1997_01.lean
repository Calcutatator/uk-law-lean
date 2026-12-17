import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"14", "Route A4…", false, []⟩,
  ⟨"140", "Occupati…", false, ["Reg. 2 a…"]⟩,
  ⟨"141", "Occupati…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 3A …", "Reg. 5 a…", "Reg. 6 r…", "Reg. 6 a…", "Reg. 7 r…", "Reg. 10 …"]⟩,
  ⟨"142", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"143", "Occupati…", true, []⟩,
  ⟨"144", "Revaluat…", false, ["- rev. wit…"]⟩,
  ⟨"145", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"146", "Temporar…", true, []⟩,
  ⟨"147", "Health a…", false, []⟩,
  ⟨"148", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"149", "Health a…", false, []⟩,
  ⟨"15", "Route B1…", false, []⟩,
  ⟨"150", "Road Rac…", true, []⟩,
  ⟨"151", "Road Rac…", true, []⟩,
  ⟨"152", "Income-R…", false, []⟩,
  ⟨"153", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 r…", "Reg. 6 a…", "Reg. 8 a…"]⟩,
  ⟨"154", "Lobster …", true, ["- rev. 200…"]⟩,
  ⟨"155", "Social S…", false, ["Reg. 1 r…", "Reg. 3 r…"]⟩,
  ⟨"156", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"157", "Workmen'…", false, []⟩,
  ⟨"158", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"159", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Sch. 1 a…"]⟩,
  ⟨"16", "Branch R…", false, []⟩,
  ⟨"160", "Personal…", false, ["Sch. rev…"]⟩,
  ⟨"161", "Occupati…", false, []⟩,
  ⟨"162", "Occupati…", false, ["Reg. 3 r…", "Reg. 6 r…"]⟩,
  ⟨"163", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"164", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"165", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"166", "Court Fu…", false, []⟩,
  ⟨"167", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"168", "Road Rac…", true, []⟩,
  ⟨"169", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"17", "County C…", false, []⟩,
  ⟨"170", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"171", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"172", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"173", "Identifi…", true, ["- rev. 200…"]⟩,
  ⟨"174", "Social S…", false, []⟩,
  ⟨"175", "Supreme …", false, []⟩,
  ⟨"176", "Supreme …", false, []⟩,
  ⟨"177", "Family P…", false, []⟩,
  ⟨"178", "County C…", false, []⟩,
  ⟨"179", "Magistra…", false, []⟩,
  ⟨"18", "Registra…", false, ["Sch. am.…"]⟩,
  ⟨"180", "Social S…", true, ["- rev. SI …"]⟩
]
private def catalogueNumbers : List String := ["140", "141", "142", "143", "144", "145", "146", "147", "148", "149", "152", "153", "154", "155", "156", "157", "158", "159", "160", "161", "162", "163", "164", "165", "166", "167", "169", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
