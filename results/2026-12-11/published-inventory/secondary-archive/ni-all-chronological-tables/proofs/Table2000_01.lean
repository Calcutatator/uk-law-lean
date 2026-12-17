import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"149", "Public S…", false, []⟩,
  ⟨"15", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"150", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"151", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"152", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"153", "Road Rac…", true, []⟩,
  ⟨"154", "Road Rac…", true, []⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Off - St…", true, ["- rev. 200…"]⟩,
  ⟨"157", "Razor Sh…", false, []⟩,
  ⟨"158", "Undersiz…", false, []⟩,
  ⟨"159", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"16", "Traffic …", false, []⟩,
  ⟨"160", "Local Go…", false, []⟩,
  ⟨"161", "Motor Cy…", false, ["Regs. 1,…"]⟩,
  ⟨"162", "Medicine…", false, []⟩,
  ⟨"163", "Medicine…", false, []⟩,
  ⟨"164", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"165", "Land Reg…", false, []⟩,
  ⟨"166", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"167", "Land Reg…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Census O…", false, []⟩,
  ⟨"169", "Road Veh…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 11A…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 21 …", "Reg. 23 …", "Reg. 23A…", "Reg. 26 …", "Reg. 27 …", "Reg. 27A…", "Reg. 30 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 4 a…", "Sch. 7 a…", "Sch. 10 …", "Sch. 14 …", "Sch. 15 …", "Sch. 17 …", "Sch. 18 …", "Sch. 19 …", "Sch. 21 …", "Sch. 22 …", "Sch. 24A…"]⟩,
  ⟨"17", "One - Wa…", false, []⟩,
  ⟨"170", "Road Rac…", true, []⟩,
  ⟨"171", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"172", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"173", "Parking …", false, []⟩,
  ⟨"174", "Road Rac…", true, []⟩,
  ⟨"175", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"176", "One - Wa…", false, []⟩,
  ⟨"177", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"178", "Local Go…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 12A…", "Sch. Pt.…"]⟩,
  ⟨"179", "Inspecti…", false, []⟩,
  ⟨"18", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"182", "Welfare …", false, []⟩,
  ⟨"183", "Social S…", false, []⟩,
  ⟨"184", "Horse Ra…", true, ["- rev. 200…"]⟩,
  ⟨"185", "Food (An…", false, []⟩,
  ⟨"186", "Tetrachl…", false, []⟩,
  ⟨"187", "Medical …", true, ["- rev. 202…"]⟩,
  ⟨"188", "Colours …", true, ["- rev. 200…"]⟩,
  ⟨"189", "Genetica…", true, ["- rev. 200…"]⟩,
  ⟨"19", "Traffic …", false, []⟩,
  ⟨"190", "Food Pro…", false, []⟩,
  ⟨"191", "Meat (En…", true, ["- rev. 201…"]⟩,
  ⟨"192", "Employme…", false, []⟩,
  ⟨"193", "Employme…", false, []⟩,
  ⟨"194", "Ionising…", true, ["- rev. 201…"]⟩,
  ⟨"195", "Social S…", false, []⟩,
  ⟨"196", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"197", "Jobseeke…", false, []⟩,
  ⟨"198", "Census R…", true, ["- rev. 201…"]⟩,
  ⟨"199", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"20", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"200", "Crabs an…", false, ["Art. 2 a…", "Art. 4 a…"]⟩,
  ⟨"201", "One - Wa…", true, ["- rev. 200…"]⟩,
  ⟨"202", "One - Wa…", false, ["Sch. 1 a…"]⟩,
  ⟨"203", "Motor Ha…", false, []⟩,
  ⟨"204", "Banbridg…", false, []⟩,
  ⟨"205", "Brentwoo…", false, []⟩,
  ⟨"206", "Braniel …", false, []⟩,
  ⟨"207", "Riverdal…", false, []⟩,
  ⟨"208", "Route A4…", false, []⟩,
  ⟨"209", "Welfare …", false, []⟩
]
private def catalogueNumbers : List String := ["149", "150", "151", "152", "157", "158", "160", "161", "165", "167", "168", "169", "171", "175", "177", "178", "179", "181", "182", "183", "184", "185", "186", "187", "188", "189", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "200", "203", "209"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
