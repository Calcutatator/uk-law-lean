import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"456", "Scrapie …", false, ["Reg. 2 a…", "Reg. 4 a…", "Sch. sub…"]⟩,
  ⟨"457", "Victims …", false, []⟩,
  ⟨"458", "Mutual R…", false, []⟩,
  ⟨"459", "Drumcroo…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

