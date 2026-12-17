import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"389", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Animals,…", true, ["- rev. 199…"]⟩,
  ⟨"390", "Child Su…", false, ["Regs. mo…", "Pt. IIA …", "Pt. III …", "Reg. 1 a…", "Reg. 1A …", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 5A …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 15 …", "Reg. 17 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 24 …", "Reg. 25 …", "Reg. 25A…", "Reg. 25C…", "Reg. 25G…", "Reg. 25E…", "Reg. 25I…", "Reg. 25J…", "Reg. 25K…", "Reg. 25L…", "Reg. 25M…", "Reg. 25N…", "Reg. 25O…", "Reg. 25S…", "Reg. 25U…", "Reg. 25X…", "Reg. 26 …", "Reg. 27 …", "Reg. 29 …", "Reg. 31 …", "Sch. 1 a…", "Sch. 1 m…", "Sch. 2 a…", "Sch. 3 i…", "Sch. 3 a…", "Sch. 4 i…"]⟩,
  ⟨"391", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"392", "Credit U…", true, ["- rev. 199…"]⟩,
  ⟨"393", "Registra…", false, []⟩,
  ⟨"394", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"395", "Towervie…", false, []⟩,
  ⟨"396", "Health a…", false, ["Reg. 3 r…", "Reg. 4 r…", "Sch. 2 r…"]⟩,
  ⟨"397", "Competit…", false, []⟩,
  ⟨"398", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"399", "Rules of…", false, []⟩,
  ⟨"4", "Register…", false, []⟩,
  ⟨"40", "Queen's …", false, []⟩,
  ⟨"400", "Route B3…", false, []⟩,
  ⟨"401", "Pollutio…", true, ["- rev. 199…"]⟩,
  ⟨"402", "Housing …", false, []⟩,
  ⟨"403", "Income-R…", false, ["Reg. 4 r…"]⟩,
  ⟨"404", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"405", "Companie…", false, []⟩,
  ⟨"406", "Anatomy …", false, []⟩,
  ⟨"407", "Governme…", false, []⟩,
  ⟨"408", "East Bre…", false, []⟩,
  ⟨"409", "Garton W…", false, []⟩,
  ⟨"41", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"410", "Travelli…", false, []⟩,
  ⟨"411", "Travelli…", false, []⟩,
  ⟨"412", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"413", "Health a…", false, []⟩,
  ⟨"414", "Eden Ter…", false, []⟩,
  ⟨"415", "Route A5…", false, []⟩,
  ⟨"416", "Flavouri…", true, ["- rev. 201…"]⟩,
  ⟨"417", "Food Add…", true, ["- rev. 200…"]⟩,
  ⟨"418", "Devon Cl…", false, []⟩,
  ⟨"419", "Route C4…", false, []⟩,
  ⟨"42", "Gaming (…", true, ["- rev. 199…"]⟩,
  ⟨"420", "Pinebank…", false, []⟩,
  ⟨"421", "Ashgreen…", false, []⟩,
  ⟨"422", "Back Str…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

