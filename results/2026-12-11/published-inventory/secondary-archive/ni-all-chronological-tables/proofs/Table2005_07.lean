import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"425", "Temple R…", false, []⟩,
  ⟨"426", "Employme…", false, []⟩,
  ⟨"427", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"428", "Traffic …", false, []⟩,
  ⟨"429", "One Way …", true, ["- rev. 201…"]⟩,
  ⟨"43", "Regulati…", false, []⟩,
  ⟨"430", "Kinwood …", false, []⟩,
  ⟨"431", "Traffic …", false, []⟩,
  ⟨"432", "Probatio…", false, ["Art. 3 a…"]⟩,
  ⟨"433", "Civil Pa…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"434", "Civil Pa…", false, ["Sch. Pt …"]⟩,
  ⟨"435", "Educatio…", false, ["Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"436", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"437", "Smoke Co…", true, ["- rev. 200…"]⟩,
  ⟨"438", "William …", false, []⟩,
  ⟨"439", "Bovine P…", true, ["- rev. 200…"]⟩,
  ⟨"44", "Health a…", false, []⟩,
  ⟨"440", "Tryptoph…", false, ["Reg. 2 a…", "Reg. 5 a…"]⟩,
  ⟨"441", "Passenge…", false, []⟩,
  ⟨"442", "Pensions…", false, []⟩,
  ⟨"443", "Social S…", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"444", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"445", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"446", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"447", "Social F…", false, ["Reg. 3 r…"]⟩,
  ⟨"448", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"449", "Rules of…", false, []⟩,
  ⟨"45", "Diving a…", false, ["Sch. 3 r…"]⟩,
  ⟨"450", "Beef Lab…", true, ["- rev. 200…"]⟩,
  ⟨"451", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"452", "Sea Fish…", false, ["Art. 16 …"]⟩,
  ⟨"453", "Ballymor…", false, []⟩,
  ⟨"454", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"455", "Regulati…", false, []⟩,
  ⟨"456", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"457", "Banbridg…", false, []⟩,
  ⟨"458", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 6 r…", "Sch. 1 r…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"459", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"46", "Social S…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"460", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"461", "Hazardou…", false, []⟩,
  ⟨"462", "List of …", false, []⟩,
  ⟨"463", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"464", "Traffic …", false, []⟩,
  ⟨"465", "Local Go…", false, []⟩,
  ⟨"466", "Student …", false, ["Reg. 5 r…", "Regs. 6,…", "Reg. 12 …", "Reg. 15 …", "Sch. 1 r…"]⟩,
  ⟨"467", "Protecte…", false, []⟩,
  ⟨"468", "Agricult…", false, ["Arts. 6,…"]⟩,
  ⟨"469", "Taxis (D…", false, []⟩
]
private def catalogueNumbers : List String := ["426", "427", "428", "43", "432", "433", "434", "435", "436", "437", "439", "44", "440", "441", "442", "443", "444", "445", "446", "447", "449", "45", "450", "451", "452", "454", "455", "456", "458", "459", "46", "460", "461", "462", "463", "465", "466", "467", "468", "469"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
