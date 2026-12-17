import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Foyle He…", true, ["- rev. 200…"]⟩,
  ⟨"424", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"425", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"426", "Roads (C…", false, []⟩,
  ⟨"427", "Control …", false, []⟩,
  ⟨"428", "Child Su…", false, []⟩,
  ⟨"429", "Social S…", false, []⟩,
  ⟨"43", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"430", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"431", "Meat (Hy…", true, ["- rev. 200…"]⟩,
  ⟨"432", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"433", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"434", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"435", "Occupati…", false, []⟩,
  ⟨"436", "Medicine…", false, []⟩,
  ⟨"437", "Medicine…", false, []⟩,
  ⟨"438", "Potatoes…", true, ["- rev. 199…"]⟩,
  ⟨"439", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"44", "Diseases…", false, []⟩,
  ⟨"440", "Temporar…", true, []⟩,
  ⟨"441", "Occupati…", false, []⟩,
  ⟨"442", "Gaming (…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"443", "Beechvie…", false, []⟩,
  ⟨"444", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"445", "Extingui…", false, []⟩,
  ⟨"446", "Public S…", false, ["Reg. 2 r…"]⟩,
  ⟨"447", "Public S…", false, ["Regs. ex…", "Reg. 2 a…", "Reg. 3A …", "Reg. 4 a…", "Regs. 13…", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 29 …", "Reg. 30 …", "Reg. 33 …", "Reg. 36 …", "Reg. 38 …", "Reg. 39 …", "Reg. 41 …", "Reg. 42 …", "Regs. 43…", "Reg. 45 …", "Reg. 46 …", "Reg. 57 …", "Reg. 60A…", "Reg. 62,…", "Reg. 64 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 4 a…", "Sch. 4 s…", "Sch. 6 s…", "Sch. 6 r…"]⟩,
  ⟨"448", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"449", "Road Veh…", true, ["- rev. 200…"]⟩,
  ⟨"45", "Promotio…", false, []⟩,
  ⟨"450", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"451", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"452", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"453", "Industri…", false, []⟩,
  ⟨"454", "Large Fa…", false, []⟩,
  ⟨"455", "Home Ene…", false, []⟩,
  ⟨"456", "Police a…", false, []⟩,
  ⟨"457", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"458", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"459", "Foyle Ar…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

