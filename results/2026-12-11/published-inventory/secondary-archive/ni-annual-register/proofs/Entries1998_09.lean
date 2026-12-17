import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"424", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"425", "Street W…", false, ["Regs. 1,…"]⟩,
  ⟨"426", "Appointm…", false, []⟩,
  ⟨"427", "Mental H…", false, []⟩,
  ⟨"428", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"429", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"43", "Route B1…", false, []⟩,
  ⟨"430", "Control …", false, []⟩,
  ⟨"431", "Route C5…", false, []⟩,
  ⟨"432", "Route C5…", false, []⟩,
  ⟨"433", "Quay Gat…", false, []⟩,
  ⟨"434", "Route U1…", false, []⟩,
  ⟨"435", "Edenavey…", false, []⟩,
  ⟨"436", "The Prom…", false, []⟩,
  ⟨"437", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"438", "Carriage…", true, ["- rev. 201…"]⟩,
  ⟨"439", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"44", "Ballykee…", false, []⟩,
  ⟨"440", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"441", "Electric…", false, []⟩,
  ⟨"442", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"443", "Meters (…", false, ["Reg. 2 a…", "Reg. 5 a…"]⟩,
  ⟨"444", "Meters (…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 8 a…"]⟩,
  ⟨"445", "Racecour…", false, []⟩,
  ⟨"446", "Drainage…", true, ["- rev. 200…"]⟩,
  ⟨"447", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"448", "Carriage…", true, ["- rev. 200…"]⟩,
  ⟨"449", "Pre-Scho…", false, ["- rev. wit…"]⟩,
  ⟨"45", "Products…", true, ["- rev. 201…"]⟩,
  ⟨"450", "Roads (S…", false, ["Art. 3 r…", "Sch. 2 r…"]⟩,
  ⟨"451", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"452", "Off-Stre…", true, ["- rev. 200…"]⟩,
  ⟨"453", "Building…", true, ["- rev. 200…"]⟩,
  ⟨"454", "On-Stree…", true, ["- rev. 200…"]⟩,
  ⟨"455", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"456", "Educatio…", false, []⟩,
  ⟨"457", "Educatio…", false, []⟩,
  ⟨"458", "Route C9…", false, []⟩,
  ⟨"459", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"46", "Conserva…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "423" "424" = .lt := by decide +kernel

