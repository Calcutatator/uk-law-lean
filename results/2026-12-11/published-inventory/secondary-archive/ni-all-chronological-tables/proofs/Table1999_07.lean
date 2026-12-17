import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"459", "One - Wa…", true, ["- rev. 200…"]⟩,
  ⟨"46", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"460", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"461", "Property…", false, []⟩,
  ⟨"462", "Mountain…", false, []⟩,
  ⟨"463", "Fair Emp…", false, ["Reg. 4 a…"]⟩,
  ⟨"464", "County C…", false, []⟩,
  ⟨"465", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"466", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"467", "Jobseeke…", false, []⟩,
  ⟨"468", "Jobseeke…", false, []⟩,
  ⟨"469", "Occupati…", false, []⟩,
  ⟨"47", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"470", "Employme…", false, []⟩,
  ⟨"471", "Maternit…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 9 s…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 18A…", "Reg. 19 …", "Reg. 20 …", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"472", "Social S…", false, ["Art. 7 r…", "Art. 8 r…", "Art. 9 r…", "Art. 10 …", "Art. 11 …"]⟩,
  ⟨"473", "Social S…", false, ["Reg. 2 r…", "Reg. 5A …"]⟩,
  ⟨"474", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"475", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"476", "Route C2…", false, []⟩,
  ⟨"477", "Federati…", false, []⟩,
  ⟨"478", "Motor Ve…", false, []⟩,
  ⟨"479", "Vehicles…", false, []⟩,
  ⟨"48", "Police (…", false, []⟩,
  ⟨"480", "Departme…", false, []⟩,
  ⟨"481", "Departme…", false, ["Art. 3 a…", "Sch. 1 a…"]⟩,
  ⟨"482", "Foyle Ar…", false, []⟩,
  ⟨"483", "Foyle Ar…", true, ["- rev. 201…"]⟩,
  ⟨"484", "Traffic …", false, []⟩,
  ⟨"485", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"486", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …"]⟩,
  ⟨"487", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"488", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"489", "Magistra…", false, ["Rule 3 a…", "Sch. 1 a…"]⟩,
  ⟨"49", "Guarante…", false, []⟩,
  ⟨"490", "County C…", false, []⟩,
  ⟨"491", "Crown Co…", false, ["Rule 2 a…"]⟩,
  ⟨"492", "Criminal…", false, []⟩,
  ⟨"493", "Rules of…", false, []⟩
]
private def catalogueNumbers : List String := ["440", "441", "448", "449", "45", "451", "452", "454", "455", "457", "46", "461", "463", "464", "467", "468", "469", "470", "471", "472", "473", "474", "478", "479", "48", "480", "481", "482", "483", "484", "485", "486", "487", "488", "489", "49", "490", "491", "492", "493"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
