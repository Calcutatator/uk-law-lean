import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"82", "Public H…", true, ["- rev. 199…"]⟩,
  ⟨"83", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"84", "Motor Ve…", false, []⟩,
  ⟨"85", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"86", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"87", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"88", "Johnes' …", true, ["- rev. 199…"]⟩,
  ⟨"89", "Legal Ai…", false, []⟩,
  ⟨"9", "Social S…", false, []⟩,
  ⟨"90", "Legal Ad…", false, ["Reg. 4 -…"]⟩,
  ⟨"91", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"92", "One-Way …", false, []⟩,
  ⟨"93", "Welfare …", false, ["Reg. 2 r…"]⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Road Rac…", true, []⟩,
  ⟨"97", "Asbestos…", true, ["- rev. 199…"]⟩,
  ⟨"98", "Health a…", false, []⟩,
  ⟨"99", "Charges …", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "81" "82" = .lt := by decide +kernel

