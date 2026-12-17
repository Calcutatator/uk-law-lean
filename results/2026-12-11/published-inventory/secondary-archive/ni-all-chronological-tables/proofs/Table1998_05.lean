import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"376", "Dentists…", false, []⟩,
  ⟨"377", "New Driv…", false, []⟩,
  ⟨"378", "Road Tra…", false, []⟩,
  ⟨"379", "Motor Ve…", false, []⟩,
  ⟨"38", "Central …", false, []⟩,
  ⟨"380", "Motor Ve…", false, []⟩,
  ⟨"381", "Motor Ve…", false, []⟩,
  ⟨"382", "One-Way …", false, []⟩,
  ⟨"383", "Olive Oi…", true, ["- rev. SI …"]⟩,
  ⟨"384", "Spreadab…", true, ["- rev. 199…"]⟩,
  ⟨"385", "Local", true, []⟩,
  ⟨"386", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"388", "Cardinal…", false, []⟩,
  ⟨"389", "Human Or…", false, []⟩,
  ⟨"39", "Social S…", false, []⟩,
  ⟨"390", "Waste an…", false, []⟩,
  ⟨"391", "Disabili…", false, []⟩,
  ⟨"392", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"393", "Identifi…", false, []⟩,
  ⟨"394", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"395", "Social S…", false, ["Art. 3 r…"]⟩,
  ⟨"396", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"397", "Surface …", true, ["- rev. 201…"]⟩,
  ⟨"398", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"399", "Local", true, []⟩,
  ⟨"4", "Race Rel…", false, []⟩,
  ⟨"40", "Beef Car…", true, ["- rev. 200…"]⟩,
  ⟨"400", "Child Su…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"401", "Groundwa…", true, ["- rev. 200…"]⟩,
  ⟨"402", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"403", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"404", "Health S…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"405", "Control …", false, []⟩,
  ⟨"406", "Supreme …", false, []⟩,
  ⟨"407", "Supreme …", false, []⟩,
  ⟨"408", "Family P…", false, []⟩,
  ⟨"409", "County C…", false, []⟩,
  ⟨"41", "Local Go…", false, ["Pt. II, …"]⟩,
  ⟨"410", "Magistra…", false, []⟩,
  ⟨"411", "Judgemen…", false, []⟩,
  ⟨"412", "Health S…", true, ["- rev. 200…"]⟩,
  ⟨"413", "Health S…", true, ["- rev. 200…"]⟩,
  ⟨"414", "Razor Sh…", true, ["- rev. 202…"]⟩,
  ⟨"415", "Motor Ve…", true, ["- rev. 201…"]⟩,
  ⟨"416", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"417", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"418", "Jobseeke…", false, []⟩,
  ⟨"419", "Magistra…", false, []⟩,
  ⟨"42", "Northern…", false, []⟩
]
private def catalogueNumbers : List String := ["376", "377", "378", "379", "380", "381", "383", "384", "386", "389", "39", "390", "391", "393", "395", "396", "397", "4", "40", "400", "401", "402", "403", "404", "406", "407", "408", "409", "41", "410", "411", "412", "413", "414", "415", "416", "417", "418", "419", "42"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
