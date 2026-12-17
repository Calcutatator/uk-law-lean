import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"143", "Governme…", false, []⟩,
  ⟨"144", "Lobster …", false, []⟩,
  ⟨"145", "Assistan…", false, []⟩,
  ⟨"146", "Motor Cy…", false, []⟩,
  ⟨"147", "Motor Cy…", false, []⟩,
  ⟨"148", "Social S…", false, []⟩,
  ⟨"149", "Teacher'…", false, []⟩,
  ⟨"15", "Child Su…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 5 a…", "Reg. 5 r…"]⟩,
  ⟨"150", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"151", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 9 r…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …"]⟩,
  ⟨"152", "Social S…", false, ["Reg. 1 a…", "Reg. 2 s…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 2B …", "Reg. 2ZA…", "Reg. 2ZB…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 27B…"]⟩,
  ⟨"153", "Companie…", false, []⟩,
  ⟨"154", "Communit…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…"]⟩,
  ⟨"155", "Fresh Me…", true, ["- rev. 201…"]⟩,
  ⟨"156", "Social S…", false, []⟩,
  ⟨"157", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"158", "Foyle Ar…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Sch. 1 s…", "Sch. 2 s…", "Sch. 2A …"]⟩,
  ⟨"159", "Foyle Ar…", false, ["Reg. 5 a…"]⟩,
  ⟨"16", "Child Su…", false, ["Rev. wit…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 a…"]⟩,
  ⟨"160", "Foyle Ar…", false, []⟩,
  ⟨"161", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"162", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"163", "Disabili…", false, []⟩,
  ⟨"164", "Street T…", false, []⟩,
  ⟨"165", "Street T…", false, []⟩,
  ⟨"166", "Street T…", false, []⟩,
  ⟨"167", "General …", true, ["- rev. 200…"]⟩,
  ⟨"168", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"169", "Disabili…", false, ["Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"17", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"170", "Motor Ve…", false, ["- rev. wit…"]⟩,
  ⟨"171", "Road Veh…", false, []⟩,
  ⟨"172", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"173", "Motor Ve…", false, []⟩,
  ⟨"174", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"175", "Social S…", false, ["Reg. 1 a…", "Reg. 6 a…", "Regs. 7 …", "Reg. 13 …", "Sch. 2 r…"]⟩,
  ⟨"176", "Social S…", false, ["Regulati…", "Reg. 1 a…", "Reg. 1 r…", "Regs. 2 …", "Reg. 5 r…", "Reg. 5 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 15 …", "Sch. 1 r…", "Sch. 2 r…", "Sch. 4 r…"]⟩,
  ⟨"177", "Road Rac…", true, []⟩,
  ⟨"178", "General …", true, ["- rev. 200…"]⟩,
  ⟨"179", "Housing …", false, []⟩,
  ⟨"18", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"180", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"181", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"182", "Prohibit…", false, []⟩,
  ⟨"183", "Import a…", true, ["- rev. 200…"]⟩,
  ⟨"184", "RUC (Com…", false, ["Regs. 2,…", "Reg. 2 r…", "Reg. 6 r…", "Reg. 9 r…"]⟩
]
private def catalogueNumbers : List String := ["144", "145", "146", "147", "148", "149", "15", "150", "151", "152", "153", "154", "155", "156", "157", "158", "159", "16", "160", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "172", "173", "174", "175", "176", "178", "179", "18", "183", "184"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
