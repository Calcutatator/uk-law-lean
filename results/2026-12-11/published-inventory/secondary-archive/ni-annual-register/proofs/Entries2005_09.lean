import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Cloneen …", false, []⟩,
  ⟨"424", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩,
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
  ⟨"459", "Housing …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

