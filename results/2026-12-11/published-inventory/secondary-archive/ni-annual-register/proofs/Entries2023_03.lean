import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Parking …", false, []⟩,
  ⟨"208", "Parking …", false, []⟩,
  ⟨"209", "Pensions…", false, []⟩,
  ⟨"21", "", false, ["On-Stree…"]⟩,
  ⟨"210", "Direct P…", false, []⟩,
  ⟨"211", "", false, ["Waste (F…"]⟩,
  ⟨"212", "", false, ["Beef Car…"]⟩,
  ⟨"213", "", false, ["Provisio…"]⟩,
  ⟨"214", "", false, ["Parking …"]⟩,
  ⟨"215", "", false, ["Cycle Ro…"]⟩,
  ⟨"216", "", false, ["Prohibit…"]⟩,
  ⟨"217", "", false, ["Market S…"]⟩,
  ⟨"218", "", false, ["Misuse o…"]⟩,
  ⟨"219", "", false, ["Producer…"]⟩,
  ⟨"22", "Pension …", false, []⟩,
  ⟨"220", "", false, ["Insolven…"]⟩,
  ⟨"221", "(C. 12)", false, ["Pensions…"]⟩,
  ⟨"222", "", false, ["Curricul…"]⟩,
  ⟨"223", "", false, ["Working …"]⟩,
  ⟨"23", "Withdraw…", true, []⟩,
  ⟨"24", "Withdraw…", true, []⟩,
  ⟨"25", "Packagin…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 24 …", "Reg. 25 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"26", "Human Ti…", false, []⟩,
  ⟨"27", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"28", "Mesothel…", false, []⟩,
  ⟨"29", "Guarante…", false, []⟩,
  ⟨"3", "Universa…", false, []⟩,
  ⟨"30", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"31", "Loans fo…", false, []⟩,
  ⟨"32", "Recovery…", false, []⟩,
  ⟨"33", "Health a…", false, []⟩,
  ⟨"34", "(C. 4)", false, ["Withdraw…"]⟩,
  ⟨"35", "Social S…", false, []⟩,
  ⟨"36", "Employme…", false, []⟩,
  ⟨"37", "Planning…", false, []⟩,
  ⟨"38", "Road Rac…", false, []⟩,
  ⟨"39", "Rate Rel…", false, []⟩,
  ⟨"4", "Housing …", false, []⟩,
  ⟨"40", "Optical …", false, []⟩,
  ⟨"41", "Pension …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

