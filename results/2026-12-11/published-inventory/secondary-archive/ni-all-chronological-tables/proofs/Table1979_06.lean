import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"363", "Local", true, []⟩,
  ⟨"364", "Chronica…", false, []⟩,
  ⟨"365", "Disabled…", true, ["- rev. 199…"]⟩,
  ⟨"366", "Medicine…", false, []⟩,
  ⟨"367", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"368", "Local", true, []⟩,
  ⟨"369", "Local", true, []⟩,
  ⟨"37", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"370", "Local", true, []⟩,
  ⟨"371", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"372", "Legal Ai…", true, ["- rev. SI …"]⟩,
  ⟨"373", "Legal Ad…", true, ["- rev. SI …"]⟩,
  ⟨"374", "Rabies V…", true, ["- rev. 199…"]⟩,
  ⟨"375", "Local", true, []⟩,
  ⟨"376", "Agricult…", false, []⟩,
  ⟨"377", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"378", "Boiler E…", true, ["- rev. 198…"]⟩,
  ⟨"379", "Housing …", false, []⟩,
  ⟨"38", "One-Way …", false, ["Am. - 19…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"380", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"381", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"382", "Employme…", true, ["- rev. 198…"]⟩,
  ⟨"383", "Local", true, []⟩,
  ⟨"384", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"385", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"386", "Traffic …", false, ["Am. and …", "Reg. 3 r…", "Reg. 4 a…", "Reg. 11 …", "Reg. 11A…", "Reg. 13 …", "Reg. 14 …", "Reg. 16 …", "Regs. 19…", "Regs. 22…", "Sch. 1 a…"]⟩,
  ⟨"387", "Firemen'…", false, []⟩,
  ⟨"388", "Prohibit…", true, ["- expired"]⟩,
  ⟨"389", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"390", "Not prin…", true, []⟩,
  ⟨"391", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"392", "Social S…", false, []⟩,
  ⟨"393", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"395", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"396", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"397", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"398", "Local", true, []⟩,
  ⟨"399", "Pensions…", false, []⟩,
  ⟨"4", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"400", "Roads (R…", true, ["- rev. 198…"]⟩,
  ⟨"401", "European…", true, ["- rev. 198…"]⟩,
  ⟨"402", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"403", "Local", true, []⟩,
  ⟨"404", "Prohibit…", false, []⟩,
  ⟨"405", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"406", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"407", "Lead in …", true, ["- rev. 200…"]⟩,
  ⟨"408", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"409", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"41", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"410", "Price Ma…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["364", "365", "371", "372", "373", "374", "376", "377", "378", "379", "38", "380", "381", "382", "384", "385", "386", "387", "388", "389", "391", "392", "393", "394", "395", "396", "397", "399", "4", "400", "401", "402", "404", "405", "406", "407", "408", "409", "41", "410"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
