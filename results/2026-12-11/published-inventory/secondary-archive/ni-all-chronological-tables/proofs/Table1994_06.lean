import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"375", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"376", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"377", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"378", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"379", "Maternit…", true, ["- rev. 199…"]⟩,
  ⟨"38", "Notifica…", false, []⟩,
  ⟨"380", "Brentwoo…", false, []⟩,
  ⟨"381", "Station …", false, []⟩,
  ⟨"382", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"383", "Social F…", true, ["- rev. 199…"]⟩,
  ⟨"384", "Pig Carc…", true, ["- rev. 201…"]⟩,
  ⟨"385", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"386", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"387", "Magistra…", false, []⟩,
  ⟨"388", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"389", "Bridge S…", false, []⟩,
  ⟨"39", "Longston…", false, []⟩,
  ⟨"390", "Control …", false, []⟩,
  ⟨"391", "Artifici…", false, ["Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"392", "Prohibit…", false, []⟩,
  ⟨"393", "Traffic …", true, ["- rev. 200…", "Art. 1 a…"]⟩,
  ⟨"394", "Planning…", false, []⟩,
  ⟨"395", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"396", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"397", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"398", "Roads (S…", false, ["Sch. 1 r…"]⟩,
  ⟨"399", "Warrenpo…", false, []⟩,
  ⟨"4", "One-Way …", false, []⟩,
  ⟨"40", "Angling …", true, ["- rev. 200…"]⟩,
  ⟨"400", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"401", "Route C6…", false, []⟩,
  ⟨"402", "Rabies (…", false, []⟩,
  ⟨"403", "General …", true, ["- rev. 199…"]⟩,
  ⟨"404", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"405", "Arable A…", true, ["- rev. 199…"]⟩,
  ⟨"406", "Greyston…", false, []⟩,
  ⟨"407", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"408", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"409", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"41", "Gas Unde…", false, ["Reg. 11 …", "Regs. 13…", "Reg. 13A…", "Reg. 17 …"]⟩,
  ⟨"410", "Goods Ve…", true, ["- rev. 199…"]⟩,
  ⟨"411", "Large Pr…", true, ["- rev. 199…"]⟩,
  ⟨"412", "Motor Ve…", false, []⟩,
  ⟨"413", "Sub-Prog…", false, []⟩,
  ⟨"414", "Litter (…", false, ["Sch. am.…"]⟩,
  ⟨"415", "Off-Stre…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["375", "376", "377", "378", "379", "38", "382", "383", "384", "385", "386", "387", "388", "390", "391", "392", "393", "394", "395", "396", "397", "398", "399", "4", "40", "400", "402", "403", "404", "405", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
