import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"171", "Parking …", false, ["Arts. 1-…", "Schs. re…"]⟩,
  ⟨"172", "Plant He…", false, []⟩,
  ⟨"173", "Industri…", false, []⟩,
  ⟨"174", "Rehabili…", false, []⟩,
  ⟨"175", "Child Ma…", false, []⟩,
  ⟨"176", "Roads (S…", false, []⟩,
  ⟨"177", "Motor Ha…", false, []⟩,
  ⟨"178", "Magistra…", false, []⟩,
  ⟨"179", "Criminal…", false, []⟩,
  ⟨"18", "Charitie…", false, []⟩,
  ⟨"180", "Bus and …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…"]⟩,
  ⟨"181", "Police a…", false, []⟩,
  ⟨"182", "Child Su…", false, ["Pt. 3A i…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 8 a…"]⟩,
  ⟨"183", "Pensions…", false, []⟩,
  ⟨"184", "Animal B…", true, ["- rev. 201…"]⟩,
  ⟨"185", "Sexual O…", false, []⟩,
  ⟨"186", "Bus and …", false, []⟩,
  ⟨"187", "Road Rac…", true, []⟩,
  ⟨"188", "Local Go…", false, ["Pt. 3 in…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 16A…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 31 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 46 …", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Reg. 50 …", "Reg. 51 …", "Reg. 52 …", "Reg. 53 …", "Reg. 54 …", "Reg. 55 …", "Reg. 57 …", "Reg. 58 …", "Reg. 62 …", "Reg. 66 …", "Reg. 68 …", "Reg. 70 …", "Reg. 71 …", "Reg. 72 …", "Reg. 74 …", "Reg. 75 …", "Reg. 77 …", "Regs. 79…", "Reg. 80 …", "Reg. 84 …", "Reg. 85 …", "Reg. 87 …", "Reg. 89 …", "Reg. 90 …", "Reg. 91 …", "Reg. 92 …", "Reg. 93 …", "Reg. 96 …", "Reg. 99 …", "Reg. 102…", "Reg. 105…", "Reg. 106…", "Reg. 108…", "Reg. 109…", "Reg. 110…", "Reg. 111…", "Reg. 112…", "Reg. 113…", "Reg. 114…", "Regs. 12…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"189", "Local Go…", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4A-…", "Reg. 4H …", "Reg. 4I …", "Reg. 4J …", "Reg. 5 a…", "Reg. 6 r…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 9A …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 21 …", "Sch. 1 r…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 5 a…"]⟩,
  ⟨"19", "Police S…", false, []⟩,
  ⟨"190", "Planning…", false, []⟩,
  ⟨"191", "Child Su…", false, ["Reg. 6 a…"]⟩,
  ⟨"192", "Jobseeke…", false, []⟩,
  ⟨"193", "Child Su…", false, []⟩,
  ⟨"194", "Child Ma…", false, []⟩,
  ⟨"195", "Pension …", false, []⟩,
  ⟨"196", "Trade in…", false, []⟩,
  ⟨"197", "Business…", false, []⟩,
  ⟨"198", "Energy E…", false, ["Reg. 12 …", "Reg. 13 …"]⟩,
  ⟨"199", "Meadowla…", false, []⟩,
  ⟨"2", "General …", false, []⟩,
  ⟨"20", "Misuse o…", false, []⟩,
  ⟨"200", "Motor Ha…", false, []⟩,
  ⟨"201", "Lower Ga…", false, []⟩,
  ⟨"202", "Waste El…", false, []⟩,
  ⟨"203", "Pensions…", false, []⟩,
  ⟨"204", "Pensions…", false, ["Pt. 16 r…", "Reg. 73 …"]⟩,
  ⟨"205", "Road Rac…", true, []⟩,
  ⟨"206", "Road Pas…", false, ["Reg. 1 a…", "Reg. 6 a…", "Reg. 7 a…"]⟩
]
private def catalogueNumbers : List String := ["171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel
