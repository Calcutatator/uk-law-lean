import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"359", "Agricult…", true, ["- spent"]⟩,
  ⟨"36", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"360", "National…", true, ["- rev. 197…"]⟩,
  ⟨"361", "Local En…", false, []⟩,
  ⟨"362", "Local", true, []⟩,
  ⟨"363", "County C…", false, []⟩,
  ⟨"364", "Local", true, []⟩,
  ⟨"365", "Northern…", true, ["- expired"]⟩,
  ⟨"366", "County C…", false, []⟩,
  ⟨"367", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"368", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"369", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"370", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"371", "Local", true, []⟩,
  ⟨"372", "Shipbuil…", true, ["- rev. 201…"]⟩,
  ⟨"373", "Friendly…", false, []⟩,
  ⟨"374", "Housing …", false, []⟩,
  ⟨"375", "Housing …", false, []⟩,
  ⟨"376", "Housing …", false, []⟩,
  ⟨"377", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"378", "National…", true, ["- spent"]⟩,
  ⟨"379", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"380", "Census o…", false, []⟩,
  ⟨"381", "Census o…", false, []⟩,
  ⟨"382", "Local", true, []⟩,
  ⟨"383", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"384", "Motor Cy…", true, ["- rev. 197…"]⟩,
  ⟨"385", "Training…", true, ["- spent"]⟩,
  ⟨"386", "Gas Act …", false, []⟩,
  ⟨"387", "Health S…", true, ["- spent"]⟩,
  ⟨"388", "Housing …", false, []⟩,
  ⟨"389", "Housing …", false, []⟩,
  ⟨"39", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"390", "Local", true, []⟩,
  ⟨"391", "Local", true, []⟩,
  ⟨"392", "Local", true, []⟩,
  ⟨"393", "Local", true, []⟩,
  ⟨"394", "Local", true, []⟩,
  ⟨"395", "Local", true, []⟩,
  ⟨"396", "Local", true, []⟩,
  ⟨"397", "Local", true, []⟩,
  ⟨"398", "Local", true, []⟩,
  ⟨"399", "Local", true, []⟩,
  ⟨"4", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Civil Au…", true, ["- spent"]⟩,
  ⟨"400", "Local", true, []⟩,
  ⟨"401", "Pensions…", false, []⟩,
  ⟨"402", "Local", true, []⟩,
  ⟨"403", "Local", true, []⟩,
  ⟨"404", "Royal Ul…", false, []⟩,
  ⟨"405", "Ulster S…", false, []⟩,
  ⟨"406", "Increase…", false, ["Am.- 197…"]⟩,
  ⟨"407", "Royal Ul…", false, []⟩,
  ⟨"408", "Ulster S…", false, []⟩,
  ⟨"409", "Reductio…", true, ["- spent"]⟩,
  ⟨"41", "Diseases…", true, ["- rev. SI …"]⟩,
  ⟨"410", "General …", true, ["- spent"]⟩,
  ⟨"411", "Artifici…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["359", "36", "360", "361", "363", "366", "367", "368", "369", "37", "370", "372", "373", "374", "375", "376", "377", "378", "380", "381", "383", "384", "385", "386", "387", "388", "389", "39", "4", "40", "401", "404", "405", "406", "407", "408", "409", "41", "410", "411"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
