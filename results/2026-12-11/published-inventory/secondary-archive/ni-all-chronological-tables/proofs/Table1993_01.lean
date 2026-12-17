import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"149", "Social S…", false, ["Reg. 1 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"15", "Register…", false, []⟩,
  ⟨"150", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"151", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"152", "Statutor…", false, ["Art. 2 r…"]⟩,
  ⟨"153", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"154", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"155", "Inshore …", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…"]⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Child Su…", false, []⟩,
  ⟨"158", "General …", true, ["- rev. 199…"]⟩,
  ⟨"159", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"16", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"160", "Moynaver…", false, []⟩,
  ⟨"161", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"162", "Health a…", false, []⟩,
  ⟨"163", "Resident…", false, ["Regs. 2,…"]⟩,
  ⟨"164", "Child Su…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Regs. 4,…", "Reg. 5 r…"]⟩,
  ⟨"165", "Social S…", false, ["Regs. 2,…", "Reg. 4 r…"]⟩,
  ⟨"166", "Temporar…", true, []⟩,
  ⟨"167", "Income S…", false, []⟩,
  ⟨"168", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"169", "Child Be…", false, ["Reg. 2 r…"]⟩,
  ⟨"17", "Church R…", false, []⟩,
  ⟨"170", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"171", "Medicine…", false, []⟩,
  ⟨"172", "Medicine…", false, []⟩,
  ⟨"173", "Plastic …", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 i…", "Sch. 3 a…"]⟩,
  ⟨"174", "Child Su…", false, []⟩,
  ⟨"175", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"176", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"177", "Route A5…", false, []⟩,
  ⟨"178", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"179", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"18", "Dundrum …", false, []⟩,
  ⟨"180", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"181", "Superann…", false, []⟩,
  ⟨"182", "Road Rac…", true, []⟩,
  ⟨"183", "Friendly…", false, []⟩,
  ⟨"184", "Industri…", false, []⟩,
  ⟨"185", "Code of …", false, ["- rev. wit…"]⟩,
  ⟨"186", "Code of …", false, []⟩,
  ⟨"187", "Colleges…", false, []⟩,
  ⟨"188", "Temporar…", true, []⟩,
  ⟨"189", "West Str…", false, []⟩,
  ⟨"19", "Provisio…", true, ["- rev. 199…"]⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"192", "Animal B…", true, ["- rev. 200…"]⟩,
  ⟨"193", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"194", "Magistra…", false, []⟩
]
private def catalogueNumbers : List String := ["149", "15", "150", "151", "152", "153", "154", "155", "157", "158", "159", "16", "161", "162", "163", "164", "165", "166", "167", "168", "169", "170", "173", "174", "175", "176", "178", "179", "180", "181", "183", "184", "185", "186", "187", "19", "191", "192", "193", "194"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
