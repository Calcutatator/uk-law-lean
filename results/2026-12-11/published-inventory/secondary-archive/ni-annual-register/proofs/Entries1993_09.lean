import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Food Pre…", true, ["- rev. 201…"]⟩,
  ⟨"424", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"425", "Anthrax …", false, []⟩,
  ⟨"426", "Administ…", false, []⟩,
  ⟨"427", "General …", true, ["- rev. 199…"]⟩,
  ⟨"428", "Credit U…", true, ["- rev. 200…"]⟩,
  ⟨"429", "Credit U…", true, ["- rev. 200…"]⟩,
  ⟨"43", "Diseases…", false, []⟩,
  ⟨"430", "Roads (C…", false, []⟩,
  ⟨"431", "Amusemen…", false, []⟩,
  ⟨"432", "Social S…", false, []⟩,
  ⟨"433", "Prohibit…", false, []⟩,
  ⟨"434", "One-Way …", false, []⟩,
  ⟨"435", "Medicine…", false, []⟩,
  ⟨"436", "Medicine…", false, []⟩,
  ⟨"437", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"438", "Health a…", false, []⟩,
  ⟨"439", "Students…", true, ["- rev. (re…"]⟩,
  ⟨"44", "Blacktho…", false, []⟩,
  ⟨"440", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"441", "Capacity…", false, ["Reg. 3 a…", "Reg. 3 r…", "Reg. 10 …", "Reg. 19 …"]⟩,
  ⟨"442", "Cottage …", false, []⟩,
  ⟨"443", "Maintain…", false, []⟩,
  ⟨"444", "Northern…", false, []⟩,
  ⟨"445", "Further …", false, []⟩,
  ⟨"446", "Teacher'…", false, []⟩,
  ⟨"447", "Teacher'…", false, []⟩,
  ⟨"448", "Electric…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Regs. 8A…", "Reg. 9 r…", "Regs. 9 …", "Regs. 10…", "Regs. 13…", "Reg. 15 …", "Sch. sub…"]⟩,
  ⟨"449", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"45", "Environm…", false, ["Reg. 5 a…"]⟩,
  ⟨"450", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"451", "Royal Ul…", false, []⟩,
  ⟨"452", "Offshore…", false, []⟩,
  ⟨"453", "Dogs (Li…", true, ["- rev. 199…"]⟩,
  ⟨"454", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"455", "Newry an…", true, ["- rev. 200…"]⟩,
  ⟨"456", "Craigavo…", true, ["- rev. 200…"]⟩,
  ⟨"457", "Voluntar…", false, []⟩,
  ⟨"458", "Control …", false, []⟩,
  ⟨"459", "Fair Emp…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

