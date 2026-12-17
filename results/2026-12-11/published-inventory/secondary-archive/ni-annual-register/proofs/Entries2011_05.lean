import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "279" "28" = .lt := by decide +kernel

