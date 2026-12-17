import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"172", "Road Rac…", true, []⟩,
  ⟨"173", "Motorway…", false, []⟩,
  ⟨"174", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Biosecur…", false, []⟩,
  ⟨"177", "College …", false, []⟩,
  ⟨"178", "Road Rac…", true, []⟩,
  ⟨"179", "Motor Ve…", false, []⟩,
  ⟨"18", "Rates (A…", false, []⟩,
  ⟨"180", "Control …", false, ["Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"181", "Motor Ve…", false, []⟩,
  ⟨"182", "Taxis (L…", true, ["- rev. 201…"]⟩,
  ⟨"183", "Penalty …", false, []⟩,
  ⟨"184", "Companie…", false, ["Art. 2 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"185", "Social F…", true, ["- rev. 202…"]⟩,
  ⟨"186", "Employer…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 13 …", "Reg. 14 …"]⟩,
  ⟨"187", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"188", "Air Qual…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 18 …", "Reg. 19 …", "Reg. 25 …", "Reg. 28 …", "Sch. 1 a…"]⟩,
  ⟨"189", "Road Rac…", true, []⟩,
  ⟨"19", "School A…", false, []⟩,
  ⟨"190", "Road Rac…", true, []⟩,
  ⟨"191", "Road Rac…", true, []⟩,
  ⟨"192", "Road Rac…", true, []⟩,
  ⟨"193", "Public S…", false, []⟩,
  ⟨"194", "Rate Rel…", false, []⟩,
  ⟨"195", "Census O…", true, ["- rev. 202…"]⟩,
  ⟨"196", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"197", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"198", "Marketin…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 15 …", "Regs. 15…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 21 …", "Reg. 25 …", "Sch. 1 a…", "Sch. 2 s…"]⟩,
  ⟨"199", "Foyle Ar…", false, ["Reg. 2 a…"]⟩,
  ⟨"2", "Wild Bir…", false, []⟩,
  ⟨"20", "Pensions…", false, []⟩,
  ⟨"200", "Social S…", false, ["Reg. 3 r…", "Reg. 9 r…"]⟩,
  ⟨"201", "Travelli…", false, []⟩,
  ⟨"202", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"203", "Weights …", false, []⟩,
  ⟨"204", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"205", "Prohibit…", false, []⟩,
  ⟨"206", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"207", "Roads (S…", false, ["Sch. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
