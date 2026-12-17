import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"171", "Parking …", false, ["Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"172", "Environm…", true, ["- rev. 201…"]⟩,
  ⟨"173", "Restrict…", false, []⟩,
  ⟨"174", "Loading …", false, []⟩,
  ⟨"175", "Roads (C…", false, []⟩,
  ⟨"176", "Loans fo…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 14A…", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…"]⟩,
  ⟨"177", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"178", "Parking …", false, ["Sch. 3 a…"]⟩,
  ⟨"179", "Parking …", false, ["Order am…", "Arts. 1-…", "Schs. 1,…"]⟩,
  ⟨"18", "Income S…", false, []⟩,
  ⟨"180", "Parking …", false, []⟩,
  ⟨"181", "Employer…", false, []⟩,
  ⟨"182", "Parking …", false, []⟩,
  ⟨"183", "Parking …", false, []⟩,
  ⟨"184", "Rate Rel…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 14 …", "Reg. 18 …", "Reg. 19 …", "Reg. 24 …", "Reg. 25 …", "Reg. 29 …", "Reg. 38 …"]⟩,
  ⟨"185", "Jobseeke…", false, []⟩,
  ⟨"186", "Mesothel…", true, ["- rev. 201…"]⟩,
  ⟨"187", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"188", "Pharmace…", false, []⟩,
  ⟨"189", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"19", "County C…", false, []⟩,
  ⟨"190", "Welfare …", false, ["Art. 4 a…", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 a…", "Art. 8 r…", "Arts. 10…", "Art. 24 …"]⟩,
  ⟨"191", "Motor Ve…", false, []⟩,
  ⟨"192", "Manor, B…", false, []⟩,
  ⟨"193", "Granemor…", false, []⟩,
  ⟨"194", "Dalton S…", false, []⟩,
  ⟨"195", "Meadow L…", false, []⟩,
  ⟨"196", "One-Way …", false, []⟩,
  ⟨"197", "Urban Cl…", false, []⟩,
  ⟨"198", "Environm…", false, []⟩,
  ⟨"199", "Employme…", false, []⟩,
  ⟨"2", "Air Qual…", false, []⟩,
  ⟨"20", "A509 Der…", false, []⟩,
  ⟨"200", "Healthy …", false, []⟩,
  ⟨"201", "Natural …", false, []⟩,
  ⟨"202", "Waste Ma…", false, []⟩,
  ⟨"203", "Bereavem…", true, ["- rev. 201…"]⟩,
  ⟨"204", "Parking …", false, []⟩,
  ⟨"205", "Social S…", false, []⟩,
  ⟨"206", "On-Stree…", false, ["Sch. 2 a…", "Sch. 4 a…"]⟩
]
private def catalogueNumbers : List String := ["171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
