import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"459", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"46", "Route A3…", false, []⟩,
  ⟨"460", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"461", "Occupati…", false, []⟩,
  ⟨"462", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"463", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"464", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"465", "Royal Ul…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["425", "426", "427", "428", "429", "43", "430", "431", "432", "433", "434", "437", "438", "439", "440", "441", "443", "444", "445", "446", "447", "448", "449", "45", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
