import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"384", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"385", "Route B2…", false, []⟩,
  ⟨"386", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"387", "Family C…", false, []⟩,
  ⟨"388", "Jam and …", true, ["- rev. 200…"]⟩,
  ⟨"389", "Code of …", false, []⟩,
  ⟨"39", "Health a…", false, []⟩,
  ⟨"390", "On-Stree…", false, []⟩,
  ⟨"391", "Former R…", false, []⟩,
  ⟨"392", "Social S…", false, []⟩,
  ⟨"393", "Carlingf…", false, []⟩,
  ⟨"394", "Departme…", false, []⟩,
  ⟨"395", "Weights …", false, []⟩,
  ⟨"396", "Back Str…", false, []⟩,
  ⟨"397", "Social S…", false, []⟩,
  ⟨"398", "Social S…", false, ["Regs. 2,…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 7 r…"]⟩,
  ⟨"399", "Transpor…", false, []⟩,
  ⟨"4", "Pig Prod…", true, ["- rev. 199…"]⟩,
  ⟨"40", "Social S…", false, []⟩,
  ⟨"400", "(Pelican…", true, ["- rev. 200…"]⟩,
  ⟨"401", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"402", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"403", "Gaming a…", false, ["Art. 2 r…"]⟩,
  ⟨"404", "Royal Ul…", false, []⟩,
  ⟨"405", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"406", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"407", "Occupati…", false, []⟩,
  ⟨"408", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"409", "Friendly…", true, ["- rev. 199…"]⟩,
  ⟨"41", "Lawnmowe…", true, ["- rev. SI …"]⟩,
  ⟨"410", "Weights …", true, ["- rev. 201…"]⟩,
  ⟨"411", "Royal Ul…", false, ["Reg. 3 a…"]⟩,
  ⟨"412", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"413", "Little K…", false, []⟩,
  ⟨"414", "Trillick…", false, []⟩,
  ⟨"415", "Earl Str…", false, []⟩,
  ⟨"416", "On-Stree…", false, []⟩,
  ⟨"417", "Roads (R…", false, []⟩,
  ⟨"418", "Artifici…", false, []⟩,
  ⟨"419", "Sheep Im…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Statutor…", false, ["Reg. 2 r…"]⟩,
  ⟨"420", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"421", "Magistra…", false, []⟩,
  ⟨"422", "Register…", true, ["- rev. 199…"]⟩,
  ⟨"423", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"424", "Construc…", true, ["- rev. 201…"]⟩,
  ⟨"425", "Housing …", false, []⟩,
  ⟨"426", "Magistra…", false, []⟩
]
private def catalogueNumbers : List String := ["384", "386", "387", "388", "389", "39", "390", "392", "394", "395", "397", "398", "399", "4", "40", "400", "401", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "416", "417", "418", "419", "42", "420", "421", "422", "423", "424", "425", "426"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
