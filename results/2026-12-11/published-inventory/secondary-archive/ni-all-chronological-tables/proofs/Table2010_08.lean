import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"39", "Footpath…", false, []⟩,
  ⟨"390", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"391", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"392", "Waiting …", false, ["- rev. 201…"]⟩,
  ⟨"393", "Parking …", false, ["- rev. 201…"]⟩,
  ⟨"394", "Bee Dise…", false, []⟩,
  ⟨"395", "Educatio…", false, []⟩,
  ⟨"396", "Producer…", false, []⟩,
  ⟨"397", "Pennybur…", false, []⟩,
  ⟨"398", "Parking …", false, ["Art. 1 r…", "Arts. 2-…", "Sch. 1 r…"]⟩,
  ⟨"399", "Public I…", true, ["- rev. 201…"]⟩,
  ⟨"4", "Rates (S…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 s…", "Reg. 4 a…", "Sch. am.…"]⟩,
  ⟨"40", "Horse Pa…", true, ["- rev. 201…"]⟩,
  ⟨"400", "Cycle Ro…", false, []⟩,
  ⟨"401", "Taxis (L…", true, ["- rev. 201…"]⟩,
  ⟨"402", "One-Way …", false, []⟩,
  ⟨"403", "Cascum R…", false, []⟩,
  ⟨"404", "Medicine…", false, []⟩,
  ⟨"405", "Homeless…", false, []⟩,
  ⟨"406", "Transmis…", false, ["- rev. wit…"]⟩,
  ⟨"407", "Rate of …", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"408", "Wild Bir…", false, []⟩,
  ⟨"409", "General …", true, ["- rev. 201…"]⟩,
  ⟨"41", "Less Fav…", false, []⟩,
  ⟨"410", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"411", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"412", "Control …", false, ["Reg. 3 a…", "Reg. 7 r…", "Reg. 8 a…"]⟩,
  ⟨"413", "Occupati…", false, []⟩,
  ⟨"414", "Flavouri…", true, ["- rev. 201…"]⟩,
  ⟨"415", "Street W…", false, []⟩,
  ⟨"416", "Child Ma…", false, []⟩,
  ⟨"417", "Products…", true, ["- rev. 201…"]⟩,
  ⟨"418", "Less Fav…", false, []⟩,
  ⟨"419", "Level Cr…", false, []⟩,
  ⟨"42", "Police a…", false, []⟩,
  ⟨"420", "Health a…", false, []⟩,
  ⟨"421", "Police S…", false, []⟩,
  ⟨"422", "Home Rep…", false, []⟩,
  ⟨"423", "Roads (S…", false, ["Art. 3 r…", "Sch. 1 r…"]⟩,
  ⟨"424", "Control …", false, []⟩,
  ⟨"425", "Control …", false, []⟩
]
private def catalogueNumbers : List String := ["39", "390", "391", "392", "393", "394", "395", "396", "397", "399", "4", "40", "400", "401", "402", "403", "404", "405", "406", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "42", "420", "421", "422", "423", "424", "425"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
