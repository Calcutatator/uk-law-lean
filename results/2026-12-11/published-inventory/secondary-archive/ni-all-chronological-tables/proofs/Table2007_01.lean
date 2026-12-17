import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Optical …", false, []⟩,
  ⟨"142", "Recovery…", false, []⟩,
  ⟨"143", "Firefigh…", false, ["Pt. 1 ru…", "Pt. 2 ru…", "Pt. 3 ru…", "Pt. 4 ru…", "Pt. 5 ru…", "Pt. 6 ru…", "Pt. 7 ru…", "Pt. 7A i…", "Pt. 7A r…", "Pt. 8 ru…", "Pt. 9 ru…", "Pt. 10 r…", "Sch. 1 P…", "Sch. 2 P…", "Sch. 3 P…", "Sch. 4 a…", "Sch. 4 P…", "Sch. 6A …", "Sch. 6 a…"]⟩,
  ⟨"144", "Firefigh…", false, ["Pt. I am…", "Art. 2 r…", "Art. 2 a…", "Arts. 3 …", "Art. 8 r…", "Art. 9A …", "Arts. 10…", "Art. 13 …", "Arts. 13…", "Art. 14 …", "Art. 14A…", "Art. 15 …", "Art. 16 …", "Arts. 16…", "Art. 16A…", "Art. 16B…", "Art. 16C…", "Art. 16D…", "Art. 18 …", "Art. 19 …", "Art. 20 …", "Art. 23 …", "Art. 25 …", "Art. 28 …", "Art. 32 …", "Art. 33 …", "Art. 35 …", "Art. 37 …", "Art. 38 …", "Art. 39 …", "Art. 40 …", "Art. 41 …", "Art. 42 …", "Art. 43 …", "Art. 43A…", "Art. 45 …", "Art. 45A…", "Art. 46 …", "Art. 47 …", "Art. 49 …", "Art. 51 …", "Art. 52 …", "Art. 54 …", "Art. 55 …", "Art. 56 …", "Art. 57 …", "Art. 58 …", "Art. 58A…", "Art. 59 …", "Art. 60 …", "Art. 62 …", "Art. 63 …", "Art. 64 …", "Art. 65 …", "Art. 65A…", "Art. 66 …", "Art. 67 …", "Art. 68 …", "Art. 69 …", "Art. 70 …", "Art. 71 …", "Art. 73 …", "Art. 73A…", "Art. 74 …", "Art. 75 …", "Art. 76 …", "Art. 80 …", "Art. 83 …", "Art. 84 …", "Art. 85 …", "Art. 86 …", "Art. 88 …", "Art. 90 …", "Art. 91 …", "Art. 92 …", "Art. 97 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6 r…", "Sch. 7 a…", "Sch. 8 a…", "Sch. 8 r…", "Sch. 9 r…"]⟩,
  ⟨"145", "Water an…", false, []⟩,
  ⟨"146", "The Soci…", false, []⟩,
  ⟨"147", "Water Su…", true, ["- rev. 201…"]⟩,
  ⟨"148", "Rate Rel…", false, ["Pts. 1-3…"]⟩,
  ⟨"149", "Rates (P…", false, ["Reg. 2 a…"]⟩,
  ⟨"15", "Motor Ve…", false, []⟩,
  ⟨"150", "Rates (A…", false, ["Sch. 2 a…"]⟩,
  ⟨"151", "Water an…", true, ["- rev. 200…"]⟩,
  ⟨"152", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"153", "Social S…", false, []⟩,
  ⟨"154", "Social S…", false, []⟩,
  ⟨"155", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"156", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Pension …", false, []⟩,
  ⟨"158", "Road Hum…", false, []⟩,
  ⟨"159", "Local Go…", false, []⟩,
  ⟨"16", "Food Hyg…", false, []⟩,
  ⟨"160", "Water an…", false, []⟩,
  ⟨"161", "Health a…", false, []⟩,
  ⟨"162", "Health a…", false, []⟩,
  ⟨"163", "Social S…", false, []⟩,
  ⟨"164", "Social S…", false, []⟩,
  ⟨"165", "Offshore…", false, []⟩,
  ⟨"166", "Legal Ai…", false, []⟩,
  ⟨"167", "Social S…", false, []⟩,
  ⟨"168", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"169", "Road Rac…", true, []⟩,
  ⟨"17", "Smoke Co…", true, ["- rev. 200…"]⟩,
  ⟨"170", "Pensions…", false, []⟩,
  ⟨"171", "Road Rac…", true, []⟩,
  ⟨"172", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"173", "Legal Ad…", false, ["Reg. 2 r…"]⟩,
  ⟨"174", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"175", "Legal Ai…", true, ["- rev. 200…"]⟩,
  ⟨"176", "Criminal…", false, []⟩,
  ⟨"177", "Police (…", false, []⟩,
  ⟨"178", "Loading …", false, []⟩,
  ⟨"179", "Landfill…", false, []⟩,
  ⟨"18", "Meat (Of…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["141", "142", "143", "144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "17", "170", "172", "173", "174", "175", "176", "177", "179", "18"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
