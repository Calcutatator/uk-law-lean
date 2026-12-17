import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"208", "Road Rac…", true, []⟩,
  ⟨"209", "Railway …", false, []⟩,
  ⟨"21", "The Squa…", false, []⟩,
  ⟨"210", "Back Str…", false, []⟩,
  ⟨"211", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"212", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"213", "Infant F…", false, []⟩,
  ⟨"214", "Medicine…", false, []⟩,
  ⟨"215", "Street W…", false, []⟩,
  ⟨"216", "Route A2…", false, []⟩,
  ⟨"217", "Health a…", false, []⟩,
  ⟨"218", "Fresh Me…", true, ["- rev. 200…"]⟩,
  ⟨"219", "Road Rac…", true, []⟩,
  ⟨"22", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 3 r…", "Regs. 10…", "Reg. 15 …"]⟩,
  ⟨"220", "Measurin…", false, []⟩,
  ⟨"221", "Newry an…", false, []⟩,
  ⟨"222", "Craigavo…", false, []⟩,
  ⟨"223", "Meetingh…", false, []⟩,
  ⟨"224", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"225", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"226", "Animals …", false, []⟩,
  ⟨"227", "Food Pre…", true, ["- rev. 200…"]⟩,
  ⟨"228", "Route A2…", false, []⟩,
  ⟨"229", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Register…", false, []⟩,
  ⟨"230", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"231", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"232", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"233", "Road Rac…", true, []⟩,
  ⟨"234", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"235", "Public O…", false, []⟩,
  ⟨"236", "Health a…", false, []⟩,
  ⟨"237", "Road Rac…", true, []⟩,
  ⟨"238", "Roads (S…", false, ["Sch. rev…", "Sch. am.…"]⟩,
  ⟨"239", "One Way …", true, ["- rev. 201…"]⟩,
  ⟨"24", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"240", "Seeds (M…", false, ["Regs. re…"]⟩,
  ⟨"241", "Driving …", false, []⟩,
  ⟨"242", "Local Go…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

