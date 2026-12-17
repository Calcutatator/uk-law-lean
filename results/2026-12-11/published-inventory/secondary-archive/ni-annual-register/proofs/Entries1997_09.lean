import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Companie…", false, []⟩,
  ⟨"424", "Control …", true, ["- rev. 202…"]⟩,
  ⟨"425", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"426", "Child Su…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"428", "Magistra…", false, []⟩,
  ⟨"429", "Social S…", false, ["Reg. 2 a…", "Reg. 12 …"]⟩,
  ⟨"43", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"430", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"431", "Councill…", false, ["- rev. wit…"]⟩,
  ⟨"432", "Processe…", true, ["- rev. 200…"]⟩,
  ⟨"433", "Dorans H…", false, []⟩,
  ⟨"434", "Laurel H…", false, []⟩,
  ⟨"435", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"436", "Companie…", false, []⟩,
  ⟨"437", "Social F…", false, ["Reg. 2 r…"]⟩,
  ⟨"438", "Primary …", false, []⟩,
  ⟨"439", "Secondar…", false, []⟩,
  ⟨"44", "Extingui…", false, []⟩,
  ⟨"440", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"441", "National…", false, []⟩,
  ⟨"442", "Medicine…", false, []⟩,
  ⟨"443", "Medicine…", false, []⟩,
  ⟨"444", "Dermott …", false, []⟩,
  ⟨"445", "Route U1…", false, []⟩,
  ⟨"446", "Route A5…", false, []⟩,
  ⟨"447", "Dunmore …", false, []⟩,
  ⟨"448", "Police (…", false, []⟩,
  ⟨"449", "Social S…", false, []⟩,
  ⟨"45", "Industri…", false, []⟩,
  ⟨"450", "Foods In…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 s…", "Reg. 8 r…", "Sch. 1 a…"]⟩,
  ⟨"451", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"452", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"453", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"454", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"455", "Reportin…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Regs. 5 …", "Reg. 8 a…", "Reg. 13 …", "Sch. 2 a…", "Sch. 5 a…", "Sch. 7 r…", "Sch. 7 a…"]⟩,
  ⟨"456", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"457", "Commissi…", false, []⟩,
  ⟨"458", "Optical …", false, []⟩,
  ⟨"459", "Route A2…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

