import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"418", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"419", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Coroners…", false, []⟩,
  ⟨"420", "Potato C…", true, ["- rev. 198…"]⟩,
  ⟨"421", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"423", "Health a…", true, ["- rev. 198…"]⟩,
  ⟨"424", "Aid to I…", true, ["- spent"]⟩,
  ⟨"425", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"426", "Maintena…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"428", "Criminal…", false, []⟩,
  ⟨"429", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"43", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"430", "Pedlars'…", false, []⟩,
  ⟨"431", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"432", "Salaries…", true, ["- rev. 197…"]⟩,
  ⟨"433", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"434", "Industri…", false, []⟩,
  ⟨"435", "Resident…", false, []⟩,
  ⟨"436", "County C…", false, []⟩,
  ⟨"437", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"438", "Definiti…", true, ["- rev. 198…"]⟩,
  ⟨"439", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"44", "Electric…", false, []⟩,
  ⟨"440", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"441", "Sea Fish…", false, []⟩,
  ⟨"442", "Health a…", false, []⟩,
  ⟨"443", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"444", "Food and…", false, []⟩,
  ⟨"445", "Royal Ul…", false, ["Rev. in …"]⟩,
  ⟨"446", "Ulster S…", false, []⟩,
  ⟨"447", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"448", "Motor Ve…", false, ["Am. - 19…", "Reg. 2 a…"]⟩,
  ⟨"449", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Electric…", false, []⟩,
  ⟨"450", "Agricult…", false, []⟩,
  ⟨"451", "Housing …", false, []⟩,
  ⟨"452", "Housing …", false, []⟩,
  ⟨"453", "Shell-fi…", true, ["- rev. 199…"]⟩,
  ⟨"454", "Local", true, []⟩,
  ⟨"455", "Parliame…", false, ["Am. - 19…"]⟩
]
private def catalogueNumbers : List String := ["418", "419", "42", "420", "421", "422", "423", "424", "426", "427", "428", "429", "43", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "44", "440", "441", "442", "443", "444", "445", "446", "447", "448", "449", "45", "450", "451", "452", "453", "455"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
