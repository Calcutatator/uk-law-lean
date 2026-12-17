import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"8", "Redundan…", false, []⟩,
  ⟨"80", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"81", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"82", "Statutor…", false, []⟩,
  ⟨"83", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"84", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"85", "Homes In…", true, ["- rev. 199…"]⟩,
  ⟨"86", "Traffic …", false, ["Art. 1 a…"]⟩,
  ⟨"87", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"88", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"89", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"9", "Redundan…", true, ["- rev. 199…"]⟩,
  ⟨"90", "Interest…", true, ["- rev. 199…"]⟩,
  ⟨"91", "Compulso…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Social S…", false, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Social S…", false, ["- rev. SI …"]⟩,
  ⟨"95", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"96", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"98", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Pensions…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "79" "8" = .lt := by decide +kernel

