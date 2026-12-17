import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"414", "Eden Ter…", false, []⟩,
  ⟨"415", "Route A5…", false, []⟩,
  ⟨"416", "Flavouri…", true, ["- rev. 201…"]⟩,
  ⟨"417", "Food Add…", true, ["- rev. 200…"]⟩,
  ⟨"418", "Devon Cl…", false, []⟩,
  ⟨"419", "Route C4…", false, []⟩,
  ⟨"42", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"420", "Pinebank…", false, []⟩,
  ⟨"421", "Ashgreen…", false, []⟩,
  ⟨"422", "Back Str…", false, []⟩,
  ⟨"423", "Temporar…", true, []⟩,
  ⟨"424", "Graffan …", false, []⟩,
  ⟨"425", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"426", "Route A5…", false, []⟩,
  ⟨"427", "Route A5…", false, []⟩,
  ⟨"428", "Route A5…", false, []⟩,
  ⟨"429", "Route A5…", false, []⟩,
  ⟨"43", "Gaming a…", false, ["Arts. 2,…"]⟩,
  ⟨"430", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"431", "Beech Dr…", false, []⟩,
  ⟨"432", "Horn Dri…", false, []⟩,
  ⟨"433", "Fair Emp…", false, []⟩,
  ⟨"434", "Imported…", true, ["- rev. 199…"]⟩,
  ⟨"435", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"436", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"437", "Clarawoo…", false, []⟩,
  ⟨"438", "Zootechn…", true, ["- rev. 201…"]⟩,
  ⟨"439", "County C…", false, []⟩,
  ⟨"44", "Mental H…", false, []⟩,
  ⟨"440", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"441", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"442", "Lands Tr…", true, ["- rev. 199…"]⟩,
  ⟨"443", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"444", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"445", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"446", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"447", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"448", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"449", "Route U1…", false, []⟩,
  ⟨"45", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"450", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"451", "Route U6…", false, []⟩,
  ⟨"452", "General …", true, ["- rev. 199…"]⟩,
  ⟨"453", "Social S…", false, ["Reg. 2 r…", "Regs. 4,…", "Reg. 6 r…", "Sch. rev…"]⟩,
  ⟨"454", "Route A5…", false, []⟩,
  ⟨"455", "Market S…", false, []⟩,
  ⟨"456", "Gilpin P…", false, []⟩,
  ⟨"457", "Curricul…", true, ["- rev. 201…"]⟩,
  ⟨"458", "Motor Ha…", true, ["- rev. 199…"]⟩,
  ⟨"459", "Manageme…", true, ["- rev. 200…"]⟩,
  ⟨"46", "Provisio…", false, []⟩,
  ⟨"460", "Export o…", false, ["Reg. 3 a…"]⟩,
  ⟨"461", "Health a…", false, []⟩,
  ⟨"462", "Duncairn…", false, []⟩,
  ⟨"463", "Food Saf…", false, ["Regs. 2,…", "Reg. 4 r…", "Reg. 7 r…", "Reg. 8 r…", "Sch. rev…"]⟩,
  ⟨"464", "Food (Fo…", false, ["Sch. rev…"]⟩,
  ⟨"465", "Child Su…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"466", "Child Su…", false, ["Regs. am…", "Am. - 20…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8 r…", "Reg. 8A …", "Reg. 9 a…"]⟩,
  ⟨"467", "Child Su…", false, ["Sch. am.…", "Sch. Pt.…"]⟩,
  ⟨"468", "Criminal…", false, []⟩,
  ⟨"469", "Criminal…", false, []⟩
]
private def catalogueNumbers : List String := ["416", "417", "42", "423", "425", "43", "430", "433", "434", "435", "436", "438", "439", "44", "440", "441", "442", "443", "444", "445", "446", "447", "448", "45", "450", "452", "453", "457", "458", "459", "46", "460", "461", "463", "464", "465", "466", "467", "468", "469"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
