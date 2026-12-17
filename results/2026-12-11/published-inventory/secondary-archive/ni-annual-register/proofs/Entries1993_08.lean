import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"422", "Industri…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

