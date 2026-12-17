import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"416", "Justice …", false, []⟩,
  ⟨"417", "Social S…", false, ["Regs. 3,…"]⟩,
  ⟨"418", "Housing …", false, ["Reg. 1 a…", "Regs. 2 …", "Reg. 4 a…"]⟩,
  ⟨"419", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"42", "Seeds (M…", false, ["- rev. wit…"]⟩,
  ⟨"420", "Misuse o…", false, []⟩,
  ⟨"421", "State Pe…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"422", "Measurin…", false, []⟩,
  ⟨"423", "Health a…", false, []⟩,
  ⟨"424", "Optical …", false, ["Reg. 3 r…"]⟩,
  ⟨"425", "Cassical…", false, ["Sch. 2 a…"]⟩,
  ⟨"426", "Employer…", true, ["- rev. 200…"]⟩,
  ⟨"427", "Victoria…", false, []⟩,
  ⟨"428", "Health a…", false, []⟩,
  ⟨"429", "Cregagh …", false, []⟩,
  ⟨"43", "Legal Ai…", false, []⟩,
  ⟨"430", "Route U1…", false, []⟩,
  ⟨"431", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"432", "Housing …", false, []⟩,
  ⟨"433", "Local Go…", false, []⟩,
  ⟨"434", "Public S…", false, []⟩,
  ⟨"435", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"436", "Police T…", false, []⟩,
  ⟨"437", "Legal Ad…", false, []⟩,
  ⟨"438", "Legal Ai…", false, []⟩,
  ⟨"439", "Access t…", true, ["- rev. 200…"]⟩,
  ⟨"44", "Social S…", false, []⟩,
  ⟨"440", "Access t…", false, []⟩,
  ⟨"441", "Medicine…", false, []⟩,
  ⟨"442", "Medicine…", false, ["Regs. 9 …"]⟩,
  ⟨"443", "Planning…", false, []⟩,
  ⟨"444", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"445", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"446", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"447", "Health a…", false, ["Reg. 1 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"448", "Food (Pr…", true, ["- rev. 201…"]⟩,
  ⟨"449", "Public S…", false, []⟩,
  ⟨"45", "Social S…", false, []⟩,
  ⟨"450", "Smoke Co…", true, ["- rev. 200…"]⟩,
  ⟨"451", "Upper Du…", false, []⟩,
  ⟨"452", "Route U9…", false, []⟩,
  ⟨"453", "Depot Ro…", false, []⟩,
  ⟨"454", "Manageme…", false, []⟩,
  ⟨"455", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"456", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"457", "Seed Pot…", false, []⟩,
  ⟨"458", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"459", "Students…", false, ["Pt. IIIA…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 9 a…", "Reg. 11 …", "Reg. 16 …", "Reg. 18 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 3 a…", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6 r…", "Sch. 6 P…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 7 P…", "Sch. 8 a…", "Sch. 8 r…", "Sch. 9 a…", "Sch. 9 r…", "Sch. 10 …", "Sch. Tab…"]⟩,
  ⟨"46", "Pollutio…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["416", "417", "418", "42", "420", "421", "422", "423", "424", "425", "426", "428", "43", "431", "432", "433", "434", "435", "436", "437", "438", "439", "44", "440", "443", "444", "445", "446", "447", "448", "449", "45", "450", "454", "455", "456", "457", "458", "459", "46"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
