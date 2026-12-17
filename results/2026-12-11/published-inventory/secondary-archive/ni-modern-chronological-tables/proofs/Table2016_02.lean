import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"174", "Renewabl…", false, []⟩,
  ⟨"175", "Employme…", false, []⟩,
  ⟨"176", "Employme…", false, []⟩,
  ⟨"177", "Public S…", false, []⟩,
  ⟨"178", "Welfare …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 4D …", "Reg. 4E …", "Reg. 4H …", "Regs. 4B…", "Reg. 7 a…", "Reg. 8A …", "Reg. 9A …", "Reg. 9 a…", "Reg. 10 …", "Regs. 10…", "Reg. 13 …"]⟩,
  ⟨"179", "Road Rac…", true, []⟩,
  ⟨"18", "Rates (T…", false, ["Art. 2 r…"]⟩,
  ⟨"180", "Tobacco …", false, ["Sch. sub…"]⟩,
  ⟨"181", "Road Tra…", false, []⟩,
  ⟨"182", "Road Tra…", false, []⟩,
  ⟨"183", "Local Go…", false, []⟩,
  ⟨"184", "Public S…", false, []⟩,
  ⟨"185", "Thorburn…", false, []⟩,
  ⟨"186", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"187", "Weights …", false, []⟩,
  ⟨"188", "Social S…", false, []⟩,
  ⟨"189", "Social S…", false, ["Sch. am.…"]⟩,
  ⟨"19", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"190", "Seed Pot…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 21 …", "Reg. 24A…", "Reg. 25 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"191", "Sex Disc…", false, []⟩,
  ⟨"192", "Occupati…", false, []⟩,
  ⟨"193", "Child Su…", false, []⟩,
  ⟨"194", "Penalty …", false, []⟩,
  ⟨"195", "Pensions…", false, []⟩,
  ⟨"196", "Automati…", true, ["- rev. 201…"]⟩,
  ⟨"197", "Criminal…", false, []⟩,
  ⟨"198", "Criminal…", false, []⟩,
  ⟨"199", "Access t…", false, []⟩,
  ⟨"2", "Passenge…", false, []⟩,
  ⟨"20", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"200", "Legal Ai…", false, []⟩,
  ⟨"201", "Legal Ai…", false, []⟩,
  ⟨"202", "Civil Le…", false, []⟩,
  ⟨"203", "Insolven…", false, []⟩,
  ⟨"204", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"205", "General …", false, ["Sch. am.…"]⟩,
  ⟨"206", "Road Rac…", true, []⟩,
  ⟨"207", "Educatio…", false, []⟩,
  ⟨"208", "Social S…", false, []⟩,
  ⟨"209", "Road Rac…", true, []⟩
]
private def catalogueNumbers : List String := ["174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel
