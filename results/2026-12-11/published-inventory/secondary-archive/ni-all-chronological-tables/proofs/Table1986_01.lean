import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"143", "Foyle Ar…", false, []⟩,
  ⟨"144", "Foyle Ar…", false, []⟩,
  ⟨"145", "Foyle Ar…", false, []⟩,
  ⟨"146", "Derry Hi…", false, []⟩,
  ⟨"147", "Route UR…", false, []⟩,
  ⟨"148", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"149", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"15", "Little B…", false, []⟩,
  ⟨"150", "Scallops…", false, []⟩,
  ⟨"151", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"152", "Mineral …", false, ["Reg. 2 r…"]⟩,
  ⟨"153", "Road Rac…", true, []⟩,
  ⟨"154", "General …", true, ["- rev. 199…"]⟩,
  ⟨"155", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"156", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"157", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"158", "Housing …", false, []⟩,
  ⟨"159", "Housing …", false, []⟩,
  ⟨"16", "Social S…", false, []⟩,
  ⟨"160", "Family I…", false, []⟩,
  ⟨"161", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"162", "Vehicles…", true, ["- rev. 199…"]⟩,
  ⟨"163", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"164", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"166", "Nursing …", false, ["Reg. 1A …", "Reg. 2 a…"]⟩,
  ⟨"167", "Nursing …", false, []⟩,
  ⟨"168", "Pneumoco…", false, []⟩,
  ⟨"169", "Health a…", false, []⟩,
  ⟨"17", "Control …", false, []⟩,
  ⟨"170", "General …", true, ["- rev. 199…"]⟩,
  ⟨"171", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"172", "Daisyfie…", false, []⟩,
  ⟨"173", "Traffic …", false, []⟩,
  ⟨"174", "Mental H…", false, ["Reg. 2 a…", "Reg. 3 s…", "Regs. 4,…", "Sch. am.…"]⟩,
  ⟨"175", "Magistra…", false, []⟩,
  ⟨"176", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"177", "One-Way …", false, []⟩,
  ⟨"178", "Wheatfie…", true, ["- rev. 200…"]⟩,
  ⟨"179", "Social S…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 s…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 12A…", "Reg. 13A…", "Reg. 13B…", "Reg. 15 …", "Reg. 18 …", "Reg. 18A…", "Reg. 18B…", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Regs. 28…", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 36 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"18", "Nursing …", true, ["- Null and…"]⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Linn Roa…", false, []⟩,
  ⟨"182", "Route DR…", false, []⟩,
  ⟨"183", "Route UR…", false, []⟩,
  ⟨"184", "Rules of…", false, []⟩,
  ⟨"185", "Public H…", false, []⟩,
  ⟨"186", "Road Rac…", true, []⟩,
  ⟨"187", "Road Rac…", true, []⟩,
  ⟨"188", "Notifica…", true, ["- rev. 199…"]⟩,
  ⟨"189", "Fairhill…", false, []⟩,
  ⟨"19", "Home Pur…", false, []⟩,
  ⟨"190", "Route C2…", false, []⟩,
  ⟨"191", "Industri…", false, []⟩
]
private def catalogueNumbers : List String := ["143", "144", "145", "148", "149", "150", "151", "152", "154", "155", "156", "157", "158", "159", "16", "160", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "171", "173", "174", "175", "176", "177", "179", "18", "184", "185", "188", "19", "191"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
