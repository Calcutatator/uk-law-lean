import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"171", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"172", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"173", "Taxis (E…", false, ["Sch. sub…"]⟩,
  ⟨"174", "Road Rac…", true, []⟩,
  ⟨"175", "Road Rac…", true, []⟩,
  ⟨"176", "Off-Stre…", false, []⟩,
  ⟨"177", "Road Rac…", true, []⟩,
  ⟨"178", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"179", "Roads (S…", false, []⟩,
  ⟨"18", "Motor Ve…", false, []⟩,
  ⟨"180", "Road Rac…", true, []⟩,
  ⟨"181", "Road Rac…", true, []⟩,
  ⟨"182", "Coroners…", false, []⟩,
  ⟨"183", "Road Rac…", true, []⟩,
  ⟨"184", "Road Rac…", true, []⟩,
  ⟨"185", "Cycle Ro…", false, []⟩,
  ⟨"186", "Colin Ro…", false, []⟩,
  ⟨"187", "Lisburn …", false, []⟩,
  ⟨"188", "Carryduf…", false, []⟩,
  ⟨"189", "Shipquay…", false, []⟩,
  ⟨"19", "Road Tra…", false, []⟩,
  ⟨"190", "Private …", false, []⟩,
  ⟨"191", "Road Rac…", true, []⟩,
  ⟨"192", "Road Rac…", true, []⟩,
  ⟨"193", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"194", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"195", "Parking …", false, []⟩,
  ⟨"196", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"197", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"198", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"199", "Parking …", false, []⟩,
  ⟨"2", "Solvent …", true, ["- rev. 201…"]⟩,
  ⟨"20", "Motor Ve…", false, []⟩,
  ⟨"200", "Cycle Ro…", false, []⟩,
  ⟨"201", "Prohibit…", false, []⟩,
  ⟨"202", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"203", "Loading …", false, []⟩,
  ⟨"204", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"205", "Taxis (L…", false, []⟩,
  ⟨"206", "Dundrod …", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["171", "172", "173", "174", "175", "176", "177", "178", "179", "18", "180", "181", "182", "183", "184", "185", "186", "187", "188", "189", "19", "190", "191", "192", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "202", "203", "204", "205", "206"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
