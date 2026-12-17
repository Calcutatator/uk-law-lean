import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"172", "Road Rac…", true, []⟩,
  ⟨"173", "Road Rac…", true, []⟩,
  ⟨"174", "Certific…", false, []⟩,
  ⟨"175", "Planning…", false, []⟩,
  ⟨"176", "Planning…", false, []⟩,
  ⟨"177", "Planning…", false, []⟩,
  ⟨"178", "Human Me…", false, []⟩,
  ⟨"179", "Social S…", false, []⟩,
  ⟨"18", "Salaries…", true, ["- rev. 201…"]⟩,
  ⟨"180", "Pensions…", false, []⟩,
  ⟨"181", "Public S…", false, []⟩,
  ⟨"182", "Conserva…", false, []⟩,
  ⟨"183", "Local Go…", false, []⟩,
  ⟨"184", "Social S…", false, []⟩,
  ⟨"185", "Employme…", false, []⟩,
  ⟨"186", "Recovery…", false, []⟩,
  ⟨"187", "Planning…", false, []⟩,
  ⟨"188", "Planning…", false, []⟩,
  ⟨"189", "Planning…", false, []⟩,
  ⟨"19", "Housing …", false, []⟩,
  ⟨"190", "Serious …", false, []⟩,
  ⟨"191", "Common A…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Sch. rev…"]⟩,
  ⟨"192", "Common A…", false, ["Reg. 1 a…", "Reg. 7 a…", "Sch. am.…"]⟩,
  ⟨"193", "Legal Ai…", false, []⟩,
  ⟨"194", "Access t…", false, []⟩,
  ⟨"195", "Civil Le…", false, ["Reg. 2 a…", "Reg. 15 …", "Reg. 17 …", "Reg. 41 …", "Reg. 42 …", "Reg. 49 …", "Reg. 50 …"]⟩,
  ⟨"196", "Civil Le…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 10 …", "Reg. 20 …", "Reg. 21 …", "Reg. 25 …", "Reg. 26 …", "Reg. 30 …", "Reg. 35 …", "Reg. 36 …"]⟩,
  ⟨"197", "Civil Le…", false, []⟩,
  ⟨"198", "Civil Le…", false, []⟩,
  ⟨"199", "Civil Le…", false, []⟩,
  ⟨"2", "Housing …", false, []⟩,
  ⟨"20", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"200", "Civil Le…", false, []⟩,
  ⟨"201", "Civil Le…", false, ["Art. 6 a…", "Art. 8 a…", "Art. 9 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"202", "Civil Le…", false, []⟩,
  ⟨"203", "Criminal…", false, []⟩,
  ⟨"204", "Register…", false, []⟩,
  ⟨"205", "Health a…", true, ["- rev. 201…"]⟩,
  ⟨"206", "Pensions…", false, []⟩,
  ⟨"207", "Social S…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
