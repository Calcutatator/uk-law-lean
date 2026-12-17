import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"459", "Manageme…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

