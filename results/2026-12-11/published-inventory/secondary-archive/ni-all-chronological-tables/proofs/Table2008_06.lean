import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"407", "Game Pre…", false, []⟩,
  ⟨"408", "Police a…", false, []⟩,
  ⟨"409", "Child Su…", false, ["Reg. 2 r…", "Reg. 3 r…", "Regs. 4 …"]⟩,
  ⟨"41", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"410", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"411", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"412", "Employme…", false, []⟩,
  ⟨"413", "Employme…", false, ["Reg. 3 r…"]⟩,
  ⟨"414", "Traffic …", false, []⟩,
  ⟨"415", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"416", "Fixed-te…", false, []⟩,
  ⟨"417", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"418", "Motor Ve…", false, []⟩,
  ⟨"419", "Child Ma…", false, []⟩,
  ⟨"42", "Condense…", true, ["- rev. 201…"]⟩,
  ⟨"420", "Ballybol…", false, []⟩,
  ⟨"421", "Donegall…", false, []⟩,
  ⟨"422", "Equipmen…", true, ["- rev. 201…"]⟩,
  ⟨"423", "Optical …", false, []⟩,
  ⟨"424", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"425", "Welfare …", false, []⟩,
  ⟨"426", "Health a…", false, []⟩,
  ⟨"427", "Juvenile…", false, []⟩,
  ⟨"428", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"429", "Employme…", false, []⟩,
  ⟨"43", "Extingui…", false, ["Sch. 1 a…"]⟩,
  ⟨"430", "Conserva…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"431", "Products…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 19 …", "Reg. 21 …", "Reg. 24 …", "Reg. 25 …", "Sch. 3 a…"]⟩,
  ⟨"432", "Lands Tr…", true, ["- rev. 200…"]⟩,
  ⟨"433", "Pesticid…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Sch. 1 a…"]⟩,
  ⟨"434", "Health a…", false, []⟩,
  ⟨"435", "Organic …", false, []⟩,
  ⟨"436", "Public H…", false, ["Regs. 7 …"]⟩,
  ⟨"437", "Roads (C…", false, []⟩,
  ⟨"438", "One-Way …", false, ["Sch. 1 s…"]⟩,
  ⟨"439", "Police S…", false, []⟩,
  ⟨"44", "Eastburn…", false, []⟩,
  ⟨"440", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"441", "Prohibit…", false, []⟩,
  ⟨"442", "Plant He…", false, []⟩,
  ⟨"443", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"444", "Pension …", false, []⟩,
  ⟨"445", "Insolven…", false, []⟩,
  ⟨"446", "Forced M…", false, []⟩,
  ⟨"447", "Off Stre…", false, []⟩,
  ⟨"448", "Cycle Ro…", false, []⟩,
  ⟨"449", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"45", "Social S…", false, []⟩,
  ⟨"450", "Parking …", false, []⟩,
  ⟨"451", "Eggs and…", true, ["- rev. 201…"]⟩,
  ⟨"452", "Prison a…", false, []⟩,
  ⟨"453", "Temple R…", false, []⟩,
  ⟨"454", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"455", "Student …", true, ["- rev. 200…"]⟩,
  ⟨"456", "Scrapie …", false, ["Reg. 2 a…", "Reg. 4 a…", "Sch. sub…"]⟩
]
private def catalogueNumbers : List String := ["407", "408", "409", "41", "410", "411", "412", "413", "415", "416", "417", "418", "419", "42", "422", "423", "424", "425", "426", "427", "428", "429", "430", "431", "432", "433", "434", "435", "436", "439", "442", "444", "445", "446", "448", "45", "451", "452", "455", "456"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
