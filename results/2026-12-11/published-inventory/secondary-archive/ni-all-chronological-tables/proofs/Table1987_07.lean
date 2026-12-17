import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"417", "Magistra…", false, []⟩,
  ⟨"418", "Companie…", false, ["Reg. 3 a…"]⟩,
  ⟨"419", "Bankrupt…", false, ["Reg. 3 a…"]⟩,
  ⟨"42", "Register…", false, []⟩,
  ⟨"420", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"421", "Former R…", false, []⟩,
  ⟨"422", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"423", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"424", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"425", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"426", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"428", "Medical …", false, []⟩,
  ⟨"429", "Ionising…", false, []⟩,
  ⟨"43", "Route UR…", false, []⟩,
  ⟨"430", "Asbestos…", false, []⟩,
  ⟨"431", "Olive Oi…", true, ["- rev. SI …"]⟩,
  ⟨"432", "Material…", true, ["- rev. 200…"]⟩,
  ⟨"433", "Personal…", false, []⟩,
  ⟨"434", "Occupati…", false, []⟩,
  ⟨"435", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"436", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"437", "Certific…", true, ["- rev. 201…"]⟩,
  ⟨"438", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"439", "Suppleme…", false, []⟩,
  ⟨"44", "Route UR…", false, []⟩,
  ⟨"440", "Financia…", false, []⟩,
  ⟨"441", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"442", "Companie…", true, ["- rev. 200…"]⟩,
  ⟨"443", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"444", "On-Stree…", false, []⟩,
  ⟨"445", "Hill Liv…", true, ["- rev. 199…"]⟩,
  ⟨"446", "Californ…", false, []⟩,
  ⟨"447", "Upper Ga…", false, []⟩,
  ⟨"448", "Farm Bus…", false, []⟩,
  ⟨"449", "Social S…", false, []⟩,
  ⟨"45", "Off - St…", true, ["- rev. 199…"]⟩,
  ⟨"450", "Roads (T…", true, []⟩,
  ⟨"451", "Farm Div…", false, ["Art. 2 a…", "Art. 3 a…", "Art. 5 a…", "Art. 6 s…"]⟩,
  ⟨"452", "Agricult…", false, []⟩,
  ⟨"453", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"454", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Sch. rev…"]⟩,
  ⟨"455", "Back Str…", false, []⟩,
  ⟨"456", "Electric…", false, []⟩,
  ⟨"457", "Pharmace…", false, []⟩,
  ⟨"458", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"459", "Income S…", false, ["Regs. mo…", "Appl. wi…", "Am. - 19…", "Pt. V Ch…", "Pt. VI r…", "Pt. VII …", "Chapter …", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 a…", "Reg. 3 m…", "Reg. 3A …", "Reg. 3B …", "Reg. 4 a…", "Reg. 4ZA…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Regs. 7,…", "Regs. 9,…", "Regs. 10…", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …", "Reg. 21A…", "Reg. 22 …", "Reg. 22A…", "Reg. 22B…", "Reg. 23 …", "Reg. 23A…", "Reg. 24 …", "Reg. 25 …", "Reg. 25A…", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 37 …", "Reg. 38 …", "Reg. 39 …", "Reg. 39A…", "Regs. 39…", "Reg. 39B…", "Reg. 39C…", "Reg. 39D…", "Reg. 40 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 45 …", "Reg. 46 …", "Reg. 47 …", "Reg. 48 …", "Reg. 49 …", "Reg. 51 …", "Reg. 51A…", "Reg. 52 …", "Reg. 53 …", "Reg. 54 …", "Regs. 54…", "Reg. 55 …", "Reg. 55A…", "Reg. 56 …", "Reg. 57 …", "Reg. 58 …", "Reg. 59 …", "Reg. 60 …", "Reg. 60A…", "Reg. 60B…", "Reg. 60C…", "Reg. 60D…", "Reg. 60E…", "Reg. 61 …", "Reg. 62 …", "Reg. 63 …", "Reg. 64 …", "Reg. 65 …", "Reg. 66 …", "Reg. 66A…", "Reg. 66B…", "Reg. 66C…", "Reg. 67 …", "Reg. 67A…", "Reg. 68 …", "Reg. 69 …", "Reg. 70 …", "Reg. 71 …", "Reg. 72 …", "Reg. 73 …", "Reg. 75 …", "Reg. 76 …", "Reg. 96 …", "Reg. 97 …", "Reg. 102…", "Reg. 105…", "Reg. 110…", "Reg. 113…", "Reg. 130…", "Reg. 131…", "Reg. 136…", "Reg. 149…", "Reg. 163…", "Schs. 1,…", "Sch. 1B …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 2 m…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3 m…", "Sch. 3A …", "Sch. 3B …", "Sch. 4 a…", "Sch. 4 r…", "Sch. 4A …", "Sch. 5 a…", "Sch. 6 a…", "Sch. 6 r…", "Sch. 7 a…", "Sch. 7 r…", "Sch. 7 m…", "Sch. 8 a…", "Sch. 8A …", "Sch. 8 r…", "Sch. 8 m…", "Sch. 9 a…", "Sch. 9 r…", "Sch. 9 m…", "Sch. 10 …"]⟩,
  ⟨"46", "One-Way …", true, ["- Null and…"]⟩,
  ⟨"460", "Income S…", false, ["Regs. ex…", "Reg. 2 a…", "Reg. 2A …", "Reg. 4A …", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …"]⟩
]
private def catalogueNumbers : List String := ["417", "418", "419", "42", "420", "422", "423", "424", "425", "426", "427", "428", "429", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "440", "441", "442", "444", "445", "448", "449", "45", "451", "452", "454", "456", "457", "458", "459", "46", "460"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel
