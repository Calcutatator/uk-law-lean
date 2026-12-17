import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"382", "Control …", true, ["- rev. 199…"]⟩,
  ⟨"383", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"384", "Offshore…", false, ["Regs. 2,…", "Reg. 4 r…", "Reg. 5 r…", "Sch. rev…"]⟩,
  ⟨"385", "Urban Cl…", true, ["- rev. 199…"]⟩,
  ⟨"386", "Temporar…", true, []⟩,
  ⟨"387", "On-Stree…", false, []⟩,
  ⟨"388", "Temporar…", true, []⟩,
  ⟨"389", "Temporar…", true, []⟩,
  ⟨"39", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"390", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"391", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"392", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"393", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"394", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"395", "Internat…", true, ["- rev. 199…"]⟩,
  ⟨"396", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"397", "Route A6…", false, []⟩,
  ⟨"398", "Route U9…", false, []⟩,
  ⟨"399", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"4", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"40", "Judicial…", false, ["Regs. 10…", "Reg. 14 …"]⟩,
  ⟨"400", "Prohibit…", false, []⟩,
  ⟨"401", "General …", false, []⟩,
  ⟨"402", "Lincoln …", false, []⟩,
  ⟨"403", "Teacher'…", false, []⟩,
  ⟨"404", "Fire Ser…", false, []⟩,
  ⟨"405", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"406", "Northern…", false, []⟩,
  ⟨"407", "Animals …", false, []⟩,
  ⟨"408", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"409", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"41", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"410", "Diseases…", false, []⟩,
  ⟨"411", "Extingui…", true, ["- rev. 201…"]⟩,
  ⟨"412", "Chemical…", true, ["- rev. 199…"]⟩,
  ⟨"413", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"414", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"415", "Footways…", true, ["- rev. 201…"]⟩,
  ⟨"416", "Verges (…", false, []⟩,
  ⟨"417", "Control …", false, []⟩,
  ⟨"418", "Commissi…", false, []⟩,
  ⟨"419", "Medicine…", false, []⟩,
  ⟨"42", "Child Su…", true, ["- rev. 199…"]⟩,
  ⟨"420", "Medicine…", false, []⟩,
  ⟨"421", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"423", "Food Pre…", true, ["- rev. 201…"]⟩,
  ⟨"424", "Goods Ve…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["382", "383", "384", "385", "386", "387", "39", "390", "391", "392", "393", "394", "395", "396", "399", "4", "40", "400", "401", "403", "404", "405", "406", "407", "408", "409", "41", "410", "412", "413", "414", "415", "416", "417", "418", "42", "421", "422", "423", "424"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
