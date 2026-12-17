import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"375", "Royal Ul…", false, ["Reg. 2 a…", "Reg. 3 s…", "Regs. 5,…", "Schs. 3,…"]⟩,
  ⟨"376", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"377", "Royal Ul…", false, ["Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"378", "Royal Ul…", false, []⟩,
  ⟨"379", "Royal Ul…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"38", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"380", "Social S…", false, []⟩,
  ⟨"381", "Pigs (Ca…", false, []⟩,
  ⟨"382", "Petroleu…", true, ["- rev. 199…"]⟩,
  ⟨"383", "Nursing …", false, []⟩,
  ⟨"384", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"385", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"386", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"387", "Ardmouli…", false, []⟩,
  ⟨"388", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"389", "Prohibit…", true, []⟩,
  ⟨"39", "AIDS (Co…", false, []⟩,
  ⟨"390", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"391", "Ulster S…", false, []⟩,
  ⟨"392", "Royal Ul…", false, []⟩,
  ⟨"393", "Social F…", true, ["- rev. 199…"]⟩,
  ⟨"394", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"395", "General …", true, ["- rev. 199…"]⟩,
  ⟨"396", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"397", "Antrim R…", false, []⟩,
  ⟨"398", "Ballysil…", false, []⟩,
  ⟨"399", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"4", "Planning…", false, []⟩,
  ⟨"40", "Milk Mar…", false, []⟩,
  ⟨"400", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"401", "Cubic Me…", false, []⟩,
  ⟨"402", "Employme…", true, ["- rev. 199…"]⟩,
  ⟨"403", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"404", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"405", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"406", "Medway S…", false, []⟩,
  ⟨"407", "Skegonei…", false, []⟩,
  ⟨"408", "Weights …", false, ["Art. 2 a…", "Art. 4 a…", "Art. 5 a…"]⟩,
  ⟨"409", "Farm Div…", false, []⟩,
  ⟨"41", "Further …", true, ["- rev. 198…"]⟩,
  ⟨"410", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"411", "Attendan…", false, []⟩,
  ⟨"412", "Agricult…", false, []⟩,
  ⟨"413", "Agricult…", false, []⟩,
  ⟨"414", "European…", false, []⟩
]
private def catalogueNumbers : List String := ["375", "376", "377", "378", "379", "38", "380", "381", "382", "383", "384", "385", "386", "388", "389", "39", "390", "391", "392", "393", "394", "395", "396", "399", "4", "40", "400", "401", "402", "403", "404", "405", "408", "409", "41", "410", "411", "412", "413", "414"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
