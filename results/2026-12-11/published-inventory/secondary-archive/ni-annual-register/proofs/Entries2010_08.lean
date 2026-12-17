import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Cycle Tr…", false, []⟩,
  ⟨"389", "Parking …", true, ["- rev. 201…"]⟩,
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
  ⟨"422", "Home Rep…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

