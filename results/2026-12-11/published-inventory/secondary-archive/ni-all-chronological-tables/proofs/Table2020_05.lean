import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"288", "Health P…", false, []⟩,
  ⟨"289", "Health P…", false, []⟩,
  ⟨"29", "Public S…", false, []⟩,
  ⟨"290", "Health P…", false, ["Regs. am…", "Reg. 1 a…"]⟩,
  ⟨"291", "Food and…", false, []⟩,
  ⟨"292", "Planning…", false, []⟩,
  ⟨"293", "Plant He…", false, ["Reg. 44 …", "Sch. 2 a…"]⟩,
  ⟨"294", "Marketin…", false, []⟩,
  ⟨"295", "Educatio…", false, []⟩,
  ⟨"296", "Further …", false, []⟩,
  ⟨"297", "State Pe…", false, []⟩,
  ⟨"298", "State Pe…", false, []⟩,
  ⟨"299", "Motor Ve…", false, []⟩,
  ⟨"3", "Industri…", false, []⟩,
  ⟨"30", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"300", "Planning…", false, []⟩,
  ⟨"301", "Seed Mar…", false, ["Reg. 1 a…"]⟩,
  ⟨"302", "Seeds (V…", false, []⟩,
  ⟨"303", "EU Ferti…", false, []⟩,
  ⟨"304", "Fluorina…", false, []⟩,
  ⟨"305", "Gas (Amd…", false, []⟩,
  ⟨"306", "Electric…", false, []⟩,
  ⟨"307", "Electric…", false, []⟩,
  ⟨"308", "Rate Rel…", false, []⟩,
  ⟨"309", "Special …", false, []⟩,
  ⟨"31", "Electric…", false, []⟩,
  ⟨"310", "Addition…", true, ["- rev. 202…"]⟩,
  ⟨"311", "Parking …", false, []⟩,
  ⟨"312", "Parking …", false, []⟩,
  ⟨"313", "Parking …", false, []⟩,
  ⟨"314", "Waiting …", false, []⟩,
  ⟨"315", "Parking …", false, []⟩,
  ⟨"316", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"317", "Withdraw…", true, []⟩,
  ⟨"318", "Pension …", false, []⟩,
  ⟨"319", "Seed Mar…", false, []⟩,
  ⟨"32", "Statutor…", false, ["Reg. 3 r…"]⟩,
  ⟨"320", "Corporat…", false, []⟩,
  ⟨"321", "Corporat…", false, []⟩,
  ⟨"322", "Seed Mar…", false, []⟩,
  ⟨"323", "Health P…", false, []⟩
]
private def catalogueNumbers : List String := ["288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314", "315", "316", "318", "319", "32", "320", "321", "322", "323"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
