import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"42", "Northern…", false, []⟩,
  ⟨"420", "Occupati…", false, []⟩,
  ⟨"421", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"422", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"423", "One-Way …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "388" "389" = .lt := by decide +kernel

