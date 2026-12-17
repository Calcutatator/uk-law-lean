import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"415", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"416", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"417", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"418", "General …", true, ["- rev. 200…"]⟩,
  ⟨"419", "Agricult…", false, []⟩,
  ⟨"42", "Northern…", true, ["- rev. 200…"]⟩,
  ⟨"420", "Upper Ga…", false, []⟩,
  ⟨"421", "Route B1…", false, []⟩,
  ⟨"422", "Route A2…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

