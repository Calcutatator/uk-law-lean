import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"82", "Royal Ul…", false, ["- rev. 199…"]⟩,
  ⟨"83", "Royal Ul…", false, ["- rev. 199…"]⟩,
  ⟨"84", "Motor Ve…", false, ["- rev. 200…"]⟩,
  ⟨"85", "Social S…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…"]⟩,
  ⟨"86", "Pensions…", false, []⟩,
  ⟨"87", "Industri…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"88", "Route A2…", false, []⟩,
  ⟨"89", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"9", "Tennant …", false, []⟩,
  ⟨"90", "Social S…", false, ["Reg. 3 a…", "Reg. 4 r…"]⟩,
  ⟨"91", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"93", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"94", "Legal Ad…", false, ["Reg. 4 r…"]⟩,
  ⟨"95", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"96", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"97", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"98", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Optical …", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "81" "82" = .lt := by decide +kernel

