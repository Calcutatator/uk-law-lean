import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"282", "Pension …", false, []⟩,
  ⟨"283", "Roads (S…", true, ["- rev. 201…"]⟩,
  ⟨"284", "Motor Ha…", false, ["Bye-Law …"]⟩,
  ⟨"285", "Planning…", false, []⟩,
  ⟨"286", "Contract…", false, ["Art. 2 a…", "Art. 2 r…"]⟩,
  ⟨"287", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"288", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"289", "Disabili…", false, []⟩,
  ⟨"29", "Clanconn…", false, []⟩,
  ⟨"290", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"291", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"292", "Belfast …", false, ["Art. 1 a…", "Art. 3 a…", "Art. 5 a…", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"293", "South Ea…", false, ["Art. 3 a…", "Art. 5 a…", "Sch. am.…"]⟩,
  ⟨"294", "Southern…", false, ["Art. 3 a…", "Art. 5 a…", "Sch. am.…"]⟩,
  ⟨"295", "Northern…", false, ["Art. 3 a…", "Art. 5 a…", "Sch. am.…"]⟩,
  ⟨"296", "Western …", false, ["Art. 3 a…", "Art. 5 a…", "Sch. am.…"]⟩,
  ⟨"297", "Occupati…", false, ["Reg. 3 r…"]⟩,
  ⟨"298", "Employer…", true, ["- rev. 200…"]⟩,
  ⟨"299", "One-Way …", false, []⟩,
  ⟨"3", "Food Hyg…", false, ["Reg. 2 a…", "Regs. 2,…", "Reg. 5 a…", "Reg. 9 a…", "Reg. 13 …", "Reg. 17 …", "Reg. 20 …", "Reg. 21 …", "Reg. 29A…", "Reg. 30 …", "Reg. 32 …", "Sch. 1 s…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2A …", "Sch. 3 r…", "Sch. 3 a…", "Sch. 3 s…", "Sch. 4 a…", "Sch. 6 a…", "Sch. 6A …", "Sch. 7 r…"]⟩,
  ⟨"30", "Higher E…", false, []⟩,
  ⟨"300", "Sea Fish…", false, ["Pts. 2 -…", "Art. 2 r…"]⟩,
  ⟨"301", "Social S…", false, ["Regs. 2,…"]⟩,
  ⟨"302", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"303", "Farm Sub…", false, []⟩,
  ⟨"304", "Family P…", false, []⟩,
  ⟨"305", "Rules of…", false, []⟩,
  ⟨"306", "Road Rac…", true, []⟩,
  ⟨"307", "Educatio…", false, ["Reg. 8 r…"]⟩,
  ⟨"308", "One-Way …", false, []⟩,
  ⟨"309", "Route F1…", false, []⟩,
  ⟨"31", "Off-Stre…", false, []⟩,
  ⟨"310", "Divorce …", false, []⟩,
  ⟨"311", "Dissolut…", false, []⟩,
  ⟨"312", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"313", "Police S…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"314", "One-way …", true, ["- rev. 200…"]⟩,
  ⟨"315", "One-way …", true, ["- rev. 200…"]⟩,
  ⟨"316", "One-Way …", false, []⟩,
  ⟨"317", "Urban Cl…", true, ["- rev. 201…"]⟩,
  ⟨"318", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"319", "Health a…", false, []⟩,
  ⟨"32", "Motor Ve…", false, []⟩,
  ⟨"320", "Social S…", false, []⟩,
  ⟨"321", "Ozone De…", true, ["- rev. 201…"]⟩,
  ⟨"322", "Knockrum…", false, []⟩,
  ⟨"323", "Killaney…", false, []⟩,
  ⟨"324", "Kernan G…", false, []⟩,
  ⟨"325", "Steps Ro…", false, []⟩,
  ⟨"326", "Markvill…", false, []⟩,
  ⟨"327", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"328", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"329", "Educatio…", false, []⟩,
  ⟨"33", "Insolven…", false, ["Appl. wi…", "Pt. 2 re…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"330", "Seed Pot…", false, []⟩,
  ⟨"331", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"332", "Special …", false, []⟩,
  ⟨"333", "Travelli…", false, []⟩,
  ⟨"334", "Misuse o…", false, ["Reg. 8 r…"]⟩
]
private def catalogueNumbers : List String := ["282", "284", "285", "286", "287", "289", "290", "291", "292", "293", "294", "295", "296", "297", "298", "3", "30", "300", "301", "302", "303", "304", "305", "307", "310", "311", "312", "313", "319", "32", "320", "321", "328", "329", "33", "330", "331", "332", "333", "334"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
