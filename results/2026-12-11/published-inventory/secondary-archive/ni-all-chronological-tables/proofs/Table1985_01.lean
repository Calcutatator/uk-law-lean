import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"141", "Superann…", false, []⟩,
  ⟨"142", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"143", "Churchil…", false, []⟩,
  ⟨"144", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"145", "Road Rac…", true, []⟩,
  ⟨"146", "Redundan…", false, []⟩,
  ⟨"147", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"148", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"149", "Road Rac…", true, []⟩,
  ⟨"15", "Baking W…", false, []⟩,
  ⟨"150", "Road Rac…", true, []⟩,
  ⟨"151", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"152", "Access t…", false, []⟩,
  ⟨"153", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"154", "Bankrupt…", false, []⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Motor Ha…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Route B1…", false, []⟩,
  ⟨"159", "Ballynah…", false, []⟩,
  ⟨"16", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"160", "Avoneil …", false, []⟩,
  ⟨"161", "Landing …", false, ["Saved - …", "Restr.- …", "Art. 3 s…", "Art. 3 a…", "Art. 4 r…", "Art. 5 r…", "Sch. sub…"]⟩,
  ⟨"162", "Diseases…", false, []⟩,
  ⟨"163", "Lead in …", true, ["- rev. 200…"]⟩,
  ⟨"164", "Judgment…", false, []⟩,
  ⟨"165", "Bankrupt…", false, []⟩,
  ⟨"166", "Companie…", false, []⟩,
  ⟨"167", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"168", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"169", "Game Bir…", true, ["- expired"]⟩,
  ⟨"17", "Statutor…", false, []⟩,
  ⟨"170", "Rules of…", false, []⟩,
  ⟨"171", "Route A1…", false, []⟩,
  ⟨"172", "Road Rac…", true, []⟩,
  ⟨"173", "Road Rac…", true, []⟩,
  ⟨"174", "Guard Do…", false, []⟩,
  ⟨"175", "Control …", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Regs. 13…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 6 a…", "Sch. 7 a…", "Sch. 7A …"]⟩,
  ⟨"176", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"177", "Whitechu…", false, []⟩,
  ⟨"178", "Hope Str…", false, []⟩,
  ⟨"179", "Tandrage…", false, []⟩,
  ⟨"18", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"180", "Mount Ve…", false, []⟩,
  ⟨"181", "Route C2…", false, []⟩,
  ⟨"182", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"183", "Industri…", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"187", "Delacher…", false, []⟩,
  ⟨"188", "Water an…", false, []⟩,
  ⟨"189", "Malfin D…", false, []⟩,
  ⟨"19", "One-Way …", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"190", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"191", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"192", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"193", "Large Pr…", true, ["- rev. 198…"]⟩,
  ⟨"194", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"195", "Bankrupt…", false, ["- rev. wit…"]⟩,
  ⟨"196", "Companie…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["141", "142", "144", "146", "148", "15", "151", "152", "153", "154", "157", "16", "161", "162", "163", "164", "165", "166", "167", "168", "169", "17", "170", "174", "175", "176", "18", "182", "183", "184", "186", "188", "19", "190", "191", "192", "193", "194", "195", "196"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
