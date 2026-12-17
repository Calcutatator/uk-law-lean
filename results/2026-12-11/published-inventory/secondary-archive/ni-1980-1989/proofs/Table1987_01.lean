import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"139", "Ulster S…", false, []⟩,
  ⟨"14", "Family I…", false, []⟩,
  ⟨"140", "Armagh D…", false, []⟩,
  ⟨"141", "Authoris…", false, []⟩,
  ⟨"142", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"143", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"144", "Road Rac…", true, []⟩,
  ⟨"145", "Old Rout…", false, []⟩,
  ⟨"146", "Route B4…", false, []⟩,
  ⟨"147", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"148", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"149", "Suppleme…", false, []⟩,
  ⟨"15", "Suppleme…", false, []⟩,
  ⟨"150", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"151", "Social S…", false, ["Reg. 1 r…", "Reg. 2 a…"]⟩,
  ⟨"152", "Workmens…", false, []⟩,
  ⟨"153", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…"]⟩,
  ⟨"154", "Agricult…", false, []⟩,
  ⟨"155", "Farm and…", false, []⟩,
  ⟨"156", "Agricult…", false, ["Saved. -…", "Reg. 2 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 12 …", "Sch. am.…"]⟩,
  ⟨"157", "Agricult…", false, ["Art. 2 a…", "Art. 4 a…", "Art. 4A …", "Art. 5 a…", "Art. 7 a…", "Art. 7A …", "Sch. 1 a…"]⟩,
  ⟨"158", "Agricult…", false, []⟩,
  ⟨"159", "Control …", false, ["Art. 2 r…", "Arts. 5,…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"16", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"160", "Judicial…", false, []⟩,
  ⟨"161", "Social S…", false, []⟩,
  ⟨"162", "Housing …", false, []⟩,
  ⟨"163", "Maternit…", false, []⟩,
  ⟨"164", "Roads (S…", false, ["Art. 233…", "Art. 259…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"165", "Roads (S…", false, ["Reg. 2 a…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"166", "Road Rac…", true, []⟩,
  ⟨"167", "Roads (T…", true, []⟩,
  ⟨"168", "Roads (T…", true, []⟩,
  ⟨"169", "Road Rac…", true, []⟩,
  ⟨"17", "One-Way …", false, []⟩,
  ⟨"170", "Social S…", false, ["Reg. 1A …", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…"]⟩,
  ⟨"171", "Statutor…", false, ["Reg. 1 a…", "Reg. 2A …", "Reg. 2 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 8 r…"]⟩,
  ⟨"172", "Suppleme…", false, []⟩,
  ⟨"173", "Suppleme…", false, []⟩,
  ⟨"174", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"175", "State Sc…", true, ["- rev. 199…"]⟩,
  ⟨"176", "State Sc…", false, []⟩,
  ⟨"177", "Industri…", false, []⟩,
  ⟨"178", "Industri…", false, []⟩,
  ⟨"179", "Industri…", false, []⟩,
  ⟨"18", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"180", "Lancaste…", false, []⟩,
  ⟨"181", "Off - St…", true, ["- rev. 199…"]⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Road Rac…", true, []⟩,
  ⟨"184", "Social S…", false, []⟩
]
private def catalogueNumbers : List String := ["139", "14", "141", "142", "143", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "17", "170", "171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "181", "184"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
