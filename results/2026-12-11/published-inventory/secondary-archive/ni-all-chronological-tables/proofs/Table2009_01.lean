import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"147", "Pensions…", false, []⟩,
  ⟨"148", "Loading …", false, []⟩,
  ⟨"149", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"15", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"150", "Superann…", false, []⟩,
  ⟨"151", "Travelli…", false, []⟩,
  ⟨"152", "General …", false, []⟩,
  ⟨"153", "Optical …", false, []⟩,
  ⟨"154", "Renewabl…", false, ["Regs. mo…", "Art. 2 a…", "Art. 2 r…", "Art. 3 a…", "Art. 4 a…", "Art. 4A …", "Art. 5 a…", "Art. 9 a…", "Art. 10 …", "Art. 11 …", "Art. 12 …", "Art. 13 …", "Art. 15 …", "Art. 18A…", "Art. 21 …", "Arts. 21…", "Art. 21B…", "Art. 21Z…", "Art. 22 …", "Arts. 22…", "Art. 23 …", "Art. 24 …", "Art. 25 …", "Art. 26 …", "Arts. 26…", "Art. 27 …", "Arts. 27…", "Art. 27A…", "Art. 27B…", "Art. 28 …", "Art. 28A…", "Arts. 29…", "Art. 29 …", "Art. 30 …", "Art. 31 …", "Art. 34 …", "Art. 37 …", "Art. 37A…", "Art. 41 …", "Art. 46 …", "Art. 46A…", "Art. 46B…", "Art. 49 …", "Art. 50A…", "Art. 52 …", "Art. 53 …", "Schs. A1…", "Sch. A1A…", "Sch. A1 …", "Sch. A2 …", "Sch. 1 a…", "Sch. 2 a…", "Schs. 3A…", "Sch. 3A …"]⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Waste Ba…", false, []⟩,
  ⟨"158", "Criminal…", false, []⟩,
  ⟨"159", "Waste Ba…", false, ["Regs. mo…", "Reg. 2 a…"]⟩,
  ⟨"16", "General …", false, []⟩,
  ⟨"160", "Moira Ro…", false, []⟩,
  ⟨"161", "Allocati…", false, []⟩,
  ⟨"162", "Road Rac…", true, []⟩,
  ⟨"163", "One-Way …", false, []⟩,
  ⟨"164", "Prohibit…", false, []⟩,
  ⟨"165", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"166", "Pharmace…", false, []⟩,
  ⟨"167", "Purity C…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Environm…", false, []⟩,
  ⟨"169", "Criminal…", false, []⟩,
  ⟨"17", "Planning…", false, []⟩,
  ⟨"170", "Loading …", false, []⟩,
  ⟨"171", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"172", "Public A…", false, []⟩,
  ⟨"173", "Rehabili…", false, []⟩,
  ⟨"174", "Whole of…", false, []⟩,
  ⟨"175", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"176", "County C…", false, []⟩,
  ⟨"177", "Sea Fish…", false, []⟩,
  ⟨"178", "Waste Ma…", false, []⟩,
  ⟨"179", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"18", "B2 Plant…", false, []⟩,
  ⟨"180", "Henry St…", false, []⟩,
  ⟨"181", "Cycle Ro…", false, []⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Educatio…", false, []⟩,
  ⟨"184", "Fluorina…", true, ["- rev. 201…"]⟩,
  ⟨"185", "Road Rac…", true, []⟩,
  ⟨"186", "Charges …", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"187", "Taxis (B…", true, ["- rev. 202…"]⟩,
  ⟨"188", "Health a…", false, []⟩,
  ⟨"189", "One-Way …", false, []⟩,
  ⟨"19", "County C…", false, []⟩,
  ⟨"190", "Ridgeway…", false, []⟩,
  ⟨"191", "Pharmace…", false, ["Reg. 3 r…"]⟩,
  ⟨"192", "Health a…", false, []⟩,
  ⟨"193", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"194", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"195", "Domestic…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…"]⟩,
  ⟨"196", "Extingui…", false, []⟩,
  ⟨"197", "Ardnaval…", false, []⟩,
  ⟨"198", "Ballyclo…", false, []⟩,
  ⟨"199", "Parking …", false, ["Art. 2 a…", "Art. 4A …", "Art. 5 a…", "Sch. 2A …", "Sch. 3 a…"]⟩,
  ⟨"2", "Beef and…", true, ["- rev. 201…"]⟩,
  ⟨"20", "Special …", false, []⟩,
  ⟨"200", "Parking …", false, []⟩,
  ⟨"201", "Insolven…", false, []⟩,
  ⟨"202", "Insolven…", false, []⟩
]
private def catalogueNumbers : List String := ["147", "149", "150", "151", "152", "153", "154", "157", "158", "159", "16", "161", "166", "167", "168", "169", "17", "172", "173", "174", "176", "177", "178", "179", "181", "183", "184", "186", "187", "188", "19", "191", "192", "195", "197", "198", "2", "20", "201", "202"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
