import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"389", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"39", "Prescrib…", false, []⟩,
  ⟨"390", "Measurin…", false, ["Reg. 2A …"]⟩,
  ⟨"391", "Measurin…", false, []⟩,
  ⟨"392", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"393", "Flexible…", false, []⟩,
  ⟨"394", "Companie…", false, []⟩,
  ⟨"395", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"396", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 9 r…", "Reg. 10 …"]⟩,
  ⟨"397", "Magistra…", false, []⟩,
  ⟨"398", "Magistra…", false, []⟩,
  ⟨"399", "Export R…", false, []⟩,
  ⟨"4", "Land Reg…", false, []⟩,
  ⟨"40", "Rent Boo…", false, []⟩,
  ⟨"400", "Marketin…", false, []⟩,
  ⟨"401", "Seed Pot…", true, ["- rev. 201…"]⟩,
  ⟨"402", "General …", false, []⟩,
  ⟨"403", "Health a…", false, []⟩,
  ⟨"404", "Motor Ve…", false, []⟩,
  ⟨"405", "Surface …", true, ["- rev. 201…"]⟩,
  ⟨"406", "Gas (Des…", false, []⟩,
  ⟨"407", "Sea Fish…", true, ["- rev. 201…"]⟩,
  ⟨"408", "Food for…", false, []⟩,
  ⟨"409", "Lands Tr…", false, []⟩,
  ⟨"41", "Private …", true, ["- rev. 201…"]⟩,
  ⟨"410", "Agricult…", true, ["- rev. 200…"]⟩,
  ⟨"411", "One-Way …", false, []⟩,
  ⟨"412", "College …", false, []⟩,
  ⟨"413", "Finvoy R…", false, []⟩,
  ⟨"414", "Sandhole…", false, []⟩,
  ⟨"415", "A22 Down…", false, []⟩,
  ⟨"416", "Game Pre…", false, []⟩,
  ⟨"417", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"418", "Agricult…", false, ["- rev. wit…"]⟩,
  ⟨"419", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"42", "Educatio…", false, []⟩,
  ⟨"420", "Natural …", false, ["- rev. wit…"]⟩,
  ⟨"421", "Environm…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9A …", "Reg. 10 …", "Reg. 11 …", "Reg. 12a…", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 15A…", "Reg. 16 …", "Reg. 17 …", "Reg. 24 …", "Reg. 30 …", "Reg. 37 …", "Reg. 38 …", "Sch. 2 a…", "Sch. 2 s…", "Sch. 2A …", "Sch. 3 a…", "Sch. 3 s…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"422", "U1110 Gr…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

