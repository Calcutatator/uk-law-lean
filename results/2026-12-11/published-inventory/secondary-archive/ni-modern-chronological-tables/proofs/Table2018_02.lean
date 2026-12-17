import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"172", "Social S…", false, []⟩,
  ⟨"173", "Misuse o…", false, []⟩,
  ⟨"174", "Misuse o…", false, []⟩,
  ⟨"175", "Loading …", false, []⟩,
  ⟨"176", "Withdraw…", true, []⟩,
  ⟨"177", "One-Way …", false, []⟩,
  ⟨"178", "Pond Par…", false, []⟩,
  ⟨"179", "Parking …", false, ["Art. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"18", "Areas of…", false, []⟩,
  ⟨"180", "Motor Ha…", false, ["Bye-Laws…"]⟩,
  ⟨"181", "Extingui…", false, []⟩,
  ⟨"182", "Occupati…", false, []⟩,
  ⟨"183", "Marketin…", false, []⟩,
  ⟨"184", "Plant He…", false, ["- rev. wit…"]⟩,
  ⟨"185", "Sea Fish…", false, []⟩,
  ⟨"186", "Material…", false, []⟩,
  ⟨"187", "Universa…", false, []⟩,
  ⟨"188", "Pesticid…", false, ["Reg. 4 a…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"189", "Withdraw…", true, []⟩,
  ⟨"19", "One-Way …", false, []⟩,
  ⟨"190", "Environm…", false, []⟩,
  ⟨"191", "Beef and…", false, []⟩,
  ⟨"192", "Social F…", false, []⟩,
  ⟨"193", "Harbour …", false, []⟩,
  ⟨"194", "Sex Disc…", false, []⟩,
  ⟨"195", "Recovery…", false, []⟩,
  ⟨"196", "Water En…", false, []⟩,
  ⟨"197", "Parking …", false, ["Art. 1 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"198", "Parking …", false, ["Art. 1 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"199", "Parking …", false, ["Art. 1 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"2", "Housing …", false, []⟩,
  ⟨"20", "U7882 Ol…", false, []⟩,
  ⟨"200", "Environm…", false, []⟩,
  ⟨"201", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"202", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"203", "Schools …", false, []⟩,
  ⟨"204", "Zootechn…", false, []⟩,
  ⟨"205", "Occupati…", false, []⟩,
  ⟨"206", "Fluorina…", false, []⟩,
  ⟨"207", "State Pe…", false, []⟩,
  ⟨"208", "State Pe…", false, []⟩,
  ⟨"209", "Housing …", false, []⟩
]
private def catalogueNumbers : List String := ["172", "173", "174", "175", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206", "207", "208", "209"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
