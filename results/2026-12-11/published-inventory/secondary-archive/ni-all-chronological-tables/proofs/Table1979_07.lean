import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"411", "Royal Ul…", false, []⟩,
  ⟨"412", "Ulster S…", false, []⟩,
  ⟨"413", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"414", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"415", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"416", "Fishing …", false, ["- rev. wit…"]⟩,
  ⟨"417", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"418", "Marketin…", false, []⟩,
  ⟨"419", "Cereal S…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Pigs (Fe…", true, ["- spent"]⟩,
  ⟨"420", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"421", "Weight a…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Weight a…", true, ["- rev. 199…"]⟩,
  ⟨"423", "Educatio…", false, []⟩,
  ⟨"424", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"425", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"426", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"427", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"428", "Rates (R…", true, ["- rev. 200…"]⟩,
  ⟨"429", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"43", "Foyle Ar…", false, []⟩,
  ⟨"430", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"431", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"432", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"433", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"434", "Pig Prod…", false, []⟩,
  ⟨"435", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"436", "Weights …", false, ["Reg. 2 r…"]⟩,
  ⟨"437", "Safety R…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4A …", "Reg. 5 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Sch. ren…", "Sch. 1 i…", "Sch. 1 r…"]⟩,
  ⟨"438", "Agricult…", true, ["- rev. 198…"]⟩,
  ⟨"439", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"44", "Educatio…", true, ["- rev. 198…"]⟩,
  ⟨"440", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"441", "Local", true, []⟩,
  ⟨"442", "Local", true, []⟩,
  ⟨"443", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"444", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"445", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"446", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"447", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"448", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"449", "Weights …", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["411", "412", "413", "414", "415", "416", "417", "418", "419", "42", "420", "421", "422", "423", "424", "425", "426", "427", "428", "429", "43", "430", "431", "432", "433", "434", "435", "436", "437", "438", "439", "44", "440", "443", "444", "445", "446", "447", "448", "449"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
