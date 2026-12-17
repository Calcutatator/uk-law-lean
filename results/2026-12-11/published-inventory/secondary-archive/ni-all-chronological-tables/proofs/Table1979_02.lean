import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"188", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"189", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"19", "Eel Fish…", true, ["- rev. 201…"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Companie…", true, ["- spent"]⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Sch. 1 a…"]⟩,
  ⟨"194", "Rehabili…", false, []⟩,
  ⟨"195", "Rehabili…", false, ["Art. 1 a…", "Art. 1 r…", "Art. 1A …", "Art. 2 a…", "Art. 2 r…", "Art. 2A …", "Art. 3 a…", "Art. 3 r…", "Art. 3A …", "Art. 4 s…", "Art. 4 a…", "Art. 5 a…", "Sch. 1 a…", "Sch. 1 P…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"196", "Dundrod …", true, ["- rev. 200…"]⟩,
  ⟨"197", "Weights …", false, ["Am. - 19…"]⟩,
  ⟨"198", "Local", true, []⟩,
  ⟨"199", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"200", "Local", true, []⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Local", true, []⟩,
  ⟨"203", "Industri…", false, []⟩,
  ⟨"204", "Industri…", false, []⟩,
  ⟨"205", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"206", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"207", "Road Hau…", true, ["- rev. 198…"]⟩,
  ⟨"208", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"209", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Oil Fuel…", true, ["- rev. 199…"]⟩,
  ⟨"210", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"211", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Selectiv…", false, []⟩,
  ⟨"214", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"215", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"216", "General …", true, ["- rev. 198…"]⟩,
  ⟨"217", "Eggs (Fe…", true, ["- rev. 198…"]⟩,
  ⟨"218", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"219", "Grammar …", true, ["- rev. 198…"]⟩,
  ⟨"22", "Employme…", false, []⟩,
  ⟨"220", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"221", "Lands Tr…", true, ["- rev. 198…"]⟩,
  ⟨"222", "Local", true, []⟩,
  ⟨"223", "Local", true, []⟩,
  ⟨"224", "Local", true, []⟩,
  ⟨"225", "Local", true, []⟩,
  ⟨"226", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"227", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"228", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"229", "Listed C…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"230", "Local", true, []⟩,
  ⟨"231", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"232", "Companie…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["188", "189", "19", "191", "193", "194", "195", "196", "197", "199", "20", "202", "203", "204", "205", "206", "207", "208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "226", "227", "228", "229", "23", "231", "232"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
