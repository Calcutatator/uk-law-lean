import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Betting …", false, []⟩,
  ⟨"424", "Bookmaki…", false, ["Reg. 2 a…", "Sch. For…"]⟩,
  ⟨"425", "Licensin…", false, []⟩,
  ⟨"426", "Licensin…", false, []⟩,
  ⟨"427", "Licensin…", false, []⟩,
  ⟨"428", "Child Su…", false, ["Reg. 2 r…", "Regs. 3 …", "Reg. 9 r…"]⟩,
  ⟨"429", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"43", "Route B1…", false, []⟩,
  ⟨"430", "Marketin…", false, []⟩,
  ⟨"431", "Road Tra…", false, []⟩,
  ⟨"432", "Justice …", false, []⟩,
  ⟨"433", "Magistra…", false, []⟩,
  ⟨"434", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"435", "Conserva…", false, []⟩,
  ⟨"436", "Wolfhill…", false, []⟩,
  ⟨"437", "Clonard …", false, []⟩,
  ⟨"438", "Planning…", false, []⟩,
  ⟨"439", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"44", "Motor Ve…", false, []⟩,
  ⟨"440", "Sea Fish…", false, ["Art. 6 a…"]⟩,
  ⟨"441", "Motor Ha…", false, []⟩,
  ⟨"442", "Roads (S…", false, []⟩,
  ⟨"443", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"444", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"445", "General …", false, []⟩,
  ⟨"446", "Public S…", false, []⟩,
  ⟨"447", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"448", "Off-Stre…", false, []⟩,
  ⟨"449", "Employer…", true, ["- rev. 200…"]⟩,
  ⟨"45", "Social S…", false, ["Regs. 3,…"]⟩,
  ⟨"450", "Magistra…", false, []⟩,
  ⟨"451", "Magistra…", false, []⟩,
  ⟨"452", "Upper Ne…", false, []⟩,
  ⟨"453", "A2 Warre…", false, []⟩,
  ⟨"454", "Bus Lane…", false, ["Art. 2 a…", "Arts. 3 …"]⟩,
  ⟨"455", "Local Go…", false, []⟩,
  ⟨"456", "Off-Stre…", false, []⟩,
  ⟨"457", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"458", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"459", "Planning…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

