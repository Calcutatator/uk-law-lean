import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"455", "Parliame…", false, ["Am. - 19…"]⟩,
  ⟨"456", "Winter A…", true, ["- expired"]⟩,
  ⟨"457", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"458", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"459", "Electric…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

