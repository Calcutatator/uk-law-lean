import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"424", "Construc…", true, ["- rev. 201…"]⟩,
  ⟨"425", "Housing …", false, []⟩,
  ⟨"426", "Magistra…", false, []⟩,
  ⟨"427", "Student …", false, ["- rev. wit…"]⟩,
  ⟨"428", "General …", true, ["- rev. 199…"]⟩,
  ⟨"429", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"43", "Road Rac…", true, []⟩,
  ⟨"430", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"431", "Nursing …", false, []⟩,
  ⟨"432", "Former W…", false, []⟩,
  ⟨"433", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"434", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"435", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"436", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"437", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"438", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"439", "General …", true, ["- rev. 199…"]⟩,
  ⟨"44", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"440", "Food Lab…", true, ["- rev. 199…"]⟩,
  ⟨"441", "Emergenc…", true, ["- rev. 199…"]⟩,
  ⟨"442", "Housing …", false, []⟩,
  ⟨"443", "Trunk Ro…", false, []⟩,
  ⟨"444", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"445", "Workmens…", false, ["Reg. 2 r…", "Sch. rev…"]⟩,
  ⟨"446", "Planning…", false, []⟩,
  ⟨"447", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"448", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"449", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"45", "Road Rac…", true, []⟩,
  ⟨"450", "Electric…", false, []⟩,
  ⟨"451", "Extingui…", true, ["- rev. 200…"]⟩,
  ⟨"452", "Social S…", false, []⟩,
  ⟨"453", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"454", "Lagan We…", false, []⟩,
  ⟨"455", "Quick-Fr…", true, ["- rev. 200…"]⟩,
  ⟨"456", "Disabled…", false, []⟩,
  ⟨"457", "Foyle Ar…", false, []⟩,
  ⟨"458", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"459", "One-Way …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

