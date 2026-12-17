import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"28", "Plastic …", true, ["- rev. 201…"]⟩,
  ⟨"280", "Occupati…", false, []⟩,
  ⟨"281", "Dogs (Am…", false, []⟩,
  ⟨"282", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"283", "Factorie…", false, ["Reg. 4 r…"]⟩,
  ⟨"284", "Extracti…", true, ["- rev. 201…"]⟩,
  ⟨"285", "Wildlife…", false, []⟩,
  ⟨"286", "Road Tra…", false, []⟩,
  ⟨"287", "Road Tra…", false, []⟩,
  ⟨"288", "Road Tra…", false, []⟩,
  ⟨"289", "Radioact…", false, ["Art. 2 a…", "Art. 3 a…", "Art. 6 a…", "Art. 7 a…", "Art. 9 a…", "Art. 12 …", "Art. 13 …", "Art. 19 …", "Art. 19A…", "Art. 20 …", "Sch. 1 a…"]⟩,
  ⟨"29", "Food (Je…", false, []⟩,
  ⟨"290", "Radioact…", false, []⟩,
  ⟨"291", "Social S…", false, []⟩,
  ⟨"292", "Medicine…", false, []⟩,
  ⟨"293", "Housing …", false, []⟩,
  ⟨"294", "Bus Lane…", false, []⟩,
  ⟨"295", "Plant Pr…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 9 a…", "Reg. 16 …", "Reg. 19 …", "Reg. 24 …", "Reg. 27 …", "Reg. 27A…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"296", "Social S…", false, []⟩,
  ⟨"297", "Foyle Ar…", false, []⟩,
  ⟨"298", "Social S…", false, []⟩,
  ⟨"299", "Loading …", false, []⟩,
  ⟨"3", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"30", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"300", "Roads (S…", false, []⟩,
  ⟨"301", "Public S…", false, []⟩,
  ⟨"302", "Public S…", false, []⟩,
  ⟨"303", "Motor Ve…", false, []⟩,
  ⟨"304", "Public S…", false, []⟩,
  ⟨"305", "Occupati…", false, []⟩,
  ⟨"306", "Local Go…", false, []⟩,
  ⟨"307", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"308", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"309", "Parking …", false, ["- rev. 201…"]⟩,
  ⟨"31", "Electric…", false, []⟩,
  ⟨"310", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"311", "Control …", false, []⟩,
  ⟨"312", "Waste an…", false, []⟩,
  ⟨"313", "Off-Stre…", false, []⟩,
  ⟨"314", "Donaghad…", false, []⟩
]
private def catalogueNumbers : List String := ["28", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "303", "304", "305", "306", "307", "308", "309", "31", "310", "311", "312", "313", "314"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
