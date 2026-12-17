import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Seeds (R…", true, ["- rev. 201…"]⟩,
  ⟨"389", "Misuse o…", false, []⟩,
  ⟨"39", "Safeguar…", false, ["Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"390", "Misuse o…", false, ["Reg. 4 r…"]⟩,
  ⟨"391", "Police R…", false, []⟩,
  ⟨"392", "Social F…", true, ["- rev. 202…"]⟩,
  ⟨"393", "Police S…", false, []⟩,
  ⟨"394", "Health a…", false, ["Reg. 2 r…"]⟩,
  ⟨"395", "Local Co…", false, ["Regs. po…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Sch. 1 a…"]⟩,
  ⟨"396", "Dogs (Li…", false, []⟩,
  ⟨"397", "Misuse o…", false, []⟩,
  ⟨"398", "Food for…", false, ["Sch. am.…"]⟩,
  ⟨"399", "Planning…", false, ["Regs. re…"]⟩,
  ⟨"4", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"40", "Safeguar…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 r…", "Reg. 8 r…", "Reg. 10 …", "Sch. am.…"]⟩,
  ⟨"400", "Student …", true, ["- rev. 201…"]⟩,
  ⟨"401", "Provisio…", false, []⟩,
  ⟨"402", "Insolven…", false, []⟩,
  ⟨"403", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"404", "Insolven…", false, []⟩,
  ⟨"405", "Fair Emp…", true, ["- rev. 201…"]⟩,
  ⟨"406", "T8 Moira…", false, []⟩,
  ⟨"407", "Food Sup…", false, []⟩,
  ⟨"408", "Occupati…", false, []⟩,
  ⟨"409", "Social S…", false, []⟩,
  ⟨"41", "Safeguar…", false, []⟩,
  ⟨"410", "Race Rel…", false, []⟩,
  ⟨"411", "Sheep an…", false, ["Art. 2 a…", "Art. 3 a…", "Art. 7 a…", "Art. 27 …", "Art. 29 …", "Art. 36 …"]⟩,
  ⟨"412", "Gas (Sup…", false, []⟩,
  ⟨"413", "Private …", true, ["- rev. 201…"]⟩,
  ⟨"414", "Control …", true, ["- rev. 201…"]⟩,
  ⟨"415", "Food Enz…", true, ["- rev. 201…"]⟩,
  ⟨"416", "Food Add…", false, ["Regs. re…", "Reg. 2 a…", "Reg. 14 …", "Reg. 18 …", "Sch. 1 a…"]⟩,
  ⟨"417", "Food (Je…", true, ["- rev. 201…"]⟩,
  ⟨"418", "Income S…", false, []⟩,
  ⟨"419", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"42", "Care Tri…", false, []⟩,
  ⟨"420", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"421", "Charlest…", false, []⟩,
  ⟨"422", "Child Su…", false, ["Pts. 4A,…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 3A …", "Reg. 11 …", "Reg. 12 …", "Reg. 13F…", "Reg. 13G…", "Reg. 13H…", "Reg. 13I…", "Reg. 13J…", "Reg. 14 …", "Sch. 1 i…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

