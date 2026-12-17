import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"79", "Allocati…", false, []⟩,
  ⟨"8", "", false, ["Level Cr…"]⟩,
  ⟨"80", "Social S…", false, []⟩,
  ⟨"81", "Local Go…", false, ["", "Reg. 6 a…", "Reg. 7 a…"]⟩,
  ⟨"82", "", false, ["Parking …"]⟩,
  ⟨"83", "", false, ["Parking …"]⟩,
  ⟨"84", "", false, ["Parking …"]⟩,
  ⟨"85", "", false, ["Social F…"]⟩,
  ⟨"86", "", false, ["Social F…"]⟩,
  ⟨"87", "(C.6)", false, ["Justice …"]⟩,
  ⟨"88", "Road Rac…", true, []⟩,
  ⟨"89", "Whole of…", false, []⟩,
  ⟨"9", "", false, ["Level Cr…"]⟩,
  ⟨"90", "Universa…", false, []⟩,
  ⟨"91", "Pensions…", true, ["- rev. 202…"]⟩,
  ⟨"92", "Waiting …", false, []⟩,
  ⟨"93", "Social S…", false, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Planning…", false, []⟩,
  ⟨"96", "Social S…", false, []⟩,
  ⟨"97", "Social S…", false, []⟩,
  ⟨"98", "Agricult…", false, []⟩,
  ⟨"99", "Industri…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "78" "79" = .lt := by decide +kernel

