import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"415", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"416", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"417", "Legal Ai…", false, []⟩,
  ⟨"418", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"419", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"42", "Northern…", false, []⟩,
  ⟨"420", "Importat…", true, ["- rev. 199…"]⟩,
  ⟨"421", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"423", "Family C…", false, ["Reg. 3 r…", "Reg. 11 …", "Reg. 13 …"]⟩,
  ⟨"424", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"425", "Control …", false, []⟩,
  ⟨"426", "Licensin…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Dental C…", false, []⟩,
  ⟨"428", "Main Str…", false, []⟩,
  ⟨"429", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"43", "Cycle Ra…", false, []⟩,
  ⟨"430", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"431", "Income S…", false, ["Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Reg. 19 …"]⟩,
  ⟨"432", "Occupati…", false, []⟩,
  ⟨"433", "Sweetene…", true, ["- rev. 199…"]⟩,
  ⟨"434", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"435", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"436", "Milk (Am…", true, ["- rev. 199…"]⟩,
  ⟨"437", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"438", "Royal Ul…", false, []⟩,
  ⟨"439", "Royal Ul…", false, []⟩,
  ⟨"44", "Craigavo…", true, []⟩,
  ⟨"440", "Royal Ul…", false, []⟩,
  ⟨"441", "Royal Ul…", false, []⟩,
  ⟨"442", "Royal Ul…", false, []⟩,
  ⟨"443", "Former R…", false, []⟩,
  ⟨"444", "Extingui…", false, []⟩,
  ⟨"445", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"446", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"447", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"448", "Former R…", false, []⟩,
  ⟨"449", "Personal…", true, ["- rev. 201…"]⟩,
  ⟨"45", "Family C…", false, []⟩,
  ⟨"450", "Personal…", false, []⟩,
  ⟨"451", "Health a…", false, []⟩,
  ⟨"46", "Beef Cat…", false, ["- rev. wit…"]⟩,
  ⟨"47", "Sheep Im…", false, ["- rev. 199…"]⟩,
  ⟨"48", "Taxis (O…", false, ["Sch. sub…"]⟩,
  ⟨"49", "Taxis (S…", false, ["Byelaw 2…", "Byelaw 4…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"5", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"50", "Road Rac…", true, []⟩,
  ⟨"51", "Register…", false, []⟩
]
private def catalogueNumbers : List String := ["415", "417", "418", "419", "42", "420", "421", "422", "423", "424", "425", "426", "427", "429", "43", "430", "431", "432", "433", "434", "435", "436", "438", "439", "440", "441", "442", "445", "446", "449", "45", "450", "451", "46", "47", "471", "48", "49", "5", "51"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .unmatchedNumber, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
