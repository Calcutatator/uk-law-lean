import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Mussels …", true, ["- rev. 201…"]⟩,
  ⟨"424", "Roads (S…", false, ["Reg. 3 r…", "Sch. 1 r…"]⟩,
  ⟨"425", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"426", "Change o…", false, []⟩,
  ⟨"427", "Medicine…", false, []⟩,
  ⟨"428", "Social S…", false, ["Art. 4 a…", "Art. 5 r…", "Art. 6 a…", "Art. 9 r…", "Arts. 10…", "Art. 16 …"]⟩,
  ⟨"429", "Castle C…", false, []⟩,
  ⟨"43", "Prohibit…", false, []⟩,
  ⟨"430", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"431", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"432", "Collecti…", false, []⟩,
  ⟨"433", "Importat…", false, ["Art. 2 a…", "Art. 5 a…", "Art. 6 a…"]⟩,
  ⟨"434", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"435", "Road Tra…", false, []⟩,
  ⟨"436", "Route A5…", false, []⟩,
  ⟨"437", "Route U3…", false, []⟩,
  ⟨"438", "Superann…", true, ["- rev. 200…"]⟩,
  ⟨"439", "Educatio…", false, []⟩,
  ⟨"44", "Bus Lane…", false, []⟩,
  ⟨"440", "Disabili…", false, []⟩,
  ⟨"441", "Health S…", false, []⟩,
  ⟨"442", "Ballymor…", false, []⟩,
  ⟨"443", "Route C3…", false, []⟩,
  ⟨"444", "Back Str…", false, []⟩,
  ⟨"445", "Strone P…", false, []⟩,
  ⟨"446", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"447", "Medicine…", false, []⟩,
  ⟨"448", "Employer…", false, ["Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 9 a…", "Sch. 2 s…"]⟩,
  ⟨"449", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"45", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"450", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"451", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"452", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"453", "Control …", false, []⟩,
  ⟨"454", "Motor Ve…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 a…", "Reg. 3 T…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 6 a…", "Reg. 6, …", "Reg. 7 a…", "Reg. 15 …", "Reg. 16 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 27 …", "Reg. 29 …", "Reg. 30A…", "Reg. 30 …", "Reg. 32 …", "Reg. 37 …", "Reg. 38 …", "Reg. 39 …", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 49 …", "Reg. 50A…", "Reg. 54 …", "Reg. 55 …", "Reg. 56 …", "Reg. 57 …", "Reg. 60 …", "Reg. 64A…", "Reg. 66 …", "Reg. 68 …", "Reg. 73 …", "Reg. 74 …", "Reg. 74A…", "Reg. 74B…", "Reg. 76 …", "Reg. 79 …", "Reg. 83 …", "Reg. 88 …", "Reg. 89 …", "Reg. 90 …", "Reg. 93 …", "Reg. 102…", "Reg. 109…", "Reg. 114…", "Reg. 125…", "Sch. 1 a…", "Sch. 1 T…", "Sch. 1A …", "Sch. 2 T…", "Sch. 3 a…", "Sch. 5 a…", "Sch. 7 a…", "Sch. 8 a…", "Sch. 10 …", "Sch. 14 …"]⟩,
  ⟨"455", "Compulso…", false, []⟩,
  ⟨"456", "Hightown…", false, []⟩,
  ⟨"457", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"458", "Roads (S…", false, ["Sch. rev…", "Sch. am.…"]⟩,
  ⟨"459", "One - Wa…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

