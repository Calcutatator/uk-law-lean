import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"408", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"409", "Cinemato…", false, []⟩,
  ⟨"41", "Prescrip…", false, []⟩,
  ⟨"410", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"411", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"412", "Welfare …", false, []⟩,
  ⟨"413", "Public S…", false, []⟩,
  ⟨"414", "Public S…", false, []⟩,
  ⟨"415", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"416", "Landfill…", false, ["Regs. mo…", "Reg. 2 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Sch. am.…"]⟩,
  ⟨"417", "European…", false, ["Regs. ce…", "Reg. 3 a…", "Reg. 13 …", "Reg. 77 …", "Reg. 78 …", "Reg. 81 …", "Reg. 86 …", "Reg. 87 …", "Sch. 4 a…"]⟩,
  ⟨"418", "European…", false, ["Regs. ce…"]⟩,
  ⟨"419", "Protecti…", false, ["Reg. 2 a…"]⟩,
  ⟨"42", "Register…", false, []⟩,
  ⟨"420", "Identifi…", false, []⟩,
  ⟨"421", "Ballyear…", false, []⟩,
  ⟨"422", "Granemor…", false, []⟩,
  ⟨"423", "Betting …", false, []⟩,
  ⟨"424", "Bookmaki…", false, ["Reg. 2 a…", "Sch. For…"]⟩,
  ⟨"425", "Licensin…", false, []⟩,
  ⟨"426", "Licensin…", false, []⟩,
  ⟨"427", "Licensin…", false, []⟩,
  ⟨"428", "Child Su…", false, ["Reg. 2 r…", "Regs. 3 …", "Reg. 9 r…"]⟩,
  ⟨"429", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"43", "Route B1…", false, []⟩,
  ⟨"430", "Marketin…", false, []⟩,
  ⟨"431", "Road Tra…", false, []⟩,
  ⟨"432", "Justice …", false, []⟩,
  ⟨"433", "Magistra…", false, []⟩,
  ⟨"434", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"435", "Conserva…", false, []⟩,
  ⟨"436", "Wolfhill…", false, []⟩,
  ⟨"437", "Clonard …", false, []⟩,
  ⟨"438", "Planning…", false, []⟩,
  ⟨"439", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"44", "Motor Ve…", false, []⟩,
  ⟨"440", "Sea Fish…", false, ["Art. 6 a…"]⟩,
  ⟨"441", "Motor Ha…", false, []⟩,
  ⟨"442", "Roads (S…", false, []⟩,
  ⟨"443", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"444", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"445", "General …", false, []⟩,
  ⟨"446", "Public S…", false, []⟩,
  ⟨"447", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"448", "Off-Stre…", false, []⟩,
  ⟨"449", "Employer…", true, ["- rev. 200…"]⟩,
  ⟨"45", "Social S…", false, ["Regs. 3,…"]⟩,
  ⟨"450", "Magistra…", false, []⟩,
  ⟨"451", "Magistra…", false, []⟩
]
private def catalogueNumbers : List String := ["408", "409", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "42", "420", "423", "424", "425", "426", "427", "428", "429", "430", "431", "432", "433", "435", "438", "439", "44", "440", "441", "443", "444", "445", "446", "447", "449", "45", "450", "451"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
