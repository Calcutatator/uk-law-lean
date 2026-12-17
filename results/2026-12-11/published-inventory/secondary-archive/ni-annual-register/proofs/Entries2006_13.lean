import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"83", "Motorway…", true, ["- rev. 200…"]⟩,
  ⟨"84", "Occupati…", false, []⟩,
  ⟨"85", "Occupati…", false, ["Reg. 3 a…", "Reg. 9 a…", "Reg. 11 …"]⟩,
  ⟨"86", "Informat…", false, []⟩,
  ⟨"87", "Pneumoco…", false, []⟩,
  ⟨"88", "Road Rac…", true, []⟩,
  ⟨"89", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"9", "Donegal …", false, []⟩,
  ⟨"90", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"91", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"92", "Pension …", false, []⟩,
  ⟨"93", "Companie…", false, []⟩,
  ⟨"94", "Companie…", false, []⟩,
  ⟨"95", "Pensions…", false, []⟩,
  ⟨"96", "Social S…", false, ["Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"97", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"98", "Pollutio…", true, ["- rev. 201…"]⟩,
  ⟨"99", "One-Way …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "82" "83" = .lt := by decide +kernel

