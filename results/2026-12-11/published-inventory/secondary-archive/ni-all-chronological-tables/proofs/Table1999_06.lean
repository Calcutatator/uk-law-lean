import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"388", "On -Stre…", true, ["- rev. 200…"]⟩,
  ⟨"389", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"39", "Control …", false, []⟩,
  ⟨"390", "Income S…", false, ["Reg. 3 r…"]⟩,
  ⟨"391", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"392", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"393", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"394", "Optical …", false, ["Reg. 3 r…"]⟩,
  ⟨"395", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"396", "Roads (S…", false, ["Sch. 1 a…", "Sch. 2 r…"]⟩,
  ⟨"397", "Welfare …", false, []⟩,
  ⟨"398", "Control …", false, []⟩,
  ⟨"399", "Control …", false, []⟩,
  ⟨"4", "Gaming (…", false, ["Arts. 2,…", "Art. 5 r…"]⟩,
  ⟨"40", "Taxis (C…", false, ["Bye-Law …", "Sch. sub…", "Sch. am.…"]⟩,
  ⟨"400", "Public I…", false, []⟩,
  ⟨"401", "Public I…", false, ["Sch. sub…", "Sch. am.…"]⟩,
  ⟨"402", "Public I…", false, []⟩,
  ⟨"403", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"404", "Disabili…", false, []⟩,
  ⟨"405", "Pharmace…", false, []⟩,
  ⟨"406", "One-Way …", false, []⟩,
  ⟨"407", "Social S…", false, []⟩,
  ⟨"408", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"409", "Redundan…", false, []⟩,
  ⟨"41", "Taxis (B…", false, []⟩,
  ⟨"410", "Road Tra…", true, ["- rev. 200…"]⟩,
  ⟨"411", "Royal Ul…", false, []⟩,
  ⟨"412", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"413", "Saintfie…", false, []⟩,
  ⟨"414", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"415", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"416", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"417", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"418", "Animal B…", true, ["- rev. 201…"]⟩,
  ⟨"419", "Pre-Scho…", false, ["Reg. 2 a…", "Reg. 4 a…"]⟩,
  ⟨"42", "Child Be…", false, []⟩,
  ⟨"420", "Food (An…", true, ["- rev. 200…"]⟩,
  ⟨"421", "Patrick …", false, []⟩,
  ⟨"422", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"423", "Mussels …", true, ["- rev. 201…"]⟩,
  ⟨"424", "Roads (S…", false, ["Reg. 3 r…", "Sch. 1 r…"]⟩,
  ⟨"425", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"426", "Change o…", false, []⟩,
  ⟨"427", "Medicine…", false, []⟩,
  ⟨"428", "Social S…", false, ["Art. 4 a…", "Art. 5 r…", "Art. 6 a…", "Art. 9 r…", "Arts. 10…", "Art. 16 …"]⟩,
  ⟨"429", "Castle C…", false, []⟩,
  ⟨"43", "Prohibit…", false, []⟩,
  ⟨"430", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"431", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"432", "Collecti…", false, []⟩,
  ⟨"433", "Importat…", false, ["Art. 2 a…", "Art. 5 a…", "Art. 6 a…"]⟩,
  ⟨"434", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"435", "Road Tra…", false, []⟩,
  ⟨"436", "Route A5…", false, []⟩,
  ⟨"437", "Route U3…", false, []⟩,
  ⟨"438", "Superann…", true, ["- rev. 200…"]⟩,
  ⟨"439", "Educatio…", false, []⟩
]
private def catalogueNumbers : List String := ["389", "390", "391", "392", "394", "395", "397", "4", "40", "400", "401", "402", "403", "404", "405", "407", "408", "409", "41", "410", "411", "412", "414", "415", "416", "418", "419", "42", "420", "422", "423", "426", "428", "431", "432", "433", "434", "435", "438", "439"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
