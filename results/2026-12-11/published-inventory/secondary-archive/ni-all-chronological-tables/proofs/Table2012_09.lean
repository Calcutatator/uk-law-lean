import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"423", "Child Ma…", false, []⟩,
  ⟨"424", "Welform …", false, []⟩,
  ⟨"425", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"426", "Occupati…", false, []⟩,
  ⟨"427", "Child Su…", false, ["Regs. - …", "Reg. 2 a…", "Reg. 2A …", "Reg. 7 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 14A…", "Reg. 15 …", "Reg. 33 …", "Reg. 35 …", "Reg. 41 …", "Reg. 42 …", "Reg. 43 …", "Reg. 44 …", "Reg. 49 …", "Reg. 53 …", "Reg. 63 …", "Reg. 68 …", "Reg. 68A…", "Reg. 69 …", "Reg. 73 …", "Reg. 74 …", "Reg. 75 …", "Reg. 76 …", "Sch. ins…", "Ch. 5A a…"]⟩,
  ⟨"428", "Child Su…", false, []⟩,
  ⟨"429", "Allocati…", false, []⟩,
  ⟨"43", "Old Chur…", false, []⟩,
  ⟨"430", "Magistra…", false, []⟩,
  ⟨"431", "Rules of…", false, []⟩,
  ⟨"432", "Loading …", false, []⟩,
  ⟨"433", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 13 …", "Sch. 2 a…"]⟩,
  ⟨"434", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"435", "Licensin…", false, []⟩,
  ⟨"436", "Registra…", false, []⟩,
  ⟨"437", "Producer…", true, ["- rev. 201…"]⟩,
  ⟨"438", "Child Su…", false, ["Reg. 1 a…", "Regs. 2,…", "Reg. 11 …"]⟩,
  ⟨"439", "Child Su…", false, []⟩,
  ⟨"44", "Jobseeke…", false, []⟩,
  ⟨"440", "Child Ma…", false, ["Art. 5 r…", "Art. 3 a…", "Art. 4 e…"]⟩,
  ⟨"441", "Strangfo…", false, []⟩,
  ⟨"442", "Water Fr…", true, ["- rev. 201…"]⟩,
  ⟨"443", "General …", true, ["- rev. 201…"]⟩,
  ⟨"444", "Educatio…", false, []⟩,
  ⟨"445", "Air Pass…", false, []⟩,
  ⟨"446", "Police A…", false, []⟩,
  ⟨"447", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"448", "Greyston…", false, []⟩,
  ⟨"449", "Justice …", false, []⟩,
  ⟨"45", "Control …", false, []⟩,
  ⟨"450", "Health a…", false, []⟩,
  ⟨"451", "Motor Ve…", false, []⟩,
  ⟨"452", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"453", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"454", "Gas (Met…", false, []⟩,
  ⟨"455", "Superann…", false, []⟩,
  ⟨"456", "Less Fav…", false, []⟩,
  ⟨"457", "Common A…", false, []⟩,
  ⟨"458", "Foyle Ar…", false, []⟩,
  ⟨"459", "Foyle Ar…", false, []⟩
]
private def catalogueNumbers : List String := ["423", "424", "425", "426", "427", "428", "429", "43", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "44", "440", "441", "442", "443", "444", "445", "446", "447", "448", "449", "45", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
