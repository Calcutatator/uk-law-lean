import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"401", "Seed Pot…", true, ["- rev. 201…"]⟩,
  ⟨"402", "General …", false, []⟩,
  ⟨"403", "Health a…", false, []⟩,
  ⟨"404", "Motor Ve…", false, []⟩,
  ⟨"405", "Surface …", true, ["- rev. 201…"]⟩,
  ⟨"406", "Gas (Des…", false, []⟩,
  ⟨"407", "Sea Fish…", true, ["- rev. 201…"]⟩,
  ⟨"408", "Food for…", false, []⟩,
  ⟨"409", "Lands Tr…", false, []⟩,
  ⟨"41", "Private …", true, ["- rev. 201…"]⟩,
  ⟨"410", "Agricult…", true, ["- rev. 200…"]⟩,
  ⟨"411", "One-Way …", false, []⟩,
  ⟨"412", "College …", false, []⟩,
  ⟨"413", "Finvoy R…", false, []⟩,
  ⟨"414", "Sandhole…", false, []⟩,
  ⟨"415", "A22 Down…", false, []⟩,
  ⟨"416", "Game Pre…", false, []⟩,
  ⟨"417", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"418", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"419", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"42", "Educatio…", false, []⟩,
  ⟨"420", "Natural …", false, ["- rev. wit…"]⟩,
  ⟨"421", "Environm…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12a…", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 15A…", "Reg. 16 …", "Reg. 17 …", "Reg. 24 …", "Reg. 30 …", "Reg. 37 …", "Reg. 38 …", "Sch. 2 a…", "Sch. 2 s…", "Sch. 2A …", "Sch. 3 a…", "Sch. 3 s…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"422", "U1110 Gr…", false, []⟩,
  ⟨"423", "Off-Stre…", false, []⟩,
  ⟨"424", "Bus Lane…", false, []⟩,
  ⟨"425", "Companie…", false, []⟩,
  ⟨"426", "Steelsto…", false, []⟩,
  ⟨"427", "Galgorm …", false, []⟩,
  ⟨"428", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"429", "Welfare …", false, []⟩,
  ⟨"43", "Educatio…", false, ["Reg. 2 a…", "Regs. 5 …", "Reg. 10 …"]⟩,
  ⟨"430", "Disabili…", false, []⟩,
  ⟨"431", "Social S…", false, []⟩,
  ⟨"432", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"433", "Electric…", false, []⟩,
  ⟨"434", "Material…", true, ["- rev. 201…"]⟩,
  ⟨"435", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"436", "General …", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 17 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"437", "Travelli…", false, ["Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"438", "Social S…", false, ["Order mo…"]⟩,
  ⟨"439", "Road Rac…", true, []⟩,
  ⟨"44", "Educatio…", false, []⟩,
  ⟨"440", "Renewabl…", true, ["- rev. 200…"]⟩,
  ⟨"441", "Export R…", false, []⟩,
  ⟨"442", "Student …", true, ["- rev. 200…"]⟩,
  ⟨"443", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"444", "Electric…", false, []⟩,
  ⟨"445", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"446", "B127 Bal…", false, []⟩,
  ⟨"447", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"448", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"449", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"45", "Educatio…", false, []⟩
]
private def catalogueNumbers : List String := ["401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "416", "417", "418", "419", "42", "420", "421", "425", "428", "429", "43", "430", "431", "432", "433", "434", "435", "436", "437", "438", "44", "440", "441", "442", "443", "444", "447", "448", "45"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
