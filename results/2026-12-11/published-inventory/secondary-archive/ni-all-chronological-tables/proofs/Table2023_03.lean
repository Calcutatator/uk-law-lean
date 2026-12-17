import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"41", "Pension …", false, []⟩,
  ⟨"42", "Benefit …", true, ["- rev. 202…"]⟩,
  ⟨"43", "Social S…", false, []⟩,
  ⟨"44", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"45", "Social S…", true, ["- rev. 202…"]⟩
]
private def catalogueNumbers : List String := ["208", "209", "21", "210", "211", "212", "213", "214", "215", "216", "217", "218", "219", "22", "220", "221", "222", "223", "25", "26", "27", "28", "29", "3", "30", "31", "32", "33", "35", "36", "37", "38", "39", "4", "40", "41", "42", "43", "44", "45"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
