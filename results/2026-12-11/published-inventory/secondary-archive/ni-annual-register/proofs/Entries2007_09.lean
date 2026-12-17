import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Off-Stre…", false, []⟩,
  ⟨"424", "Bus Lane…", false, []⟩,
  ⟨"425", "Companie…", false, []⟩,
  ⟨"426", "Steelsto…", false, []⟩,
  ⟨"427", "Galgorm …", false, []⟩,
  ⟨"428", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"429", "Welfare …", false, []⟩,
  ⟨"43", "Educatio…", false, ["Reg. 2 a…", "Regs. 5 …", "Reg. 10 …"]⟩,
  ⟨"430", "Disabili…", false, []⟩,
  ⟨"431", "Social S…", false, []⟩,
  ⟨"432", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"433", "Electric…", false, []⟩,
  ⟨"434", "Material…", true, ["- rev. 201…"]⟩,
  ⟨"435", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"436", "General …", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"437", "Travelli…", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"438", "Social S…", false, ["Order mo…"]⟩,
  ⟨"439", "Road Rac…", true, []⟩,
  ⟨"44", "Educatio…", false, []⟩,
  ⟨"440", "Renewabl…", true, ["- rev. 200…"]⟩,
  ⟨"441", "Export R…", false, []⟩,
  ⟨"442", "Student …", true, ["- rev. 200…"]⟩,
  ⟨"443", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"444", "Electric…", false, []⟩,
  ⟨"445", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"446", "B127 Bal…", false, []⟩,
  ⟨"447", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"448", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"449", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"45", "Educatio…", false, []⟩,
  ⟨"450", "Feed (Sp…", true, ["- rev. 201…"]⟩,
  ⟨"451", "Feed (Co…", true, ["- rev. 201…"]⟩,
  ⟨"452", "Administ…", false, []⟩,
  ⟨"453", "Family P…", false, []⟩,
  ⟨"454", "Road Tra…", false, []⟩,
  ⟨"455", "Motor Ve…", true, ["- rev. 201…"]⟩,
  ⟨"456", "On-Stree…", false, []⟩,
  ⟨"457", "Occupati…", false, []⟩,
  ⟨"458", "Electric…", false, []⟩,
  ⟨"459", "Belveder…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

