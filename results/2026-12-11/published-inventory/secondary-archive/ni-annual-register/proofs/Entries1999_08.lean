import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"422", "Animals …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

